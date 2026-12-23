/* INWARD codec: 320x136 RGBA frames -> Genesis frames (128 B palette, 17x64 word map, 680 tiles).
   Every tile picks one of four 16-colour palettes at normal or shadow brightness, so up to 122 colours per frame.
   Palettes carry over from frame to frame so the picture stays steady in motion.
   usage: quant in.raw warmup_frames out.bin preview.rgb */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define W 320
#define H 136
#define NT 680
static const float LV[2][8]={{0,52,87,116,144,172,206,255},{0,29,52,70,87,101,116,130}};   /* what the video chip really outputs */
static float px[NT][64][3], F[4][16][3], C[8][16][3]; static int Q[4][16][3]; static unsigned char in[W*H*4]; static int tp[NT]; static unsigned char ti[NT][64]; static float te[NT];
static const float WT[3]={.36f,.50f,.24f};
static unsigned rs=12345; static unsigned rnd(void){rs^=rs<<13;rs^=rs>>17;rs^=rs<<5;return rs;}
static float inv(int s,float v){const float*l=LV[s];if(v<=0)return 0;for(int i=0;i<7;i++)if(v<l[i+1])return i+(v-l[i])/(l[i+1]-l[i]);return 7;}
static void bake(void){for(int p=0;p<4;p++)for(int i=0;i<16;i++)for(int k=0;k<3;k++){int q=i?(int)lrintf(F[p][i][k]):0;q=q<0?0:q>7?7:q;Q[p][i][k]=q;C[p*2][i][k]=LV[0][q];C[p*2+1][i][k]=LV[1][q];}}
static float tile(int t,int c,unsigned char*o){float R[16],G[16],B[16];for(int i=0;i<16;i++){R[i]=C[c][i][0];G[i]=C[c][i][1];B[i]=C[c][i][2];}float e=0;
 for(int j=0;j<64;j++){float r=px[t][j][0],g=px[t][j][1],b=px[t][j][2],D[16];for(int i=0;i<16;i++){float x=R[i]-r,y=G[i]-g,z=B[i]-b;D[i]=x*x*WT[0]+y*y*WT[1]+z*z*WT[2];}
  float m=D[0];int k=0;for(int i=1;i<16;i++)if(D[i]<m){m=D[i];k=i;}e+=m;if(o)o[j]=k;}return e;}
static void assign(void){for(int t=0;t<NT;t++){float b=1e30f;for(int c=0;c<8;c++){float e=tile(t,c,0);if(e<b){b=e;tp[t]=c;}}te[t]=tile(t,tp[t],ti[t]);}}
static void seed(int p,int i){int t=0;float b=-1;for(int k=0;k<24;k++){int u=rnd()%NT;if((tp[u]>>1)!=p&&k<18)continue;if(te[u]>b){b=te[u];t=u;}}
 int j=rnd()%64;float w=-1;for(int n=0;n<16;n++){int v=rnd()%64,c=tp[t],k=ti[t][v];float e=0;for(int q=0;q<3;q++){float d=C[c][k][q]-px[t][v][q];e+=d*d*WT[q];}if(e>w){w=e;j=v;}}
 int s=tp[t]&1;for(int q=0;q<3;q++)F[p][i][q]=inv(s,px[t][j][q]);}
static void update(float mix,int reseed){static double S[4][16][4];memset(S,0,sizeof S);for(int t=0;t<NT;t++){int p=tp[t]>>1,s=tp[t]&1;for(int j=0;j<64;j++){double*a=S[p][ti[t][j]];for(int k=0;k<3;k++)a[k]+=inv(s,px[t][j][k]);a[3]++;}}
 for(int p=0;p<4;p++)for(int i=1;i<16;i++){double*a=S[p][i];if(a[3]>5){for(int k=0;k<3;k++)F[p][i][k]+=mix*((float)(a[k]/a[3])-F[p][i][k]);}else if(reseed)seed(p,i);}
 if(reseed){bake();for(int p=0;p<4;p++)for(int i=1;i<16;i++)for(int j=0;j<i;j++)if(!memcmp(Q[p][i],Q[p][j],sizeof Q[p][i])){seed(p,i);break;}}}
int main(int c,char**a){FILE*f=fopen(a[1],"rb"),*o=fopen(a[3],"wb"),*v=fopen(a[4],"wb");int warm=atoi(a[2]),n=0;double tot=0;
 static const int B4[4][4]={{0,8,2,10},{12,4,14,6},{3,11,1,9},{15,7,13,5}};
 for(int p=0;p<4;p++)for(int i=1;i<16;i++)for(int k=0;k<3;k++)F[p][i][k]=(rnd()%700)/100.f;
 while(fread(in,1,sizeof in,f)==sizeof in){
  for(int t=0;t<NT;t++)for(int j=0;j<64;j++){int x=(t%40)*8+(j&7),y=(t/40)*8+(j>>3);for(int k=0;k<3;k++)px[t][j][k]=in[(y*W+x)*4+k];}
  bake();int it=n==0?40:6;for(int i=0;i<it;i++){assign();update(n==0?1.f:.55f,i<it-2);bake();}assign();
  if(n++<warm)continue;
  unsigned char pal[128],map[17*128],til[NT*32],rgb[W*H*3];memset(map,0,sizeof map);
  for(int p=0;p<4;p++)for(int i=0;i<16;i++){int w=(Q[p][i][2]<<9)|(Q[p][i][1]<<5)|(Q[p][i][0]<<1);pal[(p*16+i)*2]=w>>8;pal[(p*16+i)*2+1]=w;}
  for(int t=0;t<NT;t++){int cc=tp[t],p=cc>>1,s=cc&1,m=(s?0:0x8000)|(p<<13)|(t+1);int mo=(t/40)*128+(t%40)*2;map[mo]=m>>8;map[mo+1]=m;
   for(int j=0;j<64;j++){float e[3]={0,0,0};int pk[4];for(int q=0;q<4;q++){float bd=1e30f;int bk=0;for(int i=0;i<16;i++){float d=0;for(int k=0;k<3;k++){float z=px[t][j][k]+e[k]*.8f-C[cc][i][k];d+=z*z*WT[k];}if(d<bd){bd=d;bk=i;}}pk[q]=bk;for(int k=0;k<3;k++)e[k]+=px[t][j][k]-C[cc][bk][k];}
     #define LU(i) (C[cc][i][0]*.3f+C[cc][i][1]*.59f+C[cc][i][2]*.11f)
     for(int x=0;x<3;x++)for(int y=0;y<3-x;y++)if(LU(pk[y])>LU(pk[y+1])){int z=pk[y];pk[y]=pk[y+1];pk[y+1]=z;}
     int x=(t%40)*8+(j&7),y=(t/40)*8+(j>>3),i=pk[B4[y&3][x&3]>>2];if(j&1)til[t*32+(j>>1)]|=i;else til[t*32+(j>>1)]=i<<4;
     for(int k=0;k<3;k++)rgb[(y*W+x)*3+k]=C[cc][i][k];}
   tot+=te[t];}
  fwrite(pal,1,128,o);fwrite(map,1,sizeof map,o);fwrite(til,1,sizeof til,o);fwrite(rgb,1,sizeof rgb,v);}
 printf("%d frames, rms error %.2f\n",n-warm,sqrt(tot/((double)(n-warm)*NT*64)));return 0;}
