#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct __attribute__((packed,aligned(4))) A0Flags {u32 low:6;u32 mid:7;u32 high:8;u32 flag:1;u32 level:3;u32 enabled:1;u32 rest:6;} A0Flags;
typedef struct {u16 low:6;u16 mid:7;u16 x:3;u16 z2;} A0Mid;
typedef struct {u16 h0;u16 x:6;u16 level:3;u16 y:7;u16 z2;} A0Lv;
typedef struct __attribute__((packed)) A0Q {u8 pad[9];u32 state:2;} A0Q;
typedef struct __attribute__((packed,aligned(4))) A0R {u8 pad[27];u32 first:7;u32 a:2;u32 b:2;u32 c:2;u32 d:2;u32 e:2;} A0R;
typedef struct __attribute__((packed)) {u8 pad[58];u32 a:5;u32 b:2;u32 c:1;u32 d:3;u32 e:2;u32 f:3;} NpcAvailabilityBits;
typedef struct __attribute__((packed)) {u8 pad[75];u32 x:2;} A0R2;
typedef struct __attribute__((packed)) {u8 pad[3];u32 x:1;u32 en:1;} A0E;
typedef struct PairA0 { u32 w[2]; struct{u8 q[3];} e[0]; } PairA0;
i32 func_0809FEC8(void*);
u32 func_080D099C(void);
u32 func_080D0688(u32,u32);
u32 func_080D0692(u32,u32);
void func_0809DE20(void*,u32);
u32 func_0809DEE4(void*);
void func_0809DFAC(void*,u32,u32);
u32 func_0809DD74(void*);
void func_0809DDA8(void*,u32);
void func_0809E884(void*);
void func_0809E624(void*);
void func_0809E530(void*);
void func_0809E1D8(void*);
void func_0809E23C(void*,u32);
void func_0809DDA0(void*,void*);
void func_0809E200(void*,void*);
void func_0809E3CC(void*,u32);
u32 func_0809DEF4(void*);
u32 func_0800C610(void*);
void *func_0800C5AC(void*,u32);
u32 func_0809AC60(void*);
void func_0809DEFC(void*,u32);
void func_0809DF88(void*);
u32 func_0800E950(void*);
void *func_080A00E8(void*,u32);
void func_080A11D8(void*,u32);
void func_080A12C8(void*,u32);
void func_080A13C4(void*);
void func_080A1424(void*);
#define TICK(o) func_0809DE20(p+(o),func_080D0688(func_080D099C(),100))
#define TICKS(o) func_0809DFAC(p+(o),active,func_080D0688(func_080D099C(),100))
#define SLOT(o,k) {u8 *v=p+(o);u32 zz;func_0809E1D8(v);func_0809E23C(&tmp,k);func_0809DDA0(v,&tmp);zz=0;func_0809E200(v,&zz);func_0809E3CC(w,k);}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define GROW(o,K,T,lim) if(func_0809DEF4(p+(o))<=4 && (!active || kind==K)){u32 t=(T);u8 *v=p+((HZ(t)+(o)/4)<<2);const u8 *tb=(const u8*)(lim);while(func_0809DEF4(v)<=4 && t>=*(const u8*)(func_0809DEF4(v)+(u32)tb)){func_0809DEFC(v,2500);func_0809DF88(v);}}
void func_080A0550(u8 *p,u8 *q,u8 *r,void *arg, u8 *farm)
{
 PairA0 tmp;
 i32 kind;
 i32 active;
 u32 old,total,i,count;
 u8 *w;
 void *entry;
 ((A0Flags*)p)->flag=0;
 kind=func_0809FEC8(p);
 active=0; if(kind) active=1;
TICK(112);
TICK(132);
{u8 *v=p+0x98; if(func_0809DEE4(v)<=4 || ((A0Q*)q)->state==1) func_0809DFAC(v,active,func_080D0688(func_080D099C(),100));}
TICK(176);
TICK(196);
func_0809E884(p+0xd8);
TICK(240);
TICK(260);
TICK(280);
TICK(300);
TICK(320);
TICKS(340);
TICK(364);
TICK(384);
TICK(404);
TICK(424);
TICK(444);
TICK(464);
TICKS(484);
TICK(508);
TICKS(528);
TICK(552);
TICK(572);
TICK(592);
TICKS(612);
if(((A0Q*)q)->state==1) {u8 *v=p+0x27c;old=func_0809DD74(v);func_0809DE20(v,func_080D0688(func_080D099C(),100));if(func_0809DD74(v)>old)func_0809DDA8(v,func_0809DD74(v)-old);}
func_0809E624(p+0x290);
TICK(680);
TICK(700);
TICK(720);
TICKS(740);
TICK(764);
if(((NpcAvailabilityBits*)r)->b==2){TICK(784);}
if(((NpcAvailabilityBits*)r)->e==2){TICK(808);}
if(((A0E*)p)->en)func_0809E530(p+4);
{u8 *v=p+828;u32 zz;func_0809E1D8(v);func_0809E23C(&tmp,0);func_0809DDA0(v,&tmp);zz=0;func_0809E200(v,&zz);w=p+0x438;func_0809E3CC(w,0);}
SLOT(864,1)
SLOT(900,2)
SLOT(936,3)
SLOT(972,4)
SLOT(1008,5)
SLOT(1044,6)
if(((A0R*)r)->a==2 || ((A0R*)r)->b==2 || ((A0R*)r)->c==2 || ((A0R*)r)->d==2 || ((A0R*)r)->e==2 || ((A0R2*)r)->x==2) {if(*(u32*)(p+0x470)!=60)(*(u32*)(p+0x470))++;}

if(func_0809DEF4(p+0x98)<=4 && (!active || kind==3)) {
if(func_0800C610(farm+0x3fc)==8){total=0;for(i=0;i<8;i++){entry=func_0800C5AC(farm+0x3fc,i);if(entry)total+=func_0809AC60(entry);}total>>=3;
{u8 *v=p+0x98;const u8 *tb=(const u8*)0x08103BFD;while(func_0809DEF4(v)<=4 && total>=*(const u8*)(func_0809DEF4(p+0x98)+(u32)tb)) {func_0809DEFC(v,2500);func_0809DF88(v);}}}}
GROW(340,12,((A0Flags*)p)->high,135281666)
GROW(484,19,(((u32)*(u16*)p<<19)>>25),135281671)
GROW(528,21,func_0800E950(arg),135281676)
GROW(612,25,(((u32)*(u8*)p<<26)>>26),135281681)
if(((A0Lv*)p)->level<=4){total=0;count=0;for(i=0;i<=42;i++){switch(i){case 23:case 26:case 30:case 33:case 34:case 35:break;default:entry=func_080A00E8(p,i);if(entry){total+=func_0809DD74(entry);count++;}break;}}{extern const u8 D_08103C16[];old=func_080D0692(total,count);{u32 lv;while((lv=((A0Lv*)p)->level)<=4 && old>=D_08103C16[lv]){
if(!active || kind==3)func_0809DEFC(p+152,2500);
if(!active || kind==12)func_0809DEFC(p+340,2500);
if(!active || kind==19)func_0809DEFC(p+484,2500);
if(!active || kind==21)func_0809DEFC(p+528,2500);
if(!active || kind==25)func_0809DEFC(p+612,2500);
if(!active || kind==31)func_0809DEFC(p+740,2500);
((A0Lv*)p)->level++;}}}}
func_080A11D8(&tmp,0);*(PairA0*)(p+48)=tmp;
func_080A11D8(&tmp,1);*(PairA0*)(p+56)=tmp;
func_080A11D8(&tmp,2);*(PairA0*)(p+64)=tmp;
func_080A12C8(&tmp,0);*(PairA0*)(p+72)=tmp;
func_080A12C8(&tmp,1);*(PairA0*)(p+80)=tmp;
func_080A12C8(&tmp,2);*(PairA0*)(p+88)=tmp;
func_080A13C4(&tmp);*(PairA0*)(p+96)=tmp;
func_080A1424(&tmp);*(PairA0*)(p+104)=tmp;
}
