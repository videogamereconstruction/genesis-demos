/* GLINT, the one you can walk around in - ray tracing on a stock Sega Genesis / Mega Drive. No extra chip: every ray is followed by the 68000.
   Turning slides the picture and traces only the edge coming into view. Walking traces every other line. A moving ball retraces only what it touches.
   Stand still and every column is traced exactly, then the whole picture again at 256x160. */
#include "core.h"
#include "sound.h"
#include "screen.h"
#include "palette.h"
#include "optab.h"
#define ROWS 20
#define TILES 33                                                          /* tiles across, one more than fit, for the scroll */
#define PLANEB 0xC000
#define PLANEA 0xE000
#define WINDOW_ 0xF000
#define FONT 1984
extern u8 *dark; extern const u8 glow[], latt[]; extern u32 fend[]; extern u8 light[]; extern void *fq; void moved(void), forgetball(void), unmark(void), freshvis(void), look3(void), images(u16, bool), reachof(u16, s16 *, s16 *);
void balls3(u16, u16, const u16 (*)[64], u16 *, u8, s16, s16), sharpcolumns(s16, s16, s16), sharpline(u16 *, s16, s16, s16, s16); extern s16 colt[], doort[]; extern bool rough; extern u16 left;
extern const u16 toneL[], toneR[], toneP[], pairs[], offs[16][256][64], wwall[];
typedef struct { s16 x, y, az; u16 t, u; const u16 *tex; u8 *e; } __attribute__((packed)) QC; void qcast(QC *c);
typedef struct { u16 *out; const u16 *off, *tone, *tex; u8 *e; u16 place; s16 far; u16 ceil, first, count; u32 pad; u16 right; u32 v, dv; } SC; _Static_assert(sizeof(SC) == 44, "SC"); void scan(SC *s);
typedef struct { u16 c, k, n, m; u32 v, dv; } WS; extern const WS wallset[3][1024];
u16 ballsave, ballkey, ballview[1024];                                    /* what the ball sees in each direction, kept while it and the lamp are still */
volatile u16 frames, mode;                                                /* for the recorder */
static u16 pic[2560], stamp[2][29][80]; static SC sc; static u16 fld; static const u16 (*tab)[64]; static bool share, between;
static u8 tag[64], qual[64];                                              /* each tile column in memory: its direction, and 0 useless 1 striped 2 rough 3 exact */
static u8 has[64], level[ROWS][64];                                       /* has: some of this column is sharp. level: 1 128x80, 2 256x160, 3 exact shadow edges too */
static volatile u8 dirty; static volatile s16 scroll; static volatile u16 vhit, old; static u16 joy, hit, ang, L; static u8 phase;
static inline u32 UM(u16 a, u16 b) { u32 r = a; asm("mulu.w %1,%0" : "+d"(r) : "d"(b) : "cc"); return r; }
static inline s32 SM(s16 a, s16 b) { s32 r = a; asm("muls.w %1,%0" : "+d"(r) : "d"(b) : "cc"); return r; }
#define ABSD(a, b) ((a) > (b) ? (a) - (b) : (b) - (a))

/* 60 times a second: the picture and its scroll go out first, then the buttons and the music */
static void vint(void)
{
    if (dirty) { if (dirty == 1) { DMA_doDmaFast(DMA_VRAM, pic, PLANEB, 1280, 2); DMA_doDmaFast(DMA_VRAM, pic + 1280, PLANEA, 1280, 2); } VDP_setHorizontalScroll(BG_A, scroll); VDP_setHorizontalScroll(BG_B, scroll); dirty = 0; }
    JOY_update(); const u16 j = JOY_readJoypad(JOY_1); vhit |= j & ~old; old = j; sound_tick(1);
}
static void pad(void) { SYS_disableInts(); joy = old; hit |= vhit; vhit = 0; SYS_enableInts(); }
static void send(void) { while (dirty); scroll = -(s16)(L & 511); dirty = 1; }                     /* and get on with the next one meanwhile */
static void show(u8 what) { while (dirty); scroll = -(s16)(L & 511); dirty = what; while (dirty); }
static void text(const char *s, u16 x, u16 y)
{
    SYS_disableInts(); VDP_setAutoInc(2); *(vu32 *)VDP_CTRL_PORT = VDP_WRITE_VRAM_ADDR((u32)WINDOW_ + (y * 32 + x) * 2); while (*s) *(vu16 *)VDP_DATA_PORT = TILE_ATTR_FULL(0, 1, 0, 0, FONT + *s++ - 32); SYS_enableInts();
}
static u16 pics, since; static u8 said = 255; static bool lines = 1;
static void hud(u8 what)                                                  /* what is going on, and how many pictures a second */
{
    static const char *const W[6] = {"STANDING STILL   ", "TURNING          ", "WALKING          ", "MOVING THE LAMP  ", "BALL ROLLING     ", "SHARPENING       "}; mode = what; const u16 t = vtimer - since;
    if (what != said) { said = what; text(W[what], 1, 24); text("              ", 18, 24); pics = 0; since = vtimer; return; }
    if (what == 0 || what == 5 || t < 40) return; char s[20]; sprintf(s, "%2u PICS/SEC", (pics * 60 + (t >> 1)) / t); text(s, 19, 24); pics = 0; since = vtimer;
}

/* ---- columns */
static void setplace(void) { const u32 u = SM(camx - 224, 25575) >> 3, v = SM(camy - 960, 17955) >> 2; sc.place = ((v >> 16) << 8) + (u16)(u >> 16); tab = offs[((v >> 14) & 3) << 2 | ((u >> 14) & 3)]; }
void stamprow(u16 *to, const u16 *from, const u8 *dark, u16 black);
static void relit(void)                                                  /* the pool of light goes down whole, pillar shadows cut out, the ball's shadow left to be traced */
{
    const s16 lx = lampx >> 6, ly = (lampy - 1024) >> 6; const u16 b = glow[-200] * 257;
    for (u16 r = 0; r < 28; r++) { u16 y = r - ly + 28; if (y > 28) y = 56 - y; u8 *p = light + ((r * 2 + 1) << 8) + 8; stamprow((u16 *)p, &stamp[0][y][4 - lx + 40], dark + (r << 6) + 4, b); stamprow((u16 *)(p + 128), &stamp[1][y][4 - lx + 40], dark + (r << 6) + 4, b); }
    forgetball();
}
static void stamps(void) { for (u16 s = 0; s < 2; s++) for (s16 y = 0; y < 29; y++) for (s16 x = 0; x < 80; x++) { const s32 dx = (x - 40) * 64, dy = (y - 28) * 64; const u32 i = (((dx * dx + dy * dy) << 4) + fend[s * 4]) >> 16; const u8 v = i >= 100 ? glow[-200] : glow[(s16)(latt[i] + (s16)(fend[s * 4 + 2] >> 16))]; stamp[s][y][x] = v << 8 | v; } }
static void unsee(void) { u32 *p = (u32 *)ballview; for (u16 n = sizeof ballview / 32; n; n--) { *p++ = 0; *p++ = 0; *p++ = 0; *p++ = 0; *p++ = 0; *p++ = 0; *p++ = 0; *p++ = 0; } }
typedef struct { const u16 *tex; u8 *e; u16 t, door; s16 d; } R;
static void ray(u8 a, R *r)
{
    QC s; s.x = camx; s.y = camy; s.az = (a << 2) + 2; qcast(&s); r->t = s.t; r->door = 0; r->d = 0;
    if (s.tex >= wwall + 16384 && s.tex < wwall + 32768) { r->door = 1; if (s.u > 10 && s.u < 246) { const u16 t1 = s.t; r->d = t1 ? t1 : 1; s.x = DOORX - 1; s.y = camy + (s16)(SM(dirs[s.az].ry, t1) >> 12); s.az = (512 - s.az) & 1023; qcast(&s); r->t = s.t + t1; } } r->tex = s.tex; r->e = s.e;
}
static void draw(u8 a, const R *r, const WS *w, u16 kind)
{
    SC *const p = &sc; p->far = r->t; p->tex = r->tex; p->e = r->e; p->ceil = w->c; p->first = w->k; p->count = w->n; ((u16 *)&p->pad)[0] = w->m; p->v = w->v; p->dv = w->dv;
    p->right = kind + (a & 1) + (fld << 1); p->tone = kind && !(a & 1) ? toneP : a & 1 ? toneR : toneL; p->out = pic + ((a >> 1) & 63); p->off = tab[a]; scan(p);
}
static void columns2(u8 a, u16 n)
{
    static R r[TILES + 1]; for (u16 i = 0; i <= n; i++) ray(a + i + i, &r[i]);
    while (dirty);                                                        /* the picture before is on its way out: the rays could start, the dots must wait */
    for (u16 i = 0; i < n; i++, a += 2) { const R *l = &r[i], *q = l + 1; R m; const u16 ol = l->e - light, oq = q->e - light;
        if (between && !l->door && !q->door && !((ol ^ oq) & ~7) && ABSD(l->t, q->t) < 512) { const u32 x = ((u32)((const u8 *)l->tex - (const u8 *)wwall) + (u32)((const u8 *)q->tex - (const u8 *)wwall)) >> 1; m.tex = (const u16 *)((const u8 *)wwall + (x & ~511UL)); m.e = light + (((ol + oq) >> 1 & ~1) | (ol & 1)); m.t = (l->t + q->t) >> 1; m.door = 0; m.d = 0; } else ray(a + 1, &m);
        const u8 a1 = a + 1; colt[a] = l->t; colt[a1] = m.t; doort[a] = l->d; doort[a1] = m.d;
        const u16 jl = l->t > 8184 ? 1023 : l->t >> 3, jm = m.t > 8184 ? 1023 : m.t >> 3; const WS *w = &wallset[fld][jl];
        if (share) { const WS *w0 = &wallset[0][jl], *v0 = &wallset[0][jm]; const s16 d = w0->k - v0->k, f = d + w0->n - v0->n; if (d <= 1 && d >= -1 && f <= 1 && f >= -1) { draw(a, l, w, 6); draw(a1, &m, w, 6); continue; } }
        draw(a, l, w, 0); draw(a1, &m, &wallset[fld][jm], 0); }
}
/* ---- tiles i..i+n-1 of the view. fast: for the moving picture. half: only every other line, the rest is left from before */
static void run(u16 i, u16 n, bool fast, u8 half)
{
    const u8 a0 = (L >> 3) << 1; fld = half; share = between = fast; columns2(a0 + i + i, n); balls3(a0, sc.place, tab, pic, half, i + i, i + i + n + n - 1); fld = 0;
    for (u8 t = (a0 >> 1) + i; n; n--, t++) { const u8 c = t & 63; tag[c] = t & 127; qual[c] = !fast ? 3 : half ? 1 : 2; if (has[c]) { has[c] = 0; for (u16 y = 0; y < ROWS; y++) level[y][c] = 0; } }
}
static inline bool usable(u16 i) { const u8 t = ((L >> 3) + i) & 127; return tag[t & 63] == t && qual[t & 63]; }
static inline bool blocky(u16 i) { return usable(i) && !has[((L >> 3) + i) & 63]; }                     /* safe to trace only half its lines */
static u8 odd;
static void whole(void)                                                   /* the eye or the lamp moved: everything */
{
    setplace(); odd = odd == 1 ? 2 : 1; for (u16 i = 0; i < TILES;) { const bool u = blocky(i); u16 n = 1; while (i + n < TILES && blocky(i + n) == u) n++; run(i, n, 1, u && lines ? odd : 0); i += n; }
    const u8 t0 = L >> 3; for (u16 i = TILES; i < 64; i++) qual[(t0 + i) & 63] = 0;
}
static void orb(void) { orbx = 1900 + (cosFix16(phase << 2) << 1); orby = 1920 + sinFix16(phase << 2) + (sinFix16(phase << 2) >> 1); orbz = 118 + (sinFix16(phase << 3) >> 1); }
static void roll(u16 t) { static u8 rest; forgetball(); t += rest; rest = t & 1; phase += t >> 1; orb(); forgetball(); }
static s16 pl = 999, ph = -999;
static void ballonly(u16 t)                                               /* only the ball moves: just the columns it, its shadow or its mirror image can touch */
{
    const u8 a0 = (L >> 3) << 1; s16 lo = 999, hi = -999; reachof(a0, &lo, &hi); roll(t); look3(); reachof(a0, &lo, &hi); const s16 l0 = lo, h0 = hi; if (pl < lo) lo = pl; if (ph > hi) hi = ph; pl = l0; ph = h0;
    if (hi - lo > 200) lo = 0, hi = 65; odd = odd == 1 ? 2 : 1; u8 need[TILES]; setplace();
    for (u16 i = 0; i < TILES; i++) { const u8 a = a0 + i + i, b = a + 1; need[i] = !usable(i) ? 2 : (s16)(i + i + 1) >= lo && (s16)(i + i) <= hi ? 1 : doort[a] || doort[b] ? 1 : 0; if (need[i] && !blocky(i)) need[i] = 2; }
    for (u16 i = 0, n = 4; i < TILES && n; i++) if (!need[i] && qual[((L >> 3) + i) & 63] == 1) { need[i] = 2; n--; }           /* stripes left from walking */
    for (u16 i = 0; i < TILES;) { u16 n = 1; while (i + n < TILES && need[i + n] == need[i]) n++; if (need[i]) run(i, n, 1, need[i] == 1 && lines ? odd : 0); i += n; }
    const u8 t0 = L >> 3; for (u16 i = TILES; i < 64; i++) qual[(t0 + i) & 63] = 0;
}
static bool settle(void)                                                  /* nothing moves but the head: new columns at the edge, then rough ones, middle first. True if anything was traced */
{
    bool any = 0; setplace(); for (u16 i = 0; i < TILES;) { if (usable(i)) { i++; continue; } u16 n = 1; while (i + n < TILES && !usable(i + n)) n++; run(i, n, n > 6, 0); i += n; any = 1; }
    u16 todo = any ? 1 : 3; for (u16 d = 0; d < TILES && todo; d++) { const s16 i = 16 + (d & 1 ? -(s16)((d + 1) >> 1) : (s16)(d >> 1)); if (i < 0 || i >= TILES) continue; if (qual[((L >> 3) + i) & 63] < 3) { run(i, 1, 0, 0); todo--; any = 1; } }
    return any;
}

/* ---- the sharp picture has its own tiles; the blocky one stays in memory underneath */
static u16 (*ln)[VW], *o8; static const u8 weight[4] = {0, 2, 2, 0};
static inline u16 pal(const u16 *v) { u16 b = v[1] > v[0] ? 1 : 0; if (v[2] > v[b]) b = 2; if (v[3] > v[b]) b = 3; return b; }
static u16 tileno(u16 ty) { return ty < 16 ? 1024 + (ty << 5) : 1664 + ((ty - 16) << 5); }
#define COL(tx) (((L >> 3) + (tx)) & 63)                                  /* a column keeps its tiles while you turn: the last five bits of its direction say which */
static void place(u16 tx, u16 ty, u16 pl)
{
    const u16 col = COL(tx), c = col + (ty << 6), at = TILE_ATTR_FULL(pl, 0, 0, 0, tileno(ty) + (col & 31)); pic[c] = at; pic[1280 + c] = FONT;
    vu32 *k = (vu32 *)VDP_CTRL_PORT; vu16 *d = (vu16 *)VDP_DATA_PORT; *k = VDP_WRITE_VRAM_ADDR((u32)PLANEB + c * 2); *d = at; *k = VDP_WRITE_VRAM_ADDR((u32)PLANEA + c * 2); *d = FONT;
}
static void band(u16 ty, u16 step, u16 x0, u16 x1)
{
    static u8 pl[32]; u16 *o = o8;
    for (u16 tx = x0; tx < x1; tx++) { u16 vote[4] = {0, 0, 0, 0}; u8 e = 0;
        if (step == 1) for (u16 y = 0; y < 8; y++) { const u16 *p = &ln[y][tx << 3]; const u16 j = y & 3; for (u16 k = 0; k < 2; k++) { u16 w = 0; for (u16 m = 0xF000; m; m >>= 4) { const u16 v = *p++; e |= v; vote[v >> 8] += (v & 127) << weight[v >> 8]; w |= dither[v & 127][j] & m; } *o++ = w; } }
        else for (u16 y = 0; y < 4; y++) { const u16 *p = &ln[y][tx << 2]; u16 l[4]; for (u16 i = 0; i < 4; i++) { const u16 v = p[i]; l[i] = v & 127; vote[v >> 8] += (v & 127) << weight[v >> 8]; }
            for (u16 j = (y & 1) << 1; j < ((y & 1) << 1) + 2; j++) { *o++ = (dither[l[0]][j] & 0xFF00) | (dither[l[1]][j] & 0x00FF); *o++ = (dither[l[2]][j] & 0xFF00) | (dither[l[3]][j] & 0x00FF); } }
        pl[tx] = pal(vote); const u16 c = COL(tx); has[c] = 1; level[ty][c] = step == 2 ? 1 : e & 128 ? 2 : 3; if (has[c ^ 32]) qual[c ^ 32] = 0; }
    const u16 s = COL(x0) & 31, n = x1 - x0, n1 = s + n > 32 ? 32 - s : n; SYS_disableInts(); DMA_doDmaFast(DMA_VRAM, o8, (tileno(ty) + s) * 32, n1 * 16, 2); if (n > n1) DMA_doDmaFast(DMA_VRAM, o8 + n1 * 16, tileno(ty) * 32, (n - n1) * 16, 2);
    VDP_setAutoInc(2); for (u16 tx = x0; tx < x1; tx++) place(tx, ty, pl[tx]); SYS_enableInts();
}
static bool sharpdone(void) { for (u16 tx = 0; tx < 32; tx++) { const u16 c = COL(tx); for (u16 y = 0; y < ROWS; y++) if (level[y][c] < 3) return 0; } return 1; }
/* 128x80, then 256x160, then every dot on a shadow's edge, leaving out whatever is still there from before you turned. False if a button cut it short */
static bool sharpen(void)
{
    static const u8 bands[ROWS] = {9,10,8,11,7,12,6,13,5,14,4,15,3,16,2,17,1,18,0,19}; hud(5); coarse = 0; freshvis(); forget(); look3(); images(L, 1);
    for (u16 step = 2; step; step--) { const u8 want = 3 - step; for (u16 tx = 0; tx < 32; tx++) { const u16 c = COL(tx); for (u16 y = 0; y < ROWS; y++) if (level[y][c] < want || (step == 1 && level[y][c] < 3)) { sharpcolumns((tx << 3) + (step >> 1), step, (tx << 3) + 8); break; } }
        if (step == 1) mark();
        for (u16 i = 0; i < ROWS; i++) { const u16 ty = bands[i]; for (u16 a = 0; a < 32;) { if (level[ty][COL(a)] >= want) { a++; continue; } u16 b = a + 1; while (b < 32 && level[ty][COL(b)] < want) b++;
            for (u16 y = 0; y < 8 / step; y++) { sharpline(ln[y], (ty << 3) + y * step + (step >> 1), step, a << 3, b << 3); pad(); if (joy | hit) return 0; } band(ty, step, a, b); a = b; } } }
    for (u16 i = 0; i < ROWS; i++) { const u16 ty = bands[i]; for (u16 tx = 0; tx < 32; tx++) { const u16 col = COL(tx); if (level[ty][col] > 2) continue; u16 vote[4] = {0, 0, 0, 0}, r[8], *o = o8;
        for (u16 y = 0; y < 8; y++) { exactline(r, (ty << 3) + y, tx << 3); const u16 j = y & 3; const u16 *p = r; for (u16 k = 0; k < 2; k++) { u16 w = 0; for (u16 m = 0xF000; m; m >>= 4) { const u16 v = *p++, h = v >> 8, l = v & 127; vote[h] += l << weight[h]; w |= dither[l][j] & m; } *o++ = w; } }
        SYS_disableInts(); VDP_setAutoInc(2); *(vu32 *)VDP_CTRL_PORT = VDP_WRITE_VRAM_ADDR((u32)(tileno(ty) + (col & 31)) * 32); for (u16 k = 0; k < 16; k++) *(vu16 *)VDP_DATA_PORT = o8[k]; place(tx, ty, pal(vote)); SYS_enableInts(); level[ty][col] = 3; pad(); if (joy | hit) return 0; } }
    return 1;
}

static bool open_(s16 x, s16 y) { return !map[y >> 8][x >> 8]; }
static bool step_(s16 *x, s16 *y, s16 v, s16 h, s16 r)                    /* v forward, h sideways, as far as the walls allow */
{
    const s16 c = dirs[ang].rx, s = dirs[ang].ry, dx = (SM(v, c) - SM(h, s)) >> 12, dy = (SM(v, s) + SM(h, c)) >> 12, x0 = *x, y0 = *y; if (dx && open_(*x + dx + (dx < 0 ? -r : r), *y)) *x += dx; if (dy && open_(*x, *y + dy + (dy < 0 ? -r : r))) *y += dy; return *x != x0 || *y != y0;
}
int main(bool hard)
{
    SYS_disableInts(); VDP_setEnable(FALSE); VDP_setScreenWidth256(); VDP_setPlaneSize(64, 32, FALSE); DMA_setBufferSize(DMA_BUFFER_SIZE_MIN); VDP_setBGBAddress(PLANEB); VDP_setBGAAddress(PLANEA); VDP_setWindowAddress(WINDOW_); VDP_setHScrollTableAddress(WINDOW_); VDP_setSpriteListAddress(WINDOW_ + 0x200);
    DMA_doVRamCopy(1440 * 32, FONT * 32, 64 * 32, 1); VDP_waitDMACompletion();                       /* the first 64 letters, out of the way */ VDP_setAutoInc(2); PAL_setColors(0, palette, 64, CPU); VDP_setBackgroundColor(0); VDP_setWindowOnBottom(5); VDP_setVerticalScroll(BG_A, -20); VDP_setVerticalScroll(BG_B, -16);
    VDP_loadTileData((const u32 *)pairs, 0, 1024, CPU); 
    { static const u16 at[3] = {PLANEB, PLANEA, WINDOW_ + 32}; for (u16 k = 0; k < 3; k++) { *(vu32 *)VDP_CTRL_PORT = VDP_WRITE_VRAM_ADDR((u32)at[k]); for (u16 i = 0; i < (k < 2 ? 2048 : 1008); i++) *(vu16 *)VDP_DATA_PORT = i >= 256 - 16 && k == 2 && i < 512 - 16 ? 0 : FONT; } }   /* blank everywhere; the sprite list stays zero */
    JOY_init(); dark = MEM_alloc(28 * 64); fq = MEM_alloc(56 * 16); ln = MEM_alloc(8 * VW * 2); o8 = MEM_alloc(1024); if (!ln || !o8 || !dark || !fq) SYS_die("no memory"); camx = 1000; camy = 1800; ang = 16; lampx = 1650; lampy = 1650; orbx = 1800; orby = 1960; rays = 1; begin(); coarse = 1; moved(); forget(); look3(); stamps(); sound_init(); memset(tag, 255, sizeof tag);
    L = (ang - 128) & 1023; ballsave = 1; whole(); SYS_setVIntCallback(vint); SYS_enableInts(); show(1); text("PAD MOVE  B+PAD LAMP  C BALL", 1, 26); text("A TURN MODE  START LINE MODE", 1, 27); VDP_setEnable(TRUE);
    u16 last = vtimer; bool rolling = 0, lampwas = 0, slide = 1; u16 glance = 0;
    while (TRUE) {
        pad(); const u16 now = vtimer; u16 t = now - last; last = now; if (t > 20) t = 20; const u16 h = hit; hit = 0;
        if (h & BUTTON_START) { lines = !lines; text(lines ? "ALTERNATE LINES ON " : "ALTERNATE LINES OFF", 1, 23); }
        if (h & BUTTON_A) { slide = !slide; text(slide ? "TURNING SLIDES     " : "TURNING RETRACES   ", 1, 23); }
        if (h & BUTTON_C) { rolling = !rolling; unsee(); pl = 0; ph = 65; }
        const s16 v = joy & BUTTON_UP ? t * 6 : joy & BUTTON_DOWN ? -(s16)t * 6 : 0, side = joy & BUTTON_RIGHT ? 1 : joy & BUTTON_LEFT ? -1 : 0; bool walk = 0, lamp = 0, turned = 0;
        if (joy & BUTTON_B) lamp = (v || side) && step_(&lampx, &lampy, v, side * (s16)t * 6, 24); else { if (side) { ang = (ang + side * (s16)t * 3) & 1023; turned = t != 0; } if (v) walk = step_(&camx, &camy, v, 0, 60); }
        if (!coarse && (walk || lamp || turned || rolling)) { coarse = 1; if (walk || lamp || rolling) unmark(); else forget(); }   /* light for blocks again. A turn needs so little that starting afresh is quicker */
        if (lampwas && !lamp) { moved(); forget(); look3(); unsee(); for (u16 i = 0; i < 64; i++) if (qual[i]) qual[i] = 1; }           /* the lamp has been put down: its light is worked out properly */
        L = (ang - 128) & 1023;
        const bool again = turned && !slide && !walk && !lamp && !rolling; if (again) memset(qual, 0, sizeof qual);        /* the old way, to compare */
        if (lamp) { if (rolling) roll(t); moved(); forget(); look3(); relit(); unsee(); ballsave = 0; rough = 1; whole(); hud(3); }
        else if (again) { ballsave = rough = 0; look3(); whole(); hud(1); }
        else if (walk) { if (rolling) { roll(t); unsee(); } ballsave = !rolling; rough = rolling; look3(); whole(); hud(2); }
        else if (rolling) { ballsave = 0; rough = 1; ballonly(t); hud(4); }
        else { lampwas = 0; ballsave = rough = 0; const bool any = coarse && settle();
            if (turned) glance = vtimer;
            if (any || turned) { hud(turned ? 1 : 0); show(any ? 1 : 2); pics++; frames++; }
            else if (side || v || joy) { hud(0); VDP_waitVSync(); }
            else if (L & 7) { ang = (ang + (L & 4 ? 1 : -1)) & 1023; L = (ang - 128) & 1023; settle(); show(1); }                 /* line up with the tiles, at most four dots */
            else if (glance && (u16)(vtimer - glance) < 30) { hud(0); VDP_waitVSync(); }                                       /* you may be about to look back: new sharp columns would take the old ones' place */
            else if (!sharpdone()) { glance = 0; if (sharpen()) hud(0); frames++; }
            else { hud(0); VDP_waitVSync(); }
            continue; }
        lampwas = lamp; send(); pics++; frames++;
    }
}
u16 vote4(const u16 *c) { return 0; }
