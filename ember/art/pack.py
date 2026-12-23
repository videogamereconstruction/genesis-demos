# art/build/light.pkl -> res/light.bin, everything the ROM reads. Layout is mirrored in src/main.c
import numpy as np, pickle
from light import *
d=pickle.load(open('art/build/light.pkl','rb')); after,zone,idx=d['after'],d['zone'],d['idx']; L=len(DY)
word=lambda c:int(c[2])<<9|int(c[1])<<5|int(c[0])<<1; RW=[word(c) for c in RAMP]; addr=lambda k:(k//N*16+k%N+1)*2
FL=[word(c) for c in ([7,3,0],[7,6,1],[7,7,5],[0,0,0])]         # flame colours, last entry of each palette
def pal(cols):
    p=np.zeros(64,'>u2'); 
    for k in range(4*N): p[addr(k)//2]=cols[k]
    p[15::16]=FL; return p
# one extra column: lighting off, each surface direction in its own false colour
nc=[word(np.clip(np.round((c*np.array([1,1,.75])+1)*3.5),0,7).astype(int)) for c in d['Cn']]*4
flat=int(d['Cn'][:,2].argmax()); X=len(after)+1; st=np.zeros((X,L,K),dtype=[('c','>u4'),('v','>u2')]); st['c']=0xC0000000|addr(flat)<<16; st['v']=nc[flat]; start=np.zeros((X,L//8+1,64),'>u2')
for x in range(X-1):
    for i,l in enumerate(d['stream'][x]):
        for j,(k,v) in enumerate(l): st[x,i,j]=(0xC0000000|addr(k)<<16,RW[v])
    for j in range(L//8+1): start[x,j]=pal([RW[v] for v in after[x][min(8*j,L-1)]])
start[X-1]=pal(nc); zn=np.concatenate([zone,np.zeros((1,)+zone.shape[1:],np.uint8)])*4
yy,xx=np.mgrid[0:H,0:W]; t=[]
for par in (0,1):
    im=np.where((xx+yy)&1==par,idx,0); q=im.reshape(ROWS,8,40,8).transpose(0,2,1,3).reshape(-1,8,8); t.append((q[...,::2]<<4|q[...,1::2]).astype(np.uint8))
# flame: 8 looping frames, three one-colour layers (white core, yellow, orange), each a 32x32 sprite
fy,fx=np.mgrid[0:32,0:32]; fl=[]
for f in range(8):
    ph=f/8*2*np.pi; v=(30-fy)/30.; sway=np.clip(v,0,1)**1.4*(2.6*np.sin(ph+v*5)+1.3*np.sin(2*ph-v*8+1)); u=(fx-15.5-sway); w=np.where(v>0,9.5*np.sqrt(np.clip(v*2.4,0,1))*np.clip(1-v,0,1)**.75*(1+.13*np.sin(3*ph+v*11)),0)
    for pl,(sc,top) in ((2,(.36,.45)),(1,(.68,.74)),(0,(1.,1.))):
        ww=np.where(v<top,w*sc*np.sqrt(np.clip(1-v/top,0,1))**.5,0); m=np.abs(u)<ww; q=np.where(m,15,0).reshape(4,8,4,8).transpose(2,0,1,3).reshape(-1,8,8); fl.append((q[...,::2]<<4|q[...,1::2]).astype(np.uint8))
parts=[start.tobytes(),np.array(fl).tobytes(),st.tobytes(),zn.tobytes(),t[0].tobytes(),t[1].tobytes()]; off=0; names=['START','FLAME','STREAM','ZONES','TILES_A','TILES_B']; hdr='// made by art/pack.py\n#define COLUMNS %d\n#define R %d\n#define STARTS %d\n'%(X,R,L//8+1)
for nme,b in zip(names,parts): assert off%32==0; hdr+='#define %s %dUL\n'%(nme,off); off+=len(b); parts[names.index(nme)]=b+bytes(-len(b)%32); off+=-len(b)%32
open('res/light.bin','wb').write(b''.join(parts)); hdr+='#define SINE {'+','.join(str(int(round(127*np.sin(i*np.pi/128)))) for i in range(256))+'}\n#define LINE %d\n'%(6*K); hdr+='#define PAIRS {'+','.join('{%d,%d}'%p for p in PAIR)+'}\n'; open('inc/light.h','w').write(hdr); print('light.bin %.2f MB'%(off/2**20))
