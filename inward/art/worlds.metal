// INWARD: five worlds joined by portals, one endless flight along +z.
#include <metal_stdlib>
using namespace metal;
#define L 40.0
#define PI 3.14159265
#define TAU 6.2831853
struct U { float frame; float total; uint w, h, spp, seed; };
struct Hit { float t; int m; float g; };          // g = accumulated glow

static float h11(float p){ return fract(sin(p*127.1)*43758.5453); }
static float h21(float2 p){ return fract(sin(dot(p,float2(127.1,311.7)))*43758.5453); }
static float n3(float3 p){ float3 i=floor(p),f=fract(p); f=f*f*(3-2*f);
  float n=dot(i,float3(1,57,113)); 
  return mix(mix(mix(h11(n),h11(n+1),f.x),mix(h11(n+57),h11(n+58),f.x),f.y),mix(mix(h11(n+113),h11(n+114),f.x),mix(h11(n+170),h11(n+171),f.x),f.y),f.z); }
static float fbm(float3 p){ return .5*n3(p)+.25*n3(p*2.03+7)+.125*n3(p*4.1+3)+.0625*n3(p*8.3); }
static float2x2 rot(float a){ float c=cos(a),s=sin(a); return float2x2(c,s,-s,c); }
static float smin(float a,float b,float k){ float h=max(k-abs(a-b),0.)/k; return min(a,b)-h*h*k*.25; }
static float box(float3 p,float3 b){ float3 q=abs(p)-b; return length(max(q,0.))+min(max(q.x,max(q.y,q.z)),0.); }
static float box2(float2 p,float2 b){ float2 q=abs(p)-b; return length(max(q,0.))+min(max(q.x,q.y),0.); }
static float cyl(float2 q,float z,float r,float h){ float2 d=float2(length(q)-r,abs(z)-h); return min(max(d.x,d.y),0.)+length(max(d,0.)); }
static float caps(float3 p,float3 a,float3 b,float r){ float3 pa=p-a,ba=b-a; return length(pa-ba*clamp(dot(pa,ba)/dot(ba,ba),0.,1.))-r; }

// flight path: every world's sway dies away at its portals, so the seams line up
static float3 path(float g){ int k=int(floor(g))%5; if(k<0)k+=5; float s=fract(g), e=sin(PI*s); e*=e;
  float2 a = k==0?float2(1.7*sin(TAU*s),-.35+.6*sin(TAU*s)) : k==1?float2(.9*sin(TAU*s),.7*cos(TAU*s)) : k==2?float2(.55*sin(TAU*s),.6*sin(TAU*s)) : k==3?float2(-1.0*sin(TAU*s),2.3*sin(PI*s)-1.2) : float2(.75*sin(TAU*s),.75*cos(TAU*s*1.));
  return float3(a*e, g*L); }
static float roll(float g){ int k=int(floor(g))%5; float s=fract(g),e=sin(PI*s); e*=e;
  float a = k==0?.35:k==1?-.9:k==2?.5:k==3?.6:1.3; return a*sin(TAU*s)*e; }

// ---- distance fields -----------------------------------------------------------------------------
static float dune(float2 q){ float a=abs(q.x+.8*sin(q.y*.13));
  float h=-2.1+smoothstep(2.,13.,a)*(2.6+1.6*sin(q.y*.21+q.x*.1))+.35*sin(q.x*.45+sin(q.y*.25)*1.6);
  float rp=sin(q.y*5.+sin(q.x*1.1+q.y*.3)*2.2+q.x*1.5); return h+.028*rp*(1.-smoothstep(10.,40.,a)); }
static float ring(float3 p,float r,float w){ return length(float2(length(p.xy)-r,p.z))-w; }
static float w0(float3 p,float T,thread int&m,thread float&gl){
  float d=(p.y-dune(p.xz))*.75; m=1;
  float zi=clamp(round(p.z/4.2),1.,8.); float3 q=p; q.z-=zi*4.2; float s=1.-.055*abs(zi-4.);
  q.y+=.2; q.x+=.25*sin(zi*2.1); q.z+=.12*sin(zi*1.7);
  float an=atan2(abs(q.x),q.y); float R=4.0*s; float bend=.9*(1.-cos(an));
  float th=mix(.40,.10,smoothstep(.1,2.5,an))*(1.+.18*sin(an*9.+zi));
  float rib=max(length(float2(length(q.xy*float2(1.,.92))-R,q.z+bend*.6))-th,an-2.75)*.8;
  float sp=length(float3(q.x,q.y-R*1.08,q.z)*float3(1.,1.,.62))-.62; sp=smin(sp,caps(q,float3(0,R*1.05,0),float3(0,R*1.05+1.5,-.9),.17),.35);
  float bone=smin(rib,sp*.8,.4); bone+=.02*sin(p.x*9.)*sin(p.y*9.)*sin(p.z*7.);
  if(bone<d){d=bone;m=2;}
  float o=ring(p-float3(0,0,L),1.75,.17); if(o<d){d=o;m=3;} 
  return d; }
static float gear(float3 p,float r,float teeth,float a,float th){
  float l=length(p.xy); if(l>r+.8||abs(p.z)>th+.6) return max(l-r-.25,abs(p.z)-th);
  float an=atan2(p.y,p.x)+a; float t=clamp(sin(an*teeth)*2.6,-1.,1.);
  float d=l-r-.17*t; float sp=round(an/(TAU/6.))*(TAU/6.); float loc=an-sp;
  float hole=max(abs(l-r*.52)-r*.24,.17*r*.55-abs(sin(loc))*l+.02); hole=max(hole,-(abs(loc)*l-.16*r));
  d=max(d,-hole); float body=max(d,abs(p.z)-th);
  body=min(body,max(l-r*.22,abs(p.z)-th*1.9)); body=min(body,max(abs(l-r*.86)-.09*r,abs(p.z)-th*1.35));
  return body*.75; }
static float w1(float3 p,float T,thread int&m,thread float&gl){
  float d=1e9; m=4; float l=length(p.xy);
  float zi=clamp(round(p.z/2.6),1.,14.);
  for(int o=-1;o<=1;o++){ float i=zi+o; if(i<1.||i>14.) continue; float3 q=p; q.z-=i*2.6;
    float ph=i*.62; float an=atan2(q.y,q.x)-ph; float sec=round(an/(TAU/3.)); float a=sec*(TAU/3.)+ph;
    float R=4.9; float3 c=q-float3(R*cos(a),R*sin(a),0); float dir=fmod(i,2.)<.5?1.:-1.; float r=2.7+.35*sin(i*2.7);
    float g=gear(c,r,floor(r*7.),dir*TAU*T*3.+i,.16+.06*sin(i)); if(g<d){d=g;m=fmod(i+sec+3.,3.)<.5?5:4;} 
    float ax=length(c.xy)-.26; if(ax<d){d=ax;m=6;} }
  float wall=7.4-l; float an=atan2(p.y,p.x); float rb=abs(fract(p.z/2.6)-.5)*2.6; wall=min(wall,max(6.7-l,.22-0.+(rb-.42)));
  float ab=abs(fract(an/TAU*12.)-.5)*TAU/12.*l; wall=min(wall,max(6.9-l,ab-.22)); if(wall<d){d=wall;m=6;}
  { float ai=(floor(an/TAU*6.)+.5)*TAU/6.; float3 c=p; c.z-=(floor(p.z/5.2)+.5)*5.2; c.xy-=float2(cos(ai),sin(ai))*6.6; float b=length(c)-.27; gl+=.010/(.03+b*b); if(b<d){d=b;m=7;} }
  float o=ring(p-float3(0,0,L),1.75,.2); if(o<d){d=o;m=3;}
  float o2=max(abs(l-3.0)-1.0,abs(p.z-L)-.12); if(o2<d){d=o2;m=4;}
  return d; }
static float w2(float3 p,float T,thread int&m,thread float&gl){
  float2 c=p.xy-float2(.6*sin(p.z*.31),.5*cos(p.z*.27))*smoothstep(0.,6.,p.z)*smoothstep(L,L-8.,p.z);
  float l=length(c); float open=smoothstep(L-13.,L-2.,p.z);
  float d=4.3+open*4.+1.5*(fbm(float3(p.xy*.55,p.z*.5))-.45)*2.-l; d-=.10*sin(p.z*2.6+3.*n3(p*.8))*smoothstep(1.5,4.,l); d*=.62; m=8;
  { float an=atan2(c.y,c.x); float zc=round(p.z/2.3),ac=round(an/(TAU/7.)+.5*fmod(zc,2.)); float h=h21(float2(zc,fmod(ac+14.,7.)));
    if(h>.25){ float a=(ac-.5*fmod(zc,2.))*(TAU/7.); float3 q=float3(c,p.z-zc*2.3-.5*(h-.5)); q.xy=float2(dot(q.xy,float2(cos(a),sin(a))),dot(q.xy,float2(-sin(a),cos(a))));
      float bs=5.4+open*4.,tp=3.1+h*.9+open*4.; q.y+=.18*sin(q.x*3.+TAU*T*8.+h*9.); q.z+=.14*cos(q.x*2.6+TAU*T*8.+h*5.);
      float st=caps(q,float3(bs,0,0),float3(tp,0,0),.07+.03*h)*.7; float b=length(q-float3(tp,0,0))-.17-.10*h; if(st<d){d=st;m=9;} gl+=.0045/(.012+b*b); if(b*.8<d){d=b*.8;m=10;} } }
  for(int i=0;i<6;i++){ float f=i; float3 q=p-float3((fmod(f,2.)<.5?-1.:1.)*(2.55+.3*sin(f*5.)),1.0+.5*sin(f*2.4)+.3*sin(TAU*T*6.+f*1.7),5.+f*4.6); float pu=.12*sin(TAU*T*14.+f*2.);
    float r=.72+pu*.6; float b=length(q*float3(1.,1.25+pu,1.)); float s=max(abs(b-r)-.03,-q.y-.05); s=max(s*.7,b-r-.03); 
    float ta=1e9; { float a=atan2(q.z,q.x); float k=(floor(a/TAU*8.)+.5)*TAU/8.; float2 e=float2(cos(k),sin(k))*(r*.72); float2 w=q.xz-e+.13*float2(sin(q.y*3.+TAU*T*10.+k*2.),cos(q.y*2.6+TAU*T*10.+f)); ta=max(length(w)-.028*(1.+.4*q.y*.5),max(q.y,-q.y-2.5))*.6; }
    float jj=min(s,ta); gl+=.0022/(.03+jj*jj); if(jj<d){d=jj;m=11;} }
  float R=3.7; float3 e=p-float3(0,0,L+sqrt(R*R-1.35*1.35)); float s=max(length(e)-R,1.35-length(p.xy)); 
  if(s<d){d=s;m=12;}
  return d; }
static float tower(float3 p,thread float&id,thread float3&q){ float sd=p.x>0.?1.:-1.; float2 c=float2(max(round((abs(p.x)-4.3)/4.6),0.)*sd+(sd<0.?-.5:.5),round((p.z-2.4)/4.8));
  q=p-float3(sd*(4.3+4.6*(abs(c.x)-.5)),0,2.4+4.8*c.y); id=h21(c*1.7+3.1); float h=id*id*17.-1.; float up=h*.55-2.;
  return min(box(q-float3(0,(up-8.)*.5-2.,0),float3(1.75,(up+12.)*.5,1.95)),box(q-float3(0,h*.5-2.,0),float3(1.25,h*.5+4.,1.45))); }
static float w3(float3 p,float T,thread int&m,thread float&gl){
  float id; float3 q; float d=tower(p,id,q)*.75; m=13;
  float fl=p.y+6.; if(fl<d){d=fl;m=14;}
  { float zi=round((p.z-2.4)/4.8); float sd=p.x>0.?1.:-1.; float h=h21(float2(zi,sd*7.)); float3 s=p-float3(sd*2.42,-1.2+h*4.,zi*4.8+2.4+(h-.5)*2.); float b=box(s,float3(.17,.8+h*1.1,.05)); 
    if(zi>.5&&zi<7.5){ gl+=.0018/(.02+b*b); if(b<d){d=b;m=15+int(h*3.);} } }
  for(int i=0;i<3;i++){ float sd=i==0?-1.:i==1?1.:.35; float yy=i==0?-3.6:i==1?-2.4:-4.6; float sp=8.; float mv=(i==1?-1.:1.)*T*sp*(10.+i*2.); float z=p.z+mv; float cz=round(z/sp); float3 s=float3(p.x-sd*1.15,p.y-yy,z-cz*sp);
    float b=box(s,float3(.10,.045,.75))-.02; gl+=.0020/(.008+b*b); if(b<d){d=b;m=i==0?18:19;} }
  { float zi=clamp(round((p.z-10.)/11.),0.,2.); float3 s=p-float3(0,-1.9-zi*.55+(zi>1.5?7.5:0.),10.+zi*11.); float b=max(box(s,float3(3.5,.28,.55)),0.)-.02; if(b<d){d=b;m=20;} }
  float w=box(p-float3(0,2,L+1.),float3(8.5,12.,1.)); float hole=box(p-float3(0,0,L),float3(1.9,1.25,1.6)); w=max(w,-hole); if(w<d){d=w;m=13;}
  float fr=max(box(p-float3(0,0,L),float3(2.08,1.43,.12)),-box(p-float3(0,0,L),float3(1.9,1.25,1.))); gl+=.003/(.02+fr*fr); if(fr<d){d=fr;m=21;}
  return d; }
static float w4(float3 p,float T,thread int&m,thread float&gl){
  float3 q=p; float s=1.,d=-1e9,tr=1e9; float cell=8.; q.xy=(fract((q.xy)/cell+.5)-.5)*cell; q.z=(fract(q.z/cell)-.5)*cell; q/=cell*.5; s=cell*.5;
  d=-1e9; float w=.22*sin(TAU*T*5.+p.z*.05); float sc=1.; float dd=-1e9;
  for(int i=0;i<3;i++){ float3 a=fmod(abs(q*sc)+1.,2.)-1.; sc*=3.; float3 r=abs(1.-3.*abs(a)); float da=max(r.x,r.y),db=max(r.y,r.z),dc=max(r.z,r.x); float c=(min(da,min(db,dc))-1.)/sc; 
    if(c>dd){dd=c;tr=float(i);} q.xy=rot(w*(i==0?0.:1.))*q.xy; q=q+.0; }
  d=dd*s*.8; m=tr<.5?22:tr<1.5?22:23;
  float tube=1.9-length(p.xy); float en=max(smoothstep(4.,0.,p.z),smoothstep(L-5.,L,p.z)); tube=1.9+en*1.2-length(p.xy); d=max(d,tube);
  { float zc=(fract(p.z/cell)-.5)*cell; float o=length(float2(length(p.xy)-2.35,zc))-.075; gl+=.0035/(.02+o*o); if(p.z>3.&&p.z<L-3.&&o<d){d=o;m=24;} }
  float o=ring(p-float3(0,0,L),1.75,.17); if(o<d){d=o;m=3;} float o2=max(abs(length(p.xy)-3.4)-1.5,abs(p.z-L)-.15); if(o2<d){d=o2;m=23;}
  return d; }
static float map(int k,float3 p,float T,thread int&m,thread float&gl){ return k==0?w0(p,T,m,gl):k==1?w1(p,T,m,gl):k==2?w2(p,T,m,gl):k==3?w3(p,T,m,gl):w4(p,T,m,gl); }
static float mapd(int k,float3 p,float T){ int m; float g=0; return map(k,p,T,m,g); }
static bool aperture(int k,float2 p){ return k==2?length(p)<1.35:k==3?(abs(p.x)<1.9&&abs(p.y)<1.25):length(p)<1.75; }

static float3 ldir(int k){ return normalize(k==0?float3(.55,.30,.78):k==1?float3(.35,.6,-.72):k==2?float3(.2,.9,-.4):k==3?float3(-.5,.6,-.62):float3(.5,.65,-.57)); }
static float3 sky(int k,float3 rd){
  if(k==0){ float y=rd.y; float3 c=mix(float3(1.05,.36,.12),float3(.17,.10,.34),smoothstep(-.02,.40,y)); c=mix(c,float3(.05,.07,.22),smoothstep(.3,.95,y)); float sd=dot(rd,ldir(0)); c+=float3(1.6,.75,.25)*pow(max(sd,0.),14.)*.55; c+=float3(4,2.8,1.4)*smoothstep(.9905,.9925,sd);
    float3 pd=normalize(float3(-.62,.42,.72)); float3 u=normalize(cross(pd,float3(.3,1,0))),v=cross(u,pd); float2 q=float2(dot(rd,u),dot(rd,v)); if(dot(rd,pd)>0.){ float r=length(q); if(r<.17){ float3 n=float3(q/.17,sqrt(max(0.,1.-r*r/.0289))); float lt=max(dot(n,normalize(float3(.7,-.4,.35))),0.); c=mix(c,float3(.95,.55,.42)*(.65+.35*sin(q.y*70.+sin(q.x*20.)))*lt*1.3+c*.35,.9);} float2 e=q*rot(.35); float rr=length(e*float2(1.,4.2)); float rg=smoothstep(.215,.225,rr)*smoothstep(.36,.34,rr)*(.55+.45*sin(rr*130.)); if(!(r<.17&&e.y>0.)) c+=float3(1.,.72,.5)*rg*.55; }
    return c; }
  if(k==1) return float3(.9,.36,.08)*(.15+.85*pow(max(rd.z,0.),3.)); if(k==2) return float3(.005,.05,.09)+float3(.02,.12,.15)*max(rd.y,0.);
  if(k==3){ float y=rd.y; float3 c=mix(float3(.70,.11,.36),float3(.03,.02,.13),smoothstep(-.1,.55,y)); return c; }
  return mix(float3(.02,.08,.24),float3(.20,.50,.85),pow(max(rd.z,0.),3.)); }
static float fogd(int k){ return k==0?.012:k==1?.021:k==2?.040:k==3?.017:.021; }
static float3 fogc(int k,float3 rd){ return k==0?mix(sky(0,normalize(float3(rd.x,.04,rd.z))),float3(1.,.5,.25),.3):k==1?float3(.80,.27,.05)*(.25+.75*pow(max(rd.z,0.),4.)):k==2?float3(.005,.055,.10):k==3?float3(.34,.04,.30):float3(.05,.22,.52); }

static float shadow(int k,float3 p,float3 l,float T,float mx){ float r=1.,t=.06; for(int i=0;i<36&&t<mx;i++){ float d=mapd(k,p+l*t,T); if(d<.003) return 0.; r=min(r,11.*d/t); t+=clamp(d,.04,.9);} return clamp(r,0.,1.); }
static float ao(int k,float3 p,float3 n,float T){ float a=0.,s=1.; for(int i=1;i<=4;i++){ float h=.12*i*i*.6; a+=(h-mapd(k,p+n*h,T))*s; s*=.6; } return clamp(1.-.9*a,0.08,1.); }

struct Surf { float3 c; float3 e; float spec, refl, gloss; };
static Surf surf(int m,float3 p,thread float3&n,float T,float t){ Surf s; s.c=.5; s.e=0; s.spec=.2; s.refl=0; s.gloss=24;
  switch(m){
  case 1: s.c=float3(.86,.50,.26)*(.86+.22*fbm(p*float3(1.,1.,1.)*1.7)); s.spec=.06; break;
  case 2: s.c=mix(float3(.93,.86,.74),float3(.50,.34,.27),smoothstep(.35,.72,fbm(p*2.6))); s.spec=.18; break;
  case 3: s.c=float3(1.,.70,.28); s.e=float3(1.1,.62,.20)*.55; s.refl=.45; s.spec=1.; break;
  case 4: s.c=float3(.92,.56,.20)*(.75+.4*n3(p*7.)); s.refl=.42; s.spec=1.; s.gloss=40; break;
  case 5: s.c=float3(.72,.27,.13)*(.75+.4*n3(p*7.)); s.refl=.38; s.spec=.9; s.gloss=40; break;
  case 6: s.c=float3(.20,.17,.18)*(.7+.5*n3(p*4.)); s.refl=.22; s.spec=.6; break;
  case 7: s.c=0; s.e=float3(3.2,2.0,.85); break;
  case 8: { float f=fbm(p*.8); s.c=mix(float3(.06,.15,.24),float3(.30,.14,.40),smoothstep(.3,.65,f)); float v=smoothstep(.030,.0,abs(fbm(p*.55+3.)-.47)); s.e=float3(.03,.80,.70)*v*(.40+.35*sin(TAU*T*10.+p.z*.8)); s.spec=.5; s.gloss=50; break; }
  case 9: s.c=float3(.25,.14,.42); s.e=float3(.10,.04,.22); break;
  case 10: s.c=float3(.9,.4,.8); s.e=(h11(floor(p.z/2.3+.5))>.5?float3(2.3,.35,1.5):float3(.35,1.9,1.6)); break;
  case 11: s.c=float3(.5,.7,1.); s.e=float3(.35,.75,1.35)*.65; s.spec=.8; break;
  case 12: { float r=length(p.xy); float a=atan2(p.y,p.x); float f=n3(float3(cos(a)*9.,sin(a)*9.,r*1.3))*.6+n3(float3(cos(a)*26.,sin(a)*26.,r*2.))*.4; float3 ir=mix(float3(1.5,.55,.06),float3(.95,.16,.05),smoothstep(1.5,2.6,r))*(.35+1.1*f); ir=mix(float3(1.7,1.2,.25),ir,smoothstep(1.35,1.75,r+.35*(f-.5))); ir*=1.-.75*smoothstep(2.45,2.8,r); float3 sc=float3(.62,.52,.50)-float3(.0,.3,.3)*smoothstep(.06,.0,abs(fbm(p*2.2)-.45)); s.c=mix(ir,sc,smoothstep(2.7,2.95,r)); s.e=ir*.62*(1.-smoothstep(2.6,2.85,r)); s.spec=1.6; s.gloss=90; s.refl=.10; break; }
  case 13: case 20: { float3 an=abs(n); float2 u=an.x>an.z?p.zy:p.xy; float2 g=float2(u.x/.52,u.y/.66); float2 i=floor(g),f=fract(g); float on=h21(i+floor(p.z/4.8)*17.); float wm=step(.18,f.x)*step(f.x,.82)*step(.25,f.y)*step(f.y,.80)*(an.y<.5?1.:0.); s.c=float3(.10,.10,.17); s.refl=.16; s.spec=.7;
     float3 wc=on>.90?float3(.5,1.5,1.9):on>.80?float3(1.9,.6,1.3):float3(1.9,1.2,.45); if(m==13) s.e=wc*wm*step(.70,on)*(.35+.75*fract(on*37.)); else s.e=float3(.3,1.4,1.8)*step(abs(fract(p.y*3.6+.55)-.5),.12)*(an.y<.5?1.:0.); break; }
  case 14: { s.c=float3(.05,.05,.09); s.refl=.62; s.spec=.8; float2 q=p.xz; n=normalize(n+.05*float3(n3(p*5.)-.5,0,n3(p*5.+9.)-.5)); s.e=float3(1.2,.8,.3)*step(abs(q.x),.05)*step(fract(q.y*.5),.5); break; }
  case 15: s.c=0; s.e=float3(2.7,.25,1.3)*(.55+.45*step(.35,fract(p.y*1.6))); break;
  case 16: s.c=0; s.e=float3(.2,1.9,2.5)*(.55+.45*step(.3,fract(p.y*2.3))); break;
  case 17: s.c=0; s.e=float3(2.6,1.3,.18)*(.55+.45*step(.4,fract(p.y*1.1))); break;
  case 18: s.c=0; s.e=float3(2.8,.45,.22); break;
  case 19: s.c=0; s.e=float3(1.7,2.1,2.5); break;
  case 21: s.c=0; s.e=float3(2.4,1.7,.8); break;
  case 22: s.c=float3(.88,.90,.95)*(.92+.1*fbm(p*2.)); s.refl=.16; s.spec=.6; break;
  case 23: s.c=float3(1.,.66,.24); s.refl=.40; s.spec=1.; break;
  case 24: s.c=0; s.e=float3(.45,1.5,2.4); break; }
  return s; }

static float march(int k,float3 ro,float3 rd,float T,float mx,int steps,thread int&m,thread float&gl){ float t=.01; m=0; for(int i=0;i<steps&&t<mx;i++){ int mm; float d=map(k,ro+rd*t,T,mm,gl); if(d<.0012*t+.0008){m=mm;return t;} t+=d*.9; } return mx; }
static float3 shade(int k,float3 p,float3 rd,int m,float T,float t,bool full){
  float e=.0012*t+.001; float2 h=float2(1,-1)*e; float3 n=normalize(h.xyy*mapd(k,p+h.xyy,T)+h.yyx*mapd(k,p+h.yyx,T)+h.yxy*mapd(k,p+h.yxy,T)+h.xxx*mapd(k,p+h.xxx,T));
  Surf s=surf(m,p,n,T,t); float3 l=ldir(k); float df=max(dot(n,l),0.); float sh=(df>0.&&full&&k!=2)?shadow(k,p+n*.01,l,T,k==1||k==4?5.:16.):1.; float a=full?ao(k,p,n,T):.7;
  float3 lc=k==0?float3(2.0,1.12,.52):k==1?float3(1.7,1.05,.50):k==2?float3(.10,.32,.46):k==3?float3(.16,.18,.42):float3(1.75,1.45,1.05);
  float3 am=k==0?mix(float3(.20,.09,.13),float3(.15,.14,.36),n.y*.5+.5):k==1?float3(.05,.08,.15)+float3(.10,.26,.36)*max(-n.x*.6-n.y*.6,0.):k==2?mix(float3(.05,.03,.13),float3(.03,.15,.20),n.y*.5+.5):k==3?mix(float3(.30,.05,.26),float3(.05,.06,.22),n.y*.5+.5):mix(float3(.04,.08,.24),float3(.10,.19,.40),n.y*.5+.5);
  float3 c=s.c*(lc*df*sh+am*a); float3 hv=normalize(l-rd); c+=lc*s.spec*pow(max(dot(n,hv),0.),s.gloss)*sh*.8; float fr=pow(1.-max(dot(n,-rd),0.),4.);
  if(k==1||k==2) c+=s.c*(k==1?float3(1.2,.8,.45):float3(.25,.8,.9))*max(dot(n,-rd),0.)*exp(-t*.30)*a*(k==1?.30:.75);
  if(m==11) s.e*=.10+1.9*fr; if(k==0) c+=float3(1.2,.55,.25)*fr*.35*a; c+=s.e; 
  return c; }
static float3 trace(float g,float3 ro,float3 rd,float T){ int k=int(floor(g))%5; float3 thr=1.,col=0.; ro.z-=floor(g)*L; float tot=0.;
  for(int dep=0;dep<4;dep++){ float gl=0.; int m; float tp=rd.z>1e-4?(L-ro.z)/rd.z:1e9; float mx=k==0||k==3?95.:60.; float t=march(k,ro,rd,T,min(tp,mx),dep==0?170:120,m,gl);
    float3 gc=k==1?float3(.9,.42,.10):k==2?float3(.05,.30,.36):k==3?float3(.55,.16,.50):k==4?float3(.12,.42,.75):float3(0); 
    bool through=false; if(m==0&&tp<mx&&t>=tp-.001){ float3 q=ro+rd*tp; if(aperture(k,q.xy)) through=true; else { float g2=0.; float t2=march(k,q+rd*.002,rd,T,mx-tp,90,m,g2); gl+=g2; t=m?tp+.002+t2:mx; } }
    float ft=through?tp:t; float fog=1.-exp(-pow(ft*fogd(k),k==0?1.5:1.25)); float3 fc=fogc(k,rd);
    if(through){ fog*=.45; col+=thr*(fc*fog+min(gl,2.5)*gc*.5); thr*=1.-fog; ro=ro+rd*(tp+.0005); ro.z-=L; k=(k+1)%5; continue; }
    float3 c; if(m==0) c=sky(k,rd); else { float3 p=ro+rd*t; c=shade(k,p,rd,m,T,t,true);
      float e=.002*t+.002; float2 h=float2(1,-1)*e; float3 n=normalize(h.xyy*mapd(k,p+h.xyy,T)+h.yyx*mapd(k,p+h.yyx,T)+h.yxy*mapd(k,p+h.yxy,T)+h.xxx*mapd(k,p+h.xxx,T)); Surf s=surf(m,p,n,T,t);
      if(s.refl>.01){ float3 r=reflect(rd,n); float g3=0.; int m2; float t2=march(k,p+n*.02,r,T,25.,60,m2,g3); float3 rc=m2?shade(k,p+n*.02+r*t2,r,m2,T,t2,false):sky(k,r); rc=mix(rc,fogc(k,r),1.-exp(-t2*fogd(k)*1.2)); float fr=pow(1.-max(dot(n,-rd),0.),4.); bool metal=m==3||m==4||m==5||m==23; c=c*(metal?.72:1.)+rc*(metal?s.c:float3(1))*(s.refl+(1.-s.refl)*fr*.7); }
      c=mix(c,fc,fog); }
    col+=thr*(c+min(gl,2.5)*gc*.5); break; }
  return col; }

kernel void render(texture2d<float,access::write> out [[texture(0)]], constant U&u [[buffer(0)]], uint2 id [[thread_position_in_grid]]){
  if(id.x>=u.w||id.y>=u.h) return; float3 acc=0.; 
  for(uint s=0;s<u.spp;s++){ float n=s+.5; float2 j=fract(float2(.7548776662,.5698402909)*(n+u.seed*u.spp)); float sh=(fract((n+u.seed*u.spp)*.6180339887+h21(float2(id)))-.5)*.55;
    float f=u.frame+sh; float g=f/u.total*5.; if(g<0.) g+=5.; if(g>=5.) g-=5.; float T=f/u.total;
    float3 ro=path(g); float3 fw=normalize(path(g+.035)-path(g-.035+5.)+float3(0,0,5.*L)); if(g>=.035&&g<4.965) fw=normalize(path(g+.035)-path(g-.035));
    float3 rt=normalize(cross(float3(0,1,0),fw)),up=cross(fw,rt); float2 q=(float2(id)+j-float2(u.w,u.h)*.5)/float(u.w)*2.; q.y=-q.y; q.x*=.9333; q=rot(roll(g))*q;
    float3 rd=normalize(fw*.92+rt*q.x+up*q.y); float3 c=trace(g,ro,rd,T); acc+=min(c,6.); }
  float3 c=acc/float(u.spp); float2 v=(float2(id)+.5)/float2(u.w,u.h)-.5; c*=1.-.55*dot(v,v); c=(c*(2.51*c+.03))/(c*(2.43*c+.59)+.14); c=pow(clamp(c,0.,1.),1./2.1); c=mix(c,c*c*(3.-2.*c),.35); float l=dot(c,float3(.3,.59,.11)); c=clamp(mix(float3(l),c,1.22),0.,1.); out.write(float4(c,1),id); }
