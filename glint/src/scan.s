    .text
    .macro PUT side d
.if \side
    move.w  (%a4,%d7.w),%d7
    or.w    %d7,\d(%a0)
.else
    move.w  (%a4,%d7.w),\d(%a0)
.endif
    .endm
    .globl scan
/* void scan(SC *s): out off tone tex e | place far ceil first count frac v dv */
scan:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    move.l  48(%sp),%a6
    move.l  %a6,-(%sp)
    lea     -80(%sp),%sp
    movem.l (%a6),%a0-%a1/%a4
    move.w  20(%a6),%d1
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    move.w  24(%a6),%d0             /* lines of ceiling */
    move.w  %d0,%d2
    add.w   %d0,%d0
    add.w   %d0,%d0
    move.w  34(%a6),%d5
    add.w   %d5,%d5
    add.w   %d5,%d5
    lea     vtab(%pc),%a6
    move.l  (%a6,%d5.w),%a6
    jmp     (%a6)
    .align 2
vtab: .long v0,v1,v2,v3,v4,v5,v6,v7,v8,v9,v10,v11,v12
v0:
    lea     ctab0(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab0: .long cend0,c0_0,c0_1,c0_2,c0_3,c0_4,c0_5,c0_6,c0_7,c0_8,c0_9,c0_10,c0_11,c0_12,c0_13,c0_14,c0_15,c0_16,c0_17
c0_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     0 3584
c0_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     0 1024
c0_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     0 3456
c0_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     0 896
c0_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     0 3328
c0_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     0 768
c0_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     0 3200
c0_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     0 640
c0_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     0 3072
c0_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     0 512
c0_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     0 2944
c0_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     0 384
c0_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     0 2816
c0_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     0 256
c0_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     0 2688
c0_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     0 128
c0_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     0 2560
c0_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     0 0
cend0:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend0
    lea     wtab0(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab0: .long w0_0,w0_1,w0_2,w0_3,w0_4,w0_5,w0_6,w0_7,w0_8,w0_9,w0_10,w0_11,w0_12,w0_13,w0_14,w0_15,w0_16,w0_17,w0_18,w0_19,w0_20,w0_21,w0_22,w0_23,w0_24,w0_25,w0_26,w0_27,w0_28,w0_29,w0_30,w0_31,w0_32,w0_33,w0_34,w0_35,w0_36,w0_37,w0_38,w0_39
w0_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     0 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     0 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     0 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     0 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     0 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     0 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     0 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     0 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     0 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     0 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     0 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     0 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     0 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     0 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     0 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     0 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     0 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     0 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     0 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     0 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     0 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     0 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     0 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     0 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     0 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     0 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     0 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     0 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     0 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     0 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     0 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     0 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     0 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     0 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     0 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     0 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     0 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     0 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     0 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w0_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     0 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend0
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend0:
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab0(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab0: .long f0_18,f0_19,f0_20,f0_21,f0_22,f0_23,f0_24,f0_25,f0_26,f0_27,f0_28,f0_29,f0_30,f0_31,f0_32,f0_33,f0_34,f0_35,f0_36,f0_37,f0_38,f0_39
f0_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -38(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1152
f0_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3712
f0_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1280
f0_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3840
f0_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1408
f0_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3968
f0_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1536
f0_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4096
f0_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1664
f0_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4224
f0_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1792
f0_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4352
f0_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1920
f0_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4480
f0_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2048
f0_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4608
f0_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2176
f0_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4736
f0_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2304
f0_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4864
f0_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2432
f0_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4992
    jmp     done
v1:
    lea     ctab1(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab1: .long cend1,c1_0,c1_1,c1_2,c1_3,c1_4,c1_5,c1_6,c1_7,c1_8,c1_9,c1_10,c1_11,c1_12,c1_13,c1_14,c1_15,c1_16,c1_17
c1_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     1 3584
c1_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     1 1024
c1_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     1 3456
c1_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     1 896
c1_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     1 3328
c1_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     1 768
c1_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     1 3200
c1_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     1 640
c1_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     1 3072
c1_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     1 512
c1_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     1 2944
c1_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     1 384
c1_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     1 2816
c1_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     1 256
c1_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     1 2688
c1_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     1 128
c1_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     1 2560
c1_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     1 0
cend1:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend1
    lea     wtab1(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab1: .long w1_0,w1_1,w1_2,w1_3,w1_4,w1_5,w1_6,w1_7,w1_8,w1_9,w1_10,w1_11,w1_12,w1_13,w1_14,w1_15,w1_16,w1_17,w1_18,w1_19,w1_20,w1_21,w1_22,w1_23,w1_24,w1_25,w1_26,w1_27,w1_28,w1_29,w1_30,w1_31,w1_32,w1_33,w1_34,w1_35,w1_36,w1_37,w1_38,w1_39
w1_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     1 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     1 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     1 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     1 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     1 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     1 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     1 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     1 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     1 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     1 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     1 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     1 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     1 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     1 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     1 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     1 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     1 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     1 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     1 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     1 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     1 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     1 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     1 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     1 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     1 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     1 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     1 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     1 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     1 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     1 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     1 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     1 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     1 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     1 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     1 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     1 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     1 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     1 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     1 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w1_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     1 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend1
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend1:
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab1(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab1: .long f1_18,f1_19,f1_20,f1_21,f1_22,f1_23,f1_24,f1_25,f1_26,f1_27,f1_28,f1_29,f1_30,f1_31,f1_32,f1_33,f1_34,f1_35,f1_36,f1_37,f1_38,f1_39
f1_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -38(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1152
f1_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3712
f1_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1280
f1_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3840
f1_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1408
f1_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3968
f1_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1536
f1_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4096
f1_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1664
f1_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4224
f1_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1792
f1_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4352
f1_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1920
f1_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4480
f1_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2048
f1_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4608
f1_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2176
f1_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4736
f1_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2304
f1_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4864
f1_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2432
f1_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4992
    jmp     done
v2:
    lea     ctab2(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab2: .long cend2,c2_0,c2_0,c2_2,c2_2,c2_4,c2_4,c2_6,c2_6,c2_8,c2_8,c2_10,c2_10,c2_12,c2_12,c2_14,c2_14,c2_16,c2_16
c2_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     0 1024
c2_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     0 896
c2_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     0 768
c2_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     0 640
c2_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     0 512
c2_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     0 384
c2_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     0 256
c2_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     0 128
c2_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     0 0
cend2:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend2
    lea     wtab2(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab2: .long w2_0,w2_2,w2_2,w2_4,w2_4,w2_6,w2_6,w2_8,w2_8,w2_10,w2_10,w2_12,w2_12,w2_14,w2_14,w2_16,w2_16,w2_18,w2_18,w2_20,w2_20,w2_22,w2_22,w2_24,w2_24,w2_26,w2_26,w2_28,w2_28,w2_30,w2_30,w2_32,w2_32,w2_34,w2_34,w2_36,w2_36,w2_38,w2_38,wend2
w2_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     0 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     0 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     0 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     0 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     0 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     0 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     0 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     0 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     0 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     0 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     0 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     0 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     0 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     0 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     0 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     0 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     0 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     0 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     0 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w2_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     0 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend2
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend2:
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab2(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab2: .long f2_18,f2_20,f2_20,f2_22,f2_22,f2_24,f2_24,f2_26,f2_26,f2_28,f2_28,f2_30,f2_30,f2_32,f2_32,f2_34,f2_34,f2_36,f2_36,f2_38,f2_38,done
f2_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1152
f2_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1280
f2_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1408
f2_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1536
f2_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1664
f2_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1792
f2_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1920
f2_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2048
f2_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2176
f2_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2304
f2_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2432
    jmp     done
v3:
    lea     ctab3(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab3: .long cend3,c3_0,c3_0,c3_2,c3_2,c3_4,c3_4,c3_6,c3_6,c3_8,c3_8,c3_10,c3_10,c3_12,c3_12,c3_14,c3_14,c3_16,c3_16
c3_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     1 1024
c3_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     1 896
c3_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     1 768
c3_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     1 640
c3_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     1 512
c3_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     1 384
c3_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     1 256
c3_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     1 128
c3_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     1 0
cend3:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend3
    lea     wtab3(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab3: .long w3_0,w3_2,w3_2,w3_4,w3_4,w3_6,w3_6,w3_8,w3_8,w3_10,w3_10,w3_12,w3_12,w3_14,w3_14,w3_16,w3_16,w3_18,w3_18,w3_20,w3_20,w3_22,w3_22,w3_24,w3_24,w3_26,w3_26,w3_28,w3_28,w3_30,w3_30,w3_32,w3_32,w3_34,w3_34,w3_36,w3_36,w3_38,w3_38,wend3
w3_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     1 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     1 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     1 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     1 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     1 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     1 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     1 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     1 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     1 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     1 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     1 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     1 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     1 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     1 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     1 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     1 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     1 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     1 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     1 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w3_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     1 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend3
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend3:
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab3(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab3: .long f3_18,f3_20,f3_20,f3_22,f3_22,f3_24,f3_24,f3_26,f3_26,f3_28,f3_28,f3_30,f3_30,f3_32,f3_32,f3_34,f3_34,f3_36,f3_36,f3_38,f3_38,done
f3_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1152
f3_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1280
f3_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1408
f3_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1536
f3_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1664
f3_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1792
f3_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1920
f3_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2048
f3_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2176
f3_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2304
f3_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2432
    jmp     done
v4:
    lea     ctab4(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab4: .long cend4,cend4,c4_1,c4_1,c4_3,c4_3,c4_5,c4_5,c4_7,c4_7,c4_9,c4_9,c4_11,c4_11,c4_13,c4_13,c4_15,c4_15,c4_17
c4_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     0 3584
c4_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     0 3456
c4_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     0 3328
c4_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     0 3200
c4_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     0 3072
c4_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     0 2944
c4_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     0 2816
c4_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     0 2688
c4_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     0 2560
cend4:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend4
    lea     wtab4(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab4: .long w4_1,w4_1,w4_3,w4_3,w4_5,w4_5,w4_7,w4_7,w4_9,w4_9,w4_11,w4_11,w4_13,w4_13,w4_15,w4_15,w4_17,w4_17,w4_19,w4_19,w4_21,w4_21,w4_23,w4_23,w4_25,w4_25,w4_27,w4_27,w4_29,w4_29,w4_31,w4_31,w4_33,w4_33,w4_35,w4_35,w4_37,w4_37,w4_39,w4_39
w4_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     0 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     0 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     0 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     0 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     0 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     0 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     0 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     0 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     0 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     0 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     0 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     0 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     0 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     0 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     0 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     0 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     0 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     0 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     0 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w4_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     0 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend4
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend4:
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab4(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab4: .long f4_19,f4_19,f4_21,f4_21,f4_23,f4_23,f4_25,f4_25,f4_27,f4_27,f4_29,f4_29,f4_31,f4_31,f4_33,f4_33,f4_35,f4_35,f4_37,f4_37,f4_39,f4_39
f4_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3712
f4_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3840
f4_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3968
f4_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4096
f4_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4224
f4_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4352
f4_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4480
f4_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4608
f4_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4736
f4_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4864
f4_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  18(%sp),%d6
    bra.s   4f
3:  move.w  -82(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4992
    jmp     done
v5:
    lea     ctab5(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab5: .long cend5,cend5,c5_1,c5_1,c5_3,c5_3,c5_5,c5_5,c5_7,c5_7,c5_9,c5_9,c5_11,c5_11,c5_13,c5_13,c5_15,c5_15,c5_17
c5_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     1 3584
c5_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     1 3456
c5_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     1 3328
c5_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     1 3200
c5_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     1 3072
c5_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     1 2944
c5_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     1 2816
c5_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     1 2688
c5_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     1 2560
cend5:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend5
    lea     wtab5(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab5: .long w5_1,w5_1,w5_3,w5_3,w5_5,w5_5,w5_7,w5_7,w5_9,w5_9,w5_11,w5_11,w5_13,w5_13,w5_15,w5_15,w5_17,w5_17,w5_19,w5_19,w5_21,w5_21,w5_23,w5_23,w5_25,w5_25,w5_27,w5_27,w5_29,w5_29,w5_31,w5_31,w5_33,w5_33,w5_35,w5_35,w5_37,w5_37,w5_39,w5_39
w5_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     1 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     1 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     1 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     1 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     1 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     1 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     1 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     1 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     1 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     1 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     1 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     1 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     1 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     1 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     1 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     1 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     1 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     1 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     1 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w5_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     1 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend5
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend5:
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab5(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab5: .long f5_19,f5_19,f5_21,f5_21,f5_23,f5_23,f5_25,f5_25,f5_27,f5_27,f5_29,f5_29,f5_31,f5_31,f5_33,f5_33,f5_35,f5_35,f5_37,f5_37,f5_39,f5_39
f5_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3712
f5_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3840
f5_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3968
f5_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4096
f5_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4224
f5_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4352
f5_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4480
f5_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4608
f5_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4736
f5_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4864
f5_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  18(%sp),%d6
    bra.s   4f
3:  move.w  -82(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4992
    jmp     done
v6:
    lea     ctab6(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab6: .long cend6,c6_0,c6_1,c6_2,c6_3,c6_4,c6_5,c6_6,c6_7,c6_8,c6_9,c6_10,c6_11,c6_12,c6_13,c6_14,c6_15,c6_16,c6_17
c6_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     0 3584
c6_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     0 1024
c6_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     0 3456
c6_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     0 896
c6_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     0 3328
c6_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     0 768
c6_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     0 3200
c6_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     0 640
c6_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     0 3072
c6_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     0 512
c6_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     0 2944
c6_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     0 384
c6_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     0 2816
c6_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     0 256
c6_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     0 2688
c6_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     0 128
c6_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     0 2560
c6_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     0 0
cend6:
    lea     toneL,%a4
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend6
    lea     wtab6(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab6: .long w6_0,w6_1,w6_2,w6_3,w6_4,w6_5,w6_6,w6_7,w6_8,w6_9,w6_10,w6_11,w6_12,w6_13,w6_14,w6_15,w6_16,w6_17,w6_18,w6_19,w6_20,w6_21,w6_22,w6_23,w6_24,w6_25,w6_26,w6_27,w6_28,w6_29,w6_30,w6_31,w6_32,w6_33,w6_34,w6_35,w6_36,w6_37,w6_38,w6_39
w6_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     0 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     0 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     0 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     0 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     0 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     0 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     0 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     0 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     0 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     0 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     0 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     0 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     0 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     0 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     0 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     0 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     0 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     0 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     0 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     0 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     0 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     0 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     0 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     0 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     0 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     0 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     0 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     0 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     0 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     0 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     0 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     0 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     0 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     0 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     0 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     0 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     0 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     0 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     0 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w6_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     0 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend6
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend6:
    lea     toneP,%a4
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab6(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab6: .long f6_18,f6_19,f6_20,f6_21,f6_22,f6_23,f6_24,f6_25,f6_26,f6_27,f6_28,f6_29,f6_30,f6_31,f6_32,f6_33,f6_34,f6_35,f6_36,f6_37,f6_38,f6_39
f6_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -38(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1152
f6_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3712
f6_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1280
f6_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3840
f6_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1408
f6_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3968
f6_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1536
f6_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4096
f6_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1664
f6_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4224
f6_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1792
f6_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4352
f6_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1920
f6_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4480
f6_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2048
f6_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4608
f6_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2176
f6_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4736
f6_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2304
f6_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4864
f6_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2432
f6_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4992
    jmp     done
v7:
    bra     cend7
    lea     ctab7(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab7: .long cend7,c7_0,c7_1,c7_2,c7_3,c7_4,c7_5,c7_6,c7_7,c7_8,c7_9,c7_10,c7_11,c7_12,c7_13,c7_14,c7_15,c7_16,c7_17
c7_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     1 3584
c7_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     1 1024
c7_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     1 3456
c7_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     1 896
c7_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     1 3328
c7_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     1 768
c7_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     1 3200
c7_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     1 640
c7_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     1 3072
c7_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     1 512
c7_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     1 2944
c7_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     1 384
c7_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     1 2816
c7_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     1 256
c7_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     1 2688
c7_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     1 128
c7_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     1 2560
c7_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     1 0
cend7:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend7
    lea     wtab7(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab7: .long w7_0,w7_1,w7_2,w7_3,w7_4,w7_5,w7_6,w7_7,w7_8,w7_9,w7_10,w7_11,w7_12,w7_13,w7_14,w7_15,w7_16,w7_17,w7_18,w7_19,w7_20,w7_21,w7_22,w7_23,w7_24,w7_25,w7_26,w7_27,w7_28,w7_29,w7_30,w7_31,w7_32,w7_33,w7_34,w7_35,w7_36,w7_37,w7_38,w7_39
w7_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     1 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     1 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     1 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     1 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     1 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     1 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     1 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     1 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     1 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     1 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     1 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     1 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     1 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     1 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     1 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     1 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     1 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     1 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     1 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     1 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     1 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     1 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     1 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     1 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     1 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     1 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     1 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     1 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     1 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     1 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     1 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     1 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     1 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     1 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     1 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     1 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     1 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     1 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     1 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w7_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     1 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend7
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend7:
    jmp     done
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab7(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab7: .long f7_18,f7_19,f7_20,f7_21,f7_22,f7_23,f7_24,f7_25,f7_26,f7_27,f7_28,f7_29,f7_30,f7_31,f7_32,f7_33,f7_34,f7_35,f7_36,f7_37,f7_38,f7_39
f7_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -38(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1152
f7_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3712
f7_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1280
f7_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3840
f7_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1408
f7_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3968
f7_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1536
f7_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4096
f7_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1664
f7_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4224
f7_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1792
f7_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4352
f7_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1920
f7_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4480
f7_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2048
f7_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4608
f7_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2176
f7_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4736
f7_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2304
f7_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4864
f7_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2432
f7_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4992
    jmp     done
v8:
    lea     ctab8(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab8: .long cend8,c8_0,c8_0,c8_2,c8_2,c8_4,c8_4,c8_6,c8_6,c8_8,c8_8,c8_10,c8_10,c8_12,c8_12,c8_14,c8_14,c8_16,c8_16
c8_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     0 1024
c8_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     0 896
c8_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     0 768
c8_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     0 640
c8_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     0 512
c8_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     0 384
c8_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     0 256
c8_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     0 128
c8_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     0 0
cend8:
    lea     toneL,%a4
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend8
    lea     wtab8(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab8: .long w8_0,w8_2,w8_2,w8_4,w8_4,w8_6,w8_6,w8_8,w8_8,w8_10,w8_10,w8_12,w8_12,w8_14,w8_14,w8_16,w8_16,w8_18,w8_18,w8_20,w8_20,w8_22,w8_22,w8_24,w8_24,w8_26,w8_26,w8_28,w8_28,w8_30,w8_30,w8_32,w8_32,w8_34,w8_34,w8_36,w8_36,w8_38,w8_38,wend8
w8_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     0 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     0 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     0 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     0 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     0 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     0 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     0 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     0 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     0 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     0 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     0 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     0 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     0 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     0 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     0 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     0 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     0 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     0 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     0 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w8_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     0 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend8
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend8:
    lea     toneP,%a4
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab8(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab8: .long f8_18,f8_20,f8_20,f8_22,f8_22,f8_24,f8_24,f8_26,f8_26,f8_28,f8_28,f8_30,f8_30,f8_32,f8_32,f8_34,f8_34,f8_36,f8_36,f8_38,f8_38,done
f8_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1152
f8_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1280
f8_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1408
f8_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1536
f8_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1664
f8_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1792
f8_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1920
f8_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2048
f8_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2176
f8_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2304
f8_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 2432
    jmp     done
v9:
    bra     cend9
    lea     ctab9(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab9: .long cend9,c9_0,c9_0,c9_2,c9_2,c9_4,c9_4,c9_6,c9_6,c9_8,c9_8,c9_10,c9_10,c9_12,c9_12,c9_14,c9_14,c9_16,c9_16
c9_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     1 1024
c9_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     1 896
c9_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     1 768
c9_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     1 640
c9_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     1 512
c9_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     1 384
c9_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    PUT     1 256
c9_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    PUT     1 128
c9_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    PUT     1 0
cend9:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend9
    lea     wtab9(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab9: .long w9_0,w9_2,w9_2,w9_4,w9_4,w9_6,w9_6,w9_8,w9_8,w9_10,w9_10,w9_12,w9_12,w9_14,w9_14,w9_16,w9_16,w9_18,w9_18,w9_20,w9_20,w9_22,w9_22,w9_24,w9_24,w9_26,w9_26,w9_28,w9_28,w9_30,w9_30,w9_32,w9_32,w9_34,w9_34,w9_36,w9_36,w9_38,w9_38,wend9
w9_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     1 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     1 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     1 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     1 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     1 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     1 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     1 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     1 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     1 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     1 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     1 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     1 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     1 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     1 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     1 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     1 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     1 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     1 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     1 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w9_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     1 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend9
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend9:
    jmp     done
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab9(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab9: .long f9_18,f9_20,f9_20,f9_22,f9_22,f9_24,f9_24,f9_26,f9_26,f9_28,f9_28,f9_30,f9_30,f9_32,f9_32,f9_34,f9_34,f9_36,f9_36,f9_38,f9_38,done
f9_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1152
f9_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1280
f9_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1408
f9_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1536
f9_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1664
f9_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1792
f9_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -64(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 1920
f9_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -68(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2048
f9_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -72(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2176
f9_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -76(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2304
f9_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -80(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 2432
    jmp     done
v10:
    lea     ctab10(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab10: .long cend10,cend10,c10_1,c10_1,c10_3,c10_3,c10_5,c10_5,c10_7,c10_7,c10_9,c10_9,c10_11,c10_11,c10_13,c10_13,c10_15,c10_15,c10_17
c10_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     0 3584
c10_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     0 3456
c10_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     0 3328
c10_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     0 3200
c10_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     0 3072
c10_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     0 2944
c10_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     0 2816
c10_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     0 2688
c10_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     0 2560
cend10:
    lea     toneL,%a4
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend10
    lea     wtab10(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab10: .long w10_1,w10_1,w10_3,w10_3,w10_5,w10_5,w10_7,w10_7,w10_9,w10_9,w10_11,w10_11,w10_13,w10_13,w10_15,w10_15,w10_17,w10_17,w10_19,w10_19,w10_21,w10_21,w10_23,w10_23,w10_25,w10_25,w10_27,w10_27,w10_29,w10_29,w10_31,w10_31,w10_33,w10_33,w10_35,w10_35,w10_37,w10_37,w10_39,w10_39
w10_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     0 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     0 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     0 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     0 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     0 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     0 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     0 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     0 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     0 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     0 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     0 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     0 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     0 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     0 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     0 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     0 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     0 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     0 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     0 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w10_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     0 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend10
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend10:
    lea     toneP,%a4
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab10(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab10: .long f10_19,f10_19,f10_21,f10_21,f10_23,f10_23,f10_25,f10_25,f10_27,f10_27,f10_29,f10_29,f10_31,f10_31,f10_33,f10_33,f10_35,f10_35,f10_37,f10_37,f10_39,f10_39
f10_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3712
f10_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3840
f10_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3968
f10_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4096
f10_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4224
f10_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4352
f10_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4480
f10_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4608
f10_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4736
f10_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4864
f10_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  18(%sp),%d6
    bra.s   4f
3:  move.w  -82(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4992
    jmp     done
v11:
    bra     cend11
    lea     ctab11(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab11: .long cend11,cend11,c11_1,c11_1,c11_3,c11_3,c11_5,c11_5,c11_7,c11_7,c11_9,c11_9,c11_11,c11_11,c11_13,c11_13,c11_15,c11_15,c11_17
c11_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     1 3584
c11_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     1 3456
c11_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     1 3328
c11_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     1 3200
c11_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     1 3072
c11_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     1 2944
c11_5:
    move.w  10(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,10(%sp)
    PUT     1 2816
c11_3:
    move.w  6(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,6(%sp)
    PUT     1 2688
c11_1:
    move.w  2(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,2(%sp)
    PUT     1 2560
cend11:
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend11
    lea     wtab11(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab11: .long w11_1,w11_1,w11_3,w11_3,w11_5,w11_5,w11_7,w11_7,w11_9,w11_9,w11_11,w11_11,w11_13,w11_13,w11_15,w11_15,w11_17,w11_17,w11_19,w11_19,w11_21,w11_21,w11_23,w11_23,w11_25,w11_25,w11_27,w11_27,w11_29,w11_29,w11_31,w11_31,w11_33,w11_33,w11_35,w11_35,w11_37,w11_37,w11_39,w11_39
w11_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     1 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     1 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     1 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     1 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     1 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     1 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     1 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     1 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     1 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     1 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     1 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     1 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     1 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     1 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     1 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     1 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     1 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     1 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     1 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w11_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     1 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend11
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend11:
    jmp     done
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab11(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab11: .long f11_19,f11_19,f11_21,f11_21,f11_23,f11_23,f11_25,f11_25,f11_27,f11_27,f11_29,f11_29,f11_31,f11_31,f11_33,f11_33,f11_35,f11_35,f11_37,f11_37,f11_39,f11_39
f11_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3712
f11_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3840
f11_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 3968
f11_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4096
f11_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4224
f11_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4352
f11_31:
    move.w  62(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #31,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4480
f11_33:
    move.w  66(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #33,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4608
f11_35:
    move.w  70(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #35,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4736
f11_37:
    move.w  74(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #37,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4864
f11_39:
    move.w  78(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #39,%d3
    bgt.s   3f
    move.w  18(%sp),%d6
    bra.s   4f
3:  move.w  -82(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     1 4992
    jmp     done
v12:
    lea     ctab12(%pc),%a6
    move.l  (%a6,%d0.w),%a6
    jmp     (%a6)
    .align 2
ctab12: .long cend12,c12_0,c12_0,c12_2,c12_2,c12_4,c12_4,c12_6,c12_7,c12_8,c12_9,c12_10,c12_11,c12_12,c12_13,c12_14,c12_15,c12_16,c12_17
c12_17:
    move.w  34(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,34(%sp)
    PUT     0 3584
c12_16:
    move.w  32(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,32(%sp)
    PUT     0 1024
c12_15:
    move.w  30(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,30(%sp)
    PUT     0 3456
c12_14:
    move.w  28(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,28(%sp)
    PUT     0 896
c12_13:
    move.w  26(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,26(%sp)
    PUT     0 3328
c12_12:
    move.w  24(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,24(%sp)
    PUT     0 768
c12_11:
    move.w  22(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,22(%sp)
    PUT     0 3200
c12_10:
    move.w  20(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,20(%sp)
    PUT     0 640
c12_9:
    move.w  18(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,18(%sp)
    PUT     0 3072
c12_8:
    move.w  16(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,16(%sp)
    PUT     0 512
c12_7:
    move.w  14(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,14(%sp)
    PUT     0 2944
c12_6:
    move.w  12(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,12(%sp)
    PUT     0 384
c12_4:
    move.w  8(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,8(%sp)
    move.w  %d7,10(%sp)
    move.w  (%a4,%d7.w),%d7
    move.w  %d7,256(%a0)
    move.w  %d7,2816(%a0)
c12_2:
    move.w  4(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,4(%sp)
    move.w  %d7,6(%sp)
    move.w  (%a4,%d7.w),%d7
    move.w  %d7,128(%a0)
    move.w  %d7,2688(%a0)
c12_0:
    move.w  0(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %d5,%d7
    move.w  %d7,0(%sp)
    move.w  %d7,2(%sp)
    move.w  (%a4,%d7.w),%d7
    move.w  %d7,0(%a0)
    move.w  %d7,2560(%a0)
cend12:
    lea     toneL,%a4
    move.l  80(%sp),%a6
    movem.l 12(%a6),%a2/%a5
    lea     wv,%a3
    move.w  30(%a6),%d4
    move.l  36(%a6),%d0
    move.w  26(%a6),%d6
    add.w   %d6,%d6
    add.w   %d6,%d6
    moveq   #0,%d2
    moveq   #0,%d5
    move.l  40(%a6),%d3
    subq.w  #1,%d4
    bmi     wend12
    lea     wtab12(%pc),%a6
    move.l  (%a6,%d6.w),%a6
    jmp     (%a6)
    .align 2
wtab12: .long w12_0,w12_1,w12_2,w12_3,w12_4,w12_5,w12_6,w12_7,w12_8,w12_9,w12_10,w12_11,w12_12,w12_13,w12_14,w12_15,w12_16,w12_17,w12_18,w12_19,w12_20,w12_21,w12_22,w12_23,w12_24,w12_25,w12_26,w12_27,w12_28,w12_29,w12_30,w12_31,w12_32,w12_33,w12_34,w12_35,w12_36,w12_37,w12_38,w12_39
w12_0:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,0(%sp)
    PUT     0 0
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_1:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,2(%sp)
    PUT     0 2560
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_2:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,4(%sp)
    PUT     0 128
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_3:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,6(%sp)
    PUT     0 2688
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_4:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,8(%sp)
    PUT     0 256
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_5:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,10(%sp)
    PUT     0 2816
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_6:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,12(%sp)
    PUT     0 384
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_7:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,14(%sp)
    PUT     0 2944
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_8:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,16(%sp)
    PUT     0 512
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_9:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,18(%sp)
    PUT     0 3072
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_10:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,20(%sp)
    PUT     0 640
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_11:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,22(%sp)
    PUT     0 3200
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_12:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,24(%sp)
    PUT     0 768
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_13:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,26(%sp)
    PUT     0 3328
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_14:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,28(%sp)
    PUT     0 896
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_15:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,30(%sp)
    PUT     0 3456
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_16:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,32(%sp)
    PUT     0 1024
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_17:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,34(%sp)
    PUT     0 3584
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_18:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,36(%sp)
    PUT     0 1152
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_19:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,38(%sp)
    PUT     0 3712
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_20:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,40(%sp)
    PUT     0 1280
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_21:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,42(%sp)
    PUT     0 3840
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_22:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,44(%sp)
    PUT     0 1408
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_23:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,46(%sp)
    PUT     0 3968
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_24:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,48(%sp)
    PUT     0 1536
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_25:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,50(%sp)
    PUT     0 4096
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_26:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,52(%sp)
    PUT     0 1664
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_27:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,54(%sp)
    PUT     0 4224
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_28:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,56(%sp)
    PUT     0 1792
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_29:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,58(%sp)
    PUT     0 4352
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_30:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,60(%sp)
    PUT     0 1920
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_31:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,62(%sp)
    PUT     0 4480
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_32:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,64(%sp)
    PUT     0 2048
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_33:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,66(%sp)
    PUT     0 4608
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_34:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,68(%sp)
    PUT     0 2176
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_35:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,70(%sp)
    PUT     0 4736
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_36:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,72(%sp)
    PUT     0 2304
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_37:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,74(%sp)
    PUT     0 4864
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_38:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,76(%sp)
    PUT     0 2432
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
w12_39:
    move.w  %d0,%d6
    add.w   %d6,%d6
    move.w  (%a2,%d6.w),%d7
    bmi.s   4f
    move.w  (%a3,%d6.w),%d6
    move.b  (%a5,%d6.w),%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %d5,%d7
3:  move.w  %d7,78(%sp)
    PUT     0 4992
    add.l   %d3,%d0
    addx.w  %d2,%d0
    dbra    %d4,5f
    bra     wend12
4:  and.w   #0x7FFF,%d7
    bra.s   3b
5:
wend12:
    lea     toneP,%a4
    move.l  80(%sp),%a6
    move.w  26(%a6),%d0
    add.w   28(%a6),%d0
    sub.w   #18,%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %d0,%d2
    add.w   #18,%d2
    move.w  28(%a6),%d3
    add.w   %d2,%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %d2,%d2
    add.w   %d2,%d2
    move.l  4(%a6),%a1
    add.w   %d0,%d0
    add.w   %d0,%d0
    lea     wfloor,%a2
    lea     wpatch,%a3
    lea     light+64,%a5
    lea     ftab12(%pc),%a6
    move.l  (%a6,%d0.w),-(%sp)
    lea     wwet,%a6
    rts
    .align 2
ftab12: .long f12_18,f12_19,f12_20,f12_21,f12_22,f12_23,f12_24,f12_25,f12_26,f12_27,f12_28,f12_29,f12_30,f12_30,f12_32,f12_32,f12_34,f12_34,f12_36,f12_36,f12_38,f12_38
f12_18:
    move.w  36(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #18,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -38(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1152
f12_19:
    move.w  38(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #19,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -40(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3712
f12_20:
    move.w  40(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #20,%d3
    bgt.s   3f
    move.w  34(%sp),%d6
    bra.s   4f
3:  move.w  -42(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1280
f12_21:
    move.w  42(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #21,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -44(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3840
f12_22:
    move.w  44(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #82,%d0
    bhi     8f
    add.w   #514,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #22,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -46(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1408
f12_23:
    move.w  46(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #23,%d3
    bgt.s   3f
    move.w  32(%sp),%d6
    bra.s   4f
3:  move.w  -48(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 3968
f12_24:
    move.w  48(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #80,%d0
    bhi     8f
    add.w   #516,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #24,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -50(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1536
f12_25:
    move.w  50(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #25,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -52(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4096
f12_26:
    move.w  52(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #78,%d0
    bhi     8f
    add.w   #518,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #26,%d3
    bgt.s   3f
    move.w  30(%sp),%d6
    bra.s   4f
3:  move.w  -54(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1664
f12_27:
    move.w  54(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #27,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -56(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4224
f12_28:
    move.w  56(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #76,%d0
    bhi     8f
    add.w   #520,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #28,%d3
    bgt.s   3f
    move.w  28(%sp),%d6
    bra.s   4f
3:  move.w  -58(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 1792
f12_29:
    move.w  58(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #29,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -60(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  PUT     0 4352
f12_30:
    move.w  60(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #74,%d0
    bhi     8f
    add.w   #522,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #30,%d3
    bgt.s   3f
    move.w  26(%sp),%d6
    bra.s   4f
3:  move.w  -62(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  move.w  (%a4,%d7.w),%d7
    move.w  %d7,1920(%a0)
    move.w  %d7,4480(%a0)
f12_32:
    move.w  64(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #72,%d0
    bhi     8f
    add.w   #524,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #32,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -66(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  move.w  (%a4,%d7.w),%d7
    move.w  %d7,2048(%a0)
    move.w  %d7,4608(%a0)
f12_34:
    move.w  68(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #34,%d3
    bgt.s   3f
    move.w  24(%sp),%d6
    bra.s   4f
3:  move.w  -70(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  move.w  (%a4,%d7.w),%d7
    move.w  %d7,2176(%a0)
    move.w  %d7,4736(%a0)
f12_36:
    move.w  72(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #70,%d0
    bhi     8f
    add.w   #526,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #36,%d3
    bgt.s   3f
    move.w  22(%sp),%d6
    bra.s   4f
3:  move.w  -74(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  move.w  (%a4,%d7.w),%d7
    move.w  %d7,2304(%a0)
    move.w  %d7,4864(%a0)
f12_38:
    move.w  76(%a1),%d6
    add.w   %d1,%d6
    moveq   #0,%d7
    move.b  (%a2,%d6.w),%d7
    moveq   #0,%d0
    move.b  (%a6,%d6.w),%d0
    add.w   %d6,%d6
    move.w  (%a3,%d6.w),%d6
    move.b  -64(%a5,%d6.w),%d5
    bpl.s   1f
    jsr     ff
1:  add.b   %d5,%d7
    cmp.w   #68,%d0
    bhi     8f
    add.w   #528,%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #38,%d3
    bgt.s   3f
    move.w  20(%sp),%d6
    bra.s   4f
3:  move.w  -78(%sp,%d2.w),%d6
4:  sub.w   %d0,%d6
    sub.w   %d6,%d7
    cmp.w   #-300,%d7
    blt.s   6f
    move.b  -128(%a6,%d7.w),%d7
    and.w   #255,%d7
    add.w   %d6,%d7
    bra.s   8f
6:  move.w  %d6,%d7                 /* a glowing strip gives the colour */
    add.w   #512,%d7
    bclr    #0,%d7
8:  move.w  (%a4,%d7.w),%d7
    move.w  %d7,2432(%a0)
    move.w  %d7,4992(%a0)
    jmp     done

done:
    lea     84(%sp),%sp
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts
fc: lea     64(%a5,%d6.w),%a6
    jsr     qfill
    rts
ff: lea     -64(%a5,%d6.w),%a6
    jsr     qfill
    lea     wwet,%a6
    rts
fw: lea     (%a5,%d6.w),%a6
    jsr     qfill
    and.w   #255,%d5
    rts
