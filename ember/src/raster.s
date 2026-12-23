/* void raster(const u8 *stream, const u8 *zones, const u32 *mix, const u32 *base, u16 *mapA, u16 *mapB) */
/* Draws the 176 picture lines. In the gap before each line it changes up to two colours; while the line is being drawn it */
/* works out five tiles of the next frame's two tile maps. Interrupts must be off. Returns with the display off and both maps done. */
    .text
    .globl raster
    .macro GAP   /* wait for the end of this line, then write two colours */
1:  btst    #2,1(%a1)
    beq.s   1b
    .rept 2
    move.l  (%a0)+,(%a1)
    move.w  (%a0)+,(%a2)
    .endr
    .endm
    .macro TILES n
    .rept \n
    move.b  (%a3)+,%d0
    move.l  (%a4,%d0.w),%d1
    add.l   %d2,%d1
    move.w  %d1,(%a6)+
    swap    %d1
    move.w  %d1,(%a5)+
    add.l   %d3,%d2
    .endr
    .endm
    .macro NEXTROW
    lea     120(%a3),%a3
    lea     48(%a5),%a5
    lea     48(%a6),%a6
    move.l  (%sp)+,%d2
    .endm
raster:
    movem.l %d2-%d7/%a2-%a6,-(%sp)
    movem.l 48(%sp),%a0/%a3/%a4/%a5
    movem.l 64(%sp),%d4/%d5
    lea     88(%a5),%a5   /* tile numbers for each row go on the stack, last row first */
    clr.l   -(%sp)
    moveq   #21,%d0
2:  move.l  -(%a5),-(%sp)
    dbra    %d0,2b
    movea.l %d4,%a5
    movea.l %d5,%a6
    lea     0xC00004,%a1
    lea     0xC00000,%a2
    moveq   #0,%d0
    move.l  #0x00010001,%d3
    move.l  (%sp)+,%d2
3:  cmpi.b  #24,0xC00008            /* the line counter moves on at the end of line 23 */
    bne.s   3b
4:  btst    #2,1(%a1)
    beq.s   4b
    move.w  #0x8154,(%a1)   /* display on */
    TILES 1   /* long enough for the gap flag to clear */
    subq.l  #1,%a3
    subq.l  #2,%a5
    subq.l  #2,%a6
    sub.l   %d3,%d2
    moveq   #20,%d7
5:  .rept 8
    GAP
    TILES 5
    .endr
    NEXTROW
    dbra    %d7,5b
    .rept 7
    GAP
    TILES 5
    .endr
8:  btst    #2,1(%a1)
    beq.s   8b
    move.w  #0x8114,(%a1)           /* display off */
    TILES 5
    NEXTROW
    movem.l (%sp)+,%d2-%d7/%a2-%a6
    rts
