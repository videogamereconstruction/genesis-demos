// EMBER: an original carved temple face. Orthographic view of a distance field; writes surface direction (xyz) and depth (w).
#include <metal_stdlib>
using namespace metal;
#define TAU 6.2831853
static float h31(float3 p){ p=fract(p*float3(.1031,.1030,.0973)); p+=dot(p,p.yxz+33.33); return fract((p.x+p.y)*p.z); }
static float n3(float3 p){ float3 i=floor(p),f=fract(p); f=f*f*(3-2*f); float2 e=float2(0,1);
  return mix(mix(mix(h31(i),h31(i+e.yxx),f.x),mix(h31(i+e.xyx),h31(i+e.yyx),f.x),f.y),mix(mix(h31(i+e.xxy),h31(i+e.yxy),f.x),mix(h31(i+e.xyy),h31(i+e.yyy),f.x),f.y),f.z); }
static float fbm(float3 p){ return .5*n3(p)+.25*n3(p*2.03+7)+.125*n3(p*4.1+3)+.0625*n3(p*8.3); }
static float smin(float a,float b,float k){ float h=max(k-abs(a-b),0.)/k; return min(a,b)-h*h*k*.25; }
static float smax(float a,float b,float k){ return -smin(-a,-b,k); }
static float ell(float3 p,float3 r){ float k0=length(p/r),k1=length(p/(r*r)); return k0*(k0-1.)/max(k1,1e-4); }
static float caps(float3 p,float3 a,float3 b,float r0,float r1){ float3 pa=p-a,ba=b-a; float h=clamp(dot(pa,ba)/dot(ba,ba),0.,1.); return length(pa-ba*h)-mix(r0,r1,h); }
static float box(float3 p,float3 b,float r){ float3 q=abs(p)-b+r; return length(max(q,0.))+min(max(q.x,max(q.y,q.z)),0.)-r; }
static float torus(float3 p,float R,float r){ return length(float2(length(p.xy)-R,p.z))-r; }

static float map(float3 w){
  float3 p=w; float3 q=float3(abs(p.x),p.y,p.z);
  // wall of blocks, a little uneven
  float2 g=float2(w.x+.31*fmod(floor(w.y/.46+20.),2.),w.y); float2 id=floor(g/float2(.62,.46)); float2 c=(fract(g/float2(.62,.46))-.5)*float2(.62,.46);
  float d=box(float3(c,w.z+.12-.05*h31(float3(id,3.))),float3(.302,.222,.12),.025);
  d=min(d,w.z+.07);
  // sun-and-tide halo behind the head
  float3 hp=p-float3(0,.12,0); float r=length(hp.xy), a=atan2(hp.x,hp.y);
  float disc=max(r-1.02,abs(hp.z)-.09); 
  float n=28.; float k=round(a/TAU*n), la=(a-k*TAU/n)*r; float odd=fmod(abs(k),2.);
  float ray=box(float3(la,r-.90,hp.z-.09),float3(.055-.03*smoothstep(.75,1.15,r),odd>.5?.13:.19,.045),.02);
  d=min(d,min(disc,ray)); d=min(d,torus(hp-float3(0,0,.09),.70,.035));
  // curling wave tiles in the outer corners
  { float2 cc=float2(q.x-1.24,abs(p.y+.02)-.86); float rr=length(cc), aa=atan2(cc.y,cc.x); float sp=abs(fract((rr/.085)-aa/TAU)-.5)*.085; float s=max(max(sp-.021,rr-.21),abs(p.z-.03)-.05); d=smin(d,s,.02); }
  // head
  float f=ell(p-float3(0,-.06,-.02),float3(.60,.78,.52));
  f=smin(f,ell(p-float3(0,-.46,.08),float3(.43,.44,.40)),.18);
  f=smin(f,ell(q-float3(.33,-.17,.30),float3(.17,.14,.14)),.16);            // cheekbone
  f=smin(f,ell(p-float3(0,.33,.30),float3(.36,.20,.20)),.15);               // forehead
  f=smax(f,-ell(q-float3(.255,.035,.60),float3(.225,.150,.20)),.10);         // socket
  f=smax(f,-ell(q-float3(.36,-.42,.52),float3(.12,.20,.12)),.18);           // hollow cheek
  f=smin(f,min(caps(q,float3(.07,.165,.53),float3(.26,.245,.50),.045,.052),caps(q,float3(.26,.245,.50),float3(.48,.13,.31),.052,.025)),.07); // brow
  // eye: ball, heavy upper lid, lower lid
  float3 e=(q-float3(.265,.015,.375))/float3(1.22,1.38,1.1); float ball=ell(e,float3(.155,.088,.115));
  float iris=abs(length(e.xy-float2(-.01,-.012))-.047)-.008; ball=smax(ball,-max(iris,.0-e.z),.012); ball=smax(ball,-(length(e-float3(-.01,-.012,.115))-.022),.01);
  float lid=ell(e-float3(0,.012,.0),float3(.178,.112,.135)); float cut=e.y-.026+.9*e.x*e.x*1.4; float up=smax(lid,-cut,.02);
  float lo=smax(lid+.008,e.y+.060-1.7*e.x*e.x,.02); f=smin(f,min(up,lo),.025); f=smin(f,ball,.008);
  // nose
  float no=caps(p,float3(0,.17,.47),float3(0,-.19,.66),.052,.078); no=smin(no,ell(p-float3(0,-.215,.665),float3(.088,.075,.09)),.05); no=smin(no,ell(q-float3(.098,-.232,.56),float3(.058,.055,.08)),.045);
  f=smin(f,no,.075); f=smax(f,-ell(q-float3(.052,-.292,.62),float3(.030,.028,.06)),.02);
  { float3 s=q-float3(.17,-.33,.50); f=smax(f,-caps(q,float3(.135,-.22,.60),float3(.27,-.44,.47),.016,.012),.06); }  // smile fold
  // mouth
  f=smin(f,ell(p-float3(0,-.46,.36),float3(.24,.13,.14)),.12);
  float my=-.452+.10*q.x*q.x*4.*.6-.010*cos(q.x*22.)*smoothstep(.2,.0,q.x);
  float ul=max(ell(float3(q.x-.055,p.y-(my+.030),p.z-.475),float3(.190,.056,.085)),-(p.y-my+.02)); ul=smin(ul,ell(float3(q.x,p.y-(my+.024),p.z-.485),float3(.08,.036,.075)),.02);
  float ll=ell(float3(p.x,p.y-(my-.058),p.z-.470),float3(.180,.064,.100)); f=smin(f,min(ul,ll),.022);
  f=smax(f,-(length(float2(p.y-my,(p.z-.555)*.45))-.011-.0*q.x+max(0.,q.x-.19)),.016);
  f=smax(f,-caps(p,float3(0,-.315,.60),float3(0,-.385,.575),.012,.022),.03);  // philtrum
  f=smin(f,ell(p-float3(0,-.695,.36),float3(.14,.105,.12)),.09);
  // three carved tide marks on each cheek
  for(int i=0;i<3;i++){ float yy=-.17-.052*i-.10*(q.x-.40)+.012*sin(q.x*40.+i); float l=max(abs(p.y-yy)-.0075,abs(q.x-.43+.012*i)-.075); f=smax(f,-max(l,-(p.z-.05)),.012); }
  d=smin(d,f,.035);
  // ear discs
  float3 ep=q-float3(.735,-.13,.12); float ea=atan2(ep.y,ep.x); float er=length(ep.xy);
  float ear=smin(max(er-.165,abs(ep.z)-.07),torus(ep-float3(0,0,.07),.14,.027),.02); ear=min(ear,ell(ep-float3(0,0,.075),float3(.055,.055,.055))); 
  { float kk=round(ea/TAU*10.)*TAU/10.; ear=min(ear,length(ep-float3(cos(kk)*.092,sin(kk)*.092,.075))-.019); }
  ear=min(ear,box(ep-float3(-.01,-.33,-.02),float3(.05,.17,.07),.03)); for(int i=0;i<3;i++) ear=min(ear,ell(ep-float3(-.01,-.23-.10*i,.055),float3(.043,.038,.035)));
  d=min(d,ear);
  // crown: band with beads, crescent, tall leaves
  float bandz=.44-.62*q.x*q.x; float by=.44-.16*q.x*q.x; float3 b=float3(p.x,p.y-by,p.z-bandz);
  float band=max(box(float3(0,b.y,b.z),float3(1,.062,.09),.02),q.x-.60)*.8; d=min(d,band);
  { float s=.105; float bx=p.x-s*clamp(round(p.x/s),-5.,5.); float z0=.44-.62*pow(p.x-bx,2.); d=min(d,length(float3(bx,p.y-(.44-.16*pow(p.x-bx,2.)),p.z-z0-.085))-.036); }
  for(int i=-4;i<=4;i++){ float t=i*.23; float3 l=p-float3(sin(t)*.44,.455-.05*abs(t),.40-.055*abs(float(i))-.03*fmod(abs(float(i)),2.)); float cs=cos(t),sn=sin(t); l.xy=float2(cs*l.x-sn*l.y,sn*l.x+cs*l.y);
    float h=.56-.045*abs(float(i)); float u=clamp(l.y/h,0.,1.); float wd=.112*sqrt(max(0.,1.-u*u*u))+.004; float lf=max(max(abs(l.x)-wd,abs(l.z-.05*u)-.045+.25*abs(l.x)),max(-l.y,l.y-h)); 
    lf=smax(lf,-(length(float2(l.x,l.z-.05*u-.05))-.014),.015); float v=abs(fract((l.y-abs(l.x)*.9)/.075)-.5)*.075; lf=max(lf,-max(v-.006,.028-abs(l.x)-.0+ (.05*u+.018-l.z))); d=min(d,lf*.75); }
  { float3 m=p-float3(0,.60,.43); float cr=max(length(m.xy)-.105,-(length(m.xy-float2(0,.045))-.083)); d=min(d,max(cr,abs(m.z)-.05)); d=min(d,length(m-float3(0,.05,.03))-.038); }
  // age: pits, worn edges, one long crack
  float er2=fbm(w*7.)-.47; float sk=1.-.72*smoothstep(.12,.30,w.z); d+=sk*(.018*er2+.005*(n3(w*38.)-.5)+.010*smoothstep(.70,.84,n3(w*15.+4.)));
  float cx=w.x+.30+.22*(w.y-.2)+.09*(n3(float3(w.y*5.,2.,1.))-.5)+.035*(n3(float3(w.y*19.,5.,1.))-.5); float cw=.010*smoothstep(1.1,.2,abs(w.y-.38)); d=max(d,-max(abs(cx)-cw,.03-d-.075));
  return d; }
kernel void render(texture2d<float,access::write> o [[texture(0)]],constant uint4& u [[buffer(0)]],uint2 g [[thread_position_in_grid]]){
  if(g.x>=u.x||g.y>=u.y) return; float s=176./float(u.y); float2 xy=float2(((float(g.x)+.5)*s-160.)*.01042,(88.-(float(g.y)+.5)*s)*.0114+.045);
  float z=1.0; for(int i=0;i<220;i++){ float d=map(float3(xy,z)); if(d<.0004||z<-.3) break; z-=d*.55; }
  float3 p=float3(xy,z); float2 e=float2(.0022,-.0022); float3 n=normalize(e.xyy*map(p+e.xyy)+e.yyx*map(p+e.yyx)+e.yxy*map(p+e.yxy)+e.xxx*map(p+e.xxx));
  o.write(float4(n,z),g); }
