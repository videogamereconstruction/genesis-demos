# Turns the sculpture into (1) one "surface direction" picture and (2) light tables, using only things the console can do.
# The picture is split over both background layers in a checkerboard, so a tile can mix any two of the four palettes.
import numpy as np, sys, time
from PIL import Image
S=4; W,H=320,176; ROWS=H//8; ux,uy=.01042,.0114; rng=np.random.default_rng(1); t0=time.time()
DAC=np.array([0,29,52,70,87,101,116,130,144,158,172,187,206,228,255,255],np.float32)
NORM=DAC[[0,2,4,6,8,10,12,14]]; SHAD=DAC[:8]          # what the video chip shows for each 3-bit level, normal and in shadow mode
N=14; K=2; SH=1500.; LZ=1.0; R=H+8; DY=np.arange(-R,R)               # colour writes a line; torch height; line minus torch line
RAMP=np.array([[0,0,0],[0,0,1],[0,0,2],[1,0,2],[1,1,2],[2,1,2],[3,1,1],[3,2,2],[4,2,1],[4,3,2],[5,3,2],[6,4,2],[7,5,2],[7,6,4],[7,6,5],[7,7,6]])
LUM=np.array([.30,.55,.15]); RN=NORM[RAMP]@LUM; RS=SHAD[RAMP]@LUM; assert (np.diff(RN)>0).all(),RN
PAIR=[(a,b) for a in range(4) for b in range(a,4)]; M=np.zeros((10,4)); 
for i,(a,b) in enumerate(PAIR): M[i,a]+=.5; M[i,b]+=.5
def blur(a,s):
    r=int(3*s); k=np.exp(-.5*(np.arange(-r,r+1)/s)**2); k/=k.sum()
    for ax in (0,1): a=np.apply_along_axis(lambda v:np.convolve(np.pad(v,r,'edge'),k,'valid'),ax,a)
    return a
def surface():
    a=np.fromfile('art/build/face.f32',np.float32).reshape(H*S,W*S,4); z=a[...,3]
    d=a.reshape(H,S,W,S,4).mean((1,3)); n=d[...,:3]; zz=d[...,3]; ao=np.ones((H,W),np.float32)
    for s,g in ((1.5,8.),(4,4.5),(9,2.2)): ao*=np.clip(1-g*np.clip(blur(zz,s)-zz,0,None),.12,1)
    fine=np.clip(1-12*np.clip(blur(z[::2,::2],1.6)-z[::2,::2],0,None),.2,1).reshape(H,2,W,2).mean((1,3)); return n,zz,ao*fine
def lit(n,z,ao,dx,dy):
    """brightness (0-255 as displayed) of a surface patch at offset dx,dy pixels from the torch"""
    L=np.stack(np.broadcast_arrays(-dx*ux,dy*uy,LZ-z),-1); r2=(L*L).sum(-1); L=L/np.sqrt(r2)[...,None]
    nl=(n*L).sum(-1); dif=np.clip((nl+.03)/1.03,0,None)**1.35; h=L+[0,0,1]; h=h/np.linalg.norm(h,axis=-1,keepdims=True)
    sp=np.clip((n*h).sum(-1),0,1)**22*(nl>0); e=(1.75*dif+.5*sp)/(.35+.35*r2+.80*r2*r2)*(.2+.8*ao)
    moon=np.clip((n*np.array([-.60,.66,.45])).sum(-1),0,1)*ao; c=.50*e+.016*moon+.0022*ao; return 255*(1-np.exp(-1.5*c))**(1/2.2)
def cluster(n,z,ao):
    f=np.concatenate([n,ao[...,None]*.75],-1); X=f.reshape(-1,4); yy,xx=np.mgrid[0:H,0:W]
    w=1+2.2*np.exp(-(((xx-160)/62.)**2+((yy-104)/68.)**2)**2).ravel(); deep=ao.ravel()<.13; C=X[rng.choice(len(X),N,p=w/w.sum())]
    for it in range(80):
        d=((X[:,None]-C)**2).sum(-1); l=d.argmin(1)
        for k in range(N):
            m=(l==k)&~deep; C[k]=np.average(X[m],axis=0,weights=w[m]) if m.sum()>20 else X[(d.min(1)*w).argmax()]
    Z=np.array([z.ravel()[l==k].mean() for k in range(N)]); e=f.copy(); idx=np.zeros((H,W),np.uint8)
    for y in range(H):                                # error diffusion in direction space
        s=1 if y%2==0 else -1
        for x in range(W)[::s]:
            v=np.clip(e[y,x],-1.1,1.1); k=int(((C-v)**2).sum(1).argmin()); er=(v-C[k])*.8; idx[y,x]=k+1
            for dx,dy,q in ((s,0,7),(-s,1,3),(0,1,5),(s,1,1)):
                if 0<=x+dx<W and y+dy<H: e[y+dy,x+dx]+=er*q/16
    idx[ao<.045]=0
    return idx,C[:,:3]/np.linalg.norm(C[:,:3],axis=1,keepdims=True),np.clip(C[:,3]/.75,0,1),Z
CW=np.array([.9,1.2,.8]); SX=np.arange(16,320,32.); COMBO=[(a,b,c,d) for a in range(10) for b in range(a+1,10) for c in range(b+1,10) for d in range(c+1,10)]
rgb=lambda v,T=NORM:np.stack([np.interp(v,RN,T[RAMP[:,c]]) for c in range(3)],-1)
def search(a):
    """how good every choice of four palette positions (screen columns) is, for one torch column and every 16th line offset"""
    tx,Cn,Cao,Cz,pop=a; dys=np.arange(-R,R+1,16.); cost=np.zeros((len(dys),len(COMBO)),np.float32); sw=np.sqrt(np.outer(pop/N,CW)).ravel()
    for i,dy in enumerate(dys):
        t=lit(Cn[None],Cz[None],Cao[None],(np.arange(8,320,16.)-tx)[:,None],np.full((1,1),dy)); T=rgb(t).reshape(20,-1)*sw
        p=lit(Cn[None],Cz[None],Cao[None],(SX-tx)[:,None],np.full((1,1),dy)); A=rgb(p).reshape(10,-1)*sw; B=rgb(p,SHAD).reshape(10,-1)*sw
        E=np.zeros((10,10,20),np.float32)
        for x in range(10):
            for y in range(x,10):
                ro=.025*((A[x]-A[y])**2).sum(); E[x,y]=np.minimum(((T-(A[x]+A[y])/2)**2).sum(1),((T-(B[x]+B[y])/2)**2).sum(1)+SH)+ro
        wt=1+1.2*np.exp(-((np.arange(8,320,16.)-160)/75)**2)
        for j,c in enumerate(COMBO): cost[i,j]=(np.min([E[c[u],c[v]] for u in range(4) for v in range(u,4)],0)*wt).sum()
    return cost
def smooth(a,s,ax):
    r=int(3*s)+1; k=np.exp(-.5*(np.arange(-r,r+1)/s)**2); k/=k.sum(); return np.apply_along_axis(lambda v:np.convolve(np.pad(v,r,'edge'),k,'valid'),ax,a)
def tables(a):
    """everything the console needs for one torch column: colours on every line, the writes that make them, and the mix for every tile"""
    tx,pos,Cn,Cao,Cz,pop=a; P=lit(Cn[None,None],Cz[None,None],Cao[None,None],(pos-tx)[:,:,None],DY[:,None,None].astype(float))
    Q=np.abs(P[...,None]-RN).argmin(-1).reshape(len(DY),-1); want=P.reshape(len(DY),-1); st=Q[0].copy(); after=np.zeros((len(DY),4*N),np.uint8); stream=[]; pw=np.tile(pop,4)
    near=(lit(Cn,Cz,Cao,np.full(N,12.-tx),DY[:,None].astype(float))*pop).sum(1)/N      # typical brightness where the second write shows as a speck
    for i in range(len(DY)):                          # at most K colour changes a line, biggest visible error first
        g=(np.abs(RN[st]-want[i])-np.abs(RN[Q[i]]-want[i]))*pw; o=[int(k) for k in np.argsort(-g) if g[k]>1.5*min(1,pw[k])]; ch=o[:1]+[k for k in o[1:] if abs(RN[Q[i][k]]-near[i])<32][:1]
        for k in ch: st[k]=Q[i][k]
        after[i]=st; calm=int(np.abs(RN[st]-near[i]).argmin()); stream.append([(k,int(st[k])) for k in ch+[calm]*(K-len(ch))])   # idle writes repeat a colour that blends in
    zone=np.zeros((len(DY)//2,40),np.uint8); c=np.arange(40)*8+4-tx
    for i in range(0,len(DY),2):
        t=rgb(lit(Cn[None],Cz[None],Cao[None],c[:,None].astype(float),np.full((1,1),float(DY[i])))); s=RAMP[after[i].reshape(4,N)]
        V=np.concatenate([np.einsum('mk,knc->mnc',M,NORM[s]),np.einsum('mk,knc->mnc',M,SHAD[s])])
        ro=np.array([((NORM[s[x]]-NORM[s[y]])**2@CW)@pop/N for x,y in PAIR]*2); zone[i//2]=(np.repeat([0.,SH],10)+(((t[:,None]-V[None])**2@CW)*pop).sum(-1)/N+.025*ro).argmin(1)
    return after,stream,zone,np.abs(RN[after]-want).mean()
def show(idx,after,zone,ty):
    """exactly what the console displays with the torch on line ty (tables already belong to one torch column)"""
    zr=zone[(np.arange(ROWS)*8+4-ty+R)>>1]; zp=np.repeat(np.repeat(zr,8,0),8,1); yy,xx=np.mgrid[0:H,0:W]
    pa=np.array(PAIR); pal=np.where((xx+yy)&1,pa[zp%10,1],pa[zp%10,0]); full=np.concatenate([np.zeros((len(DY),4,1),int),after.reshape(-1,4,N)],2)
    lev=RAMP[full[(np.arange(H)-ty+R)[:,None],pal,idx]]; return np.where((zp>=10)[...,None],SHAD[lev],NORM[lev]).astype(np.uint8)
def solve(pool,Cn,Cao,Cz,pop):
    g=np.arange(0,321,16); c=np.array(pool.map(search,[(float(x),Cn,Cao,Cz,pop) for x in g])); c=smooth(smooth(c,1.,0),1.,1); p=SX[np.array(COMBO)[c.argmin(2)]]
    p=smooth(smooth(p,1.2,0),1.2,1); f=np.arange(len(DY))/16.; i=np.minimum(f.astype(int),p.shape[1]-2); p=p[:,i]*(1-(f-i))[None,:,None]+p[:,i+1]*(f-i)[None,:,None]
    out=[]; 
    for x in range(0,320,2): u=x/16.; i=min(int(u),len(g)-2); out.append((x,p[i]*(1-u+i)+p[i+1]*(u-i),Cn,Cao,Cz,pop))
    return pool.map(tables,out,chunksize=4)
if __name__=='__main__':
    import multiprocessing as mp, pickle
    n,z,ao=surface(); idx,Cn,Cao,Cz=cluster(n,z,ao); pop=np.bincount(idx.ravel(),minlength=N+1)[1:].astype(float); pop/=pop.mean(); print('surface %.1fs'%(time.time()-t0))
    with mp.get_context('spawn').Pool(8) as pool: res=solve(pool,Cn,Cao,Cz,pop)
    print('tables %.1fs, writes/line mean %.2f, colour error %.2f'%(time.time()-t0,np.mean([len(l) for r in res for l in r[1]]),np.mean([r[3] for r in res])))
    pickle.dump(dict(idx=idx,after=np.array([r[0] for r in res]),Cn=Cn,stream=[r[1] for r in res],zone=np.array([r[2] for r in res]),pop=pop),open('art/build/light.pkl','wb')); yy,xx=np.mgrid[0:H,0:W]; ims=[]; nn=n/np.linalg.norm(n,axis=-1,keepdims=True)
    for tx,ty in ((62,42),(236,82),(160,158)):
        ideal=rgb(lit(nn,z,ao,(xx-tx).astype(float),(yy-ty).astype(float))).astype(np.uint8); ims.append(np.concatenate([ideal,show(idx,res[tx//2][0],res[tx//2][2],ty)],0))
    im=np.concatenate(ims,1); Image.fromarray(im).resize((im.shape[1]*2,im.shape[0]*2),0).save('out/preview.png')
