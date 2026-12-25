/* GLINT - a ray tracer in whole numbers, for a 7.6 MHz 68000. The same file runs on the Mac (art/view.c) to check the look.
   One cell is 256 units. A ray is P = o + r*t with r in 1/4096ths and t the distance straight ahead. */
#include "core.h"
#include "tables.h"
#include "optab.h"

#define ABS(a) ((a) < 0 ? -(a) : (a))
#define MUL(a, b) ((s32)(s16)(a) * (s16)(b))
#define AT(o, r, t) ((s16)((o) + (s16)(MUL(r, t) >> 12)))
typedef struct { s16 ox, oy, rx, ry, t, u; u8 mat, side; } Seg;          /* side 0: wall faces +-x, 1: faces +-y */
typedef struct { s16 x0, x1, y0, y1, cx, cy, scale, t; u8 obj, floor, door; } Img;
CI ci[VW]; static Img img[10]; static u16 nimg; static u8 vis[MAPH][MAPW];
s16 camx, camy, orbx = 2048 + 128, orby = 1920, orbz = 118, lampx = 1500, lampy = 1800, lampz = 190; u8 cama; bool rays = 1; u32 raycount;
static u8 sides[VW]; void relight(void); static s16 dirx, diry, cx_, cy_, cz_, corb;                              /* the ball as seen from the lamp */
static u16 hue; static bool exact; u16 left;                              /* left: direction of the first dot of the picture, 1024 to a turn, one for each dot */
#define UNKNOWN 255
/* light already worked out, one byte for each 32x32 patch. 58 lines of 256: floor in 8..87, ceiling in 136..215, walls packed 8x8 in the gaps */
u8 light[58 * 256]; typedef struct { s16 x, y; u8 side, cx, cy; } Face; static Face faces[56]; static u8 face[MAPH][MAPW][4];
#define BASE (31 * 256)
#ifdef MAC
#define DIV(a, b) ((s16)((s32)(a) / (b)))
#define TIMES(a, b) MUL(a, b)
#else
static inline s16 DIV(s32 a, s16 b) { asm("divs.w %1,%0" : "+d"(a) : "d"(b) : "cc"); return a; }
static inline s32 TIMES(s16 a, s16 b) { s32 r = a; asm("muls.w %1,%0" : "+d"(r) : "d"(b) : "cc"); return r; }   /* the compiler sometimes calls a slow 32-bit routine instead */
#endif

static inline u8 cell(s16 cx, s16 cy) { return map[cy][cx]; }
/* walk the grid from cell to cell until a wall */
static void cast(Seg *s, s16 cx, s16 cy)
{
    const s16 rx = s->rx, ry = s->ry, ax = ABS(rx), ay = ABS(ry), sx = rx < 0 ? -1 : 1, sy = ry < 0 ? -1 : 1;
    const s16 dx = ax < 40 ? 26000 : DIV(1L << 20, ax), dy = ay < 40 ? 26000 : DIV(1L << 20, ay);
    const s16 ex = rx < 0 ? s->ox - (cx << 8) : ((cx + 1) << 8) - s->ox, ey = ry < 0 ? s->oy - (cy << 8) : ((cy + 1) << 8) - s->oy;
    s32 tx = ax < 40 ? 30000 : DIV((s32)ex << 12, ax), ty = ay < 40 ? 30000 : DIV((s32)ey << 12, ay); u8 m;
    raycount++;
    while (1) {
        if (tx < ty) { cx += sx; if ((m = cell(cx, cy))) { s->t = tx > 30000 ? 30000 : tx; s->side = 0; s->u = AT(s->oy, ry, s->t) & 255; break; } tx += dx; }
        else         { cy += sy; if ((m = cell(cx, cy))) { s->t = ty > 30000 ? 30000 : ty; s->side = 1; s->u = AT(s->ox, rx, s->t) & 255; break; } ty += dy; }
    }
    s->mat = m;
}
static void cast_from(Seg *q, const Seg *s)                               /* carry on from a mirror: same t, turned round in x */
{
    const s16 y = AT(s->oy, s->ry, s->t); const s16 cx = (DOORX >> 8) - 1, cy = y >> 8, ax = ABS(q->rx), ay = ABS(q->ry), sy = q->ry < 0 ? -1 : 1;
    const s16 dx = ax < 40 ? 26000 : DIV(1L << 20, ax), dy = ay < 40 ? 26000 : DIV(1L << 20, ay); s16 X = cx, Y = cy; u8 m;
    s32 tx = s->t + dx, ty = ay < 40 ? 30000 : s->t + DIV((s32)(q->ry < 0 ? y & 255 : 256 - (y & 255)) << 12, ay); raycount++;
    while (1) {
        if (tx < ty) { X--; if ((m = cell(X, Y))) { q->t = tx > 30000 ? 30000 : tx; q->side = 0; q->u = AT(q->oy, q->ry, q->t) & 255; break; } tx += dx; }
        else { Y += sy; if ((m = cell(X, Y))) { q->t = ty > 30000 ? 30000 : ty; q->side = 1; q->u = AT(q->ox, q->rx, q->t) & 255; break; } ty += dy; }
    }
    q->mat = m;
}
static void castA(Seg *s, s16 ox, s16 oy, u16 az)
{
    const s16 rx = dirs[az].rx, ry = dirs[az].ry; const u16 ix = dirs[az].ix, iy = dirs[az].iy; const u8 *p = &map[0][0] + ((oy >> 8) << 4) + (ox >> 8); const s16 sx = rx < 0 ? -1 : 1, sy = ry < 0 ? -16 : 16; u8 m; u16 t;
    u16 tx = (u32)(u16)(rx < 0 ? ox & 255 : 256 - (ox & 255)) * ix >> 8, ty = (u32)(u16)(ry < 0 ? oy & 255 : 256 - (oy & 255)) * iy >> 8; raycount++; s->ox = ox; s->oy = oy; s->rx = rx; s->ry = ry;
    while (1) { if (tx < ty) { p += sx; if ((m = *p)) { t = tx; s->side = 0; s->u = AT(oy, ry, t) & 255; break; } tx += ix; } else { p += sy; if ((m = *p)) { t = ty; s->side = 1; s->u = AT(ox, rx, t) & 255; break; } ty += iy; } }
    s->t = t; s->mat = m;
}
/* does a wall stand between this spot and the lamp? no divisions */
static bool blocked(s16 x, s16 y)
{
    s16 cx = x >> 8, cy = y >> 8; const s16 ex = lampx >> 8, ey = lampy >> 8; if (cx == ex && cy == ey) return 0;
    const s16 dx = lampx - x, dy = lampy - y, ax = ABS(dx), ay = ABS(dy), sx = dx < 0 ? -1 : 1, sy = dy < 0 ? -1 : 1;
    s32 tx = TIMES(dx < 0 ? x & 255 : 256 - (x & 255), ay), ty = TIMES(dy < 0 ? y & 255 : 256 - (y & 255), ax); const s32 ix = (s32)ay << 8, iy = (s32)ax << 8;
    for (u16 n = 0; n < 24; n++) {
        if (tx < ty) { cx += sx; tx += ix; } else { cy += sy; ty += iy; }
        if (cx == ex && cy == ey) return 0;
        if (cell(cx, cy)) return 1;
    }
    return 0;
}
/* light arriving at a point from the lamp: a shadow ray against the walls and the ball. n: 0 x, 1 y, 2 up, 3 down. (cx,cy) is the open cell in front */
static s16 lit(s16 x, s16 y, s16 z, u16 n, s16 cx, s16 cy)
{
    const s16 px = x - lampx, py = y - lampy, pz = z - lampz; s16 c = n == 0 ? ABS(px) : n == 1 ? ABS(py) : n == 2 ? -pz : pz;
    if (c <= 0) return AMB;
    const u8 v = vis[cy & 15][cx & 15]; if (v == 0) return AMB;
    const s32 p2 = MUL(px, px) + MUL(py, py) + MUL(pz, pz); const u16 i = p2 >> 12; if (i >= 1024) return AMB;
    s16 e = (s16)(MUL(c, att[i]) >> 8); if (e > 640) e = 640;
    if (v == 2) { raycount++; if (blocked(x, y)) return AMB; }
    const s32 b = MUL(px, cx_) + MUL(py, cy_) + MUL(pz, cz_);
    raycount++;
    if (b > 0) { const s16 bs = b >> 7; if (bs > corb) { const s32 q = MUL(corb, (s16)(p2 >> 7)), d = MUL(bs, bs) - q; if (d > 0) e = d > (q >> 5) ? 0 : e >> 1; } }
    return AMB + e;
}

static inline u8 litlog(s16 x, s16 y, s16 z, u16 n, s16 cx, s16 cy) { return elog[lit(x, y, z, n, cx, cy) >> 2]; }
/* light on one patch, worked out the first time a ray lands there. Always even: the odd bit marks a shadow edge.
   coarse: while things move, one answer serves a square of 2x2 patches */
u8 coarse;
/* While things move, light comes in squares of 64 units and quick.s works it out. Squares and products are added up from one table per row and column,
   and which squares a pillar hides from the lamp is drawn once each time the lamp moves. */
typedef struct { s32 sq, b; } LG; typedef struct { s32 sq, b; s16 lc; u16 row, mask, step; } FQ;
LG lxy[88], lz[4]; FQ *fq, fend[2]; u8 *dark; s16 corb2; u8 qfillc(u8 *p); static s16 seen[6]; static bool shadesold = 1, vissold = 1;
#define LOG(c) ((c) <= 0 ? -200 : log16[(c) >> 1])
static void grid(LG *g, s16 l, s16 c) { s16 p = 32 - l; s32 v = MUL(p, p) << 4, s = MUL(p, c) << 8; const s32 cs = (s32)c << 14; for (u16 n = 44; n; n--, g++) { g->sq = v; g->b = s; v += ((s32)p << 11) + 65536; p += 64; s += cs; } }
static void shade(void)
{
    static const s16 X[3] = {768, 1536, 2304}, Y[2] = {1280, 2304}; u32 *z = (u32 *)dark; for (u16 n = 28 * 64 / 4; n; n--) *z++ = 0;
    for (u16 a = 0; a < 6; a++) { const s16 x0 = X[a >> 1], x1 = x0 + 255, y0 = Y[a & 1], y1 = y0 + 255; s32 x[4], m[4]; s16 e[4]; const s16 d0 = 1056 - lampy; u8 *q = dark; const bool beside = lampy >= y0 && lampy <= y1;
        for (u16 c = 0; c < 4; c++) { e[c] = (c & 2 ? y1 : y0) - lampy; const s32 w = (s32)((c & 1 ? x1 : x0) - lampx) << 8; if (e[c]) { const s32 k = w / e[c]; x[c] = ((s32)lampx << 8) + k * d0; m[c] = k << 6; } }
        for (s16 y = 1056, d = d0; y < 2816; y += 64, d += 64, q += 64) { s32 lo = 0x7FFFFF, hi = -0x7FFFFF;
            for (u16 c = 0; c < 4; c++) if (e[c]) { if (e[c] > 0 ? d >= e[c] : d <= e[c]) { if (x[c] < lo) lo = x[c]; if (x[c] > hi) hi = x[c]; } x[c] += m[c]; }
            if (y >= y0 && y <= y1) { const s32 u = (s32)x0 << 8, v = (s32)x1 << 8; if (u < lo) lo = u; if (v > hi) hi = v; } if (hi < lo) continue; if (beside) { if (lampx < x0) hi = 0x7FFFFF; else lo = 0; }
            s16 i = lo < (256L << 8) ? 4 : lo > (2816L << 8) ? 44 : ((s16)(lo >> 8) + 31) >> 6; const s16 k = hi > (2816L << 8) ? 43 : hi < (256L << 8) ? 0 : ((s16)(hi >> 8) - 32) >> 6; for (; i <= k; i++) q[i] = 1; } }
}
static void lightgrid(void)
{
    if (seen[0] == lampx && seen[1] == lampy && seen[2] == lampz && seen[3] == orbx && seen[4] == orby && seen[5] == orbz) return;
    seen[0] = lampx; seen[1] = lampy; seen[2] = lampz; seen[3] = orbx; seen[4] = orby; seen[5] = orbz; if (shadesold) { shadesold = 0; shade(); }
    grid(lxy, lampx, cx_); grid(lxy + 44, lampy, cy_); for (u16 i = 0; i < 4; i++) { const s16 z = 255 - 32 - (i << 6) - lampz; lz[i].sq = MUL(z, z) << 4; lz[i].b = MUL(z, cz_) << 8; }
    fend[0].sq = MUL(lampz, lampz) << 4; fend[0].b = MUL(-lampz, cz_) << 8; fend[0].lc = LOG(lampz); fend[1].sq = MUL(255 - lampz, 255 - lampz) << 4; fend[1].b = MUL(255 - lampz, cz_) << 8; fend[1].lc = LOG(255 - lampz); corb2 = corb >> 1; if (corb2 < 1) corb2 = 1;
    for (u16 i = 0; i < 56; i++) { const Face *f = &faces[i]; FQ *g = &fq[i]; const s16 q = f->side ? f->y - lampy : f->x - lampx, c = ABS(q); const u16 cx = f->cx << 2, cy = (f->cy << 2) - 16; if (!f->cx) continue;
        g->sq = MUL(q, q) << 4; g->b = MUL(q, f->side ? cy_ : cx_) << 8; g->lc = LOG(c); /* a wall whose back is to the lamp */ if (f->side ? ((f->y & 255) < 128 ? q > 0 : q < 0) : ((f->x & 255) < 128 ? q > 0 : q < 0)) g->lc = -200;
        if (f->side) { g->row = cx << 3; g->mask = ((cy + (f->y & 128 ? 3 : 0)) << 6) + cx; g->step = 0; } else { g->row = (44 + 16 + cy) << 3; g->mask = (cy << 6) + cx + (f->x & 128 ? 3 : 0); g->step = 1; } }
}
u8 fill(u8 *p)
{
    if (coarse) return qfillc(p);
    u16 o = p - light, r = o >> 8; const bool big = coarse && r && r < 57; if (big) { r = ((r + 1) & ~1) - 1; o = r << 8 | (o & 254); }
    const u16 k = o & 127; const s16 h = big ? 32 : 16; const bool top = (o & 128) != 0; u8 e;
    if (k >= 96) { const Face *f = &faces[((r - 1) >> 3 << 2 | (k >> 3 & 3)) + (top ? 28 : 0)]; const s16 u = ((k & 7) << 5) + h, z = 255 - ((((r - 1) & 7) << 5) + h);
        e = f->side ? litlog((f->cx << 8) + u, f->y, z, 1, f->cx, f->cy) : litlog(f->x, (f->cy << 8) + u, z, 0, f->cx, f->cy); }
    else { s16 x = (k << 5) + h, y = ((r + 31) << 5) + h; const s16 w = h << 1; if (cell(x >> 8, y >> 8)) { if (!cell((x - w) >> 8, y >> 8)) x -= h + 1; else if (!cell((x + w) >> 8, y >> 8)) x += h + 1; else if (!cell(x >> 8, (y - w) >> 8)) y -= h + 1; else if (!cell(x >> 8, (y + w) >> 8)) y += h + 1; }
        e = litlog(x, y, top ? 255 : 0, top ? 3 : 2, x >> 8, y >> 8); }
    if (big) { p = light + o; p[0] = p[1] = p[256] = p[257] = e; return e; }
    return *p = e;
}
/* patches whose neighbour is much brighter or darker: the sharp picture traces those again, dot by dot */
void mark(void)
{
    u8 *p = light; for (u16 r = 0; r < 57; r++) for (u16 k = 0; k < 256; k++, p++) { const u8 e = *p; if (e == UNKNOWN) continue; const u16 q = k & 127; const bool f = q >= 96;
        for (u16 d = 0; d < 2; d++) { if (f && (d ? ((r - 1) & 7) == 7 : (q & 7) == 7)) continue; u8 *n = p + (d ? 256 : 1); if (*n == UNKNOWN) continue; const s16 v = (e & 254) - (*n & 254); if (v > 11 || v < -11) { *p |= 1; *n |= 1; } } }
}
static u8 qe[2][4], qk[2][4]; static u16 qi;                             /* sharp lighting is traced once for every 2x2 dots of a surface */
#define SHARE(slot, key, expr) ({ u8 *k_ = &qk[slot][qi], *e_ = &qe[slot][qi]; if (*k_ != (key)) { *k_ = (key); *e_ = (expr); } *e_; })
static inline u8 patch(u8 *p) { u8 e = *p; if (e == UNKNOWN) e = fill(p); return e & 254; }
static s16 jit;
static inline u16 where(u16 x, u16 y) { return ((y + jit) << 3 & 0xFF00) + ((x + jit) >> 5) - BASE; }
static u8 ground(u16 x, u16 y, u16 slot)
{
    hue = 0; const u8 a = lfloor[(y & 252) << 4 | (x & 255) >> 2]; if (exact) return a + SHARE(slot, 1, litlog(x, y, 0, 2, x >> 8, y >> 8));
    const u16 o = where(x, y); return o < 58 * 256 ? a + patch(light + o) : a;
}
static u8 roof(u16 x, u16 y, u16 slot)
{
    hue = 0; const u8 a = lceil[(y & 252) << 4 | (x & 255) >> 2]; if (exact) return a + SHARE(slot, 2, litlog(x, y, 255, 3, x >> 8, y >> 8));
    const u16 o = where(x, y); return o < 58 * 256 ? a + patch(light + 128 + o) : a;
}
static u8 side(const u8 *tex, u8 *e, u8 neon, s16 z, u16 slot, u8 key)   /* wall at height z */
{
    const u16 v = 255 - z; const u8 a = tex[(v & 252) << 4]; if (a >= 200) { hue = neon; return a - 100; }
    hue = 0; if (!exact) { s16 j = v + jit; if (j < 0) j = 0; else if (j > 255) j = 255; return a + patch(e + ((j & 0xE0) << 3)); }
    const u16 o = e - light; const Face *f = &faces[(o >> 11 << 2 | (o >> 3 & 3)) + (o & 128 ? 28 : 0)]; const s16 u = ((((tex - lwall[0]) & 63) << 2) + 2);
    return a + SHARE(slot, key, f->side ? litlog((f->cx << 8) + u, f->y, z, 1, f->cx, f->cy) : litlog(f->x, (f->cy << 8) + u, z, 0, f->cx, f->cy));
}
static void meet(const Seg *s, const u8 **tex, u8 **e)                   /* the parts of a wall hit that hold for the whole column */
{
    s16 x = AT(s->ox, s->rx, s->t), y = AT(s->oy, s->ry, s->t); if (s->side) y += s->ry > 0 ? -4 : 4; else x += s->rx > 0 ? -4 : 4;
    const u8 f = face[y >> 8 & 15][x >> 8 & 15][s->side * 2 + ((s->side ? s->ry : s->rx) > 0)]; *tex = lwall[s->mat - 1] + (s->u >> 2);
    *e = light + 256 + ((u16)((f >= 28 ? f - 28 : f) >> 2) << 11) + 96 + ((f & 3) << 3) + (f >= 28 ? 128 : 0) + (s->u >> 5);
}
/* any ray at all, from any point: what the ball reflects */
static u8 trace(s16 x, s16 y, s16 z, s16 rx, s16 ry, s16 rz)
{
    Seg s; const u8 *tex; u8 *le; const s16 oj = jit; s.ox = x; s.oy = y; s.rx = rx; s.ry = ry; cast(&s, x >> 8, y >> 8); const bool ex = exact; u8 r; exact = 0; jit = 0;
    const s32 h = z + (MUL(rz, s.t) >> 12);
    if (h < 0) { const s16 t = DIV((s32)z << 12, -rz); r = ground(AT(x, rx, t), AT(y, ry, t), 0); }
    else if (h > 255) { const s16 t = DIV((s32)(255 - z) << 12, rz); r = roof(AT(x, rx, t), AT(y, ry, t), 0); }
    else { meet(&s, &tex, &le); r = side(tex, le, s.mat == 3 ? 2 : 1, h, 0, 0); }
    exact = ex; jit = oj; return r;
}
extern s16 ballxy[65][2];  static u16 lampaz; static s16 lampsl, lampr;
static void ballsetup(void)
{
    s32 a = 0, b = 0; const s32 da = MUL(dirx, ORB), db = MUL(diry, ORB); for (u16 i = 0; i < 65; i++) { ballxy[i][0] = a >> 18; ballxy[i][1] = b >> 18; a += da; b += db; }
    const s16 x = -cx_, y = -cy_, ax = ABS(x), ay = ABS(y); u16 g = ax >= ay ? (ax ? atn[((u32)ay << 8) / (u16)ax] : 0) : 256 - atn[((u32)ax << 8) / (u16)ay]; if (x < 0) g = 512 - g; if (y < 0) g = -g; lampaz = g & 1023;
    const s16 h = (MUL(x, dirs[lampaz].rx) + MUL(y, dirs[lampaz].ry)) >> 12, hh = h < 30 ? 30 : h; lampsl = DIV((s32)-cz_ << 12, hh); lampr = 62 * 163 / hh; if (lampr > 160) lampr = 160;
}
static s16 object(const Img *m, s16 dx, s16 dy, s16 x, s16 y)            /* dx,dy: place on the disc, +-64 */
{
    const u8 nz = dome[(ABS(dy) << 6 & 0xFC0) | (ABS(dx) & 63)]; if (!nz) return -1;
    if (m->obj) { hue = 0; return vlog[(420 + (nz << 4)) >> 2 > 255 ? 255 : (420 + (nz << 4)) >> 2]; }
    if (!rays) { hue = 3; s16 e = 30 + MUL(nz, 3) - dx - dy; return vlog[(e < 0 ? 0 : e) >> 2]; }
    const s16 dirx = dirs[(left + x) & 1023].rx, diry = dirs[(left + x) & 1023].ry, ix = 0, iy = slope[y]; const s32 d = MUL(iy, dy) - ((s32)nz << 12); const s16 k = d >> 5;
    if (k >= 0) return 0;
    const s16 ax = ix - (s16)(MUL(k, dx) >> 6), ay = iy - (s16)(MUL(k, dy) >> 6), az = 4096 + (s16)(MUL(k, nz) >> 6);
    s16 rx = (MUL(az, dirx) - MUL(ax, diry)) >> 12, ry = (MUL(az, diry) + MUL(ax, dirx)) >> 12, rz = -ay;
    s16 nx = (-MUL(nz, dirx) - MUL(dx, diry)) >> 12, ny = (-MUL(nz, diry) + MUL(dx, dirx)) >> 12, nn = -dy;
    if (m->door) { rx = -rx; nx = -nx; } if (m->floor) { rz = -rz; nn = -nn; }
    /* the lamp seen in the ball: is the ray within a few degrees of it? */
    const s32 g = -(MUL(rx, cx_) + MUL(ry, cy_) + MUL(rz, cz_));
    if (g > 0) { const s16 g1 = g >> 12, r1 = (MUL(rx, rx) + MUL(ry, ry) + MUL(rz, rz)) >> 14, q = corb; const s32 want = MUL(r1, q) >> 3; if (MUL(g1, g1) > want - (want >> 8)) { hue = 0; return vlog[225]; } }
    return trace(orbx + (MUL(nx, ORB) >> 6), orby + (MUL(ny, ORB) >> 6), orbz + (MUL(nn, ORB) >> 6), rx, ry, rz) - 2;
}
static Img *row[10]; static u16 nrow;                                     /* the objects that cross this line */
static s16 objects(s16 x, s16 y, u8 floor, u8 door, s16 near, s16 far)
{
    for (u16 i = 0; i < nrow; i++) { const Img *m = row[i];
        if (x < m->x0 || x > m->x1 || m->floor != floor || m->door != door || m->t <= near || m->t >= far) continue;
        const s16 e = object(m, MUL(x - m->cx, m->scale) >> 8, MUL(y - m->cy, m->scale) >> 8, x, y); if (e >= 0) return e; }
    return -1;
}
#define INDOOR(z) ((z) > 12 && (z) < 236)
#define HEIGHT(z, e) do { z = (e); if (z < 0) z = 0; else if (z > 255) z = 255; } while (0)
#define OUT(v) do { const s16 v_ = (v); *out++ = hue << 8 | ltone[v_ < 0 ? 0 : v_]; } while (0)
/* any mix of floor, wall, mirror, ball and lamp: n dots of line y from x */
void span(u16 *out, s16 y, s16 x, s16 step, u16 n)
{
    const bool down = y >= HORIZON; const s16 tf = reach[y], tc = (tf > 9000 ? 30000 : tf * 3 + (tf >> 2)), sl = slope[y]; const u8 gl = xgloss[y]; u32 px, py, dx, dy; const s16 *jp = jitter[y & 7] + x;
    { const s16 rx = dirs[(left + x) & 1023].rx, ry = dirs[(left + x) & 1023].ry, q = reachstep[y] * step;
      px = ((u32)camx << 19) + ((u32)MUL(rx, tf) << 7); py = ((u32)camy << 19) + ((u32)MUL(ry, tf) << 7); dx = MUL(-ry, q) >> 1; dy = MUL(rx, q) >> 1; }
    raycount += n; if (!(y & 1)) { *(u32 *)qk[0] = 0; *(u32 *)qk[1] = 0; }
    for (; n; n--, x += step, px += dx, py += dy, jp += step) {
        const CI *c = &ci[x]; const s16 t1 = c->t; const u16 Y = py >> 19; u16 X = px >> 19; u8 in = 0; s16 v, near = 0, z = 0; qi = (x >> 1) & 3; jit = *jp >> 3;
        if (nrow && (v = objects(x, y, 0, 0, 0, tf < t1 ? tf : t1)) >= 0) { OUT(v); continue; }
        if (tf >= t1) {
            HEIGHT(z, EYE - (s16)(MUL(sl, t1) >> 12));
            if (!c->mirror || !INDOOR(z)) { OUT(side(c->tex, c->e, c->hue, z, 0, 3)); continue; }
            in = 2; near = t1; X = 2 * DOORX - X;
            if (nrow && (v = objects(x, y, 0, 1, near, tf < c->t2 ? tf : c->t2)) >= 0) { OUT(v - 2); continue; }
            if (tf >= c->t2) { HEIGHT(z, EYE - (s16)(MUL(sl, c->t2) >> 12)); OUT(side(c->tex2, c->e2, c->hue2, z, 0, 4) - 2); continue; }
        }
        if (!down) { OUT(roof(X, Y, 0) - in); continue; }
        /* floor: its own light, plus whatever the bounced ray meets */
        const s16 dry = ground(X, Y, 0) - in; const u16 s = gl + swet[(Y & 1008) << 2 | (X >> 4 & 63)];
        if (s > 84) { OUT(dry); continue; }
        raycount++; near = tf; u16 QX = px >> 19, QY = Y; QX = camx + (s16)(QX - camx) * 3 + ((s16)(QX - camx) >> 2); QY = camy + (s16)(QY - camy) * 3 + ((s16)(QY - camy) >> 2);
        if (!in) {
            if (nrow && (v = objects(x, y, 1, 0, near, tc < t1 ? tc : t1)) >= 0) goto mix;
            if (tc < t1) { v = roof(QX, QY, 1); goto mix; }
            HEIGHT(z, (s16)(MUL(sl, t1) >> 12) - EYE);
            if (!c->mirror || !INDOOR(z)) { v = side(c->tex, c->e, c->hue, z, 1, 3); goto mix; }
            in = 2; near = t1;
        }
        if (nrow && (v = objects(x, y, 1, 1, near, tc < c->t2 ? tc : c->t2)) >= 0) goto mix;
        if (tc < c->t2) { v = roof(2 * DOORX - QX, QY, 1); goto mix; }
        HEIGHT(z, (s16)(MUL(sl, c->t2) >> 12) - EYE); v = side(c->tex2, c->e2, c->hue2, z, 1, 4);
    mix:; { const s16 i = v - in - s, j = dry - srest[s]; const u16 a = i > 0 ? llin[i] : 0, b = j > 0 ? llin[j] : 0; *out++ = (b > a ? 0 : hue << 8) | xmix[(a + b) >> 1]; }
    }
}
FastRow fr;
#ifdef MAC
/* what rows.s does, in C. in: 0 in the hall, 2 in the hall behind the mirror */
static u16 bounced(const CI *c, u16 X, u16 Y, u16 cx, s16 in, u16 s, u16 b, u16 flag)
{
    s16 r; u16 h = 0; u8 *p, e; const s16 t = in ? c->t2 : c->t;
    if (fr.tc < t) { u16 qx = X - cx, qy = Y - fr.cy; qx = cx + qx * 3 + ((s16)qx >> 2); qy = fr.cy + qy * 3 + ((s16)qy >> 2); p = light + 128 + (qy & 0xFF00) + (qx >> 8) - BASE; e = *p; if (e == UNKNOWN) e = fill(p); r = (e & 254) + xceil[(qy << 1 & 0xFC0) | (qx >> 5 & 63)]; }
    else { s16 v = 367 - (s16)(MUL(fr.sl, t) >> 15); if (!in && c->mirror && v > 19 && v < 243) return bounced(c, 0xB000 - X, Y, 0xB000 - cx, 2, s, b, flag);
        if (v < 0) v = 0; else if (v > 255) v = 255; r = (in ? c->tex2 : c->tex)[(v & 252) << 4]; if (r >= 200) { h = (in ? c->hue2 : c->hue) << 8; r -= 100; } else { p = (in ? c->e2 : c->e) + ((v & 0xE0) << 3); e = *p; if (e == UNKNOWN) e = fill(p); r += e & 254; } }
    r -= s + in; const u16 m = r > 0 ? xlin[r >> 1] : 0; if (b > m) h = 0; return h | xmix[(m + b) >> 1] | flag;
}
static u16 dot(const CI *c, u16 X, u16 Y, s16 j, u16 cx, s16 in)
{
    const s16 t = in ? c->t2 : c->t;
    if (fr.tf < t) {
        u16 k = (Y << 1 & 0xFC0) | (X >> 5 & 63), a = fr.down ? xfloor[k] : xceil[k]; const u16 w = ((u16)(Y + j) & 0xFF00) + ((u16)(X + j) >> 8) - BASE; u8 *p = light + w + (fr.down ? 0 : 128); u8 e = *p; if (e == UNKNOWN) e = fill(p); a += e;
        const u16 s = fr.down ? fr.gl + swet2[w] : 99; if (s > 84) return a < in ? 0 : xtone[a - in];
        s16 d = (a & 254) - in - xrest[s]; if (d < 0) d = 0; return bounced(c, X, Y, cx, in, s, xlin[d >> 1], a & 1 ? 128 : 0);
    }
    const s16 d = MUL(fr.sl, t) >> 15; if (!in && c->mirror && d < 100 && d > -124) return dot(c, 0xB000 - X, Y, j, 0xB000 - cx, 2);
    s16 v = 143 + d; if (v < 0) v = 0; else if (v > 255) v = 255; const u8 a = (in ? c->tex2 : c->tex)[(v & 252) << 4]; if (a >= 200) return (in ? c->hue2 : c->hue) << 8 | xtone[a - 100 - in];
    v += j >> 3; if (v < 0) v = 0; else if (v > 255) v = 255; u8 *p = (in ? c->e2 : c->e) + ((v & 0xE0) << 3), e = *p; if (e == UNKNOWN) e = fill(p); return a + e < in ? 0 : xtone[a + e - in];
}
void rowtrace(void)
{
    u32 px = fr.px, py = fr.py; const CI *c = fr.c; const s16 *j = fr.jit;
    for (u16 *o = fr.out; o != fr.end; o++, px += fr.dx, py += fr.dy, c += fr.cstep / 24, j++) *o = dot(c, px >> 16, py >> 16, *j, fr.cx, 0);
}
#else
void rowtrace(void);
#endif
static u8 half(const Img *m, s16 y) { s16 d = MUL(y - m->cy, m->scale) >> 8; d = ABS(d); return d > 63 ? 0 : (dome[d << 6] * (u16)(m->x1 - m->cx) >> 6) + 1; }
/* a whole line, n dots: the quick way first, then the mirror and the round things over it */
void line(u16 *out, s16 y, s16 step, u16 n)
{
    const s16 x = step >> 1; const s16 k = MUL(x - VW / 2, 4096 / FOCAL * 2 + 1) >> 1, rx = dirx - (s16)(MUL(diry, k) >> 12), ry = diry + (s16)(MUL(dirx, k) >> 12), tf = reach[y], q = reachstep[y] * step;
    fr.out = out; fr.end = out + n; fr.c = &ci[x]; fr.jit = jitter[(step == 4 ? y >> 2 : step == 2 ? y >> 1 : y) & 7]; fr.tf = tf; fr.tc = tf > 9000 ? 30000 : tf * 3 + (tf >> 2); fr.sl = slope8[y]; fr.gl = xgloss[y]; fr.down = y >= HORIZON; fr.cstep = step * 24; fr.jstep = 2; fr.cx = camx << 3; fr.cy = camy << 3;
    fr.px = ((u32)camx << 19) + ((u32)MUL(rx, tf) << 7); fr.py = ((u32)camy << 19) + ((u32)MUL(ry, tf) << 7); fr.dx = MUL(-diry, q) >> 1; fr.dy = MUL(dirx, q) >> 1;
    raycount += fr.down ? n << 1 : n; rowtrace();
    nrow = 0; for (u16 i = 0; i < nimg; i++) if (y >= img[i].y0 && y <= img[i].y1) row[nrow++] = &img[i];
    for (u16 i = 0; i < nrow; i++) { const Img *m = row[i]; const s16 h = half(m, y); s16 a = m->cx - h, b = m->cx + h; if (a < x) a = x; if (b > VW - 1) b = VW - 1; if (b < a) continue;
        const s16 i0 = (a - x + step - 1) / step, i1 = (b - x) / step; if (i1 < i0) continue; u16 n2 = i1 - i0 + 1;
        if (step == 4 && m->floor && n2 > 1) { u16 *o = out + i0; n2 = (n2 + 1) >> 1; u16 t[34]; span(t, y, x + i0 * step, 8, n2); for (u16 j = 0; j < n2; j++) { *o++ = t[j]; if (o <= out + i1) *o++ = t[j]; } }
        else span(out + i0, y, x + i0 * step, step, n2); }
}
/* one line of one tile with every shadow ray traced for real */
void exactline(u16 *out, s16 y, s16 x)
{
    nrow = 0; for (u16 i = 0; i < nimg; i++) if (y >= img[i].y0 && y <= img[i].y1) row[nrow++] = &img[i];
    exact = 1; span(out, y, x, 1, 8); exact = 0;
}
/* ray tracing off: a 1993 picture. Same walls, no lamp, no shadows, no bounces */
void plainspan(u16 *out, s16 y, s16 x, s16 step, u16 n)
{
    const bool down = y >= HORIZON; const s16 tf = down ? floord[y] : topd[y], sl = slope[y]; u16 px, py, dx, dy; const u8 far = lfade[tf >> 5 > 127 ? 127 : tf >> 5]; const u8 *t = down ? lfloor : lceil;
    { const s16 k = MUL(x - VW / 2, 4096 / FOCAL * 2 + 1) >> 1, rx = dirx - (s16)(MUL(diry, k) >> 12), ry = diry + (s16)(MUL(dirx, k) >> 12), sx = MUL(-diry, step * 26) >> 8, sy = MUL(dirx, step * 26) >> 8;
      px = (camx << 4) + (u16)(MUL(rx, tf) >> 8); py = (camy << 4) + (u16)(MUL(ry, tf) >> 8); dx = MUL(sx, tf) >> 12; dy = MUL(sy, tf) >> 12; }
    nrow = 0; for (u16 i = 0; i < nimg; i++) if (y >= img[i].y0 && y <= img[i].y1) row[nrow++] = &img[i];
    raycount += n;
    for (; n; n--, x += step, px += dx, py += dy) { const CI *w = &ci[x]; s16 v; const s16 t1 = w->t;
        if (nrow && (v = objects(x, y, 0, 0, 0, tf < t1 ? tf : t1)) >= 0) { *out++ = hue << 8 | ltone[v]; continue; }
        if (tf < t1) { *out++ = ltone[t[(py >> 4 & 252) << 4 | (px >> 6 & 63)] + far]; continue; }
        s16 z = EYE - (s16)(MUL(sl, t1) >> 12); if (z < 0) z = 0; else if (z > 255) z = 255;
        const u8 a = w->tex[((255 - z) & 252) << 4]; if (a >= 200) *out++ = w->hue << 8 | ltone[a - 124]; else { v = a + lfade[t1 >> 5 > 127 ? 127 : t1 >> 5] - (sides[x] ? 6 : 0); *out++ = ltone[v < 0 ? 0 : v]; } }
}
static void image(u8 obj, s16 ox, s16 oy, s16 oz, s16 rad, u8 floor, u8 door)
{
    const s16 rx = ox - camx, ry = oy - camy; const s16 dep = (MUL(rx, dirx) + MUL(ry, diry)) >> 12, sd = (MUL(ry, dirx) - MUL(rx, diry)) >> 12; if (dep < 60) return;
    Img *m = &img[nimg]; const s16 r = MUL(rad, FOCAL) / dep; if (r < 1) return;
    const s32 cx = VW / 2 + MUL(sd, FOCAL) / dep, cy = HORIZON + MUL(EYE - (floor ? -oz : oz), FOCAL) / dep; if (cx < -200 || cx > VW + 200 || cy > 400 || cy < -200) return;
    m->cx = cx; m->cy = cy; m->scale = (63 * 256) / r; m->x0 = cx - r; m->x1 = cx + r; m->y0 = cy - r; m->y1 = cy + r; m->t = dep; m->obj = obj; m->floor = floor; m->door = door; nimg++;
}
void moved(void) { shadesold = vissold = 1; }
void freshvis(void) { if (vissold) { vissold = 0; relight(); } }
void relight(void)                                                        /* which cells see the lamp: 1 all, 0 none, 2 has a shadow edge */
{
    for (s16 y = 0; y < MAPH; y++) for (s16 x = 0; x < MAPW; x++) { if (cell(x, y)) { vis[y][x] = 0; continue; }
        const s16 X = x << 8, Y = y << 8; u16 n = blocked(X + 2, Y + 2) + blocked(X + 253, Y + 2) + blocked(X + 2, Y + 253) + blocked(X + 253, Y + 253) + blocked(X + 128, Y + 128); vis[y][x] = n == 0 ? 1 : n == 5 ? 0 : 2; }
}
void forget(void) { u32 *p = (u32 *)light; for (u16 n = sizeof light / 32; n; n--) { *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; *p++ = 0xFFFFFFFF; } }
void begin(void)                                                          /* number the wall faces; the three door panels share one */
{
    u8 n = 1; static const s8 X[4] = {-1, 1, 0, 0}, Y[4] = {0, 0, -1, 1};
    for (s16 y = 1; y < MAPH - 1; y++) for (s16 x = 1; x < MAPW - 1; x++) if (!cell(x, y)) for (u16 d = 0; d < 4; d++) { const u8 m = cell(x + X[d], y + Y[d]); if (!m) continue; const u8 i = m == DOOR ? 0 : n++; Face *f = &faces[i]; face[y][x][d] = i; f->side = d >> 1; f->cx = x; f->cy = y; f->x = (x << 8) + (d == 0 ? 4 : d == 1 ? 251 : 128); f->y = (y << 8) + (d == 2 ? 4 : d == 3 ? 251 : 128); }
    moved(); seen[0] = -1; forget();
}
void setexact(bool e) { exact = e; }
void columns(s16 from, s16 step)
{
    if (step == 4) { for (s16 x = from; x < VW; x += 4) { Seg s, q; CI *c = &ci[x]; const u16 az = ((cama << 2) + colaz[x]) & 1023; castA(&s, camx, camy, az); meet(&s, &c->tex, &c->e); c->t = (u32)(u16)s.t * colcos[x] >> 16; c->hue = s.mat == 3 ? 2 : 1; c->mirror = 0; c->none = 0; sides[x] = s.side;
        if (s.mat == DOOR && rays && s.side == 0 && s.u > 10 && s.u < 246) { c->mirror = 1; castA(&q, DOORX - 1, AT(camy, s.ry, s.t), (512 - az) & 1023); meet(&q, &c->tex2, &c->e2); c->t2 = (u32)(u16)(s.t + q.t) * colcos[x] >> 16; c->hue2 = q.mat == 3 ? 2 : 1; } } return; }
    for (s16 x = from; x < VW; x += step) { const s16 k = MUL(x - VW / 2, 4096 / FOCAL * 2 + 1) >> 1; Seg s, q; CI *c = &ci[x];
        s.ox = camx; s.oy = camy; s.rx = dirx - (s16)(MUL(diry, k) >> 12); s.ry = diry + (s16)(MUL(dirx, k) >> 12); cast(&s, camx >> 8, camy >> 8); meet(&s, &c->tex, &c->e); c->t = s.t; c->hue = s.mat == 3 ? 2 : 1; c->mirror = 0; c->none = 0; sides[x] = s.side;
        if (s.mat == DOOR && rays && s.side == 0 && s.u > 10 && s.u < 246) { c->mirror = 1; q.ox = 2 * DOORX - s.ox; q.oy = s.oy; q.rx = -s.rx; q.ry = s.ry; cast_from(&q, &s); meet(&q, &c->tex2, &c->e2); c->t2 = q.t; c->hue2 = q.mat == 3 ? 2 : 1; } }
}
void look(void)                                                           /* call when the eye, ball or lamp has moved */
{
    dirx = cosine[(u8)(cama + 64)]; diry = cosine[cama]; nimg = 0;
    cx_ = orbx - lampx; cy_ = orby - lampy; cz_ = orbz - lampz; corb = (MUL(cx_, cx_) + MUL(cy_, cy_) + MUL(cz_, cz_) - (s32)ORB * ORB) >> 7; if (corb < 1) corb = 1;
    ballsetup();
    lightgrid();
    for (u8 d = 0; d < (rays ? 2 : 1); d++) for (u8 f = 0; f < (rays ? 2 : 1); f++) { image(0, d ? 2 * DOORX - orbx : orbx, orby, orbz, ORB, f, d); image(1, d ? 2 * DOORX - lampx : lampx, lampy, lampz, LAMP, f, d); }
    for (u16 i = 1; i < nimg; i++) for (u16 j = i; j && img[j].t < img[j - 1].t; j--) { const Img a = img[j]; img[j] = img[j - 1]; img[j - 1] = a; }
}

/* the ball moved but the lamp did not: only cells its shadow can reach need new light */
static void wipe(u8 *p) { for (u16 i = 0; i < 8; i++, p += 256) { ((u32 *)p)[0] = 0xFFFFFFFF; ((u32 *)p)[1] = 0xFFFFFFFF; } }
void forgetball(void)
{
    const s16 x = orbx - lampx, y = orby - lampy, ax = ABS(x), ay = ABS(y); u16 g = ax >= ay ? (ax ? atn[((u32)ay << 8) / (u16)ax] : 0) : 256 - atn[((u32)ax << 8) / (u16)ay]; if (x < 0) g = 512 - g; if (y < 0) g = -g;
    const s16 ux = dirs[g & 1023].rx, uy = dirs[g & 1023].ry, len = (MUL(x, ux) + MUL(y, uy)) >> 12; const s16 wide = len < 100 ? 255 : DIV(MUL(ORB + 6, 64), len - 20);   /* how fast the shadow widens, in 64ths */
    for (s16 cy = 4; cy < 11; cy++) for (s16 cx = 1; cx < 11; cx++) { if (cell(cx, cy)) continue; const s16 px = (cx << 8) + 128 - lampx, py = (cy << 8) + 128 - lampy;
        const s16 a = (MUL(px, ux) + MUL(py, uy)) >> 12; if (a < len - ORB - 184) continue; s16 cr = (MUL(px, uy) - MUL(py, ux)) >> 12; cr = ABS(cr); if (cr > 200 + (MUL(a + 184, wide) >> 6)) continue;
        u8 *p = light + (cy << 11) + (cx << 3) - BASE; wipe(p); if (lampz - orbz < ORB + 12) wipe(p + 128); for (u16 d = 0; d < 4; d++) { const u8 f = face[cy][cx][d]; const u8 h = f >= 28 ? f - 28 : f; if (f || cell(cx + (d == 1) - (d == 0), cy + (d == 3) - (d == 2)) == DOOR) wipe(light + 256 + ((u16)(h >> 2) << 11) + 96 + ((f & 3) << 3) + (f >= 28 ? 128 : 0)); } }
}
#include "quick.h"
#include "play.h"
