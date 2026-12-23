// INWARD - an endless flight for the Sega Genesis / Mega Drive on a 32 MB cartridge.
// The picture is 320x136. While the beam is outside it the display is off, which leaves time to replace every tile,
// the tile map and all 64 colours on every single frame: about 1.4 MB a second straight from cartridge to video memory.
#include <genesis.h>
#include "sound.h"
#ifndef FRAMES
#define FRAMES 1280
#endif
#define PER_BANK 21
#define FRAME_SIZE 24064UL                // 128 palette, 2176 map, 21760 tiles
#define WINDOW 0x080000UL                 // cartridge window that the frame banks are switched into
#define TOP 44
#define BOTTOM 180
#define CTRL (*(vu16 *)0xC00004)
#define CTRL32 (*(vu32 *)0xC00004)
#define BANK (*(vu8 *)0xA130F3)
#define ONE 0x10000L
#define STEP ((ONE * FRAMES) / 1280)      // cruising speed: the loop always takes 21 seconds

static u32 list[48], *put, *mid;          // transfers for the next frame, worked out while the picture is being drawn
static void dma(u32 src, u16 words, u16 type, u16 to)
{
    while (words)                         // a transfer may not cross a 128 KB line
    {
        const u32 room = (0x20000 - (src & 0x1FFFF)) >> 1; const u16 n = words > room ? room : words; const u32 s = src >> 1;
        *put++ = 0x93009400 | ((u32)(n & 0xFF) << 16) | (n >> 8);
        *put++ = 0x95009600 | ((s & 0xFF) << 16) | ((s >> 8) & 0xFF);
        *put++ = 0x97008F02 | (((s >> 16) & 0x7F) << 16);
        *put++ = ((u32)(type | (to & 0x3FFF)) << 16) | 0x80 | (to >> 14);
        src += (u32)n << 1; to += n << 1; words -= n;
    }
}
#define PART 7168                         // tile bytes sent first; ends just after vertical blank begins, so no time is spent waiting
static void prepare(u16 f)
{
    const u32 a = WINDOW + (f % PER_BANK) * FRAME_SIZE;
    BANK = 1 + f / PER_BANK;
    put = list;
    dma(a + 128, 1088, 0x4000, 0xE000); dma(a + 2304, PART / 2, 0x4000, 32); mid = put;
    dma(a, 64, 0xC000, 0); dma(a + 2304 + PART, 10880 - PART / 2, 0x4000, 32 + PART);
}
static void upload(void)
{
    const u32 *q = list;
    while (q < mid) { CTRL32 = *q++; CTRL32 = *q++; CTRL32 = *q++; CTRL32 = *q++; }
    while (GET_VCOUNTER < 224 && GET_VCOUNTER >= BOTTOM);   // colours change only where the TV cannot show the specks it causes
    while (q < put) { CTRL32 = *q++; CTRL32 = *q++; CTRL32 = *q++; CTRL32 = *q++; }
}
static void title(void)
{
    PAL_setColor(15, 0xEEE);
    VDP_drawText("I  N  W  A  R  D", 12, 10);
    VDP_drawText("UP  FASTER      DOWN  BACKWARDS", 4, 16);
    VDP_drawText("A  STOP         B  SLOW MOTION", 4, 18);
    for (u16 i = 0; i < 240 && !(JOY_readJoypad(JOY_1) & BUTTON_START); i++) SYS_doVBlankProcess();
}
int main(bool hard)
{
    VDP_setScreenWidth320();
    title();
    sound_init();
    SYS_disableInts();
    VDP_setEnable(FALSE);
    VDP_setPlaneSize(64, 32, FALSE);
    VDP_setBGAAddress(0xC000); VDP_setBGBAddress(0xE000); VDP_setWindowAddress(0xD000); VDP_setSpriteListAddress(0xF800); VDP_setHScrollTableAddress(0xFC00);
    DMA_doVRamFill(0, 0, 0, 1); VDP_waitDMACompletion(); VDP_setAutoInc(2);
    VDP_setScrollingMode(HSCROLL_PLANE, VSCROLL_PLANE);
    VDP_setVerticalScroll(BG_A, -TOP); VDP_setVerticalScroll(BG_B, -TOP);
    VDP_setHilightShadow(TRUE); VDP_setBackgroundColor(0);
#ifdef AUTOTEST
    VDP_loadTileSet(&font_default, 1024, CPU); VDP_setAutoInc(2);
    u16 late = 0, worst = 0, drawn = 0, ticks = 0, script = 0;
#endif
    s32 pos = 0, vel = 0; u16 shown = 0xFFFF, old = 0; bool stop = FALSE;
    while (TRUE)
    {
        u16 v;
        const u16 f = pos >> 16;
        if (f != shown) prepare(f);
        do v = GET_VCOUNTER; while (v < BOTTOM || v >= 224);
        CTRL = 0x8114;                    // display off below the picture
        if (f != shown) { upload(); shown = f; }
#ifdef AUTOTEST
        drawn++;
        v = GET_VCOUNTER; if (v < BOTTOM) { if (v > worst) worst = v; }
        { CTRL32 = 0xC0000000 | (30UL << 16); *(vu16 *)0xC00000 = 0xEEE; }
#endif
        do v = GET_VCOUNTER; while (v >= BOTTOM || v < TOP - 1);
        CTRL = 0x8154;                    // and on again just above it
#ifdef AUTOTEST
        if (v >= TOP) late++;             // the display itself came on late
        if (!(++ticks & 31)) { char b[40]; sprintf(b, "P%d F%d LATE %d LINE %d ", script >> 8, f, late, worst); worst = 0; VDP_setAutoInc(2);
            CTRL32 = 0x40000003 | ((0x0082UL) << 16); for (const char *c = b; *c; c++) *(vu16 *)0xC00000 = 0x8000 | (1024 + *c - 32); }
#endif

        JOY_update();
        u16 j = JOY_readJoypad(JOY_1);
#ifdef AUTOTEST                           // cruise one loop, then fast, backwards, slow, stopped, moving again
        { const u16 part = script >> 8; const bool tap = (script & 255) < 4;
          j |= part == 5 ? BUTTON_UP : part == 6 ? BUTTON_DOWN : part == 7 ? BUTTON_B : (part == 8 || part == 9) && tap ? BUTTON_A : 0;
          if (++script >= 2560) script = 0; }
#endif
        if ((j & ~old) & BUTTON_A) stop = !stop;
        old = j;
        s32 want = stop ? 0 : STEP;
        if (j & BUTTON_UP) want = STEP * 5 / 2; else if (j & BUTTON_DOWN) want = -STEP * 3 / 2; else if (j & BUTTON_B) want = STEP / 4;
        const s32 d = want - vel;
        if (d > -0x200 && d < 0x200) vel = want; else vel += d >> 4;
        pos += vel;
        if (pos >= (s32)FRAMES * ONE) pos -= (s32)FRAMES * ONE; else if (pos < 0) pos += (s32)FRAMES * ONE;
        const s32 a = vel < 0 ? -vel : vel;
        sound_tick((u16)(pos >> 16) / (FRAMES / 5), a > 0x1FFFF ? 31 : a >> 12);
    }
    return 0;
}
