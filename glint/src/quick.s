/* The moving picture's inner loops. A place in the hall is one 15-bit number: row (7 bits) and column (8 bits) of the tables in world.s.
   d0 = column fraction : row.fraction   d1 = column   d2,d3 = the same for one step. Two adds move on, two moves give the number. */
    .text
    .set BNC,0
    .set TC,2
    .set SL,4
    .set GL,6
.macro STEP
    add.l   %d2,%d0
    addx.b  %d3,%d1
.endm

/* void qceil(const QL *l): 64 dots. a1 = how far each column can see */
    .globl qceil
qceil:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    move.l  48(%sp),%a6
    movem.l (%a6),%a0-%a1
    movem.l 8(%a6),%d0-%d3
    move.w  40(%a6),%d4
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     wtone,%a4
    lea     light+64,%a5
.rept 64
    cmp.w   (%a1)+,%d4
    bge.s   2f
    move.w  %d0,%d6
    move.b  %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7         /* the ceiling's colour */
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6         /* which patch of light */
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    bsr     fillceil
1:  add.b   %d5,%d7
    move.w  (%a4,%d7.w),(%a0)+
    bra.s   3f
2:  addq.l  #2,%a0
3:  STEP
.endr
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts
fillceil:
    lea     64(%a5,%d6.w),%a6
/* light on one square of 64 units nobody has asked for yet. a6 = its first patch, answer in d5. Two rays' worth: pillars (looked up) and the ball */
    .globl qfill
qfill:
    movem.l %d0-%d3/%a0-%a1,-(%sp)
    move.l  %a6,%d0
    sub.l   #light,%d0
    move.w  %d0,%d1
    lsr.w   #8,%d1
    beq     black
    cmp.w   #57,%d1
    bcc     black
    moveq   #126,%d2
    and.w   %d0,%d2
    cmp.w   #96,%d2
    bcc     onwall
    add.w   #31,%d1
    and.w   #0xFFFE,%d1             /* row x 2 */
    move.w  %d1,%d3
    lsl.w   #5,%d3
    move.w  %d2,%d5
    lsr.w   #1,%d5
    add.w   %d5,%d3
    move.l  dark,%a0
    sub.w   #1024,%d3
    tst.b   (%a0,%d3.w)
    bne     black
    lsl.w   #2,%d1
    add.w   %d2,%d2
    add.w   %d2,%d2
    lea     lxy,%a0
    lea     lxy+352,%a1
    add.w   %d1,%a1
    add.w   %d2,%a0
    move.l  (%a0)+,%d1
    add.l   (%a1)+,%d1
    move.l  (%a0),%d2
    add.l   (%a1),%d2
    lea     fend,%a0
    tst.b   %d0
    bpl.s   1f
    lea     16(%a0),%a0
1:  add.l   (%a0)+,%d1              /* distance to the lamp squared, x 16 */
    add.l   (%a0)+,%d2              /* how far along towards the ball, x 256 */
    move.w  (%a0),%d3
shine:
    addq.l  #1,raycount
    swap    %d1
    cmp.w   #IMAX,%d1
    bcc     black
    lea     latt,%a0
    moveq   #0,%d5
    move.b  (%a0,%d1.w),%d5
    add.w   %d5,%d3                 /* nearness x angle, as logarithms */
    tst.l   %d2
    ble.s   2f
    swap    %d2
    cmp.w   corb2,%d2
    ble.s   2f                      /* nearer than the ball */
    muls.w  %d2,%d2
    swap    %d1
    lsl.l   #4,%d1
    swap    %d1
    mulu.w  corb2,%d1
    sub.l   %d1,%d2
    ble.s   2f                      /* misses it */
    lsr.l   #5,%d1
    cmp.l   %d1,%d2
    bhi     black
    sub.w   #16,%d3                 /* the soft edge: half */
2:  lea     glow,%a0
    move.b  (%a0,%d3.w),%d5
putlight:
    add.w   #256,%d0
    and.w   #0xFEFE,%d0
    lea     light-256,%a0
    moveq   #0,%d1
    move.w  %d0,%d1
    add.l   %d1,%a0
    move.b  %d5,(%a0)
    move.b  %d5,1(%a0)
    move.b  %d5,256(%a0)
    move.b  %d5,257(%a0)
    movem.l (%sp)+,%d0-%d3/%a0-%a1
    rts
black:
    moveq   #0,%d5
    move.b  glow-200,%d5
    cmp.w   #57*256,%d0
    bcs.s   putlight
    movem.l (%sp)+,%d0-%d3/%a0-%a1
    rts
onwall:                             /* which wall, how far along, how high */
    subq.w  #1,%d1
    move.w  %d1,%d3
    lsr.w   #1,%d3
    and.w   #0x1C,%d3
    move.w  %d2,%d5
    lsr.w   #3,%d5
    sub.w   #12,%d5
    add.w   %d5,%d3
    tst.b   %d0
    bpl.s   1f
    add.w   #28,%d3
1:  lsl.w   #4,%d3
    move.l  fq,%a0
    add.w   %d3,%a0
    and.w   #6,%d2
    lsr.w   #1,%d2                  /* 0..3 along */
    move.w  %d2,%d3
    tst.w   14(%a0)
    beq.s   2f
    lsl.w   #6,%d3
2:  add.w   12(%a0),%d3
    move.l  dark,%a1
    tst.b   (%a1,%d3.w)
    bne.s   black
    lsl.w   #3,%d2
    add.w   10(%a0),%d2
    lea     lxy,%a1
    add.w   %d2,%a1
    move.w  8(%a0),%d3
    and.w   #6,%d1
    lsl.w   #2,%d1
    move.l  %a1,%d5
    lea     lz,%a1
    add.w   %d1,%a1
    move.l  (%a1)+,%d1
    move.l  (%a1),%d2
    move.l  %d5,%a1
    add.l   (%a1)+,%d1
    add.l   (%a1),%d2
    add.l   (%a0)+,%d1
    add.l   (%a0),%d2
    bra     shine
    .globl qfillc
qfillc:                             /* the same for the C code */
    movem.l %d5/%a6,-(%sp)
    move.l  12(%sp),%a6
    bsr     qfill
    move.w  %d5,%d0
    movem.l (%sp)+,%d5/%a6
    rts

/* void qfloor(const QL *l): 32 pairs of dots. Each pair shares one bounced ray. pair: far.w place.w far.w wall.l light.l */
.macro FLOORDOT dry
    move.w  %d0,%d6
    move.b  %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7         /* the floor's colour */
    moveq   #0,%d5
    move.b  (%a6,%d6.w),%d5         /* how wet */
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d6
    bpl.s   1f
    bsr     fillfloor
1:  add.b   %d6,%d7
    add.w   GL(%sp),%d5             /* wet + how flat we look at it + 512 */
    cmp.w   #84+512,%d5
    bhi     \dry
    moveq   #0,%d6
    move.b  (%a6,%d5.w),%d6
    sub.w   %d6,%d7                 /* what the floor keeps of its own light, + 134 */
.endm
.macro MIX                          /* d6 = bounced light, d7 = floor's own, d5 = wet: add two lights given as logarithms */
    sub.w   %d5,%d6
    sub.w   %d6,%d7
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d7,%d6
    move.w  (%a4,%d6.w),(%a0)+
.endm
.macro BOUNCE far id                /* the bounced ray of this pair */
    move.w  TC(%sp),%d6
    cmp.w   \far(%a1),%d6
    bge.s   bwall\id
    move.w  (%a1),%d6
    move.b  (%a2,%d6.w),BNC+1(%sp)
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d6
    bpl.s   blit\id
    bsr     fillbounce
blit\id:
    and.w   #255,%d6
    add.w   BNC(%sp),%d6
    bra.s   bmix\id
bwall\id:
    move.w  \far(%a1),%d6
    muls.w  SL(%sp),%d6
    add.l   %d6,%d6
    swap    %d6
    neg.w   %d6
    add.w   #367,%d6
    add.w   %d6,%d6
    move.l  4(%a1),%a6
    move.w  (%a6,%d6.w),BNC(%sp)
    bmi     bneon\id
    lea     wv,%a6
    move.w  (%a6,%d6.w),%d6
    move.l  8(%a1),%a6
    add.w   %d6,%a6
    move.b  (%a6),%d6
    bpl.s   1f
    bsr     fillwall
1:  and.w   #255,%d6
    add.w   BNC(%sp),%d6
    lea     wwet,%a6
bmix\id:
.endm
.macro NEON back                    /* the bounced ray met a glowing strip: whichever is brighter gives the colour */
    lea     wwet,%a6
    move.w  BNC(%sp),%d6
    clr.w   BNC(%sp)
    move.w  %d6,-(%sp)
    and.w   #255,%d6
    sub.w   %d5,%d6
    sub.w   %d6,%d7
    move.w  %d7,%d5
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d7,%d6
    move.w  (%sp)+,%d7
    cmp.w   #378,%d5
    bgt.s   1f
    and.w   #0xC00,%d7
    add.w   #512,%d7
    add.w   %d7,%d6
    bclr    #0,%d6
1:  move.w  (%a4,%d6.w),(%a0)+
    bra     \back
.endm
    .globl qfloor
qfloor:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    move.l  48(%sp),%a6
    subq.l  #8,%sp
    clr.w   BNC(%sp)
    move.w  42(%a6),TC(%sp)
    move.w  44(%a6),SL(%sp)
    move.w  46(%a6),GL(%sp)
    movem.l 24(%a6),%d0-%d3
    lea     qpairs+2,%a1
    moveq   #14,%d5
.rept 32
    move.w  %d0,%d6
    move.b  %d1,%d6
    move.w  %d6,(%a1)
    add.w   %d5,%a1
    STEP
.endr
    move.l  (%a6),%a0
    lea     qpairs,%a1
    movem.l 8(%a6),%d0-%d3
    move.w  40(%a6),%d4
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     wtone,%a4
    lea     light+64,%a5
    lea     wwet,%a6
pair:
    cmp.w   (%a1)+,%d4
    bge     walleven
    FLOORDOT dryeven
    BOUNCE  -2 E
    move.w  %d6,BNC(%sp)
    MIX
    STEP
    cmp.w   2(%a1),%d4              /* second dot, the bounced light is known */
    bge     wallodd1
    FLOORDOT dryodd1
    move.w  BNC(%sp),%d6
    MIX
next1:
next:
    STEP
    lea     12(%a1),%a1
    cmp.l   #qpairs+448,%a1
    bne     pair
    addq.l  #8,%sp
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts
dryodd1:
    move.w  (%a4,%d7.w),(%a0)+
    bra     next1
wallodd1:
    addq.l  #2,%a0
    bra     next1
walleven:
    addq.l  #2,%a0
    bra.s   odd0
dryeven:
    move.w  (%a4,%d7.w),(%a0)+
odd0:
    STEP
    cmp.w   2(%a1),%d4              /* second dot, sends its own bounced ray */
    bge   wallodd0
    FLOORDOT dryodd0
    BOUNCE  2 O
    MIX
    bra     next
dryodd0:
    move.w  (%a4,%d7.w),(%a0)+
    bra     next
wallodd0:
    addq.l  #2,%a0
    bra     next
bneonE:
    NEON    odd0
bneonO:
    NEON    next
fillfloor:
    move.w  %d5,-(%sp)
    move.l  %a6,-(%sp)
    move.w  %d0,%d6
    move.b  %d1,%d6
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    lea     -64(%a5,%d6.w),%a6
    bra.s   1f
fillbounce:
    move.w  %d5,-(%sp)
    move.l  %a6,-(%sp)
    move.w  (%a1),%d6
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    lea     64(%a5,%d6.w),%a6
    bra.s   1f
fillwall:
    move.w  %d5,-(%sp)
    move.l  %a6,-(%sp)
1:  bsr     qfill
    move.w  %d5,%d6
    move.l  (%sp)+,%a6
    move.w  (%sp)+,%d5
    rts

/* void qwall(const QW *w): one column of wall. d0 = fraction : height, so two adds move down a line */
    .globl qwall
qwall:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    move.l  48(%sp),%a6
    movem.l (%a6),%d0-%d1/%d3-%d4/%a0/%a2/%a4-%a5
    lea     wv,%a3
    moveq   #0,%d2
    moveq   #0,%d5
1:  move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    lea     (%a5,%d6.w),%a6
    bsr     qfill
2:  add.w   %d5,%d7
3:  move.w  (%a4,%d7.w),(%a0)
    add.w   %d3,%a0
    add.l   %d1,%d0
    addx.w  %d2,%d0
    dbra    %d4,1b
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts
4:  and.w   #0x7FFF,%d7             /* glowing */
    bra.s   3b

/* void qpack(u16 *tiles, const u16 *upper, const u16 *lower): 32 tiles. qpackhalf: only one of the two lines of blocks */
.macro BLOCKS from
    move.w  (\from)+,%a3
    move.w  (\from)+,%a4
.rept 4
    move.w  (%a3)+,(%a0)+
    move.w  (%a4)+,(%a0)+
.endr
.endm
    .globl qpack
qpack:
    move.l  %a2,-(%sp)
    movem.l %a3-%a4,-(%sp)
    movem.l 16(%sp),%a0-%a2
.rept 32
    BLOCKS  %a1
    BLOCKS  %a2
.endr
    movem.l (%sp)+,%a3-%a4
    move.l  (%sp)+,%a2
    rts
    .globl qpackhalf
qpackhalf:
    movem.l %a3-%a4,-(%sp)
    movem.l 12(%sp),%a0-%a1
.rept 32
    BLOCKS  %a1
    lea     16(%a0),%a0
.endr
    movem.l (%sp)+,%a3-%a4
    rts
/* the grid walker. d3,d4 = place, a3 = direction in wdirs. Gives d6 = how far, d0 = where along the wall (low byte), a5 = its entry in facetab */
.macro WALK sx, sy, dx, dy
1:  cmp.w   %d1,%d0
    bcc.s   2f
    add.w   #\sx,%a4
    tst.b   (%a4)
    bne.s   3f
    add.w   4(%a3),%d0
    bra.s   1b
2:  lea     \sy(%a4),%a4
    tst.b   (%a4)
    bne.s   4f
    add.w   6(%a3),%d1
    bra.s   1b
3:  move.w  %d0,%d6                 /* hit a side facing left or right */
    muls.w  2(%a3),%d0
    lsl.l   #4,%d0
    swap    %d0
    add.w   %d4,%d0
    moveq   #\dx*8,%d5
    bra     hit
4:  move.w  %d1,%d6
    move.w  %d1,%d0
    muls.w  (%a3),%d0
    lsl.l   #4,%d0
    swap    %d0
    add.w   %d3,%d0
    moveq   #\dy*8,%d5
    bra     hit
.endm
walk:
    move.w  %d4,%d0
    lsr.w   #4,%d0
    and.w   #0xF0,%d0
    move.w  %d3,%d1
    lsr.w   #8,%d1
    add.w   %d1,%d0
    lea     wmap,%a4
    add.w   %d0,%a4
    move.w  %d3,%d0
    lsl.w   #8,%d0
    move.w  %d4,%d1
    lsl.w   #8,%d1
    tst.w   (%a3)
    bmi     6f
    not.w   %d0
    mulu.w  4(%a3),%d0
    swap    %d0
    tst.w   2(%a3)
    bmi     5f
    not.w   %d1
    mulu.w  6(%a3),%d1
    swap    %d1
    WALK    1, 16, 1, 3
5:  mulu.w  6(%a3),%d1
    swap    %d1
    WALK    1, -16, 1, 2
6:  mulu.w  4(%a3),%d0
    swap    %d0
    tst.w   2(%a3)
    bmi     7f
    not.w   %d1
    mulu.w  6(%a3),%d1
    swap    %d1
    WALK    -1, 16, 0, 3
7:  mulu.w  6(%a3),%d1
    swap    %d1
    WALK    -1, -16, 0, 2
hit:
    sub.l   #wmap,%a4
    move.w  %a4,%d1
    lsl.w   #5,%d1
    add.w   %d5,%d1
    lea     facetab,%a5
    add.w   %d1,%a5
    rts

/* void qcast(QC *c): one ray along the ground. c: x.w y.w angle.w | far.w along.w wall.l light.l */
    .globl qcast
qcast:
    movem.l %d2-%d6/%a2-%a5,-(%sp)
    move.l  40(%sp),%a2
    movem.w (%a2)+,%d3-%d5
    lsl.w   #3,%d5
    lea     wdirs,%a3
    add.w   %d5,%a3
    bsr     walk
    and.w   #255,%d0
    move.w  %d6,(%a2)+
    move.w  %d0,(%a2)+
    move.w  %d0,%d1
    and.w   #252,%d1
    lsl.w   #7,%d1
    move.l  (%a5)+,%a4
    add.w   %d1,%a4
    move.l  %a4,(%a2)+
    lsr.w   #5,%d0
    move.l  (%a5),%a4
    add.w   %d0,%a4
    move.l  %a4,(%a2)
    movem.l (%sp)+,%d2-%d6/%a2-%a5
    rts

/* void qball(const QB *b): the rays that bounce off one line of the ball. Each answer: colour family << 10 | brightness, or -1 */
    .set    BZ,18
    .set    BSIGN,20
    .set    BTILT,22
    .set    BDOOR,24
    .set    BLAZ,26
    .set    BLR,28
    .set    BLSL,30
    .set    BZF,32
    .set    BZC,34
    .set    BLOW,36
    .set    BHIGH,40
    .set    BX,44
    .set    BY,46
    .globl qball
qball:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    move.l  48(%sp),%a6
    movem.l (%a6),%a0-%a2           /* out, angle of each dot, line of wchrome */
    move.w  12(%a6),%d7             /* across the disc, x 256 */
    bra     bfast
bdot:
    move.w  %d7,%d0
    bpl.s   2f
    neg.w   %d0
2:  lsr.w   #5,%d0
    and.w   #0x1F8,%d0
    movem.w (%a2,%d0.w),%d1-%d4     /* angle, slope, tilt, bulge x 4 */
    tst.w   %d4
    beq     bmiss
    lea     ballxy,%a3
    lsr.w   #1,%d0
    movem.w (%a3,%d0.w),%d5-%d6
    movem.w (%a3,%d4.w),%d0/%d4
    neg.w   %d0
    neg.w   %d4
    tst.w   %d7
    bmi.s   3f
    sub.w   %d6,%d0
    add.w   %d5,%d4
    bra.s   4f
3:  neg.w   %d1
    add.w   %d6,%d0
    sub.w   %d5,%d4
4:  add.w   (%a1),%d1
    tst.w   BDOOR(%a6)
    beq.s   5f
    neg.w   %d0
    neg.w   %d1
    add.w   #512,%d1
5:  tst.w   BSIGN(%a6)
    bpl.s   6f
    neg.w   %d2
6:  muls.w  BTILT(%a6),%d3
    swap    %d3
    sub.w   %d3,%d2                 /* slope */
    move.w  %d0,%d3
    add.w   BX(%a6),%d3
    add.w   BY(%a6),%d4
    and.w   #1023,%d1
    move.w  %d1,%d5
    sub.w   BLAZ(%a6),%d5
    and.w   #1023,%d5
    cmp.w   BLR(%a6),%d5
    bcs     blamp                   /* might be looking at the lamp */
bgo:
    lsl.w   #3,%d1
    lea     wdirs,%a3
    add.w   %d1,%a3
    bsr     walk
    move.w  %d6,%d1
    muls.w  %d2,%d1
    cmp.l   BLOW(%a6),%d1
    blt     bfloor
    cmp.l   BHIGH(%a6),%d1
    bgt     bceil
    lsl.l   #4,%d1
    swap    %d1
    neg.w   %d1
    add.w   BZ(%a6),%d1             /* how far down the wall */
    add.w   %d1,%d1
    move.w  %d0,%d5
    and.w   #252,%d5
    lsl.w   #7,%d5
    add.w   %d1,%d5
    move.l  (%a5)+,%a4
    move.w  (%a4,%d5.w),%d5
    bmi.s   bglow
    and.w   #0xE0,%d0
    lsr.w   #5,%d0
    lea     wv,%a4
    add.w   (%a4,%d1.w),%d0
    move.l  (%a5),%a5
    add.w   %d0,%a5
blight:                             /* a5 = patch, d5 = colour */
    moveq   #0,%d0
    move.b  (%a5),%d0
    bpl.s   1f
    move.l  %a6,%a4
    move.l  %a5,%a6
    move.w  %d5,%d6
    bsr     qfill
    move.w  %d5,%d0
    move.w  %d6,%d5
    move.l  %a4,%a6
1:  add.w   %d0,%d5
    subq.w  #2,%d5
    bpl.s   bout
    moveq   #0,%d5
bout:
    move.w  %d5,(%a0)+
    tst.w   ballsave
    beq.s   bnext
    move.w  ballkey,%d0
    or.w    #0x8000,%d5
    lea     ballview,%a4
    move.w  %d5,(%a4,%d0.w)
bnext:
    add.w   16(%a6),%a1
    add.w   14(%a6),%d7
    subq.w  #1,48(%a6)
    bne     bfast
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts
bglow:
    and.w   #0x7FFF,%d5
    bra.s   bout
bfast:                              /* has a ray in this direction been followed since the ball last moved? */
    tst.w   ballsave
    beq     bdot
    move.w  %d7,%d0
    bpl.s   2f
    neg.w   %d0
2:  lsr.w   #5,%d0
    and.w   #0x1F8,%d0
    movem.w (%a2,%d0.w),%d1-%d4
    tst.w   %d4
    beq.s   bmiss
    tst.w   %d7
    bpl.s   4f
    neg.w   %d1
4:  add.w   (%a1),%d1
    tst.w   BDOOR(%a6)
    beq.s   5f
    neg.w   %d1
    add.w   #512,%d1
5:  tst.w   BSIGN(%a6)
    bpl.s   6f
    neg.w   %d2
6:  muls.w  BTILT(%a6),%d3
    swap    %d3
    sub.w   %d3,%d2
    lsl.w   #1,%d1
    and.w   #2016,%d1
    asr.w   #6,%d2
    lea     elev+512,%a3
    or.b    (%a3,%d2.w),%d1
    lea     ballview,%a4
    move.w  (%a4,%d1.w),%d5
    beq.s   7f
    and.w   #0x7FFF,%d5
    move.w  %d5,(%a0)+
    bra     bnext
7:  move.w  %d1,ballkey
    bra     bdot
bmiss:
    move.w  #-1,(%a0)+
    bra     bnext
bfloor:
    neg.w   %d2
    move.w  BZF(%a6),%d6
    lea     wfloor,%a4
    lea     light,%a5
    bra.s   1f
bceil:
    move.w  BZC(%a6),%d6
    lea     wfloor-32768,%a4
    lea     light+128,%a5
1:  lsr.w   #4,%d2
    add.w   %d2,%d2
    lea     wisl,%a2
    mulu.w  (%a2,%d2.w),%d6
    move.l  8(%a6),%a2
    swap    %d6                     /* how far along the ground */
    move.w  (%a3),%d0
    muls.w  %d6,%d0
    lsl.l   #4,%d0
    swap    %d0
    add.w   %d3,%d0
    lsr.w   #2,%d0
    and.w   #1023,%d0
    muls.w  2(%a3),%d6
    lsl.l   #4,%d6
    swap    %d6
    add.w   %d4,%d6
    lsr.w   #1,%d6
    and.w   #2046,%d6
    lea     wrow,%a3
    move.w  (%a3,%d6.w),%d6
    lea     wcol,%a3
    move.b  (%a3,%d0.w),%d6
    moveq   #0,%d5
    move.b  (%a4,%d6.w),%d5
    add.w   %d6,%d6
    lea     wpatch,%a3
    add.w   (%a3,%d6.w),%a5
    bra     blight
blamp:                              /* is the ray within a ball's width of the lamp? */
    move.w  BLR(%a6),%d6
    lsr.w   #1,%d6
    sub.w   %d6,%d5
    muls.w  %d5,%d5
    move.w  %d2,%d0
    sub.w   BLSL(%a6),%d0
    ext.l   %d0
    divs.w  #25,%d0
    cmp.w   #180,%d0
    bgt     bgo
    cmp.w   #-180,%d0
    blt     bgo
    muls.w  %d0,%d0
    add.l   %d0,%d5
    mulu.w  %d6,%d6
    cmp.l   %d6,%d5
    bcc     bgo
    move.w  #184,%d5
    bra     bout

/* void qvotes(u16 *at, const u16 *c, u16 a): colour families of 32 tiles. Nearly all tiles hold only the plain one */
    .globl qvotes
qvotes:
    movem.l %d2-%d4/%a2-%a3,-(%sp)
    movem.l 24(%sp),%a0-%a1
    move.l  32(%sp),%d2
    move.l  #0x06000600,%d3
    moveq   #31,%d4
1:  move.l  128(%a1),%d0
    or.l    (%a1)+,%d0
    and.l   %d3,%d0
    bne.s   3f
    move.w  %d2,(%a0)+
2:  addq.w  #1,%d2
    dbra    %d4,1b
    movem.l (%sp)+,%d2-%d4/%a2-%a3
    rts
3:  movem.l %a0-%a1,-(%sp)
    pea     -4(%a1)
    jsr     vote4
    addq.l  #4,%sp
    movem.l (%sp)+,%a0-%a1
    moveq   #13,%d1
    lsl.w   %d1,%d0
    or.w    %d2,%d0
    move.w  %d0,(%a0)+
    bra.s   2b

    .globl stamprow
stamprow:
    move.l  %a2,-(%sp)
    movem.l 8(%sp),%a0-%a2
    move.w  22(%sp),%d1
.rept 40
    move.w  (%a1)+,%d0
    tst.b   (%a2)+
    beq.s   1f
    move.w  %d1,%d0
1:  move.w  %d0,(%a0)+
.endr
    move.l  (%sp)+,%a2
    rts

    .section .rodata.elev,"a"
elev:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,4,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,6,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,10,12,12,12,12,12,12,12,12,12,12,12,12,12,12,14,14,14,14,14,14,14,14,14,14,14,14,14,16,16,16,16,16,16,16,16,16,16,16,16,16,18,18,18,18,18,18,18,18,18,18,18,18,18,18,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,20,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,22,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,24,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,26,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,28,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30,30
    .align 2
    .text
