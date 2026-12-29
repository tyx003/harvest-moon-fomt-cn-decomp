/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetNewKeys func_080088D4
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct RaceEntry { i32 start,limit,step,retreat,speed,pos; i16 timer,energy; u8 tick,pad1d,pad1e,rank; u16 pad20,state; u8 chance[8]; } RaceEntry;
void func_0805E5A4(void*,i32);
i32 SceneContext_InputGetNewKeys(void*);
void SoundManager_PlaySongById(void*,i32);
i32 func_080D0680(i32,i32);
i32 func_080D0688(i32,i32);
i32 func_080D099C(void);
#define H(o) (*(i16*)(obj+(o)))
#define U(o) (*(u16*)(obj+(o)))
#define B(o) (*(u8*)(obj+(o)))
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define ORD(ix) (*(i32*)((u8*)order+(u32)(ix)*4+HZ(ix)))
static inline void RaceScale(void *p,i32 v){*(u16*)((u8*)p+16)=v;}
#define SCALE(o,v) RaceScale(obj+(o),v)
i32 func_0805C6B4(u8 *obj)
{
 i32 order[4],positions[4],minpos,i,j,rank,k,kc,which,pos,mode,one;
 RaceEntry *p;
 u8 *sprite;
 i16 hi;
 p=(RaceEntry*)(obj+0x110c);
 minpos=0x6B80000;
 i=0;
 do {
  p->tick++;
  if(p->tick>9){p->tick=0;p->energy+=3;if(p->energy>254)p->energy=255;}
  switch(p->state){
  case 0:break;
  case 1:
   switch(i){
   case 0:SCALE(0x208,384);SCALE(0x390,384);func_0805E5A4(obj+0x470,0);break;
   case 1:SCALE(0x240,384);SCALE(0x3C8,384);func_0805E5A4(obj+0x4A8,0);break;
   case 2:
    if(B(0x10ee)==0)SCALE(0x278,384);else SCALE(0x2E8,384);
    SCALE(0x400,384);func_0805E5A4(obj+0x4E0,0);break;
   case 3:SCALE(0x2B0,384);SCALE(0x438,384);func_0805E5A4(obj+0x518,0);break;
   }
   p->timer=60;p->state=2;
  case 2:
   p->speed+=p->step;p->timer--;
   if(p->speed>=p->limit)p->timer=0;
   if(p->timer<=0){p->state=3;p->speed=p->limit;p->timer=60;}
   break;
  case 3:
   p->timer--;
   if(p->timer<=0){p->state=4;p->timer=func_080D0680(60,p->energy)+30;p->retreat=func_080D0680(p->limit-p->start,p->timer);}
   break;
  case 4:
   p->speed-=p->retreat;p->timer--;
   if(p->speed<=p->start)p->timer=0;
   if(p->timer<=0){
    p->state=0;p->speed=p->start;p->timer=12;
    switch(i){
    case 0:SCALE(0x208,256);SCALE(0x390,256);break;
    case 1:SCALE(0x240,256);SCALE(0x3C8,256);break;
    case 2:
     if(B(0x10ee)==0)SCALE(0x278,256);else SCALE(0x2E8,256);
     SCALE(0x400,256);break;
    case 3:SCALE(0x2B0,256);SCALE(0x438,256);break;
    }
   }
   break;
  }
  pos=p->pos-p->speed;
  p->pos=pos;
  positions[i]=pos;
  if(minpos>pos)minpos=pos;
  hi=pos>>16;
  if(hi>31){
   {i32 col=hi>>5;i32 m7=7;i32 idx=(i*8)+(col&m7);u32 off=(u32)idx<<2;u8 *base=obj+0x6B8;u8 *s=base+off;
   if((*(i16*)s&0xFFE0)!=(hi&0xFFE0))*(i16*)s=hi;}
  }
  i++;p++;
 }while(i<=3);
 for(i=0;i<=3;i++){
  rank=0;
  for(j=0;j<=3;j++){if(i!=j&&positions[i]>positions[j])rank++;}
  order[rank]=i;
 }
 rank=0;
 one=1;
 for(i=0;i<=3;i++){
  {i32 *op=(i32*)((u8*)order+(u32)i*4+HZ(i));do{j=*op;}while(0);
  p=(RaceEntry*)(obj+0x110c+j*44);
  if(p->rank==255){
   i32 lim=0xB80000;if(HZ(p)){lim=0;}
   if(p->pos<=lim){
    {u32 c13=0x10dc;i32 off=H(c13)*2;u32 c14=c13+2+HZ(lim);*(i16*)(obj+c14+off)=j;
    p->rank=H(c13)++;}
    if(p->rank==0){
     switch(*op){
     case 0:sprite=obj+0x208;k=0x76A;break;
     case 1:sprite=obj+0x240;k=0x746;break;
     case 2:if(B(0x10ee)==0){sprite=obj+0x278;k=0x752;}else{sprite=obj+0x2E8;k=0x776;}break;
     case 3:sprite=obj+0x2B0;k=0x75E;break;
     default:goto next;
     }
     func_0805E5A4(sprite,k);RaceScale(sprite,256);
    }
   }else if(B(0x10ee)==1&&j==2){
    {i32 keys=SceneContext_InputGetNewKeys(obj);u8 m1[1];m1[0]=1;if(HZ(keys)){m1[0]=2;}if(keys&m1[0]){
     SoundManager_PlaySongById(obj+28,168);
     if(p->energy>40){
      switch(p->state){
      case 0:case 4:p->state=1;goto energy;
      case 1:case 2:break;
      case 3:p->timer+=60;
      energy:p->energy-=40;break;
      }
     }
    }}
   }else if(p->state==0){
    if(p->timer>0)p->timer--;
    else{
     mode=0;
     if(i>0&&positions[order[i]]-positions[order[i-1]]>0x1FFFFF)mode=1;
     if(p->pos<=0x2FFFFFF)mode+=2;
     kc=p->chance[mode];
     if(kc>func_080D0688(func_080D099C(),100)){
      if(p->energy>39){
       p->energy-=40;p->state=1;
       if(B(0x10ee)==0)SoundManager_PlaySongById(obj+28,168);
      }
     }else p->timer=12;
    }
   }
  }else if(p->pos<0){p->speed=0;rank++;}
 next:;}
 }
 if(B(0x10ee)==1)minpos=positions[2];
 if(U(0x10cc)>48){
  minpos>>=16;
  if(minpos<U(0x10cc)+120){
   U(0x10cc)=minpos-120;
   if(U(0x10cc)<48)U(0x10cc)=48;
   {u16 v_;v_=1536-(1536-U(0x10cc))*2;U(0x10ca)=v_;v_=U(0x10cc);U(0x10ce)=v_;}
  }
 }
 return rank;
}
