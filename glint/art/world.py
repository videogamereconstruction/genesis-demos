# Tables only the quick GLINT needs: src/optab.h (angles) and src/world.s (the whole hall, laid out so one number finds everything)
# run from the glint folder, after tables.py:  python art/world.py
import re, numpy as np; from numpy import pi
def grab(f,n): t=open('src/'+f).read(); m=re.search(r'\b%s((?:\[[^\]]*\])+)=\{([^}]*)\}'%n,t); return np.array([int(v) for v in m[2].split(',')])
# ---- angles
a=np.arange(1024)*2*pi/1024; rx=np.round(4096*np.cos(a)).astype(int); ry=np.round(4096*np.sin(a)).astype(int)
inv=lambda v:np.where(abs(v)<40,26000,(1<<20)//np.maximum(abs(v),1)); f=lambda t,n,v:'static const %s %s={%s};\n'%(t,n,','.join(map(str,v)))
o='/* made by tables.py */\nstatic const struct { s16 rx, ry; u16 ix, iy; } dirs[1024]={%s};\n'%','.join('{%d,%d,%d,%d}'%k for k in zip(rx,ry,inv(rx),inv(ry)))
x=np.arange(256)-128; o+=f('s16','colaz[256]',np.round(np.arctan2(x,160)*1024/2/pi).astype(int))+f('u16','colcos[256]',np.round(65535*np.cos(np.arctan2(x,160))).astype(int))
o+=f('u16','atn[257]',np.round(np.arctan(np.arange(257)/256)*1024/2/pi).astype(int)); s=np.maximum(np.arange(2048)*16+8,40); o+=f('u16','isl[2048]',np.minimum((1<<20)//s,26000))
yy,xx=np.mgrid[0:64,0:64]/64.; rr=xx*xx+yy*yy; nz=np.sqrt(np.clip(1-rr,0,1)); fx=1-2*nz*nz; sx=2*nz*xx; h=np.maximum(np.hypot(fx,sx),1e-3)
az=np.round(np.arctan2(sx,fx)*1024/2/pi).astype(int); sl=np.round(np.clip(4096*2*nz*yy/h,0,30000)).astype(int)
o+='static const struct { s16 az, sl; } chrome[4096]={%s};\n'%','.join('{%d,%d}'%k for k in zip(az.ravel(),sl.ravel()))
# which lines of the 40 show the wall when it is t away (t in steps of 8): first line and how many
reach=grab('fast.c','reach'); ln=reach[np.arange(40)*4+2]; K=[]
for j in range(1024): w=np.nonzero(ln>=j*8)[0]; K+=[w[0],len(w)] if len(w) else [18,1]
o+=f('u8','wallspan[2048]',K); o+=f('u8','log16[1400]',np.round(16*np.log2(np.arange(1400)*2+1)).astype(int)); open('src/optab.h','w').write(o)
att=grab('tables.h','att'); latt=np.round(16*np.log2(np.maximum(att,1))).astype(int); IMAX=int(np.nonzero(att>1)[0][-1])+1; el=grab('tables.h','elog')
glow=[int(el[int(16+min(640,2**(i/16.)/256))>>2]) for i in range(-240,400)]
# ---- the world: 256 columns of 20.5 units (hall, then the hall in the mirror), 128 rows of 14.6 units
X0,XS,Y0,YS=224,20.5,960,14.6; MAP=grab('tables.h','map').reshape(16,16)
lf=grab('fast.c','xfloor').reshape(64,64); lc=grab('fast.c','xceil').reshape(64,64); sw=grab('tables.h','swet').reshape(64,64)
V,U=np.mgrid[0:128,0:256]; r=np.random.default_rng(3); n=5; g=(np.arange(n)+.5)/n
def fold(x): return np.where(x>2816,5632-x,x)
def avg(t,gain):                                        # what one step of the world looks like on average, with a little contrast put back
    s=0
    for i in g:
        for j in g: X=fold(X0+(U+i)*XS); Y=Y0+(V+j)*YS; s=s+2**(t[(Y.astype(int)>>2)&63,(X.astype(int)>>2)&63]/16.)
    s=np.log2(s/n/n)*16; m=s.mean(); return np.clip(np.round(((s-m)*gain+m)/2)*2,0,120).astype(int)
XC=X0+(U+.5)*XS; YC=Y0+(V+.5)*YS; mir=XC>2816; F=avg(lf,1.35)-2*mir; C=avg(lc,1.35)-2*mir
W=np.round(sw[(YC.astype(int)>>4)&63,(fold(XC).astype(int)>>4)&63]/2.).astype(int)*2
B=np.array([[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]]); J=(np.tile(B,(32,64))+.5)/16-.5; K2=(np.tile(B.T[::-1],(32,64))+.5)/16-.5
solid=lambda X,Y:MAP[np.clip(Y.astype(int)>>8,0,15),np.clip(X.astype(int)>>8,0,15)]>0
X=fold(XC); Xj=X+J*44; Yj=YC+K2*44; bad=solid(Xj,Yj); Xj=np.where(bad,X,Xj); Yj=np.where(bad,YC,Yj); Xj=np.clip(Xj,256,2815); Yj=np.clip(Yj,1024,2815)
R=(Yj.astype(int)>>5)-31; R=((R+1)&~1)-1; P=(R<<8)|((Xj.astype(int)>>5)&254); assert P.min()>=0 and P.max()<58*256
# small tables in the unused first rows of the wet map: how two lights add up, and what a reflecting floor keeps of its own
SL=512; w=W.copy().ravel(); d=np.arange(-250,251); w[:501]=np.round(16*np.log2(1+2.**(d/16.))/2)*2; assert w[:501].max()<256
rest=grab('fast.c','xrest'); w[SL:SL+128]=np.minimum(rest[:128]+134,255)
lt=grab('tables.h','ltone'); DITH=0x800; I=np.arange(-512,2048)          # brightness -> address of its dot pattern
def tone(i):
    if i<-60: v=i+SL; h=0                                # a wet floor's sum arrives 512 too low
    elif i<1024: v,h=i,0
    else: v,h=i&1023,i>>10
    return DITH+(h<<9)+8*int(lt[min(max(v,0),255)])
T=[tone(i) for i in range(-1024,3072,2)]
lw=grab('tables.h','lwall').reshape(3,64,64); q=[]
for m in range(3):
    c=lw[m].T; hue=2 if m==2 else 1; c=np.where(c>=200,0x8000+1024*hue+((c-100)&~1),c); q.append(np.repeat(c,4,axis=1))
Hj=(np.arange(-32,288)*7%16-7.5)*2.2; v=np.clip(np.arange(-32,288)+Hj,0,255).astype(int); H=(v>>6)<<9
def out(name,size,v,lead=''): v=np.asarray(v).ravel(); s='    .globl %s\n'%name+lead; return s+'\n'.join('    .%s %s'%(size,','.join(map(str,v[i:i+64]))) for i in range(0,len(v),64))+'\n'
s='/* made by tables.py */\n    .section .rodata.world,"a"\n    .align 2\n'
s+=out('wceil_','byte',C)+'    .globl wfloor\nwfloor:\n'+out('wfloor_','byte',F)+'    .globl wwet\nwwet:\n'+out('wwet_','byte',w)
s+=out('wpatch_','word',P[64:])+'    .globl wpatch\nwpatch:\n'+out('wpatch2_','word',P[:64])
s+=out('wtone_','word',T[:512])+'    .globl wtone\nwtone:\n'+out('wtone2_','word',T[512:])+out('wv_','word',H[:32])+'    .globl wv\nwv:\n'+out('wv2_','word',H[32:])+out('wwalla_','word',q[0][0][:64])+'    .globl wwall\nwwall:\n'+out('wwall_','word',q)+out('wwallb_','word',q[2][63][-64:])
s+=out('latt','byte',latt,'latt:\n')+out('glow_','byte',glow[:240])+'    .globl glow\nglow:\n'+out('glow2_','byte',glow[240:])+'    .globl IMAX\n    .set IMAX,%d\n'%IMAX
# ---- the ball: for each place on its disc, where a ray turns to (angle, slope, how much a tilted eye adds) and how far that place bulges
nzq=np.where((xx*64)**2+(yy*64)**2<=63*63,np.maximum(np.sqrt(np.clip(64*64-(xx*64)**2-(yy*64)**2,0,None)).round(),1),0).astype(int)
s+=out('wchrome','word',np.stack([az,sl,np.round(16383*np.cos(az*2*pi/1024)).astype(int),nzq*4],-1),'wchrome:\n')
s+=out('wdirs','word',np.stack([rx,ry,inv(rx),inv(ry)],-1),'wdirs:\n')+out('wisl','word',np.minimum((1<<20)//np.maximum(np.arange(2048)*16+8,40),26000),'wisl:\n')
q4=np.arange(1024)*4+2; s+=out('wcol','byte',np.clip((q4-X0)/XS,0,255).astype(int),'wcol:\n')+out('wrow','word',(np.clip((q4-Y0)/YS,4,127).astype(int)<<8),'wrow:\n')
s+=out('wmap','byte',MAP,'wmap:\n')
# which wall texture and which light belong to a wall cell seen from each side (0: from its right, 1: left, 2: below, 3: above). Same numbering as begin()
num={}; n=1
for y_ in range(1,15):
    for x_ in range(1,15):
        if MAP[y_,x_]: continue
        for d_,(p_,q_) in enumerate(((-1,0),(1,0),(0,-1),(0,1))):
            m_=MAP[y_+q_,x_+p_]
            if m_: num[y_+q_,x_+p_,d_]=(m_,0 if m_==2 else n); n+=(m_!=2)
s+='    .globl facetab\nfacetab:\n'
for y_ in range(16):
    for x_ in range(16):
        for d_ in range(4): m_,k_=num.get((y_,x_,d_),(1,0)); g_=k_-28 if k_>=28 else k_; s+='    .long wwall+%d,light+%d\n'%((m_-1)*32768,256+((g_>>2)<<11)+96+((k_&3)<<3)+(128 if k_>=28 else 0))
s=re.sub(r'    \.globl \w+_\n','',s); open('src/world.s','w').write(s)
D=grab('screen.h','dither').reshape(60,4); t='/* made by tables.py: the 60 shades as dot patterns, once for each colour family. Must stay below 32K */\n    .org 0x800\n    .globl dith\ndith:\n'
for h in range(4): t+='    .word '+','.join(map(str,D.ravel()))+'\n    .space 32\n'
open('src/boot/dith.i','w').write(t)
print('floor',F[5:125,3:250].min(),F.max(),'ceil',C.min(),C.max(),'wet',W.min(),W.max(),'light max',grab('tables.h','elog').max(),'tone max',max(T))
