import re,numpy as np
def grab(f,n): t=open(f).read(); m=re.search(r'\b%s((?:\[[^\]]*\])+)=\{([^}]*)\}'%n,t); return np.array([int(v) for v in m[2].split(',')])
reach=grab('src/fast.c','reach')[2::4]; gl=grab('src/fast.c','xgloss')[2::4]; sl=grab('src/fast.c','slope8')[2::4]
D=grab('src/screen.h','dither').reshape(60,4); LEV=np.round(np.linspace(0,59,32)).astype(int); near=[int(np.argmin(abs(LEV-i))) for i in range(60)]
# wtone (address of a pattern) -> half a tile name
w=open('src/world.s').read()
def words(name): i=w.index('\n%s:'%name) if '\n%s:'%name in w else w.index(name+':'); out=[]
def after(label):
    out=[]; i=w.index(label+':\n')+len(label)+2
    for l in w[i:].split('\n'):
        if l.startswith('    .word'): out+= [int(v) for v in l[9:].split(',')]
        elif out: break
    return out
i=w.index('    .globl wtone\n'); pre=[]
for l in w[:i].rstrip().split('\n')[::-1]:
    if l.startswith('    .word') and len(pre)<512: pre=[int(v) for v in l[9:].split(',')]+pre
    else: break
T=pre[-512:]+after('wtone'); n=[((t-0x800)>>9,((t-0x800)&511)>>3) for t in T]
L=[(h<<13)|(near[l]<<5) for h,l in n]; R=[(h<<13)|near[l] for h,l in n]
o='    .section .rodata.scan,"a"\n    .align 2\n'
def out(lab,v): v=[int(k)&0xFFFF for k in np.ravel(v)]; return '%s:\n'%lab+'\n'.join('    .word '+','.join(map(str,v[i:i+64])) for i in range(0,len(v),64))+'\n'
o+=out('toneL_',L[:512])+'    .globl toneL\n'+out('toneL',L[512:])+out('toneR_',R[:512])+'    .globl toneR\n'+out('toneR',R[512:])
tiles=[]
for a in range(32):
    for b in range(32):
        for y in range(4):
            pa,pb=int(D[LEV[a]][y]),int(D[LEV[b]][y]); tiles+=[pa,pb]
        tiles+=[0]*8
B=[l|r for l,r in zip(L,R)]; o+=out('toneP_',B[:512])+'    .globl toneP\n'+out('toneP',B[512:])
o+='    .globl pairs\n'+out('pairs',tiles)
az=(np.arange(256)+.5)*2*np.pi/256; tc=np.minimum(reach*53687/16384.,30000); O=[]
for j in range(4):
    for i in range(4):
        fu,fv=(i+.5)/4,(j+.5)/4
        t=np.concatenate([reach,tc[18:],[0,0]])[None,:]; u=np.floor(fu+t*np.cos(az)[:,None]/20.5).astype(int); v=np.floor(fv+t*np.sin(az)[:,None]/14.6).astype(int)
        p=v*256+u; p[:,:18]+=0x8000; p[:,40:62]+=0x8000; O.append(p&0xFFFF)
o+='    .globl offs\n'+out('offs',np.array(O)); W=[]
ws=grab('src/optab.h','wallspan')
for f in range(3):
    for j in range(1024):
        t=j*8+4; k,n=int(ws[2*j]),int(ws[2*j+1]); dv=(t*1638)>>8; v=(143<<8)+(((k*8-143)*dv)>>3); c=k; st=dv
        if f:
            if (k&1)!=f-1: v+=dv; n-=1
            n=(n+1)>>1; st=dv*2
        lg=lambda a:[(a&255)<<8,(a>>8)&0xFFFF]
        W+=[c,k,ws[2*j+1],max(n,0)]+lg(v)+lg(st)
o+='    .globl wallset\n'+out('wallset',W)
open('src/scan_t.s','w').write(o)
# the unrolled code
disp=lambda k:(k&1)*2560+(k>>1)*128
s='''    .text
    .macro PUT side d
.if \\side
    move.w  (%a4,%d7.w),%d7
    or.w    %d7,\\d(%a0)
.else
    move.w  (%a4,%d7.w),\\d(%a0)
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
'''
def body(S):
    G=S==12; P=S>=6; X=S&1; F=(S%6)>>1; ok=lambda k:F==0 or (k&1)==F-1; st=1 if F==0 else 2; up=lambda k:next((q for q in range(k,40) if ok(q)),None)
    q='' if not (P and X) else '    bra     cend%d\n'%S
    q+='    lea     ctab%d(%%pc),%%a6\n    move.l  (%%a6,%%d0.w),%%a6\n    jmp     (%%a6)\n    .align 2\nctab%d: .long '%(S,S)+','.join(['cend%d'%S]+['c%d_%d'%(S,k&~1 if G and k<6 else k) if ok(k) else ('c%d_%d'%(S,k-1) if k else 'cend%d'%S) for k in range(18)])+'\n'
    for k in range(17,-1,-1):
        if not ok(k) or (G and k<6 and k&1): continue
        q+='''c%d_%d:
    move.w  @@(%%a1),%%d6
    add.w   %%d1,%%d6
    moveq   #0,%%d7
    move.b  (%%a2,%%d6.w),%%d7
    add.w   %%d6,%%d6
    move.w  (%%a3,%%d6.w),%%d6
    move.b  64(%%a5,%%d6.w),%%d5
    bpl.s   1f
    jsr     fc
1:  add.b   %%d5,%%d7
    move.w  %%d7,%d(%%sp)
    PUT     %d %d
'''.replace('@@','%d')%(S,k,2*k,2*k,S&1,disp(k))
        if G and k<6: q=q[:q.rindex('    PUT')]+'    move.w  %%d7,%d(%%sp)\n    move.w  (%%a4,%%d7.w),%%d7\n    move.w  %%d7,%d(%%a0)\n    move.w  %%d7,%d(%%a0)\n'%(2*k+2,disp(k),disp(k+1))
    q+='''cend%d:
@TL@    move.l  80(%%sp),%%a6
    movem.l 12(%%a6),%%a2/%%a5
    lea     wv,%%a3
    move.l  30(%%a6),%%d3
    move.w  30(%%a6),%%d4
    move.l  36(%%a6),%%d0
    move.w  26(%%a6),%%d6
    add.w   %%d6,%%d6
    add.w   %%d6,%%d6
    moveq   #0,%%d2
    moveq   #0,%%d5
    move.l  40(%%a6),%%d3
    subq.w  #1,%%d4
    bmi     wend%d
    lea     wtab%d(%%pc),%%a6
    move.l  (%%a6,%%d6.w),%%a6
    jmp     (%%a6)
    .align 2
wtab%d: .long '''%(S,S,S,S)+','.join('w%d_%d'%(S,up(k)) if up(k) is not None else 'wend%d'%S for k in range(40))+'\n'
    for k in range(40):
        if not ok(k): continue
        q+='''w%d_%d:
    move.w  %%d0,%%d6
    add.w   %%d6,%%d6
    move.w  (%%a2,%%d6.w),%%d7
    bmi.s   4f
    move.w  (%%a3,%%d6.w),%%d6
    move.b  (%%a5,%%d6.w),%%d5
    bpl.s   2f
    jsr     fw
2:  add.w   %%d5,%%d7
3:  move.w  %%d7,%d(%%sp)
    PUT     %d %d
    add.l   %%d3,%%d0
    addx.w  %%d2,%%d0
    dbra    %%d4,5f
    bra     wend%d
4:  and.w   #0x7FFF,%%d7
    bra.s   3b
5:
'''%(S,k,2*k,S&1,disp(k),S)
    q+='''wend%d:
@TP@    move.l  80(%%sp),%%a6
    move.w  26(%%a6),%%d0
    add.w   28(%%a6),%%d0
    sub.w   #18,%%d0
    bpl.s   1f
    jmp     done
1:
    cmp.w   #22,%%d0
    bcs.s   1f
    jmp     done
1:
    move.w  %%d0,%%d2
    add.w   #18,%%d2
    move.w  28(%%a6),%%d3
    add.w   %%d2,%%d3               /* below this line the bounced ray clears the wall and meets the ceiling */
    add.w   %%d2,%%d2
    add.w   %%d2,%%d2
    move.l  4(%%a6),%%a1
    add.w   %%d0,%%d0
    add.w   %%d0,%%d0
    lea     wfloor,%%a2
    lea     wpatch,%%a3
    lea     light+64,%%a5
    lea     ftab%d(%%pc),%%a6
    move.l  (%%a6,%%d0.w),-(%%sp)
    lea     wwet,%%a6
    rts
    .align 2
ftab%d: .long '''%(S,S,S)+','.join('f%d_%d'%(S,k&~1 if G and k>=30 else up(k)) if up(k) is not None else 'done' for k in range(18,40))+'\n'
    for k in range(18,40):
        if not ok(k) or (G and k>=30 and k&1): continue
        T=int(min(tc[k],30000))
        q+='''f{S}_{k}:
    move.w  {O}(%a1),%d6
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
    cmp.w   #{W},%d0
    bhi     8f
    add.w   #{G},%d0
    moveq   #0,%d6
    move.b  (%a6,%d0.w),%d6
    sub.w   %d6,%d7
    cmp.w   #{k},%d3
    bgt.s   3f
    move.w  {M}(%sp),%d6
    bra.s   4f
3:  move.w  {N}(%sp,%d2.w),%d6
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
8:  PUT     {X} {D}
'''.format(O=2*k,M=2*min((q for q in range(18) if ok(q)),key=lambda q:abs(int(reach[q])-min(tc[k],30000))),N=-2-2*k-(2 if F else 0),S=S,k=k,W=84-int(gl[k]),G=int(gl[k])+512,T=T,SL=int(sl[k]),D=disp(k),X=S&1)
        if G and k>=30: q=q[:q.rindex('8:  PUT')]+'8:  move.w  (%%a4,%%d7.w),%%d7\n    move.w  %%d7,%d(%%a0)\n    move.w  %%d7,%d(%%a0)\n'%(disp(k),disp(k+1))
    return q.replace('@TL@','    lea     toneL,%a4\n' if P and not X else '').replace('@TP@','    jmp     done\n' if P and X else '    lea     toneP,%a4\n' if P else '')+'    jmp     done\n'
s+=''.join('v%d:\n'%i+body(i) for i in range(13))+'''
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
'''
open('src/scan.s','w').write(s.replace('    move.l  30(%a6),%d3\n',''))
