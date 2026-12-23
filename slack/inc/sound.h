#pragma once
enum { SND_OFF, SND_DRONE, SND_LOST, SND_TRIP, SND_VOID };
void sound_init(void);
void sound_mode(u16 mode);
void sound_tick(void);                    // once per frame
void sound_snap(void);
extern u16 breath_len;                    // frames per breath, 0 = not breathing
