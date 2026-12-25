# Walls, floor, puddles and number tables -> src/tables.h and inc/palette.h
import numpy as np; from numpy import pi
r=np.random.default_rng(7); V,U=np.mgrid[0:64,0:64]
def noise(n,cells):                                     # smooth noise that repeats
    g=r.random((cells,cells)); t=np.arange(n)*cells/n; i=t.astype(int); f=t-i; f=f*f*(3-2*f); j=(i+1)%cells; a=g[i][:,i]*(1-f)+g[i][:,j]*f; b=g[j][:,i]*(1-f)+g[j][:,j]*f; return a*(1-f[:,None])+b*f[:,None]
def bevel(a,x0,x1,y0,y1,d=16): a[y0:y1,x0:x1]+=0; a[y0,x0:x1]+=d; a[y0:y1,x0]+=d*.7; a[y1-1,x0:x1]-=d*1.4; a[y1-1:y1+1,x0:x1]-=d; a[y0:y1,x1-1]-=d
grain=(noise(64,8)*.5+noise(64,16)*.3+noise(64,32)*.2-.5)
w=74+grain*46.
for y0,y1,off in ((0,13,0),(22,34,0),(34,46,16),(46,58,0)):
    for k in range(-1,3): x0=max(0,k*32+off); x1=min(64,k*32+32+off); x1>x0 and bevel(w,x0,x1,y0,y1,20); 
w[13:22]=30+grain[13:22]*20; w[13]=16; w[21]=100; w[58:]=52+grain[58:]*24; w[58]=96
w=np.clip(w,4,120); neon=w.copy(); neon[16:19]=np.array([200,255,214])[:,None]; stone=w.astype(np.uint8); neon=neon.astype(np.uint8); red=stone.copy(); red[16:19]=np.array([190,250,200])[:,None]
door=80+grain*20.; door[:3]=40; door[-3:]=40; door[:,:3]=40; door[:,-3:]=40; door[3]=115; door[:,3]=110; steel=np.clip(door+((U%16)<1)*-34+((V%16)<1)*-34+(((U%16-3)**2+(V%16-3)**2)<3)*30,4,120).astype(np.uint8)
f=64+grain*50+(noise(64,4)-.5)*20; 
for y in (0,32):
    for x in (0,32): bevel(f,x,x+32,y,y+32,13)
f=np.clip(f,6,115).astype(np.uint8); c=40+grain*24.; c[(V%32)<5]=66; c[(V%32)==5]=10; c[(V%32)==0]=90; c=np.clip(c,4,110).astype(np.uint8)
p=noise(64,8)*.6+noise(64,16)*.28+noise(64,32)*.12; p=(p-p.min())/(p.max()-p.min()); wet=np.clip((p-.36)/.13,0,1)*205+50; wet=wet.astype(np.uint8)
M=["################","################","################","################","#..........#####","#..o..o..o.#####","#..........D####","#..........D####","#..........D####","#..o..o..o.#####","#..........#####","################","################","################","################","################"]
M=np.array([[{'#':1,'o':3,'.':0,'D':2}[k] for k in l] for l in M]); 
# the hall ends at x=11: the mirror door fills the end wall
H,E,F=74,112,160; y=np.arange(160); sl=np.round((y+.5-H)/F*4096).astype(int); s=np.abs(sl)/4096
top=np.minimum((255-E)/s,30000); fl=np.minimum(E/s,30000); bo=np.where(y>=H,np.minimum((E+255)/s,30000),30000)
ang=np.degrees(np.arctan(s)); gl=np.clip(215*np.exp(-ang/22)+62,0,235)
i=np.arange(1024); d=np.sqrt(i*4096+1800.); att=np.clip(256*860/d/(1+(d/420)**1.7)*np.clip(1-(d/2040)**4,0,1),0,32000)
a=np.arange(512)*2/1023.; tone=np.clip(59*(1-np.exp(-a*3.4))**.66/(1-np.exp(-3.4))**.66,0,59); tone[0]=0
yy,xx=np.mgrid[0:64,0:64]; dome=np.sqrt(np.clip(64*64-xx*xx-yy*yy,0,None)); dome=np.where(xx*xx+yy*yy<=63*63,np.maximum(dome,1),0)
fade=np.clip(420/(1+np.arange(128)*32/1100.),30,400)
def arr(t,n,a): a=np.asarray(np.round(a),int); return 'static const %s %s%s={%s};\n'%(t,n,''.join('[%d]'%k for k in a.shape),','.join(map(str,a.ravel())))
o='/* made by art/tables.py */\n'+arr('u8','map',M).replace('static ','').replace('map[16][16]','map[MAPH][MAPW]')+arr('u8','tex_wall',np.stack([neon,steel,red]))+arr('u8','tex_floor',f)+arr('u8','tex_ceil',c)+arr('u8','wet',wet.ravel())+arr('s16','slope',sl)+arr('s16','topd',top)+arr('s16','floord',fl)+arr('s16','bounce',bo)+arr('s16','gloss',gl)+arr('s16','att',att)+arr('u8','tone',tone)+arr('u8','dome',dome.ravel())+arr('s16','fade',fade)+arr('s16','cosine',np.sin(np.arange(256)*2*pi/256)*4096)
for n in ('tex_wall','tex_floor','tex_ceil'): o=o.replace(n+'[3][64][64]',n+'[3][4096]').replace(n+'[64][64]',n+'[4096]')
by=np.array([0,8,2,10,12,4,14,6,3,11,1,9,15,7,13,5]).reshape(4,4); D=np.zeros((60,4),int)
for l in range(60):
    for yy_ in range(4): D[l,yy_]=sum(min(15,l//4+int((l&3)*4+2>by[yy_,x]))<<(12-4*x) for x in range(4))
ty,tx=np.mgrid[0:20,0:32]; order=np.argsort((np.hypot((tx-15.5)*.8,ty-9.5)+r.random((20,32))*.9).ravel(),kind='stable')
# brightness as logarithms, 16 steps to a doubling, so that light x colour is one addition
lg=lambda v,off:np.clip(np.round(16*np.log2(np.maximum(np.asarray(v,float),1))-off),0,199)
def ltex(t): t=t.astype(int); return np.where(t>=128,200+np.clip(16*np.log2(np.maximum((t&127)*3,1))+16-100,0,55),lg(t,32))
ev=lambda a:np.asarray(a,int)&~1
I=np.arange(256); lin=np.clip(2**((I-16)/16.),0,1023); lt=np.array([int(round(tone[min(511,int(v)//2)])) if v>=2 else 0 for v in lin])
sw=np.clip(np.round(-16*np.log2(wet.ravel()/256.)),0,120); sg=np.clip(np.round(-16*np.log2(np.maximum(gl,1)/256.)),0,120); sg[:H]=120; S_=np.arange(256); rest=np.clip(np.round(-16*np.log2(np.maximum(1-2**(-S_/16.),1/256.))),0,120)
o+=arr('u8','lwall',np.stack([ev(ltex(neon)),ev(ltex(steel)),ev(ltex(red))]).reshape(3,4096))+arr('u8','lfloor',ev(ltex(f)).ravel())+arr('u8','lceil',ev(ltex(c)).ravel())+arr('u8','swet',sw)+arr('u8','sgloss',sg)+arr('u8','srest',rest)+arr('u8','ltone',lt)+arr('u16','llin',lin)+arr('u8','elog',ev(lg(np.arange(256)*4+2,64)))+arr('u8','vlog',np.clip(np.round(16*np.log2(np.arange(256)*4+2))+16,0,199))+arr('u8','lfade',lg(fade,64))
W2=np.zeros((58,256),int)+120; g=np.arange(256); 
for r_ in range(58): W2[r_]=sw.reshape(64,64)[((r_+31)*2+1)&63][(g*2+1)&63]
B8=np.array([[0,32,8,40,2,34,10,42],[48,16,56,24,50,18,58,26],[12,44,4,36,14,46,6,38],[60,28,52,20,62,30,54,22],[3,35,11,43,1,33,9,41],[51,19,59,27,49,17,57,25],[15,47,7,39,13,45,5,37],[63,31,55,23,61,29,53,21]])
J=np.tile(((B8*4+2)-128)*7//8,(1,33))
flr=np.minimum(fl,3900); tpr=np.where(y>=H,flr,np.minimum(top,3900))
a_=lambda t,n,a:arr(t,n,a).replace('static ','')
open('src/fast.c','w').write('/* made by art/tables.py: numbers shared by the C and the assembly */\n#include "core.h"\n'+a_('u8','swet2',W2.ravel())+a_('s16','jitter',J)+a_('s16','reach',np.where(y>=H,np.minimum(fl,30000),top))+a_('s16','reachstep',tpr*256/160)+a_('s16','slope8',np.round((y+.5-H)/F*32768))+a_('u8','xfloor',ev(ltex(f)).ravel())+a_('u8','xceil',ev(ltex(c)).ravel())+a_('u8','xtone0',np.concatenate([[0,0],np.where(I&1,lt[I&254]|128,lt)]))+a_('u16','xlin',lin[::2])+a_('u8','xrest',ev(rest))+a_('u8','xgloss',ev(sg))+a_('u8','xmix',[tone[min(511,k)] for k in range(1024)]))
open('src/screen.h','w').write('/* made by art/tables.py */\n'+arr('u16','dither',D)+arr('u16','order',order)+arr('u8','bands',np.argsort(np.abs(np.arange(20)-9.4))))
open('src/tables.h','w').write(o)
# four colour families that get brighter at the same rate, so a wrong family in a tile is only a wrong tint
def ramp(stops):
    q=np.linspace(0,1,16); st=np.array(stops,float); return np.round(np.stack([np.interp(q,np.linspace(0,1,len(st)),st[:,k]) for k in range(3)],1)).astype(int)
R=[ramp([(0,0,0),(1,0,2),(2,1,2),(4,2,2),(6,3,1),(7,5,2),(7,7,5)]),ramp([(0,0,0),(0,1,2),(0,2,3),(0,3,4),(0,5,5),(1,7,6),(6,7,7)]),ramp([(0,0,0),(1,0,1),(3,0,1),(5,0,2),(7,0,2),(7,2,3),(7,6,6)]),ramp([(0,0,0),(1,1,2),(2,2,3),(3,3,4),(5,4,4),(7,6,4),(7,7,7)])]
for k,top in ((1,[(1,2,3),(0,3,3),(0,4,4),(0,5,5),(1,6,6),(2,7,6),(4,7,7),(7,7,7)]),(2,[(3,0,1),(4,0,1),(5,0,2),(6,0,2),(7,0,2),(7,1,3),(7,3,4),(7,6,6)])): R[k]=np.vstack([R[0][:8],top])
open('inc/palette.h','w').write('static const u16 palette[64]={%s};\n'%','.join('0x%03X'%(b<<9|g<<5|r_<<1) for P in R for r_,g,b in P)); np.save('out/pal.npy',np.array(R))
