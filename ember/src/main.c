// EMBER - a carved face lit live by a torch, on a stock Sega Genesis / Mega Drive (4 MB cartridge).
// The picture never changes: each pixel only says which way the stone faces. Moving the torch changes what those numbers mean,
// with new colours on every scanline and a new choice of palette mix for every tile, 60 times a second.
#include <genesis.h>
#include "sound.h"
#include "light.h"
#define TOP 24
#define ROWS 22
#define MAP_A 0xE000
#define MAP_B 0xC000
#define SPRITES 0xEC00
#define SCROLL 0xCC00
#define CTRL32 (*(vu32 *)0xC00004)
#define DATA (*(vu16 *)0xC00000)
extern const u8 light[];
extern void raster(const u8 *stream, const u8 *zones, const u32 *mix, const u32 *base, u16 *a, u16 *b);
static u16 mapA[ROWS * 64], mapB[ROWS * 64], sprites[12];
static const s8 wave[256] = SINE;
static u32 mix[20], base[ROWS + 1];
vu16 late, frames, slack = 999;                    // read by the test tool
static const u16 layer[3] = {0xEC40 / 32, 0xCC20 / 32, 0xBE00 / 32};

static u16 rowTile(u16 n)                          // video memory is nearly full, so the 44 half-rows of tiles sit around the maps
{
    return n < 38 ? n * 40 : n < 41 ? 0xD000 / 32 + (n - 38) * 40 : 0xF000 / 32 + (n - 41) * 40;
}
static void dma(u32 src, u16 words, u32 type, u16 to)
{
    const u32 s = src >> 1;
    CTRL32 = 0x93009400 | ((u32)(words & 0xFF) << 16) | (words >> 8);
    CTRL32 = 0x95009600 | ((s & 0xFF) << 16) | ((s >> 8) & 0xFF);
    CTRL32 = 0x97008F02 | (((s >> 16) & 0x7F) << 16);
    static vu32 go; go = ((type | (to & 0x3FFF)) << 16) | 0x80 | (to >> 14);
    CTRL32 = go;
}
static void title(void)
{
    PAL_setColor(15, 0x8CE);
    VDP_drawText("E  M  B  E  R", 13, 10);
    VDP_drawText("D-PAD  MOVE THE TORCH", 9, 16);
    VDP_drawText("B      SEE THE TRICK", 9, 18);
    for (u16 i = 0; i < 240 && !(JOY_readJoypad(JOY_1) & BUTTON_START); i++) SYS_doVBlankProcess();
}
static void setup(void)
{
    static const u8 pairs[10][2] = PAIRS;
    SYS_disableInts();
    VDP_setEnable(FALSE);
    VDP_setPlaneSize(64, 32, FALSE);
    VDP_setBGAAddress(MAP_A); VDP_setBGBAddress(MAP_B); VDP_setSpriteListAddress(SPRITES); VDP_setHScrollTableAddress(SCROLL);
    DMA_doVRamFill(0, 0, 0, 1); VDP_waitDMACompletion(); VDP_setAutoInc(2);
    VDP_setScrollingMode(HSCROLL_PLANE, VSCROLL_PLANE);
    VDP_setVerticalScroll(BG_A, -TOP); VDP_setVerticalScroll(BG_B, -TOP);
    VDP_setHilightShadow(TRUE); VDP_setBackgroundColor(0);
    for (u16 n = 0; n < 2 * ROWS; n++)
    {
        const u32 *s = (const u32 *)(light + TILES_A + (u32)n * 1280);
        CTRL32 = VDP_WRITE_VRAM_ADDR((u32)rowTile(n) * 32);
        for (u16 i = 0; i < 320; i++) *(vu32 *)0xC00000 = *s++;
    }
    for (u16 p = 0; p < 2; p++)                    // an empty wall until the first real picture is ready
    {
        CTRL32 = VDP_WRITE_VRAM_ADDR((u32)(p ? MAP_B : MAP_A));
        for (u16 i = 0; i < ROWS * 64 - 24; i++) DATA = SCROLL / 32;
    }
    for (u16 r = 0; r < ROWS; r++) base[r] = ((u32)rowTile(r) << 16) | rowTile(ROWS + r);
    for (u16 z = 0; z < 20; z++) mix[z] = ((u32)((pairs[z % 10][0] << 13) | (z < 10 ? 0x8000 : 0)) << 16) | (pairs[z % 10][1] << 13);
}
int main(bool hard)
{
    VDP_setScreenWidth320();
    title();
    sound_init();
    setup();
    s32 x = 40L << 16, y = 40L << 16, vx = 0, vy = 0; u16 t = 0, idle = 999, column = 0, line = 40, nextColumn = 20, nextLine = 40; s16 jx = 0, jy = 0; u16 sx = 40, sy = 40;
    const u8 *zones = light + ZONES + (u32)nextColumn * (R * 40UL) + ((4 - nextLine + R) >> 1) * 40;
    bool first = TRUE;
    while (TRUE)
    {
        // ---- the picture (skipped once, while the first maps are worked out)
        const u16 v = GET_VCOUNTER;
        if (!first) { if (v >= TOP - 1 && v < 200) late++; else { const u16 left = v < TOP ? TOP - 1 - v : 0; if (v < TOP && left < slack) slack = left; } }
        raster(light + STREAM + (u32)column * (2 * R * (u32)LINE) + (R - line + 1) * LINE, zones, mix, base, mapA, mapB);
        first = FALSE;
        // ---- display is off: send what the next picture needs
        column = nextColumn; line = nextLine;
        dma((u32)mapA, ROWS * 64 - 24, 0x4000, MAP_A); dma((u32)mapB, ROWS * 64 - 24, 0x4000, MAP_B);
        while (GET_VCOUNTER < 224 && GET_VCOUNTER >= 200);      // colours change only where the TV cannot show the specks it causes
        const u16 i0 = R - line, k = i0 >> 3;
        dma((u32)light + START + ((u32)column * STARTS + k) * 128, 64, 0xC000, 0);
        const u16 *w = (const u16 *)(light + STREAM + (u32)column * (2 * R * (u32)LINE) + ((k << 3) + 1) * LINE);
        for (u16 n = (i0 & 7) * (LINE / 6); n; n--) { CTRL32 = *(const u32 *)w; DATA = w[2]; w += 3; }
        const u8 *fl = light + FLAME + (u32)((t >> 2) & 7) * 1536; 
        for (u16 i = 0; i < 3; i++) dma((u32)fl + i * 512, 256, 0x4000, layer[i] * 32);
        for (u16 i = 0; i < 3; i++) { u16 *s = sprites + i * 4; s[0] = 128 + TOP + sy - 22; s[1] = 0x0F00 | (i < 2 ? i + 1 : 0); s[2] = 0x8000 | ((2 - i) << 13) | layer[i]; s[3] = 128 + sx - 16; }
        dma((u32)sprites, 12, 0x4000, SPRITES);
        // ---- where the torch goes next
        JOY_update(); const u16 joy = JOY_readJoypad(JOY_1), r = random();
        if (joy & (BUTTON_LEFT | BUTTON_RIGHT | BUTTON_UP | BUTTON_DOWN)) idle = 0; else if (idle < 999) idle++;
        s32 tx, ty;
        if (idle >= 480)                           // nobody is playing: wander over the face
        {
            tx = (160L << 16) + wave[(t >> 1) & 255] * 74000L; ty = (84L << 16) + wave[((t * 3) >> 3) & 255] * 37000L;
            vx += (((tx - x) >> 5) - vx) >> 4; vy += (((ty - y) >> 5) - vy) >> 4;
        }
        else
        {
            const s32 ax = joy & BUTTON_LEFT ? -0x30000L : joy & BUTTON_RIGHT ? 0x30000L : 0, ay = joy & BUTTON_UP ? -0x28000L : joy & BUTTON_DOWN ? 0x28000L : 0;
            vx += (ax - vx) >> 3; vy += (ay - vy) >> 3;
        }
        x += vx; y += vy;
        if (x < 4L << 16) { x = 4L << 16; vx = 0; } if (x > 314L << 16) { x = 314L << 16; vx = 0; }
        if (y < 6L << 16) { y = 6L << 16; vy = 0; } if (y > 170L << 16) { y = 170L << 16; vy = 0; }
        if (!(t & 3)) { jx = (r & 3) - 1; jy = ((r >> 4) & 3) - 1; }     // the flame never holds still
        sx = x >> 16; sy = y >> 16;
        nextColumn = joy & BUTTON_B ? COLUMNS - 1 : (sx + jx) >> 1; nextLine = sy + jy;
        zones = light + ZONES + (u32)nextColumn * (R * 40UL) + ((4 - nextLine + R) >> 1) * 40;
        sound_tick(min((abs(vx) + abs(vy)) >> 14, 15));
        t++; frames++;
    }
}
