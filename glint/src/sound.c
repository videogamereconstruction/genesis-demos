// One tune, two ways: ray tracing off = three plain beeps, on = the same tune in stereo FM. Original music, all generated, no samples.
#include <genesis.h>
#include "sound.h"
static u16 clk, step; static bool was; static u8 hat, vol[2];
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
static const u8 bass[25]  = {1,0,1,1, 0x1C,0x24,0x2A,0x0A, 0x1F,0x1F,0x1F,0x1F, 0x0E,0x0C,0x0A,0x08, 4,4,4,4, 0x27,0x27,0x27,0x28, 0x32};
static const u8 glass[25] = {4,1,1,1, 0x2A,0x36,0x1A,0x1E, 0x1F,0x1F,0x1F,0x1F, 0x0E,0x0C,0x09,0x0A, 6,6,5,5, 0x25,0x25,0x26,0x26, 0x04};
static const u8 pad[25]   = {1,2,0x71,0x31, 0x28,0x32,0x20,0x22, 11,10,9,9, 0,0,0,0, 0,0,0,0, 5,5,5,5, 0x04};
static const u8 lead[25]  = {2,1,1,1, 0x26,0x2C,0x18,0x1A, 0x14,0x14,0x12,0x12, 6,6,4,4, 2,2,2,2, 0x16,0x16,0x16,0x16, 0x04};
static const u8 root[8]   = {45,41,38,40, 45,41,43,40};                 // A minor: Am F Dm E, Am F G E
static const u8 pads[8][2] = {{60,64},{60,69},{65,69},{62,68}, {64,71},{65,72},{62,71},{64,68}};
static const u8 arp[8][8] = {{69,76,72,79,76,83,79,76},{69,77,72,81,77,84,81,77},{69,77,74,81,77,86,81,77},{71,76,74,80,76,83,80,76},
                             {69,76,72,79,76,83,79,76},{69,77,72,81,77,84,81,77},{71,79,74,83,79,86,83,79},{71,76,74,80,76,83,80,76}};
static const u8 tune[8][8] = {{76,0,0,0,74,0,72,0},{72,0,0,69,0,0,0,0},{77,0,0,0,76,0,74,0},{71,0,0,0,0,0,0,0},
                              {76,0,0,0,79,0,76,0},{81,0,0,0,79,0,77,0},{79,0,0,77,0,0,74,0},{76,0,0,0,0,0,0,0}};      // one per eighth note
static const s8 line[8] = {0,-1,0,12,-1,0,7,-1};
static void beep(u16 ch, u16 m, u16 v) { static const u16 hz[12] = {262,277,294,311,330,349,370,392,415,440,466,494}; PSG_setFrequency(ch, m >= 60 ? hz[m % 12] << (m / 12 - 5) : hz[m % 12] >> (5 - m / 12)); PSG_setEnvelope(ch, v); vol[ch] = v; }
void sound_init(void)
{
    Z80_init(); Z80_requestBus(TRUE); YM2612_reset(); PSG_reset();
    patch(0, bass, 0xC0); patch(1, glass, 0x80); patch(2, lead, 0xC0); patch(3, pad, 0xC0); patch(4, pad, 0xC0); patch(5, glass, 0x40);
}
void sound_tick(bool on)                                                // 60 times a second
{
    Z80_requestBus(TRUE);
    if (on != was) { was = on; clk = 0; step &= ~15; if (on) for (u16 c = 0; c < 3; c++) PSG_setEnvelope(c, 15); else { for (u16 c = 0; c < 6; c++) key(c, FALSE); PSG_setEnvelope(3, 15); } }
    if (on) { if (hat < 15 && ++hat <= 15) PSG_setEnvelope(3, hat); }
    else if (!(clk & 1)) for (u16 c = 0; c < 2; c++) if (vol[c] < 15) PSG_setEnvelope(c, ++vol[c]);
    if (clk) { clk--; return; }
    clk = 7;                                                            // eight 60ths to a sixteenth note, 112 beats a minute
    const u16 bar = (step >> 4) & 7, s = step & 15, e = s >> 1; const s8 l = line[e];
    if (on) {
        if (!s) { note(3, pads[bar][0], 0); note(4, pads[bar][1], 3); }
        if (!(s & 1)) { if (l >= 0) note(0, root[bar] - 12 + l, 0); if (tune[bar][e] && (step & 128)) note(2, tune[bar][e], 0); }
        if (s != 15) note(1, arp[bar][s & 7], 0);
        if (s > 2) note(5, arp[bar][(s - 3) & 7], 2);                   // the echo, on the other side
        if ((s & 3) == 2) { PSG_setNoise(PSG_NOISE_TYPE_WHITE, PSG_NOISE_FREQ_CLOCK2); hat = 8; PSG_setEnvelope(3, hat); }
    } else {
        if (!(s & 1) && l >= 0) beep(0, root[bar] + l, 1);
        if (!(s & 1)) beep(1, arp[bar][e], 3);
    }
    step++;
}
