// SLACK - a short tale about a spaceman, for the Sega Genesis / Mega Drive
#include <genesis.h>
#include "data_res.h"
#include "data.h"
#include "sound.h"

// ---- video memory ---------------------------------------------------------------
#define T_FONT   1
#define T_PARTS  97
#define T_STAR   T_PARTS                  // six star tiles, then a 16x16 star
#define T_BIG    (T_PARTS + 6)
#define T_BLACK  (T_PARTS + 10)
#define T_ROPE   (T_PARTS + 11)
#define T_GAUGE  (T_PARTS + 12)
#define T_CRACK  (T_PARTS + 21)
#define T_PLASMA (T_PARTS + N_SMALL)
#define T_MAN    (T_PLASMA + 64)          // two 64-tile buffers
#define T_TRIP   (T_MAN + 128)            // 240 tiles, written live
#define T_SCENE  (T_TRIP + 240)
#if (T_SCENE + N_SCENE) > 1536
#error "Out of video memory"
#endif
#define V_A 0xC000
#define V_W 0xD000
#define V_B 0xE000
#define V_SPR 0xF000
#define V_HS 0xF400
#define VIEW 192                          // lines above the caption bar
#define ATTR(p, t) TILE_ATTR_FULL(p, FALSE, FALSE, FALSE, t)

#ifdef AUTOTEST
#define TITLE_TIME 150
#else
#define TITLE_TIME 900
#endif
enum { BG_STARS, BG_TRIP, BG_PLASMA, BG_WALL };
static u16 bg = BG_STARS, t;
static u16 cram[64], target[64];
static u16 fade_every, joy, hit;
static s16 hs[VIEW][2], vs[20][2];
static u16 ripple;                        // strength of the cloth ripple
static s16 shipx, shake;

// ---- palette: every frame steps each channel towards its target ------------------
static void pal_step(void)
{
    if (!fade_every || (t % fade_every)) return;
    for (u16 i = 0; i < 64; i++)
    {
        const u16 a = cram[i], b = target[i];
        if (a == b) continue;
        u16 r = a & 0x00E, g = a & 0x0E0, l = a & 0xE00;
        if (r < (b & 0x00E)) r += 0x002; else if (r > (b & 0x00E)) r -= 0x002;
        if (g < (b & 0x0E0)) g += 0x020; else if (g > (b & 0x0E0)) g -= 0x020;
        if (l < (b & 0xE00)) l += 0x200; else if (l > (b & 0xE00)) l -= 0x200;
        cram[i] = r | g | l;
    }
}
static void set_pal(u16 n, const u16 *p) { memcpy(target + n * 16, p, 32); }
static void clear_pal(u16 n) { memsetU16(target + n * 16, 0, 16); }

// ---- the trip generator -------------------------------------------------------------
// One 160x96 quadrant is computed pixel by pixel from polar tables and mirrored four ways.
static u32 quad[240 * 8];
static u8 Rt[256], At[256], Ct[256];
static u16 gen_pos, gen_up, trip_xor, g_kr, g_ka, g_nr, g_na, g_nc, g_ar, g_ac, g_shift, g_phase;
static u16 trip_pal[16], cyc, cyc_speed = 2;
static bool gen_ready;

static void trip_tables(void)
{
    const u8 p = g_phase;
    for (u16 i = 0; i < 256; i++)
    {
        Rt[i] = i * g_kr + ((sin8[(u8)(i * g_nr + p)] * (s16)g_ar) >> 6);
        At[i] = i * g_ka + ((sin8[(u8)(i * g_na - p)] * (s16)g_ar) >> 6);
        Ct[i] = (sin8[(u8)(i * g_nc + p * 2)] * (s16)g_ac) >> 6;
    }
    gen_pos = 0;
}
static void trip_colors(void)             // a random 16-step colour wheel
{
    const u16 r = random(), q = random();
    const u8 a = r, b = r >> 8, c = q; const u16 fa = 16, fb = (q & 0x100) ? 32 : 16, fc = (q & 0x200) ? 32 : 16;
    for (u16 i = 0; i < 16; i++)
    {
        const u16 x = (sin8[(u8)(i * fa + a)] + 128) >> 5, y = (sin8[(u8)(i * fb + b)] + 128) >> 5, z = (sin8[(u8)(i * fc + c)] + 128) >> 5;
        trip_pal[i] = (z << 9) | (y << 5) | (x << 1);
    }
}
static void trip_seed(void)               // a brand new pattern
{
    const u16 r = random(), q = random();
    g_kr = 1 + (r & 3); g_ka = (r >> 2) & 7; g_nr = 1 + ((r >> 5) & 3); g_na = 2 + 2 * ((r >> 7) & 3);
    g_nc = 1 + ((r >> 9) & 3); g_ar = 12 + (q & 31); g_ac = 16 + ((q >> 5) & 47); g_shift = 1 + ((q >> 11) & 1);
    trip_tables();
}
static void gen_step(void)                // use up what is left of this frame
{
    if (gen_ready) return;
    u16 vc;
    while ((vc = GET_VCOUNTER) < 196 || vc >= 226)
    {
        const u8 *pr = polar_bin + gen_pos, *pa = pr + 15360;
        u8 *d = (u8 *)quad + (gen_pos >> 1);
        const u16 sh = g_shift;
        if (trip_xor) for (u16 n = 32; n; n--)
        {
            u8 r = *pr++, a = *pa++; const u8 v = (Rt[r] ^ (u8)(At[a] << 1)) + Ct[r];
            r = *pr++; a = *pa++;    const u8 w = (Rt[r] ^ (u8)(At[a] << 1)) + Ct[r];
            *d++ = (v & 0xF0) | (w >> 4);
        }
        else for (u16 n = 32; n; n--)
        {
            u8 r = *pr++, a = *pa++; const u8 v = Rt[r] + At[a] + Ct[(u8)(r + (a << sh))];
            r = *pr++; a = *pa++;    const u8 w = Rt[r] + At[a] + Ct[(u8)(r + (a << sh))];
            *d++ = (v & 0xF0) | (w >> 4);
        }
        gen_pos += 64;
        if (gen_pos >= 15360) { gen_ready = TRUE; gen_up = 0; return; }
    }
}
static void trip_map(void)
{
    for (u16 y = 0; y < 32; y++) for (u16 x = 0; x < 64; x++)
    {
        s16 cx = (x < 52 ? x : x - 64) - 20, cy = (y < 28 ? y : y - 32) - 12; bool fx = FALSE, fy = FALSE;
        if (cx < 0) { cx = -1 - cx; fx = TRUE; }
        if (cy < 0) { cy = -1 - cy; fy = TRUE; }
        if (cx > 19) { cx = 39 - cx; fx = !fx; if (cx < 0) { cx = -1 - cx; fx = !fx; } }
        if (cy > 11) { cy = 23 - cy; fy = !fy; }
        VDP_setTileMapXY(BG_B, TILE_ATTR_FULL(PAL0, FALSE, fy, fx, T_TRIP + cy * 20 + cx), x, y);
    }
}
static u16 plasma_buf[24 * 64], plas_row;
static void plasma_step(void)             // 4 rows a frame, three moving waves
{
    const u8 p1 = t, p2 = t * 3 >> 1, p3 = sin8[(t >> 1) & 255];
    for (u16 n = 0; n < 4; n++)
    {
        const u16 y = plas_row + n; u16 *d = plasma_buf + (y << 6);
        const u8 yy = sin8[(u8)(y * 7 + p2)] >> 1, k = sin8[(u8)(y * 5 - p1)] >> 2;
        u8 a = yy + p1, b = (y << 2) + p3 + k, c = y * 6 + p2;             // three phases, stepped along the row
        const u8 base = t; const u16 attr = ATTR(PAL0, T_PLASMA);
        for (u16 x = 48; x; x--)
        {
            const u8 v = (sin8[a] >> 1) + (sin8[b] >> 1) + (sin8[c] >> 2) + base;
            *d++ = attr + (v >> 2);
            a += 5; b += 4; c -= 3;
        }
    }
    DMA_queueDma(DMA_VRAM, plasma_buf + (plas_row << 6), V_B + (plas_row << 7), 4 * 64, 2);
    plas_row = plas_row == 20 ? 0 : plas_row + 4;
}

// ---- stars ----------------------------------------------------------------------------
static s32 star_x[32]; static s16 star_v[32]; static s16 star_speed = 0;
static void star_map(u16 from, u16 to)
{
    for (u16 y = from; y < to; y++) for (u16 x = 0; x < 64; x++)
    {
        const u16 r = random();
        VDP_setTileMapXY(BG_B, (r & 7) ? 0 : ATTR(PAL3, T_STAR + ((r >> 4) & 63) % ((r & 0x800) ? 3 : 6)), x, y);
    }
}

// ---- the spaceman, his echoes and the tether ----------------------------------------------
static s32 mx, my, mvx, mvy;              // 16.16 pixels, sprite centre
static s16 spin, man_on, ghosts;
static u32 roll; static u16 man_buf, man_frame = 99, man_phase;
static s16 hx[32], hy[32]; static u16 hi;
static u16 rope;                          // 0 none, 1 attached, 2 snapped
static u16 rope_t;
static bool big_on; static s16 bigx, bigy;
static u16 ns;
static void spr(s16 x, s16 y, u8 size, u16 attr) { if (ns < 78) { VDP_setSpriteFull(ns, x, y, size, attr, ns + 1); ns++; } }
static void man_sprites(s16 x, s16 y, u16 pal)
{
    const u16 base = ATTR(pal, T_MAN + man_buf * 64);
    for (u16 i = 0; i < 4; i++) spr(x - 32 + ((i & 1) << 5), y - 32 + ((i >> 1) << 5), SPRITE_SIZE(4, 4), base + i * 16);
}
static void sprites(void)
{
    ns = 0;
    const s16 x = mx >> 16, y = my >> 16;
    if (man_on) man_sprites(x, y, PAL1);
    if (rope)
    {
        const s16 ax = 38 - shipx, ay = 104;
        for (u16 i = 0; i < 15; i++)
        {
            s16 px, py; const s16 k = i;
            if (rope == 1)                // hanging in a shallow curve
            {
                px = ax + ((x - 10 - ax) * k) / 14; py = ay + ((y + 8 - ay) * k) / 14 + ((k * (14 - k)) >> 1) + (sin8[(u8)((t << 1) + (i << 5))] >> 6);
            }
            else if (i < 7)               // station half whips back
            {
                const s16 len = rope_t < 60 ? 9 - (rope_t >> 4) : 6; px = ax + k * len; py = ay + ((k * sin8[(u8)(rope_t * 5 + (i << 4))]) >> 6);
            }
            else                          // his half trails behind him
            {
                const s16 j = 14 - k; px = x - 10 - j * 5; py = y + 8 + ((j * sin8[(u8)(t * 3 + (i << 4))]) >> 6);
            }
            spr(px - 4, py - 4, SPRITE_SIZE(1, 1), ATTR(PAL3, T_ROPE));
        }
    }
    if (man_on && ghosts) for (u16 g = 1; g <= 3; g++) { const u16 q = (hi - g * 9) & 31; man_sprites(hx[q], hy[q], PAL0); }
    if (big_on) spr(bigx - 8, bigy - 8, SPRITE_SIZE(2, 2), ATTR(PAL3, T_BIG));
    if (!ns) spr(0, -100, 0, 0);
    vdpSpriteCache[ns - 1].link = 0;
    VDP_updateSprites(ns, DMA_QUEUE);
}
static void man_step(void)
{
    mx += mvx; my += mvy; roll += spin * 64;
    hi = (hi + 1) & 31; hx[hi] = mx >> 16; hy[hi] = my >> 16;
    const u16 f = (roll >> 16) & 31;
    if (man_phase) { man_buf ^= 1; man_phase = 0; }               // the frame queued last time has arrived
    else if (f != man_frame) { man_frame = f; DMA_queueDma(DMA_VRAM, (void *)(man_bin + f * 2048), (T_MAN + (man_buf ^ 1) * 64) * 32, 1024, 2); man_phase = 1; }
}

// ---- oxygen and captions --------------------------------------------------------------------
static s32 o2 = 97L << 16; static s32 o2_rate; static s16 o2_show = -1; static bool gauge, glitch;
static const char *cap; static u16 cap_x, cap_y, cap_clock;
static void put(char c, u16 x, u16 y) { VDP_setTileMapXY(WINDOW, TILE_ATTR_FULL(PAL3, TRUE, FALSE, FALSE, c == ' ' ? T_BLACK : T_FONT + c - 32), x, y); }
static void puts_(const char *s, u16 x, u16 y) { while (*s) put(*s++, x++, y); }
static void wipe(u16 y) { for (u16 x = 0; x < 40; x++) put(' ', x, y); }
static void say(const char *s) { wipe(25); wipe(26); cap = s; cap_x = 2; cap_y = 25; cap_clock = 0; }
static void hud(void)
{
    if (cap && *cap && ++cap_clock >= 3)
    {
        cap_clock = 0;
        if (*cap == '\n') { cap_x = 2; cap_y++; } else put(*cap, cap_x++, cap_y);
        cap++;
    }
    if (o2 > o2_rate) o2 -= o2_rate; else o2 = 0;
    s16 v = o2 >> 16;
    if (glitch) v = ((random() & 15) < 4) ? 97 : 0;
    if (!gauge || v == o2_show || (glitch && (t & 7))) return;
    o2_show = v;
    char b[5]; b[0] = v >= 10 ? '0' + v / 10 : ' '; b[1] = '0' + v % 10; b[2] = '%'; b[3] = 0;
    puts_("O2", 27, 27); puts_(b, 36, 27);
    const u16 fill = (v * 48 + 50) / 100;
    for (u16 i = 0; i < 6; i++)
    {
        const s16 f = (s16)fill - (s16)(i << 3);
        VDP_setTileMapXY(WINDOW, TILE_ATTR_FULL(PAL3, TRUE, FALSE, FALSE, T_GAUGE + (f < 0 ? 0 : f > 8 ? 8 : f)), 30 + i, 27);
    }
}

// ---- one frame -----------------------------------------------------------------------------------
static void background(void)
{
    const s16 sway = shake ? (s16)(random() % (shake * 2 + 1)) - shake : 0;
    for (u16 i = 0; i < 20; i++) vs[i][0] = vs[i][1] = 0;
    if (bg == BG_STARS || bg == BG_WALL)
    {
        for (u16 r = 0; r < 24; r++)
        {
            star_x[r] -= (s32)star_v[r] * star_speed; const s16 x = (star_x[r] >> 16) + sway;
            for (u16 l = 0; l < 8; l++) { s16 *h = hs[(r << 3) + l]; h[0] = sway - shipx; h[1] = x; }
        }
        if (ripple)
        {
            const s16 a = ripple >> 4; const u8 p = t * 5;
            for (u16 l = 0; l < VIEW; l++) hs[l][1] += (sin8[(u8)(l * 3 - p)] * a) >> 7;
            for (u16 i = 0; i < 20; i++) vs[i][1] = (sin8[(u8)(i * 22 - p)] * a) >> 7;
        }
    }
    else
    {
        const s16 a = 4 + (cyc_speed << 1); const u8 p = t << 1, q = t;
        for (u16 l = 0; l < VIEW; l++) { hs[l][0] = 0; hs[l][1] = (bg == BG_PLASMA ? -24 : 0) + ((sin8[(u8)(l * 2 + p)] * a + sin8[(u8)(l * 5 - q)] * (a >> 1)) >> 7); }
        for (u16 i = 0; i < 20; i++) vs[i][0] = vs[i][1] = bg == BG_TRIP ? (sin8[p] * a) >> 7 : 0;   // same for every column and both planes, or the left edge tears
        if (bg == BG_TRIP)
        {
            if (gen_ready)                // upload a quarter each frame, then grow the next one
            {
                DMA_queueDma(DMA_VRAM, quad + gen_up * 480, T_TRIP * 32 + gen_up * 1920, 960, 2);
                if (++gen_up == 4) { gen_up = 5; }
            }
        }
        else plasma_step();
        cyc += cyc_speed;
        for (u16 i = 0; i < 16; i++) target[i] = trip_pal[(i + (cyc >> 3)) & 15];
        memcpy(cram, target, 32);
    }
    DMA_queueDma(DMA_VRAM, hs, V_HS, VIEW * 2, 2);
    DMA_queueDma(DMA_VSRAM, vs, 0, 40, 2);
}
static void frame(void)
{
    static u16 old;
    joy = JOY_readJoypad(JOY_1); hit = joy & ~old; old = joy;
    t++;
    sound_tick(); hud(); pal_step(); man_step(); background(); sprites();
    PAL_setColors(0, cram, 64, DMA_QUEUE);
    if (bg == BG_TRIP)
    {
        if (gen_up == 5) { gen_up = 0; gen_ready = FALSE; g_phase += 5; trip_tables(); }
        gen_step();
    }
#ifdef AUTOTEST                           // late frames, trip redraws per 4 s, scanline when the work was done
    {
        static u32 seen; static u16 late, made, shown; static bool was;
        if (seen && vtimer != seen) late++;
        if (gen_ready && !was) made++;
        was = gen_ready;
        if (!(t & 255)) { shown = made; made = 0; }
        if (!(t & 31)) { char b[32]; sprintf(b, "L%d G%d V%d  ", late, shown, GET_VCOUNTER); puts_(b, 1, 27); }
        SYS_doVBlankProcess(); seen = vtimer;
    }
#else
    SYS_doVBlankProcess();
#endif
}
static bool wait(u16 n) { while (n--) { frame(); if (hit & BUTTON_START) return TRUE; } return FALSE; }
static void struggle(u16 n, s16 push)     // drifting: the pad kicks uselessly and burns air
{
    while (n--)
    {
        frame();
        if (joy & (BUTTON_LEFT | BUTTON_RIGHT | BUTTON_UP | BUTTON_DOWN))
        {
            o2 = o2 > 0x1400 ? o2 - 0x1400 : 0; spin += (joy & BUTTON_LEFT) ? -2 : 2;
            if (spin > 900) spin = 900;
            if (spin < -900) spin = -900;
        }
        mvx += ((160L << 16) - mx) >> push; mvy += ((94L << 16) - my) >> push;     // a lazy orbit round the centre
    }
}
static void cut_black(void) { memsetU16(cram, 0, 48); memsetU16(target, 0, 48); }
static void starfield(void)
{
    bg = BG_STARS; star_map(0, 32);
    for (u16 i = 0; i < 32; i++) { star_x[i] = 0; star_v[i] = 40 + (random() & 127); }
}

// ---- the tale ----------------------------------------------------------------------------------------
static void title(void)
{
    cut_black(); starfield(); star_speed = 40; man_on = FALSE; gauge = FALSE; glitch = FALSE; ghosts = 0; rope = 0; big_on = FALSE; ripple = 0; shipx = 200;
    breath_len = 0; fade_every = 4; o2 = 97L << 16; o2_rate = 0; o2_show = -1;
    for (u16 y = 24; y < 28; y++) wipe(y);
    VDP_clearPlane(BG_A, TRUE);
    man_on = TRUE; mx = 160L << 16; my = 96L << 16; mvx = mvy = 0; spin = 90; set_pal(1, pal_man);
    sound_mode(SND_DRONE);
    puts_("S  L  A  C  K", 13, 25); puts_("PRESS START", 14, 27);
    for (u16 n = 0; n < TITLE_TIME; n++) { frame(); if (hit & (BUTTON_START | BUTTON_A)) break; }
    setRandomSeed(t ^ GET_HVCOUNTER);     // every run hallucinates differently
}
static void the_job(void)
{
    cut_black(); wait(2);
    wipe(25); wipe(27); star_speed = 0; shipx = 0; set_pal(1, pal_man);
    for (u16 i = 0; i < 32; i++) star_x[i] = 0;
    for (u16 y = 0; y < 24; y++) for (u16 x = 0; x < 19; x++) { const u16 k = station_map[y * 19 + x]; VDP_setTileMapXY(BG_A, k ? ATTR(PAL2, T_SCENE + k) : 0, x, y); }
    for (u16 y = 0; y < 10; y++) for (u16 x = 0; x < 64; x++) { const u16 k = planet_map[y * 40 + (x < 40 ? x : x < 52 ? 39 : 0)]; if (k) VDP_setTileMapXY(BG_B, ATTR(PAL0, T_SCENE + k), x, y + 14); }
    mx = 150L << 16; my = 84L << 16; mvx = 0; mvy = 0; spin = 0; roll = 0; rope = 1; breath_len = 170; gauge = TRUE; o2_rate = 180;
    set_pal(0, pal_planet); set_pal(2, pal_station); fade_every = 3;
    say("HOUR SIX OUTSIDE."); wait(200);
    say("ONE BOLT LEFT, THEN HOME.\nHOLD A TO TURN IT.");
    u16 turn = 0;
    for (u16 n = 0; turn < 150; n++)      // turns by itself if nobody is playing
    {
        frame(); if ((joy & BUTTON_A) || n > 420) { turn++; shake = (turn & 16) ? 1 : 0; }
        mvx = (s32)sin8[(u8)t] << 6; mvy = (s32)sin8[(u8)(t + 64)] << 6;
        if (hit & BUTTON_START) break;
    }
    shake = 4; sound_snap(); rope = 2; rope_t = 0; mvx = 0x9000; mvy = -0x1800; spin = 700; say("");
    for (u16 i = 0; i < 40; i++) { frame(); rope_t++; if (i > 12) shake = 1; }
    shake = 0; sound_mode(SND_LOST); breath_len = 70; say("THE TETHER.");
    for (u16 i = 0; i < 200; i++) { frame(); rope_t++; shipx += (i & 1); mvx -= mvx >> 7; }
    say("OKAY. OKAY. THEY SAW THAT.\nSOMEBODY SAW THAT.");
    for (u16 i = 0; i < 200; i++) { frame(); rope_t++; shipx += 1; mvx -= mvx >> 6; }
    clear_pal(0); clear_pal(2); fade_every = 14; rope = 0;
    say("STATION? COME IN?"); struggle(220, 14);
    star_map(14, 24); VDP_clearPlane(BG_A, TRUE);
}
static void the_drift(void)
{
    star_speed = 60; o2_rate = 2600; spin = 260;
    say("NO UP. NO DOWN.\nJUST THE SOUND OF ME."); struggle(300, 14);
    say("I COUNT STARS TO STAY CALM."); star_speed = 100; struggle(240, 14);
    say("I COUNT THEM AGAIN.\nTHERE ARE FEWER."); breath_len = 56; star_speed = 160; struggle(300, 14);
    say("ONE OF THEM IS BLINKING BACK."); big_on = TRUE; bigx = 262; bigy = 44;
    for (u16 i = 0; i < 6; i++) { struggle(24, 14); big_on = !big_on; }
    big_on = FALSE; star_speed = 700; struggle(90, 14);
}
static void new_trip(bool x) { trip_xor = x; trip_seed(); trip_colors(); gen_ready = FALSE; gen_up = 0; }
static void flash(void) { memsetU16(cram, 0x0EEE, 16); PAL_setColors(0, cram, 64, DMA_QUEUE); SYS_doVBlankProcess(); }
static void trip_scene(const char *line, u16 frames, bool x, u16 speed)
{
    new_trip(x); cyc_speed = speed;
    while (!gen_ready) { gen_step(); SYS_doVBlankProcess(); sound_tick(); t++; }
    flash(); if (bg != BG_TRIP) { bg = BG_TRIP; trip_map(); }
    say(line); struggle(frames, 13);
}
static void the_trip(void)
{
    sound_mode(SND_TRIP); fade_every = 2; o2_rate = 1500; breath_len = 44; ghosts = 1; spin = 420;
    trip_scene("OH.", 260, FALSE, 1);
    trip_scene("IT HAS PETALS.", 330, FALSE, 2);
    flash(); trip_colors(); bg = BG_PLASMA; plas_row = 0; cyc_speed = 2; say("I CAN HEAR THE COLOR\nOF MY OWN NAME."); struggle(420, 13);
    trip_scene("IT IS ALL FOLDED PAPER.", 330, TRUE, 3);
    trip_scene("SOMEBODY FOLDED IT.", 300, FALSE, 4); breath_len = 34;
    for (u16 i = 0; i < 5; i++) trip_scene(i ? "" : "SOMEBODY\n        FOLDED        IT", 80 - i * 10, i & 1, 5 + i);
    flash();
}
static void the_wall(void)
{
    cut_black(); ghosts = 0; sound_mode(SND_OFF); breath_len = 0; cyc_speed = 0; say("");
    starfield(); star_speed = 0; o2_rate = 0; o2 = 0; mx = 70L << 16; my = 104L << 16; mvx = 0x3C00; mvy = -0x0400; spin = 40; roll = 0;
    set_pal(1, pal_man); wait(120); fade_every = 6; sound_mode(SND_VOID); bg = BG_WALL;
    big_on = TRUE; bigx = 236; bigy = 72;
    say("QUIET NOW."); wait(260);
    say("THAT STAR IS VERY CLOSE."); wait(270);
    while ((mx >> 16) < 192) frame();
    mvx = mvy = 0; spin = 0; say("PRESS A TO TOUCH IT.");
    for (u16 n = 0; n < 480; n++) { frame(); if (hit & BUTTON_A) break; }
    sound_snap(); ripple = 230; say("");
    for (u16 i = 0; i < 260; i++) { frame(); if (i == 60) say("IT MOVES.\nLIKE CLOTH."); if (ripple > 40 && !(i & 1)) ripple--; bigx = 236 + ((sin8[(u8)(t * 5)] * (s16)(ripple >> 4)) >> 7); }
    say("PAINT. IT IS ONLY PAINT."); wait(240);
    glitch = TRUE; say("THERE IS NO SPACE.\nTHERE NEVER WAS."); wait(320);
    for (u16 y = 0; y < 24; y++) VDP_setTileMapXY(BG_A, ATTR(PAL3, T_CRACK), 37, y);
    shipx = 0; say("SOMEONE LEFT A LIGHT ON."); target[56] = 0x0CEE; fade_every = 12; wait(300);
    mvx = 0x2800; say("OR I AM OUT OF AIR."); wait(280);
    glitch = FALSE; sound_mode(SND_OFF); cut_black(); target[56] = cram[56] = 0; man_on = FALSE; big_on = FALSE; gauge = FALSE; wipe(25); wipe(26); wipe(27);
    memsetU16(cram + 57, 0, 7); wait(200);
}
static const u16 pal_text[16] = {0, 0x000, 0,0,0,0,0,0, 0x000, 0x222, 0x4E6, 0x48E, 0x246, 0x422, 0xA86, 0xEEE};

#ifdef AUTOTEST                           // watchdog: if the game stops for 2 s, print the code addresses on the stack
static void watchdog(void)
{
    static u16 last, stuck; u32 mark = 0;
    if (t != last) { last = t; stuck = 0; return; }
    if (++stuck != 120) return;
    const u16 *p = (const u16 *)&mark; u16 x = 1, y = 24; char b[12];
    for (u16 i = 0; i < 160 && y < 27; i++, p++)
    {
        const u32 a = ((u32)p[0] << 16) | p[1];
        if (a < 0x200 || a > 0x20000 || (a & 1)) continue;
        intToHex(a, b, 5); puts_(b, x, y); x += 6; if (x > 34) { x = 1; y++; }
    }
}
#endif
int main(bool hard)
{
    SYS_disableInts();
    VDP_setScreenWidth320(); VDP_setPlaneSize(64, 32, FALSE);
    VDP_setBGAAddress(V_A); VDP_setBGBAddress(V_B); VDP_setWindowAddress(V_W); VDP_setSpriteListAddress(V_SPR); VDP_setHScrollTableAddress(V_HS);
    DMA_doVRamFill(0, 0, 0, 1); VDP_waitDMACompletion(); VDP_setAutoInc(2);
    VDP_setScrollingMode(HSCROLL_LINE, VSCROLL_COLUMN); VDP_setBackgroundColor(0);
    PAL_setColors(0, cram, 64, CPU);
    {                                     // give the font a solid background so captions stay readable over the trip
        TileSet *f = unpackTileSet(&font_default, NULL);
        u8 *b = (u8 *)f->tiles;
        for (u16 i = 0; i < 96 * 32; i++) { if (!(b[i] & 0xF0)) b[i] |= 0x10; if (!(b[i] & 0x0F)) b[i] |= 0x01; }
        VDP_loadTileData(f->tiles, T_FONT, 96, CPU);
        MEM_free(f);
    }
    VDP_loadTileData((const u32 *)parts_bin, T_PARTS, N_SMALL + 64, CPU);
    VDP_loadTileData((const u32 *)scene_bin, T_SCENE, N_SCENE, CPU);
    VDP_setWindowVPos(TRUE, 24);
    SYS_enableInts();
    sound_init();
#ifdef AUTOTEST
    SYS_setVIntCallback(watchdog);
#endif
#ifdef START_TRIP
    memcpy(target + 48, pal_text, 32); memcpy(cram + 48, pal_text, 32); for (u16 y = 24; y < 28; y++) wipe(y);
    starfield(); man_on = TRUE; gauge = TRUE; set_pal(1, pal_man); mx = 160L << 16; my = 96L << 16;
    while (TRUE) { o2 = 50L << 16; the_trip(); }
#endif
    while (TRUE)
    {
        memcpy(target + 48, pal_text, 32); memcpy(cram + 48, pal_text, 32);
        title(); the_job(); the_drift(); the_trip(); the_wall();
    }
    return 0;
}
