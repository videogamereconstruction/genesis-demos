#ifndef CORE_H
#define CORE_H
#ifdef MAC
#include <stdint.h>
typedef int16_t s16; typedef uint16_t u16; typedef int32_t s32; typedef uint32_t u32; typedef uint8_t u8; typedef uint8_t bool; typedef int8_t s8;
#else
#include <genesis.h>
#endif
#define VW 256
#define VH 160
#define HORIZON 74
#define FOCAL 160
#define EYE 112
#define MAPW 16
#define MAPH 16
#define DOOR 2
#define DOORX (11 << 8)
#define ORB 62
#define LAMP 16
#define AMB 16
#define xtone (xtone0 + 2)
extern s16 camx, camy, orbx, orby, orbz, lampx, lampy, lampz; extern u8 cama; extern bool rays; extern u32 raycount;
extern const u8 map[MAPH][MAPW];
typedef struct { s16 t; const u8 *tex; u8 *e; u8 hue, mirror; s16 t2; const u8 *tex2; u8 *e2; u8 hue2, none; } CI;   /* one column of the view: two halves of 12 bytes, the second one behind the mirror */
typedef struct { u16 *out, *end; const CI *c; const s16 *jit; u32 px, py, dx, dy; s16 tf, tc, sl, gl, cstep, jstep, cx, cy, down; } FastRow;
extern const u8 swet2[], xfloor[], xceil[], xtone0[], xrest[], xgloss[], xmix[]; extern const u16 xlin[]; extern const s16 jitter[8][264], reach[], reachstep[], slope8[]; extern u8 light[];
void line(u16 *out, s16 y, s16 step, u16 n); void mark(void); void exactline(u16 *out, s16 y, s16 x); u8 fill(u8 *p); extern u8 coarse; void rowtrace(void); void look(void); void relight(void); void columns(s16 from, s16 step); void begin(void); void forget(void); void setexact(bool e); void span(u16 *out, s16 y, s16 x, s16 step, u16 n); void plainspan(u16 *out, s16 y, s16 x, s16 step, u16 n);
#endif
