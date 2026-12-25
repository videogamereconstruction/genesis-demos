/* ---- the playable GLINT. The picture is made of fixed directions, 256 columns to a turn (1024 dots), so turning only slides it.
   colt: how far each direction can see. doort: where it met the mirror door on the way, or 0 */
s16 colt[256], doort[256]; bool rough; extern u16 ballsave;
extern const u16 toneL[], toneR[];
static s16 wrapa(s16 a) { a &= 1023; return a > 511 ? a - 1024 : a; }
static u16 turn(s16 x, s16 y) { const s16 ax = ABS(x), ay = ABS(y); u16 g = ax >= ay ? (ax ? atn[((u32)ay << 8) / (u16)ax] : 0) : 256 - atn[((u32)ax << 8) / (u16)ay]; if (x < 0) g = 512 - g; if (y < 0) g = -g; return g & 1023; }
/* the eye, ball or lamp has moved. The ball is worked out as seen face on, so turning changes nothing */
void look3(void)
{
    const u16 g = turn(orbx - camx, orby - camy); dirx = dirs[g].rx; diry = dirs[g].ry;
    cx_ = orbx - lampx; cy_ = orby - lampy; cz_ = orbz - lampz; corb = (MUL(cx_, cx_) + MUL(cy_, cy_) + MUL(cz_, cz_) - (s32)ORB * ORB) >> 7; if (corb < 1) corb = 1; ballsetup(); lightgrid();
}
static inline void put2(u16 *c, u16 right, s16 i) { *c = right ? (*c & 0x03E0) | toneR[i] : (*c & 0x001F) | toneL[i]; }
static void image3(u8 obj, s16 ox, s16 oy, s16 oz, s16 rad, u8 floor, u8 door)
{
    const s16 x = ox - camx, y = oy - camy; const u16 g = turn(x, y); const s16 dep = (MUL(x, dirs[g].rx) + MUL(y, dirs[g].ry)) >> 12; if (dep < 60) return; const s16 r = DIV(MUL(rad, FOCAL), dep); if (r < 1) return;
    const s16 cx = wrapa(g - left - 132) + 132, cy = HORIZON + DIV(MUL(EYE - (floor ? -oz : oz), FOCAL), dep); if (cx + r < 0 || cx - r > 263 || cy - r > 159 || cy + r < 0) return;
    Img *m = &img[nimg++]; m->cx = cx; m->cy = cy; m->scale = DIV(63 * 256, r); m->x0 = cx - r; m->x1 = cx + r; m->y0 = cy - r; m->y1 = cy + r; m->t = dep; m->obj = obj; m->floor = floor; m->door = door;
}
void images(u16 l, bool door)
{
    left = l; nimg = 0; for (u8 d = 0; d <= door; d++) for (u8 f = 0; f < 2; f++) { image3(0, d ? 2 * DOORX - orbx : orbx, orby, orbz, ORB, f, d); image3(1, d ? 2 * DOORX - lampx : lampx, lampy, lampz, LAMP, f, d); }
    for (u16 i = 1; i < nimg; i++) for (u16 j = i; j && img[j].t < img[j - 1].t; j--) { const Img a = img[j]; img[j] = img[j - 1]; img[j - 1] = a; }
}
static inline bool hidden(const Img *m, u8 a) { const s16 d = doort[a]; return m->door ? !d || m->t >= colt[a] : m->t >= (d ? d : colt[a]); }
static void object3(const Img *m, u16 a0, u16 pl, const u16 (*tab)[64], u16 *now, u8 fld, s16 c0, s16 c1)
{
    s16 k = (m->y0 + 1) >> 2; if (k < 0) k = 0; if (m->floor && k < 18) k = 18; const s16 sc = m->scale; QB b; const u16 wide = m->floor || (rough && !m->obj), two = wide ? 2 : 1;
    b.step = (sc << 2) * two; b.skip = two << 1; b.door = m->door; b.laz = (lampaz - lampr) & 1023; b.lr = lampr << 1; b.lsl = lampsl; b.x = orbx; b.y = orby;
    for (; k < 40; k++) { const s16 y = k * 4 + 2; if (y > m->y1) break; if (fld && (k & 1) != fld - 1) continue; const s16 tf = reach[y], h = half(m, y); if (m->floor ? m->t <= tf : m->t >= tf) continue;
        s16 i = (m->cx - h + 1) >> 2, e = (m->cx + h - 2) >> 2; if (i < c0) i = c0; if (e > c1) e = c1; while (i <= e && hidden(m, a0 + i)) i++; while (i <= e && hidden(m, a0 + e)) e--;
        if (i > e) continue; const s16 tc = !m->floor ? 0 : tf > 2441 ? 8000 : (s16)((u32)(u16)tf * 53687 >> 14); if (m->floor && m->t >= tc) continue;
        const s16 dy = MUL(y - m->cy, sc) >> 8, ay = ABS(dy); if (ay > 63) continue; const u16 n = wide ? (e - i + 2) >> 1 : e - i + 1;
        if (m->obj) { const s16 st = b.step; s16 a = MUL(i * 4 + 2 - m->cx, sc); for (u16 j = 0; j < n; j++, a += st) { const s16 c = a >> 8, ac = ABS(c); const u8 nz = ac > 63 ? 0 : dome[ay << 6 | ac]; const u16 v = (420 + (nz << 4)) >> 2; got[j] = nz ? vlog[v > 255 ? 255 : v] & 254 : -1; } }
        else { const s16 f = m->floor ? -1 : 1, pz = dy < 0 ? ay - (ay >> 5) : (ay >> 5) - ay, z = orbz + f * pz; b.out = got; b.az = &qaz[i]; b.row = wchrome + (ay << 8); b.across = MUL(i * 4 + 2 - m->cx, sc); b.z = 255 - z; b.sign = dy < 0 ? f : -f; b.tilt = f * slope[y] << 2; b.zf = z << 8; b.zc = (255 - z) << 8; b.low = -((s32)z << 12); b.high = (s32)(255 - z) << 12; b.n = n; qball(&b); }
        u16 *const o = now + (k & 1) * 1280 + (k >> 1) * 64; const s16 *g = got; u16 a = a0 + i;
        if (!m->floor) for (u16 j = 0; i <= e; i++, a++, j++) { const s16 v = g[wide ? j >> 1 : j]; if (v < 0 || hidden(m, a)) continue; if (m->door) { const s16 zz = EYE - (s16)(MUL(slope[y], doort[a & 255]) >> 12); if (!INDOOR(zz)) continue; } put2(&o[(a >> 1) & 63], a & 1, v >> 1); }
        else { const s16 gl = xgloss[y]; for (u16 j = 0; i <= e; i++, a++, j++) { const s16 v = g[j >> 1]; if (v < 0 || tf >= colt[a & 255] || hidden(m, a)) continue; const u16 at = (tab[a & 255][k] + pl) & 0x7FFF; const s16 s = wwet[at] + gl; if (s > 84) continue;
                u8 *p = light + wpatch[at]; u8 l = *p; if (l & 128) l = fill(p); const s16 A = wfloor[at] + l + 134 - wwet[512 + s], V = v & 1023, B = V - s; s16 d = A - B + 250; if (d < 0) d = 0; else if (d > 500) d = 500; const s16 r = B + wwet[d]; put2(&o[(a >> 1) & 63], a & 1, ((d <= 250 ? (s16)(v & ~1023) : 0) + (r < 0 ? 0 : r)) >> 1); } } }
}
/* round things over the columns c0..c1 of the 66 from a0 on */
void balls3(u16 a0, u16 pl, const u16 (*tab)[64], u16 *now, u8 fld, s16 c0, s16 c1)
{
    bool door = 0; for (s16 i = c0; i <= c1; i++) { const u8 a = a0 + i; qaz[i] = (a << 2) + 2; if (doort[a]) door = 1; }
    images(a0 << 2, door); for (s8 p = 0; p < 3; p++) for (s16 i = nimg - 1; i >= 0; i--) if ((img[i].floor ? 0 : img[i].door ? 1 : 2) == p) object3(&img[i], a0, pl, tab, now, fld, c0, c1);
}
/* which of the columns from a0 on can show the ball or anything its shadow touches. lo,hi grow to hold them */
void reachof(u16 a0, s16 *lo, s16 *hi)
{
    const s16 lx = orbx - lampx, ly = orby - lampy; const u16 g = turn(lx, ly); const s16 len = (MUL(lx, dirs[g].rx) + MUL(ly, dirs[g].ry)) >> 12, w = turn(len < 80 ? 80 : len, ORB + 8);
    s16 far = 3000; const s16 low = lampz - orbz - ORB - 8; if (low > 8) { const s32 f = (s32)len * lampz / low + ORB; if (f < far) far = f; }
    s16 X[4], Y[4]; X[0] = orbx; Y[0] = orby; for (s8 i = -1; i < 2; i++) { const u16 a = (g + i * w) & 1023; QC s; s.x = lampx; s.y = lampy; s.az = a; qcast(&s); s16 d = s.t < far ? s.t : far; X[2 + i] = AT(lampx, dirs[a].rx, d); Y[2 + i] = AT(lampy, dirs[a].ry, d); }
    s16 c0 = 0; for (u16 i = 0; i < 4; i++) { const s16 x = X[i] - camx, y = Y[i] - camy; const u16 t = turn(x, y); const s16 dep = (MUL(x, dirs[t].rx) + MUL(y, dirs[t].ry)) >> 12; s16 c = wrapa(t - (a0 << 2) - 128); if (!i) c0 = c; else c = c0 + wrapa(c - c0); const s16 m = i ? 14 : 6 + DIV(MUL(ORB, FOCAL + 12), dep < 70 ? 70 : dep), l = (c + 128 - m) >> 2, h = (c + 128 + m) >> 2; if (l < *lo) *lo = l; if (h > *hi) *hi = h; }
}
/* ---- standing still: the same picture, dot by dot */
void sharpcolumns(s16 from, s16 step, s16 end)
{
    for (s16 x = from; x < end; x += step) { Seg s, q; CI *c = &ci[x]; const u16 az = (left + x) & 1023; castA(&s, camx, camy, az); meet(&s, &c->tex, &c->e); c->t = s.t; c->hue = s.mat == 3 ? 2 : 1; c->mirror = 0; c->none = 0;
        if (s.mat == DOOR && s.side == 0 && s.u > 10 && s.u < 246) { c->mirror = 1; castA(&q, DOORX - 1, AT(camy, s.ry, s.t), (512 - az) & 1023); meet(&q, &c->tex2, &c->e2); const u32 t = (u32)(u16)s.t + (u16)q.t; c->t2 = t > 30000 ? 30000 : t; c->hue2 = q.mat == 3 ? 2 : 1; } }
}
/* dots x0..x1-1 of one line (whole tiles). out is where dot 0 would go */
void sharpline(u16 *out, s16 y, s16 step, s16 x0, s16 x1)
{
    const s16 tf = reach[y], q = reachstep[y] * step, h0 = step >> 1; const u16 per = 8 / step; u16 i = x0 / step; u16 *o = out + i;
    for (s16 x = x0 + h0; x < x1; x += 8, i += per, o += per) { const s16 rx = dirs[(left + x) & 1023].rx, ry = dirs[(left + x) & 1023].ry;
        fr.out = o; fr.end = o + per; fr.c = &ci[x]; fr.jit = jitter[(step == 2 ? y >> 1 : y) & 7] + i; fr.tf = tf; fr.tc = tf > 9000 ? 30000 : tf * 3 + (tf >> 2); fr.sl = slope8[y]; fr.gl = xgloss[y]; fr.down = y >= HORIZON; fr.cstep = step * 24; fr.jstep = 2; fr.cx = camx << 3; fr.cy = camy << 3;
        fr.px = ((u32)camx << 19) + ((u32)MUL(rx, tf) << 7); fr.py = ((u32)camy << 19) + ((u32)MUL(ry, tf) << 7); fr.dx = MUL(-ry, q) >> 1; fr.dy = MUL(rx, q) >> 1; rowtrace(); }
    nrow = 0; for (u16 i = 0; i < nimg; i++) if (y >= img[i].y0 && y <= img[i].y1) row[nrow++] = &img[i];
    for (u16 i = 0; i < nrow; i++) { const Img *m = row[i]; const s16 h = half(m, y); s16 a = m->cx - h, b = m->cx + h; if (a < x0 + h0) a = x0 + h0; if (b > x1 - 1) b = x1 - 1; if (b < a) continue;
        s16 i0 = (a - h0 + step - 1) / step; const s16 i1 = (b - h0) / step; while (i0 <= i1) { u16 n = 8 - (i0 & 7); if (n > i1 - i0 + 1) n = i1 - i0 + 1; span(out + i0, y, h0 + i0 * step, step, n); i0 += n; } }
}
