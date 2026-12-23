// FM drones and bells, a heartbeat, and breathing made from PSG noise. All generated, no samples.
#include <genesis.h>
#include "sound.h"
u16 breath_len;
static u16 mode, clk, step, breath, snap;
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
// operators in order 1,3,2,4: MUL, TL, AR, D1R, D2R, SL/RR, then feedback/algorithm
static const u8 bell[25]  = {7,3,1,2, 0x2C,0x34,0x1A,0x24, 0x1F,0x1F,0x1F,0x1F, 0x10,0x0E,0x0A,0x0B, 7,7,5,6, 0x25,0x25,0x24,0x24, 0x04};
static const u8 pad[25]   = {1,2,0x71,0x31, 0x2A,0x34,0x20,0x24, 10,9,8,8, 0,0,0,0, 0,0,0,0, 5,5,5,5, 0x04};
static const u8 heart[25] = {1,1,1,1, 0x20,0x7F,0x7F,0x08, 0x1F,0x1F,0x1F,0x1F, 0x12,0x12,0x12,0x10, 0x0A,0x0A,0x0A,0x0A, 0x28,0x28,0x28,0x28, 0x00};
void sound_init(void)
{
    Z80_init(); Z80_requestBus(TRUE); YM2612_reset(); PSG_reset();
    for (u16 c = 0; c < 3; c++) patch(c, bell, c == 0 ? 0xC0 : c == 1 ? 0x80 : 0x40);
    patch(3, pad, 0xC0); patch(4, pad, 0xC0); patch(5, heart, 0xC0);
}
void sound_mode(u16 m)
{
    mode = m; clk = 0; step = 0;
    if (m == SND_OFF) for (u16 c = 0; c < 6; c++) key(c, FALSE);
    if (m == SND_VOID) { for (u16 c = 0; c < 3; c++) key(c, FALSE); key(5, FALSE); }
}
void sound_snap(void) { snap = 40; note(5, 40, 0); note(0, 79, 0); }
void sound_tick(void)
{
    // breath: noise swells in, pauses, sighs out
    u16 env = 15;
    if (snap) { env = 13 - (snap >> 2); if (env > 15) env = 0; snap--; }
    else if (breath_len)
    {
        if (++breath >= breath_len) breath = 0;
        const u16 q = breath_len >> 2;
        if (breath < q) env = 15 - (breath << 2) / q;
        else if (breath < q * 2) env = 11 + ((breath - q) << 2) / q;
        else if (breath < q * 3) env = 12 + ((breath - q * 2) * 3) / q;
        if (breath == 0) PSG_setNoise(PSG_NOISE_TYPE_WHITE, PSG_NOISE_FREQ_CLOCK4);
        if (breath == q * 2) PSG_setNoise(PSG_NOISE_TYPE_WHITE, PSG_NOISE_FREQ_CLOCK8);
    }
    PSG_setEnvelope(3, env > 15 ? 15 : env);
    if (mode == SND_OFF || clk--) return;
    static const u8 low[8] = {38,38,34,36, 38,38,41,33};
    static const u8 scale[8] = {62,65,67,69,72,74,77,81};
    const u16 r = random();
    switch (mode)
    {
    case SND_DRONE:
        clk = 23;
        if (!(step & 15)) { note(3, low[(step >> 4) & 7], 0); note(4, low[(step >> 4) & 7] + 19, 3); }
        if ((r & 7) < 3) note(step % 3, scale[(r >> 4) & 7], 0);
        break;
    case SND_LOST:
        clk = 27;
        if (!(step & 15)) { note(3, low[(step >> 4) & 7] - 2, 0); note(4, low[(step >> 4) & 7] + 13, 6); }
        if ((step & 3) == 0) note(5, 28, 0);
        if ((step & 3) == 1) note(5, 26, 0);
        if (!(r & 7)) note(step % 3, scale[(r >> 4) & 7] + 12, -8);
        break;
    case SND_TRIP:
        clk = 6;
        if (!(step & 31)) { note(3, low[(step >> 5) & 7], (s16)(r & 15)); note(4, low[(step >> 5) & 7] + 18, 9); }
        if (!(step & 7)) note(5, 29, 0);
        note(step % 3, scale[(step * 3 + (step >> 4)) & 7] + ((step & 16) ? 12 : 0), (s16)((step * 5) & 31) - 16);
        break;
    default:                              // SND_VOID: one held note, slightly sour
        clk = 400; note(3, 33, 0); note(4, 33 + 24, 5);
    }
    step++;
}
