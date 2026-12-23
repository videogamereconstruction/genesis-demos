"""Turn renders into Genesis tiles, and build the polar lookup tables used by the live trip generator."""
import glob, math, os
import numpy as np
from PIL import Image
here=os.path.dirname(os.path.abspath(__file__)); B=here+'/build/'; RES=here+'/../res/'; INC=here+'/../inc/'
bay=np.array([[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]])/16-.47
rng=np.random.default_rng(5)
def tiles(i): H,W=i.shape; return i.reshape(H//8,8,W//8,8).transpose(0,2,1,3).reshape(-1,8,8)
def tb(t): return ((t[...,0::2]<<4)|t[...,1::2]).astype(np.uint8).tobytes()
def quant(rgb,a,n,seed,amp=16):
    """k-means to n colours, ordered dither, 0 = transparent"""
    r=np.random.default_rng(seed); px=rgb[a]; px=px[r.choice(len(px),min(len(px),30000),False)]; w=1+(px.max(1)-px.min(1))/50
    c=[px[0]]
    for _ in range(n-1):
        d=np.min([((px-k)**2).sum(1) for k in c],0)*w; c.append(px[r.choice(len(px),p=d/d.sum())])
    c=np.array(c)
    for _ in range(30):
        l=((px[:,None]-c[None])**2).sum(2).argmin(1)
        for k in range(n):
            if (l==k).any(): c[k]=(px[l==k]*w[l==k,None]).sum(0)/w[l==k].sum()
    c=np.round(c/255*7)*255/7; H,W=a.shape[-2:]; D=np.tile(bay,(H//4,W//4))[...,None]*amp
    out=np.where(a,((((rgb+D)[...,None,:]-c)**2).sum(-1).argmin(-1)+1),0); return out,c
def md(c): v=np.clip(np.round(np.array(c)/255*7),0,7).astype(int); return (v[...,2]<<9)|(v[...,1]<<5)|(v[...,0]<<1)
# spaceman: 32 frames, each four 32x32 sprites (column-major tiles)
man=np.concatenate([np.fromfile(f,np.uint8).reshape(-1,64,64,4) for f in sorted(glob.glob(B+'man*.raw'))])
mi,mc=quant(man[...,:3].astype(float),man[...,3]>0,15,1)
def spr(i): return b''.join(tb(i[y:y+32,x+c:x+c+8].reshape(4,8,8)) for y in (0,32) for x in (0,32) for c in (0,8,16,24))
open(RES+'man.bin','wb').write(b''.join(spr(f) for f in mi))
# station
st=np.fromfile(B+'station.raw',np.uint8).reshape(224,152,4)[:192]; si,sc=quant(st[...,:3].astype(float),st[...,3]>0,15,2)
# planet limb, 320x80
def noise(x,y,s):
    R=np.random.default_rng(s).random((256,256)); i=np.floor(x).astype(int); j=np.floor(y).astype(int); u=x-i; v=y-j; u=u*u*(3-2*u); v=v*v*(3-2*v)
    f=lambda a,b:R[(j+b)%256,(i+a)%256]; return (f(0,0)*(1-u)+f(1,0)*u)*(1-v)+(f(0,1)*(1-u)+f(1,1)*u)*v
y,x=np.mgrid[0:80,0:320].astype(float); CX,CY,R=215,452,430; d=R-np.hypot(x-CX,y-CY)
ux,uy=(x-CX)/R,(y-CY)/R; uz=np.sqrt(np.clip(1-ux**2-uy**2,0.0004,1)); lon=ux/(uz+.25)*9; lat=uy/(uz+.25)*9
n=sum(noise(lon*2**k+k*9,lat*2**k,k)/2**k for k in range(5))/1.94; c=sum(noise(lon*1.3*2**k+n*2,lat*2.6*2**k,20+k)/2**k for k in range(5))/1.94
land=np.clip((n-.52)*14,0,1)[...,None]; cl=np.clip((c-.5)*5,0,1)[...,None]
col=np.array([16,58,120])*(1-land)+np.array([120,104,60])*land; col=col*(1-cl)+np.array([225,235,245])*cl
sun=np.clip(.25+1.0*(x/320)+.1,0,1.15)[...,None]; col=col*sun; at=np.exp(-np.clip(d,0,None)/11)[...,None]; col=col*(1-at*.8)+np.array([110,190,255])*at*.8*sun
glow=np.clip(1+d/9,0,1)[...,None]*np.array([70,140,240])*sun; pl=np.where((d>0)[...,None],col,glow)
pi,pc=quant(pl,(d>-9+9*np.tile(bay,(20,80))),15,3,26)
uq={bytes(32):0}; od=[bytes(32)]
def ded(img):
    m=[]
    for t in tiles(img):
        k=tb(t)
        if k not in uq: uq[k]=len(od); od.append(k)
        m.append(uq[k])
    return m
sm=ded(si); pm=ded(pi)
# stars (PAL3: 15 white, 14 blue-grey, 13 dim) and small parts
def tile(rows): return np.array([[int(ch,16) for ch in r.ljust(8,'0')] for r in rows+['']*(8-len(rows))])
small=[tile(['','','000F']),tile(['','','','','000000E']),tile(['','','','','','0D']),tile(['','000E','00EFE','000E']),tile(['','','','0D','','','000000D']),
 tile(['','0000F','0000F','00EFFFE','0FFFFFFF','00EFFFE','0000F','0000F'])]
bigstar=np.zeros((16,16),int); yy,xx=np.mgrid[0:16,0:16]-7.5; r=np.hypot(xx,yy); bigstar[(np.minimum(abs(xx),abs(yy))<1)&(r<7.6)]=14; bigstar[r<4]=14; bigstar[r<2.8]=15
bt=tiles(bigstar); small+=[bt[0],bt[2],bt[1],bt[3]]                                         # sprites read tiles down, then across
small+=[]; black=np.ones((8,8),int); small.append(black)
rope=tile(['','','00CCC','0CBBBC','0CBBBC','00CCC']); small.append(rope)
for k in range(9): t=np.ones((8,8),int); t[2:6,:k]=10; t[2:6,k:]=9; small.append(t)        # oxygen gauge, 0-8 px full
small.append(np.full((8,8),8))                                                             # crack of light
# plasma: 64 dithered levels round the 16-colour wheel
b8=(np.array([[0,32,8,40,2,34,10,42],[48,16,56,24,50,18,58,26],[12,44,4,36,14,46,6,38],[60,28,52,20,62,30,54,22],[3,35,11,43,1,33,9,41],[51,19,59,27,49,17,57,25],[15,47,7,39,13,45,5,37],[63,31,55,23,61,29,53,21]])+.5)/64
plas=[((l>>2)+((l&3)/4>b8).astype(int))&15 for l in range(64)]
open(RES+'parts.bin','wb').write(b''.join(tb(t) for t in small+plas)); open(RES+'scene.bin','wb').write(b''.join(od))
# polar tables for one 160x96 quadrant, in tile order, dithered so 8 bits look smooth
y,x=np.mgrid[0:96,0:160]+.5; rr=np.hypot(x,y); dith=np.tile(b8,(12,20)); lg=256*np.log(rr/.7)/math.log(187/.7); an=np.arctan2(y,x)/(math.pi/2)*64
T=lambda a:tiles(np.clip(np.floor(a+dith),0,255).astype(np.uint8)).tobytes()
open(RES+'polar.bin','wb').write(T(lg)+T(an))
arr=lambda n,ty,d:f'static const {ty} {n}[] = {{{",".join(str(int(v)) for v in d)}}};\n'
with open(INC+'data.h','w') as f:
    f.write('// Generated by art/convert.py\n#pragma once\n#include <genesis.h>\n#define N_SCENE %d\n#define N_SMALL %d\n'%(len(od),len(small)))
    f.write(arr('station_map','u16',sm)+arr('planet_map','u16',pm)+arr('pal_man','u16',[0,*md(mc)])+arr('pal_station','u16',[0,*md(sc)])+arr('pal_planet','u16',[0,*md(pc)]))
    f.write(arr('sin8','s8',[round(127*math.sin(2*math.pi*i/256)) for i in range(256)]))
print('scene tiles',len(od),'small',len(small))
G=lambda c:np.vstack([[4,4,16],c]); im=np.full((224,320,3),4.); P=G(pc)[pi]; im[112:192][pi>0]=P[pi>0]; k=im[:192,:152]; k[si>0]=G(sc)[si][si>0]; k=im[70:134,170:234]; k[mi[0]>0]=G(mc)[mi[0]][mi[0]>0]
Image.fromarray(im.astype(np.uint8)).resize((960,672),0).save(B+'preview.png')
