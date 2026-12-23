// A low temple drone, a rare bell, and a fire that crackles. No samples.
#include <genesis.h>
#include "sound.h"
static u16 clk = 200, chord, chordClk, crack, hiss; 
static const u16 fnum[12] = {644,681,722,765,810,858,910,964,1021,1081,1146,1214};
static void wr(u16 ch, u8 reg, u8 v) { YM2612_writeReg(ch / 3, reg + (ch % 3), v); }
static void key(u16 ch, bool on) { YM2612_writeReg(0, 0x28, (on ? 0xF0 : 0) | (ch < 3 ? ch : ch + 1)); }
static void note(u16 ch, u16 m, s16 bend)
{
    const u16 f = (fnum[m % 12] + bend) | ((m / 12 - 1) << 11);
    key(ch, FALSE); wr(ch, 0xA4, f >> 8); wr(ch, 0xA0, f & 0xFF); key(ch, TRUE);
}
static void patch(u16 ch, const u8 *p, u8 pan)
{
    for (u16 r = 0; r < 6; r++) for (u16 op = 0; op < 4; op++) wr(ch, 0x30 + (r << 4) + (op << 2), *p++);
    for (u16 op = 0; op < 4; op++) wr(ch, 0x90 + (op << 2), 0);
    wr(ch, 0xB0, *p); wr(ch, 0xB4, pan);
}
static const u8 bell[25] = {7,3,1,2, 0x2C,0x34,0x1C,0x26, 0x1F,0x1F,0x1F,0x1F, 0x0C,0x0A,0x07,0x08, 4,4,3,3, 0x15,0x15,0x14,0x14, 0x04};
static const u8 pad[25]  = {1,2,0x71,0x31, 0x26,0x30,0x1A,0x1E, 9,8,7,7, 0,0,0,0, 0,0,0,0, 3,3,3,3, 0x04};
static const u8 low[4][3] = {{26,45,50},{26,41,50},{22,41,46},{24,43,51}};
static const u8 high[8] = {62,65,69,74,77,69,81,74};
void sound_init(void)
{
    Z80_init(); Z80_requestBus(TRUE); YM2612_reset(); PSG_reset();
    for (u16 c = 0; c < 3; c++) patch(c, bell, c == 0 ? 0xC0 : c == 1 ? 0x80 : 0x40);
    for (u16 c = 3; c < 6; c++) patch(c, pad, 0xC0);
}
void sound_tick(u16 moving)
{
    const u16 r = random();
    if (!chordClk) { const u8 *n = low[chord++ & 3]; note(3, n[0], 0); note(4, n[1], 2); note(5, n[2], -2); chordClk = 480; }
    chordClk--;
    if (!clk--) { note(r % 3, high[(r >> 4) & 7], 0); clk = 70 + (r >> 8); }
    hiss += moving > hiss ? 1 : moving < hiss ? -1 : 0;     // the flame rushes when it is moved
    if (crack) crack--; else if ((r & 0x1F) == 0) { crack = 3 + ((r >> 6) & 3); PSG_setNoise(PSG_NOISE_TYPE_WHITE, (r >> 9) & 1); }
    else if (crack == 0) PSG_setNoise(PSG_NOISE_TYPE_WHITE, PSG_NOISE_FREQ_CLOCK8);
    PSG_setEnvelope(3, crack ? 8 + (3 - min(crack, 3)) * 2 : 14 - (hiss >> 2));
}
