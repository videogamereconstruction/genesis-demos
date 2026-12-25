/* The moving picture, 64x40. Same hall, same rays; the sums are arranged so that following one is mostly looking things up.
   Beyond the mirror door lies the hall again, turned round, as if it were really there: a mirrored ray just keeps going. */
typedef struct { u16 *out; const u16 *far; u32 a0, a1, a2, a3, b0, b1, b2, b3; s16 tf, tc, sl, gl; } QL;   /* one line, for quick.s */
typedef struct { u32 v, dv, down, n; u16 *out; const u16 *tex; const u16 *tone; u8 *e; } QW;            /* one column of wall */
typedef struct { s16 far, place, far2; const u16 *tex; u8 *e; } __attribute__((packed)) Pair;
typedef struct { const u16 *tex; u8 *e; s16 t; u8 mirror; } Near;                                      /* what a column meets first */
extern const u8 wfloor[], wwet[]; extern const u16 wpatch[], wtone[], wv[], wwall[];
typedef struct { s16 x, y, az; u16 t, u; const u16 *tex; u8 *e; } __attribute__((packed)) QC;            /* one ray along the ground */
typedef struct { s16 *out, *az; const s16 *row; s16 across, step, skip, z, sign, tilt, door, laz, lr, lsl, zf, zc; s32 low, high; s16 x, y; u16 n; } __attribute__((packed)) QB;   /* one line of the ball */
extern const s16 wchrome[]; void qcast(QC *c); void qball(QB *b); s16 ballxy[65][2]; static s16 qaz[68], got[68];
void qceil(const QL *l); void qfloor(const QL *l); void qwall(const QW *w);
Pair qpairs[32]; static u16 qfar[64]; u16 *cb;                                  /* cb: 40 lines of 64 dots, each the address of its dot pattern */
#define near_ ((Near *)((u8 *)ci + 5120))                                 /* the sharp picture's column list is free while things move */
static s16 rlu, rlv, sdu, sdv; static s32 camu, camv;
static inline s32 BY(s16 a, u16 b) { u32 r = (u16)ABS(a); asm("mulu.w %1,%0" : "+d"(r) : "d"(b) : "cc"); return a < 0 ? -(s32)r : (s32)r; }   /* the compiler would call a slow 32-bit routine */
static void qwallpart(u16 i, s16 t, const u16 *tex, u8 *e, s16 k, s16 n, bool dark, u8 field)         /* n lines of a wall t away, from line k */
{
    QW w; if (field && ((k ^ field) & 1)) { k++; n--; } if (field) n = (n + 1) >> 1; if (n <= 0) return;
    const u16 dv = (u32)(u16)t * 1638 >> 8; const s32 v = (143L << 8) + (BY(k * 8 - 143, dv) >> 3);
    const u32 d = field ? (u32)dv << 1 : dv; w.v = (u32)(v & 0xFF) << 24 | (u16)(v >> 8); w.dv = (d & 0xFF) << 24 | (u16)(d >> 8); w.down = field ? 256 : 128; w.n = n - 1; w.out = cb + (k << 6) + i; w.tex = tex; w.tone = dark ? wtone - 1 : wtone; w.e = e; qwall(&w);
}
static void qcolumns(u8 field)
{
    QC s; for (u16 i = 0; i < 64; i++) { const u16 x = i * 4 + 2, az = ((cama << 2) + colaz[x]) & 1023; Near *c = &near_[i]; s.x = camx; s.y = camy; s.az = qaz[i] = az; qcast(&s);
        u16 t = (u32)s.t * colcos[x] >> 16; c->tex = s.tex; c->e = s.e; c->t = t; c->mirror = 0;
        if (s.tex >= wwall + 16384 && s.tex < wwall + 32768 && s.u > 10 && s.u < 246) { const u16 t1 = s.t; c->mirror = 1; s.x = DOORX - 1; s.y = AT(camy, dirs[az].ry, t1); s.az = (512 - az) & 1023; qcast(&s); t = (u32)(u16)(s.t + t1) * colcos[x] >> 16; }
        qfar[i] = t; Pair *p = &qpairs[i >> 1]; if (i & 1) p->far2 = t; else { p->far = t; p->tex = s.tex; p->e = s.e; }
        const u16 k = (t > 8184 ? 1023 : t >> 3) << 1; qwallpart(i, t, s.tex, s.e, wallspan[k], wallspan[k + 1], c->mirror, field); }
}
static void qbegin(void)                                                 /* directions and steps in table places instead of units */
{
    const s16 k = -3226, rx = dirx - (s16)(MUL(diry, k) >> 12), ry = diry + (s16)(MUL(dirx, k) >> 12);
    rlu = MUL(rx, 12787) >> 11; rlv = MUL(ry, 17955) >> 12; sdu = -(s16)(MUL(diry, 20460) >> 12); sdv = MUL(dirx, 28728) >> 12; camu = MUL(camx - 224, 25575) >> 3; camv = MUL(camy - 960, 17955) >> 2;
}
static void place(u32 *d, s16 t, u8 roof, u8 two)
{
    const s32 u = camu + (MUL(rlu, t) >> 3), v = camv + (MUL(rlv, t) >> 2); s32 du = MUL(sdu, t), dv = MUL(sdv, t); if (two) { du <<= 1; dv <<= 1; }
    d[0] = (u32)u << 16 | (u16)((u16)(v >> 8) + (roof ? 0x8000 : 0)); d[1] = (u16)(u >> 16); d[2] = (u32)(du >> 8) << 16 | (u16)(dv >> 16); d[3] = (u8)(du >> 24);
}
static u16 mixdot(u16 at, s16 gl, s16 v)                                 /* a floor dot in which the bounced ray met the ball */
{
    const s16 s = wwet[at] + gl; if (s > 84) return 0; u8 *p = light + wpatch[(s16)(at << 1) >> 1]; u8 e = *p; if (e & 128) e = fill(p);
    const s16 a = wfloor[at] + e + 134 - wwet[512 + s], b = v - s; s16 d = a - b + 250; if (d < 0) d = 0; else if (d > 500) d = 500; const s16 r = b + wwet[d]; return wtone[((d <= 250 ? (s16)(hue << 10) : 0) + (r < 0 ? 0 : r)) >> 1];
}
static void qobject(const Img *m, u8 field)
{
    s16 k = (m->y0 + 1) >> 2; if (k < 0) k = 0; if (m->floor && k < 18) k = 18; const s16 sc = m->scale; QB b; const u16 two = m->floor ? 2 : 1;
    b.step = (sc << 2) * two; b.skip = two << 1; b.door = m->door; b.laz = (lampaz - lampr) & 1023; b.lr = lampr << 1; b.lsl = lampsl; b.x = orbx; b.y = orby;
    for (; k < 40; k++) { const s16 y = k * 4 + 2; if (y > m->y1) break; if (field && ((k ^ field) & 1)) continue; const s16 tf = reach[y], h = half(m, y); if (m->floor ? m->t <= tf : m->t >= tf) continue;
        s16 i = (m->cx - h + 1) >> 2, e = (m->cx + h - 2) >> 2; if (i < 0) i = 0; if (e > 63) e = 63;
        if (m->door) { while (i <= e && (!near_[i].mirror || m->t >= (s16)qfar[i])) i++; while (i <= e && (!near_[e].mirror || m->t >= (s16)qfar[e])) e--; } else { while (i <= e && m->t >= near_[i].t) i++; while (i <= e && m->t >= near_[e].t) e--; }
        if (i > e) continue; const s16 tc = !m->floor ? 0 : tf > 2441 ? 8000 : (s16)((u32)(u16)tf * 53687 >> 14); if (m->floor && m->t >= tc) continue;
        const s16 dy = MUL(y - m->cy, sc) >> 8, ay = ABS(dy); if (ay > 63) continue; const u16 n = m->floor ? (e - i + 2) >> 1 : e - i + 1;
        if (m->obj) { s16 a = MUL(i * 4 + 2 - m->cx, sc) >> 6; const s16 st = b.step; a = MUL(i * 4 + 2 - m->cx, sc); for (u16 j = 0; j < n; j++, a += st) { const s16 c = a >> 8, ac = ABS(c); const u8 nz = ac > 63 ? 0 : dome[ay << 6 | ac]; const u16 v = (420 + (nz << 4)) >> 2; got[j] = nz ? vlog[v > 255 ? 255 : v] & 254 : -1; } }
        else { const s16 f = m->floor ? -1 : 1, pz = dy < 0 ? ay - (ay >> 5) : (ay >> 5) - ay, z = orbz + f * pz; b.out = got; b.az = &qaz[i]; b.row = wchrome + (ay << 8); b.across = MUL(i * 4 + 2 - m->cx, sc); b.z = 255 - z; b.sign = dy < 0 ? f : -f; b.tilt = f * slope[y] << 2; b.zf = z << 8; b.zc = (255 - z) << 8; b.low = -((s32)z << 12); b.high = (s32)(255 - z) << 12; b.n = n; raycount += n; qball(&b); }
        u16 *o = cb + (k << 6) + i; const s16 *g = got;
        if (!m->floor) for (; i <= e; i++, o++) { const s16 v = *g++; if (v < 0) continue; const Near *c = &near_[i]; if (m->door) { if (!c->mirror || m->t >= (s16)qfar[i]) continue; const s16 zz = EYE - (s16)(MUL(slope[y], c->t) >> 12); if (!INDOOR(zz)) continue; } else if (m->t >= c->t) continue; *o = wtone[v >> 1]; }
        else { u32 d[4]; place(d, tf, 0, 0); const s16 gl = xgloss[y]; s32 u = (d[1] << 16) | (d[0] >> 16), w = (s32)(u16)d[0]; const s32 du = MUL(sdu, tf) >> 8; const s16 dw = d[2]; u += MUL(i, (s16)(du >> 4)) << 4; w += MUL(i, dw);
            for (u16 j = 0; i <= e; i++, o++, j++, u += du, w += dw) { const s16 v = g[j >> 1]; if (v < 0 || tf >= (s16)qfar[i] || (m->door ? !near_[i].mirror || m->t >= (s16)qfar[i] : m->t >= near_[i].t)) continue;
                const u16 at = ((u16)w & 0x7F00) | ((u16)(u >> 16) & 255); if (wwet[at] + gl > 84) continue; hue = v >> 10; const u16 r = mixdot(at, gl, v & 1023); if (r) *o = r; } } }
}
/* the whole moving picture. field: 0 every line, 1 or 2 every other line */
void quick(u8 field)
{
    look(); qbegin(); qcolumns(field); QL l; l.a1 = 0;
    for (u16 k = field ? 2 - field : 0; k < 40; k += field ? 2 : 1) { const s16 y = k * 4 + 2, tf = reach[y]; if (tf > 6000) continue; l.out = cb + (k << 6); l.tf = tf; place(&l.a0, tf, y < HORIZON, 0);
        if (y < HORIZON) { l.far = qfar; raycount += 64; qceil(&l); }
        else { l.tc = tf > 2441 ? 8000 : (s16)((u32)(u16)tf * 53687 >> 14); l.sl = slope8[y]; l.gl = xgloss[y] + 512; place(&l.b0, l.tc, 1, 1); raycount += 96; qfloor(&l); } }
    for (u16 i = 0; i < 64; i++) { const Near *c = &near_[i]; if (!c->mirror) continue; const u16 j = (c->t > 8184 ? 1023 : c->t >> 3) << 1; const s16 k = wallspan[j], n = wallspan[j + 1]; const u16 dv = (u32)(u16)c->t * 1638 >> 8; s16 v = (143 << 6) + (s16)(BY(k * 8 - 143, dv) >> 5), a = 0, b = 0; const s16 s = dv >> 2;
        for (s16 m = n; m; m--, v += s) if (v < 20 << 6) a++; else if (v >= 243 << 6) b++; if (a) qwallpart(i, c->t, c->tex, c->e, k, a, 0, field); if (b) qwallpart(i, c->t, c->tex, c->e, k + n - b, b, 0, field); }
    for (s16 i = nimg - 1; i >= 0; i--) if (img[i].floor) qobject(&img[i], field);
    for (s16 i = nimg - 1; i >= 0; i--) if (!img[i].floor && img[i].door) qobject(&img[i], field);
    for (s16 i = nimg - 1; i >= 0; i--) if (!img[i].floor && !img[i].door) qobject(&img[i], field);
}
void unmark(void) { u32 *p = (u32 *)light; for (u16 n = sizeof light / 4; n; n--) { u32 v = *p; if (v & 0x01010101) { v = (v & 0xFEFEFEFE) | ((v >> 7) & 0x01010101); *p = v; } p++; } }

