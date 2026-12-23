// A slow FM score that changes harmony with each world, and wind that follows your speed. No samples.
#include <genesis.h>
#include "sound.h"
static u16 clk, step, last = 99, wind;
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
static const u8 bell[25] = {7,3,1,2, 0x2C,0x34,0x1A,0x24, 0x1F,0x1F,0x1F,0x1F, 0x10,0x0E,0x0A,0x0B, 7,7,5,6, 0x25,0x25,0x24,0x24, 0x04};
static const u8 pad[25]  = {1,2,0x71,0x31, 0x2A,0x34,0x1E,0x22, 11,10,9,9, 0,0,0,0, 0,0,0,0, 4,4,4,4, 0x04};
// per world: bass, two pad notes, then five bell notes
static const u8 tune[5][8] = {{38,57,65, 62,65,69,72,77},{43,58,67, 62,67,70,74,79},{33,57,64, 60,64,69,71,76},{41,56,65, 63,65,68,72,75},{46,62,69, 65,69,70,74,77}};
void sound_init(void)
{
    Z80_init(); Z80_requestBus(TRUE); YM2612_reset(); PSG_reset();
    for (u16 c = 0; c < 3; c++) patch(c, bell, c == 0 ? 0xC0 : c == 1 ? 0x80 : 0x40);
    for (u16 c = 3; c < 6; c++) patch(c, pad, 0xC0);
    PSG_setNoise(PSG_NOISE_TYPE_WHITE, PSG_NOISE_FREQ_CLOCK8);
}
void sound_tick(u16 world, u16 speed)
{
    const u8 *n = tune[world];
    wind += speed > wind ? 1 : speed < wind ? -1 : 0;
    PSG_setEnvelope(3, 15 - (wind >> 3));
    if (world != last) { last = world; note(3, n[0], 0); note(4, n[1], 2); note(5, n[2], -2); }
    if (clk) { clk--; return; }
    clk = 13;
    const u16 r = random();
    if ((r & 7) < 5) note(step % 3, n[3 + (r >> 4) % 5] + ((r & 0x300) ? 0 : 12), 0);
    step++;
}
