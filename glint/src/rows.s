/* void rowtrace(void): one line of the picture. Follows rowtrace() in core.c step by step; that one is the reference, this one is the speed.
   d0,d1 place on the floor or ceiling (high word: 1/8 units)  d2,d3 step  d4 distance of this line  a0 out  a1 column  a2 texture  a3 light  a4 tones  a5 jitter */
    .text
    .globl rowtrace
    .set END,0
    .set CSTEP,4
    .set GL,6
    .set SL,8
    .set TC,10
    .set CX,12
    .set CY,14
    .set KEEP,16
    .set MX,20
    .set RX,22
    .set BIAS,7936
.macro CLAMP r
    tst.w   \r
    bpl.s   1f
    moveq   #0,\r
1:  cmp.w   #255,\r
    ble.s   2f
    move.w  #255,\r
2:
.endm
.macro FILL r                       /* a6 = a patch nobody has lit yet; brightness to \r */
    movem.l %d0-%d1/%a0-%a1,-(%sp)
    move.l  %a6,-(%sp)
    jsr     fill
    addq.l  #4,%sp
    moveq   #0,\r
    move.b  %d0,\r
    movem.l (%sp)+,%d0-%d1/%a0-%a1
.endm
.macro SPOT                         /* d7 = texture + light, d6 = patch */
    swap    %d0
    swap    %d1
    move.w  %d0,%d5
    lsr.w   #5,%d5
    and.w   #63,%d5
    move.w  %d1,%d6
    add.w   %d6,%d6
    and.w   #0xFC0,%d6
    or.w    %d6,%d5
    moveq   #0,%d7
    move.b  (%a2,%d5.w),%d7
    move.w  (%a5)+,%d5
    move.w  %d1,%d6
    add.w   %d5,%d6
    add.w   %d0,%d5
    lsr.w   #8,%d5
    move.b  %d5,%d6
    moveq   #0,%d5
    move.b  (%a3,%d6.w),%d5
    cmp.b   #255,%d5
    bne.s   3f
    lea     (%a3,%d6.w),%a6
    FILL    %d5
3:  add.w   %d5,%d7
.endm
.macro WALL k go                      /* a dot on a wall. k: H or M */
    move.w  (%a1),%d5
    muls.w  SL(%sp),%d5
    add.l   %d5,%d5
    swap    %d5
.ifc \k,H
    tst.b   11(%a1)
    beq.s   9f
    cmp.w   #100,%d5
    bge.s   9f
    cmp.w   #-124,%d5
    ble.s   9f
    move.l  %d0,KEEP(%sp)           /* through the mirror: same dot, hall turned round */
    lea     12(%a1),%a1
    swap    %d0
    neg.w   %d0
    add.w   #0xB000,%d0
    swap    %d0
    move.w  MX(%sp),CX(%sp)
    subq.l  #2,%a4
    bra     \go
9:
.endif
    add.w   #143,%d5
    CLAMP   %d5
    move.l  2(%a1),%a6
    move.w  %d5,%d6
    and.w   #252,%d6
    lsl.w   #4,%d6
    moveq   #0,%d7
    move.b  (%a6,%d6.w),%d7
    cmp.w   #200,%d7
    bcc.s   6f
    move.w  (%a5)+,%d6
    asr.w   #3,%d6
    add.w   %d6,%d5
    CLAMP   %d5
    and.w   #0xE0,%d5
    lsl.w   #3,%d5
    move.l  6(%a1),%a6
    add.w   %d5,%a6
    moveq   #0,%d5
    move.b  (%a6),%d5
    cmp.b   #255,%d5
    bne.s   5f
    FILL    %d5
5:  add.w   %d5,%d7
    moveq   #0,%d5
    move.b  (%a4,%d7.w),%d5
    move.w  %d5,(%a0)+
    bra.s   8f
6:  addq.l  #2,%a5
    sub.w   #100,%d7
    moveq   #0,%d6
    move.b  10(%a1),%d6
    lsl.w   #8,%d6
    move.b  (%a4,%d7.w),%d6
    move.w  %d6,(%a0)+
8:
.endm
.macro BACK                         /* out of the mirror again */
    move.l  KEEP(%sp),%d0
    lea     -12(%a1),%a1
    move.w  RX(%sp),CX(%sp)
    addq.l  #2,%a4
.endm
.macro NEXT loop
    add.l   %d2,%d0
    add.l   %d3,%d1
    add.w   CSTEP(%sp),%a1
    cmp.l   (%sp),%a0
    bne     \loop
    bra     done
.endm

rowtrace:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    lea     -24(%sp),%sp
    lea     fr,%a6
    move.l  4(%a6),(%sp)
    move.w  40(%a6),CSTEP(%sp)
    move.w  38(%a6),GL(%sp)
    move.w  36(%a6),SL(%sp)
    move.w  34(%a6),TC(%sp)
    move.l  44(%a6),CX(%sp)
    move.w  44(%a6),RX(%sp)
    move.w  #0xB000,%d0
    sub.w   44(%a6),%d0
    move.w  %d0,MX(%sp)
    move.l  (%a6),%a0
    move.l  8(%a6),%a1
    move.l  12(%a6),%a5
    movem.l 16(%a6),%d0-%d3
    moveq   #0,%d4
    move.w  32(%a6),%d4
    lea     xtone0+2,%a4
    tst.w   48(%a6)
    bne     floor
    lea     xceil,%a2
    lea     light+128-BIAS,%a3
ceil:
    cmp.w   (%a1),%d4
    bge     cwall
    SPOT
    moveq   #0,%d5
    move.b  (%a4,%d7.w),%d5
    move.w  %d5,(%a0)+
    swap    %d0
    swap    %d1
    NEXT    ceil
cwall:
    WALL    H,mceil
    NEXT    ceil
mceil:
    cmp.w   (%a1),%d4
    bge     mcwall
    SPOT
    moveq   #0,%d5
    move.b  (%a4,%d7.w),%d5
    move.w  %d5,(%a0)+
    swap    %d1
    BACK
    NEXT    ceil
mcwall:
    WALL    M,mceil
    BACK
    NEXT    ceil

floor:
    lea     xfloor,%a2
    lea     light-BIAS,%a3
fdot:
    cmp.w   (%a1),%d4
    bge     fwall
    SPOT
    lea     swet2-BIAS,%a6
    moveq   #0,%d5
    move.b  (%a6,%d6.w),%d5
    add.w   GL(%sp),%d5
    cmp.w   #84,%d5
    bhi     fdryH
    btst    #0,%d7
    beq.s   1f
    bset    #16,%d4                 /* next to a shadow edge */
    subq.w  #1,%d7
1:  lea     xrest,%a6
    moveq   #0,%d6
    move.b  (%a6,%d5.w),%d6
    sub.w   %d6,%d7
    bpl.s   1f
    moveq   #0,%d7
1:  lea     xlin,%a6
    move.w  (%a6,%d7.w),%d7         /* what the floor itself gives */
    move.w  TC(%sp),%d6             /* now the bounced ray: ceiling or wall first? */
    move.l  %d4,-(%sp)
    cmp.w   (%a1),%d6
    bge     rwallH
    move.w  %d1,%d6
    sub.w   CY+4(%sp),%d6
    move.w  %d6,%a2
    asr.w   #2,%d6
    add.w   %a2,%d6
    add.w   %a2,%d6
    add.w   %a2,%d6
    add.w   CY+4(%sp),%d6
    move.w  %d0,%d4
    sub.w   CX+4(%sp),%d4
    move.w  %d4,%a2
    asr.w   #2,%d4
    add.w   %a2,%d4
    add.w   %a2,%d4
    add.w   %a2,%d4
    add.w   CX+4(%sp),%d4
    move.w  %d6,%a6
    move.w  %d4,%a2
    add.w   %d6,%d6
    and.w   #0xFC0,%d6
    lsr.w   #5,%d4
    and.w   #63,%d4
    or.w    %d4,%d6
    lea     xceil,%a3
    moveq   #0,%d4
    move.b  (%a3,%d6.w),%d4
    move.w  %d4,%a3
    move.w  %a6,%d6
    move.w  %a2,%d4
    lsr.w   #8,%d4
    move.b  %d4,%d6
    lea     light+128-BIAS,%a6
    add.w   %d6,%a6
rlightH:
    moveq   #0,%d6
    move.b  (%a6),%d6
    cmp.b   #255,%d6
    bne.s   1f
    FILL    %d6
1:  and.w   #254,%d6
    add.w   %a3,%d6
    sub.l   %a6,%a6
mixH:
    move.l  (%sp)+,%d4
    sub.w   %d5,%d6
    bgt.s   1f
    moveq   #0,%d6
    bra.s   2f
1:  and.w   #0xFFFE,%d6
    lea     xlin,%a2
    move.w  (%a2,%d6.w),%d6
2:  cmp.w   %d6,%d7
    ble.s   3f
    sub.l   %a6,%a6
3:  add.w   %d7,%d6
    lsr.w   #1,%d6
    lea     xmix,%a2
    moveq   #0,%d5
    move.b  (%a2,%d6.w),%d5
    add.w   %a6,%d5
    bclr    #16,%d4
    beq.s   4f
    or.w    #128,%d5
4:  move.w  %d5,(%a0)+
    lea     xfloor,%a2
    lea     light-BIAS,%a3
fnextH:
    swap    %d0
    swap    %d1
    NEXT    fdot
fdryH:
    moveq   #0,%d5
    move.b  (%a4,%d7.w),%d5
    move.w  %d5,(%a0)+
    bra.s   fnextH
rwallH:
    move.w  (%a1),%d6
    muls.w  SL+4(%sp),%d6
    add.l   %d6,%d6
    swap    %d6
    neg.w   %d6
    add.w   #367,%d6
    tst.b   11(%a1)
    beq.s   9f
    cmp.w   #19,%d6
    ble.s   9f
    cmp.w   #243,%d6
    bge.s   9f
    swap    %d0                     /* the bounced ray goes through the mirror */
    move.l  %d0,KEEP+4(%sp)
    swap    %d0
    lea     12(%a1),%a1
    neg.w   %d0
    add.w   #0xB000,%d0
    move.w  MX+4(%sp),CX+4(%sp)
    subq.l  #2,%a4
    move.w  TC+4(%sp),%d6
    bra     bounceM
9:
    CLAMP   %d6
    move.l  2(%a1),%a2
    move.w  %d6,%d4
    and.w   #252,%d4
    lsl.w   #4,%d4
    add.w   %d4,%a2
    moveq   #0,%d4
    move.b  (%a2),%d4
    cmp.w   #200,%d4
    bcc.s   rglowH
    move.w  %d4,%a3
    move.l  6(%a1),%a6
    and.w   #0xE0,%d6
    lsl.w   #3,%d6
    add.w   %d6,%a6
    bra     rlightH
rglowH:
    move.w  %d4,%d6
    sub.w   #100,%d6
    moveq   #0,%d4
    move.b  10(%a1),%d4
    lsl.w   #8,%d4
    move.w  %d4,%a6
    bra     mixH
fwall:
    WALL    H,mdot
    NEXT    fdot
mdot:
    cmp.w   (%a1),%d4
    bge     mwall
    SPOT
    lea     swet2-BIAS,%a6
    moveq   #0,%d5
    move.b  (%a6,%d6.w),%d5
    add.w   GL(%sp),%d5
    cmp.w   #84,%d5
    bhi     fdryM
    btst    #0,%d7
    beq.s   1f
    bset    #16,%d4                 /* next to a shadow edge */
    subq.w  #1,%d7
1:  lea     xrest,%a6
    moveq   #0,%d6
    move.b  (%a6,%d5.w),%d6
    sub.w   %d6,%d7
    subq.w  #2,%d7
    bpl.s   1f
    moveq   #0,%d7
1:  lea     xlin,%a6
    move.w  (%a6,%d7.w),%d7         /* what the floor itself gives */
    move.w  TC(%sp),%d6             /* now the bounced ray: ceiling or wall first? */
    move.l  %d4,-(%sp)
bounceM:
    cmp.w   (%a1),%d6
    bge     rwallM
    move.w  %d1,%d6
    sub.w   CY+4(%sp),%d6
    move.w  %d6,%a2
    asr.w   #2,%d6
    add.w   %a2,%d6
    add.w   %a2,%d6
    add.w   %a2,%d6
    add.w   CY+4(%sp),%d6
    move.w  %d0,%d4
    sub.w   CX+4(%sp),%d4
    move.w  %d4,%a2
    asr.w   #2,%d4
    add.w   %a2,%d4
    add.w   %a2,%d4
    add.w   %a2,%d4
    add.w   CX+4(%sp),%d4
    move.w  %d6,%a6
    move.w  %d4,%a2
    add.w   %d6,%d6
    and.w   #0xFC0,%d6
    lsr.w   #5,%d4
    and.w   #63,%d4
    or.w    %d4,%d6
    lea     xceil,%a3
    moveq   #0,%d4
    move.b  (%a3,%d6.w),%d4
    move.w  %d4,%a3
    move.w  %a6,%d6
    move.w  %a2,%d4
    lsr.w   #8,%d4
    move.b  %d4,%d6
    lea     light+128-BIAS,%a6
    add.w   %d6,%a6
rlightM:
    moveq   #0,%d6
    move.b  (%a6),%d6
    cmp.b   #255,%d6
    bne.s   1f
    FILL    %d6
1:  and.w   #254,%d6
    add.w   %a3,%d6
    sub.l   %a6,%a6
mixM:
    move.l  (%sp)+,%d4
    sub.w   %d5,%d6
    subq.w  #2,%d6
    bgt.s   1f
    moveq   #0,%d6
    bra.s   2f
1:  and.w   #0xFFFE,%d6
    lea     xlin,%a2
    move.w  (%a2,%d6.w),%d6
2:  cmp.w   %d6,%d7
    ble.s   3f
    sub.l   %a6,%a6
3:  add.w   %d7,%d6
    lsr.w   #1,%d6
    lea     xmix,%a2
    moveq   #0,%d5
    move.b  (%a2,%d6.w),%d5
    add.w   %a6,%d5
    bclr    #16,%d4
    beq.s   4f
    or.w    #128,%d5
4:  move.w  %d5,(%a0)+
    lea     xfloor,%a2
    lea     light-BIAS,%a3
fnextM:
    swap    %d1
    BACK
    NEXT    fdot
fdryM:
    moveq   #0,%d5
    move.b  (%a4,%d7.w),%d5
    move.w  %d5,(%a0)+
    bra.s   fnextM
rwallM:
    move.w  (%a1),%d6
    muls.w  SL+4(%sp),%d6
    add.l   %d6,%d6
    swap    %d6
    neg.w   %d6
    add.w   #367,%d6
    CLAMP   %d6
    move.l  2(%a1),%a2
    move.w  %d6,%d4
    and.w   #252,%d4
    lsl.w   #4,%d4
    add.w   %d4,%a2
    moveq   #0,%d4
    move.b  (%a2),%d4
    cmp.w   #200,%d4
    bcc.s   rglowM
    move.w  %d4,%a3
    move.l  6(%a1),%a6
    and.w   #0xE0,%d6
    lsl.w   #3,%d6
    add.w   %d6,%a6
    bra     rlightM
rglowM:
    move.w  %d4,%d6
    sub.w   #100,%d6
    moveq   #0,%d4
    move.b  10(%a1),%d4
    lsl.w   #8,%d4
    move.w  %d4,%a6
    bra     mixM
mwall:
    WALL    M,mdot
    BACK
    NEXT    fdot
done:
    lea     24(%sp),%sp
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts

/* void pack4(u16 *tiles, const u16 *upper, const u16 *lower, const u16 *dither): 32 tiles of 4x4 blocks from two lines of 64 dots */
    .globl pack4
pack4:
    movem.l %d2-%d3/%a2-%a4,-(%sp)
    movem.l 24(%sp),%a0-%a2
    move.l  36(%sp),%d3
    moveq   #31,%d2
1:
.rept 2
    moveq   #127,%d0
    and.w   (%a1)+,%d0
    lsl.w   #3,%d0
    move.l  %d3,%a3
    add.w   %d0,%a3
    moveq   #127,%d1
    and.w   (%a1)+,%d1
    lsl.w   #3,%d1
    move.l  %d3,%a4
    add.w   %d1,%a4
.rept 4
    move.w  (%a3)+,(%a0)+
    move.w  (%a4)+,(%a0)+
.endr
    exg     %a1,%a2
.endr
    dbra    %d2,1b
    movem.l (%sp)+,%d2-%d3/%a2-%a4
    rts
