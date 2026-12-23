/* Offline SDF renderer for SLACK. usage: render man|station first last out.raw  (RGBA8 per pixel) */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef struct{float x,y,z;}V;
static V v(float x,float y,float z){V r={x,y,z};return r;}
static V add(V a,V b){return v(a.x+b.x,a.y+b.y,a.z+b.z);}
static V mul(V a,float s){return v(a.x*s,a.y*s,a.z*s);}
static float dot(V a,V b){return a.x*b.x+a.y*b.y+a.z*b.z;}
static V norm(V a){return mul(a,1/sqrtf(dot(a,a)));}
static float cl(float x,float a,float b){return x<a?a:x>b?b:x;}
static float hash(int x,int y,int z){unsigned n=x*374761393u+y*668265263u+z*2147483647u;n=(n^(n>>13))*1274126177u;return ((n^(n>>16))&0xffff)/65535.f;}
static float noise(V p){int x=floorf(p.x),y=floorf(p.y),z=floorf(p.z);float f=p.x-x,g=p.y-y,h=p.z-z;f=f*f*(3-2*f);g=g*g*(3-2*g);h=h*h*(3-2*h);
 float r=0;for(int i=0;i<8;i++)r+=hash(x+(i&1),y+((i>>1)&1),z+(i>>2))*((i&1)?f:1-f)*((i&2)?g:1-g)*((i&4)?h:1-h);return r;}
static float box(V p,float a,float b,float c){float x=fabsf(p.x)-a,y=fabsf(p.y)-b,z=fabsf(p.z)-c;
 float mx=fmaxf(x,0),my=fmaxf(y,0),mz=fmaxf(z,0);return sqrtf(mx*mx+my*my+mz*mz)+fminf(fmaxf(x,fmaxf(y,z)),0);}
static float cyl(V p,float r,float h){float d=sqrtf(p.x*p.x+p.z*p.z)-r,e=fabsf(p.y)-h;return fminf(fmaxf(d,e),0)+hypotf(fmaxf(d,0),fmaxf(e,0));}

static int M,scene;static float D;
static void u(float d,int m){if(d<D){D=d;M=m;}}
static float cap(V p,V a,V b,float r){V pa=add(p,mul(a,-1)),ba=add(b,mul(a,-1));float h=cl(dot(pa,ba)/dot(ba,ba),0,1);V q=add(pa,mul(ba,-h));return sqrtf(dot(q,q))-r;}
static float sph(V p,V c,float r){V q=add(p,mul(c,-1));return sqrtf(dot(q,q))-r;}
enum{SUIT=1,JOINT,VISOR,PACK,TRIM,METAL,DARKM,PANEL,GOLD,LIGHT,CORD};
static void man(V p){
 u(sph(p,v(0,1.12f,0),.74f),SUIT);
 {V q=p;q.x/=1.12f;q.y=(q.y-1.14f);q.z-=.30f;u(sqrtf(dot(q,q))-.56f,VISOR);}
 {V q=add(p,v(0,-.42f,0));float d=hypotf(q.x,q.z);u(hypotf(d-.52f,q.y)-.13f,TRIM);}
 u(box(add(p,v(0,.22f,0)),.42f,.46f,.24f)-.2f,SUIT);
 u(box(add(p,v(0,-.02f,.62f)),.46f,.66f,.22f)-.1f,PACK);
 u(box(add(p,v(0,-.02f,-.46f)),.28f,.18f,.06f)-.03f,DARKM);
 u(sph(p,v(-.14f,0,.56f),.08f),LIGHT);u(sph(p,v(.12f,0,.56f),.08f),TRIM);
 u(cap(p,v(.62f,.16f,0),v(1.18f,.42f,.25f),.25f),SUIT);u(cap(p,v(1.18f,.42f,.25f),v(1.42f,1.0f,.55f),.22f),SUIT);
 u(sph(p,v(1.18f,.42f,.25f),.27f),JOINT);u(sph(p,v(1.46f,1.18f,.62f),.27f),TRIM);
 u(cap(p,v(-.62f,.16f,0),v(-1.2f,-.12f,.3f),.25f),SUIT);u(cap(p,v(-1.2f,-.12f,.3f),v(-1.62f,.30f,.62f),.22f),SUIT);
 u(sph(p,v(-1.2f,-.12f,.3f),.27f),JOINT);u(sph(p,v(-1.72f,.42f,.7f),.27f),TRIM);
 u(cap(p,v(.32f,-.8f,0),v(.52f,-1.35f,.42f),.29f),SUIT);u(cap(p,v(.52f,-1.35f,.42f),v(.6f,-1.98f,.1f),.26f),SUIT);
 u(sph(p,v(.52f,-1.35f,.42f),.31f),JOINT);u(cap(p,v(.6f,-2.1f,.08f),v(.62f,-2.14f,.38f),.27f),PACK);
 u(cap(p,v(-.32f,-.8f,0),v(-.46f,-1.45f,.16f),.29f),SUIT);u(cap(p,v(-.46f,-1.45f,.16f),v(-.62f,-1.98f,-.32f),.26f),SUIT);
 u(sph(p,v(-.46f,-1.45f,.16f),.31f),JOINT);u(cap(p,v(-.64f,-2.1f,-.36f),v(-.68f,-2.16f,-.06f),.27f),PACK);
}
static void station(V p){
 /* habitation cylinder running up the left edge, solar wing and dish */
 V q=add(p,v(4.6f,0,0));float r=hypotf(q.x,q.z);
 float seam=fabsf(fmodf(p.y+40.f,2.4f)-1.2f);
 u(fmaxf(r-2.5f,.0f)-(seam<.05f?-.05f:0),SUIT);
 u(hypotf(r-2.5f,p.y-2.9f)-.17f,TRIM);u(hypotf(r-2.5f,p.y+3.6f)-.17f,TRIM);
 V w=v(q.x*.8f+q.z*.6f,p.y,-q.x*.6f+q.z*.8f); /* faces right-front */
 V f=v(q.x*.6f+q.z*.8f,p.y,-q.x*.8f+q.z*.6f);
 {V c=add(f,v(-2.45f,-.35f,0));V h=v(c.y,c.x,c.z);u(cyl(h,.78f,.2f),METAL);u(cyl(add(h,v(0,-.14f,0)),.5f,.12f),LIGHT);}
 for(int s=-1;s<=1;s+=2){u(cap(f,v(2.72f,-1.5f,s*1.05f),v(2.72f,2.1f,s*1.05f),.07f),GOLD);}
 u(box(add(f,v(-2.45f,2.0f,0)),.18f,.5f,.62f),METAL);u(box(add(f,v(-2.62f,2.0f,0)),.05f,.3f,.42f),DARKM);
 /* truss out to the solar wing */
 for(int i=-1;i<=1;i+=2)u(cap(p,v(-3,4.9f+i*.28f,0),v(4,4.9f+i*.28f,0),.08f),METAL);
 {float k=fmodf(p.x+20.f,.9f)-.45f;V z=v(k,p.y-4.9f,p.z);if(p.x>-3&&p.x<4)u(cap(z,v(-.4f,-.28f,0),v(.4f,.28f,0),.05f),METAL);}
 {V c=add(p,v(-1.9f,-5.9f,0));V h=v(c.x,c.y*.8f-c.z*.6f,c.y*.6f+c.z*.8f);float d=box(h,2.4f,.95f,.05f);
  float gx=fabsf(fmodf(h.x+10.f,.6f)-.3f),gy=fabsf(fmodf(h.y+10.05f,.63f)-.315f);u(d,(gx<.04f||gy<.04f)?METAL:PANEL);}
 {V c=add(p,v(1.9f,5.0f,-.6f));V h=v(c.x*.8f-c.y*.6f,c.x*.6f+c.y*.8f,c.z);float b=sph(h,v(0,1.3f,0),1.5f);u(fmaxf(fabsf(b)-.05f,h.y-.45f)*.8f,SUIT);u(cap(h,v(0,-.2f,0),v(0,.9f,0),.06f),GOLD);u(sph(h,v(0,.95f,0),.14f),TRIM);}
}
static float map(V p){D=1e9f;M=0;if(scene)station(p);else man(p);return D;}
static const float COL[12][3]={{0,0,0},{.90f,.90f,.92f},{.55f,.58f,.66f},{.95f,.62f,.16f},{.86f,.36f,.14f},{.92f,.42f,.12f},{.62f,.64f,.72f},{.16f,.17f,.24f},{.16f,.26f,.62f},{.94f,.74f,.30f},{1,.95f,.6f},{1,1,1}};
int main(int c,char**a){scene=a[1][0]=='s';int f0=atoi(a[2]),f1=atoi(a[3]);FILE*o=fopen(a[4],"wb");
 int W=scene?152:64,H=scene?224:64,S=4;float sc=scene?18.f:13.f;unsigned char*b=malloc(W*H*4);
 V L=norm(scene?v(.92f,.42f,.16f):v(-.55f,.62f,.62f));
 for(int f=f0;f<f1;f++){float th=f*6.2831853f/32,cs=cosf(th),sn=sinf(th);V k=norm(v(.42f,.38f,.82f));
#define ROT(P) (scene?(P):add(add(mul((P),cs),mul(v(k.y*(P).z-k.z*(P).y,k.z*(P).x-k.x*(P).z,k.x*(P).y-k.y*(P).x),sn)),mul(k,dot(k,(P))*(1-cs))))
  for(int y=0;y<H;y++)for(int x=0;x<W;x++){float R=0,G=0,B=0;int hit=0;
   for(int s=0;s<S*S;s++){float sx=(x+(s%S+.5f)/S-(scene?76:32))/sc,sy=((scene?112:32)-(y+(s/S+.5f)/S))/sc;V ro=v(sx,sy,14);float t=0;int m=0;V p=ro;
    for(int i=0;i<160&&t<28;i++){p=v(sx,sy,14-t);float d=map(ROT(p));if(d<.005f){m=M;break;}t+=d*.8f;}
    if(!m)continue;hit++;V q=ROT(p);float e=.01f,d0=map(q);V n=norm(v(map(add(q,v(e,0,0)))-d0,map(add(q,v(0,e,0)))-d0,map(add(q,v(0,0,e)))-d0));
    V l=ROT(L),vd=ROT(v(0,0,1));if(m==LIGHT){R+=1;G+=.95f;B+=.6f;continue;}
    float df=cl(dot(n,l),0,1),sh=1,kk=.06f;if(df>0)for(int i=0;i<40&&kk<8;i++){float d=map(add(add(q,mul(n,.03f)),mul(l,kk)));if(d<.004f){sh=0;break;}sh=fminf(sh,9*d/kk);kk+=cl(d,.03f,.6f);}
    V bl=ROT(norm(v(.3f,-.9f,.3f)));float bnc=cl(dot(n,bl),0,1);float ao=cl(map(add(q,mul(n,.25f)))/.25f,0,1)*.6f+.4f;df*=sh;
    float sp=powf(cl(dot(n,norm(add(l,vd))),0,1),m==VISOR?40:14)*(m==VISOR?1.1f:.25f)*sh;const float*C=COL[m];if(scene){sp*=.4f;df*=.82f;}
    float am=.16f*ao;R+=C[0]*(df*1.0f+am+bnc*.10f)+sp;G+=C[1]*(df*.98f+am*1.1f+bnc*.26f)+sp;B+=C[2]*(df*.92f+am*1.7f+bnc*.50f)+sp*.85f;}
   unsigned char*q=b+(y*W+x)*4;memset(q,0,4);if(hit*2<S*S)continue;float K=255.f/hit;q[0]=cl(R*K,0,255);q[1]=cl(G*K,0,255);q[2]=cl(B*K,0,255);q[3]=255;}
  fwrite(b,4,W*H,o);}
 fclose(o);return 0;}
