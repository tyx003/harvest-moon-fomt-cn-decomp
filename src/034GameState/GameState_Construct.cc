/* HMcn semantic names: generated ABI aliases */
#define GameState_Construct func_08010338
#include "prelude.h"

namespace API103 {extern "C" {
void *D_08009A50(void*,const char*); void D_0809A5C4(void*); void *D_0800E334(void*,const char*,const u8*); void *D_0800FF6C(void*);
void *D_0809B40C(void*,const char*); void D_0809E920(void*); void D_0809C0F4(void*); i32 D_08010328(void);
void D_080114D8(void*); void D_0809A2E4(void*); void D_080114F0(void*); void D_0809C7B0(void*); void D_0809C8C4(void*); void D_0809BB7C(void*); void D_080A1480(void*); void D_0809BF1C(void*); void D_0809BA20(void*); void AdjustStatusValueClamped(void*,i32);
i32 func_080D099C(void); u32 func_080D0706(u32,u32); bool method_0800A78C__C9FieldPlot(void*); void D_0800A13C(void*,i32,i32);

}}
using namespace API103;
typedef struct {i32 x,y;} Pos103;
typedef struct {u8 a:1,b:1,c:1,d:1,e:1,f:3; u8 g:5,h:3;u16 i:2,j:7,k:6,l:1;u8 n:1;} Flags103;
struct D1_103{u8 b:2,c:5,d:1;}__attribute__((packed));struct Lo103{u8 e:5,r:3;}__attribute__((packed));union D2_103{struct{Lo103 lo;u8 hi;}__attribute__((packed,aligned(2))) s;struct{u16 e:5,f:6,g:5;}__attribute__((packed,aligned(2))) w;}__attribute__((packed,aligned(2)));struct Desc103{u8 a;D1_103 x;D2_103 y;};static inline D1_103 MkD1(u8 b,u8 c){D1_103 x;x.b=b;i8 four=c<<2;*(i8*)&x=(*(i8*)&x&-125)|four;return x;}static inline D2_103 MkD2(u8 e,u8 f){D2_103 y;{Lo103 t=y.s.lo;t.e=e;y.s.lo=t;}y.w.f=f;return y;}struct Args103{i32 a,b;Desc103 d;};static inline void SetDesc(u8 a,D1_103 x,Desc103*d,D2_103 y){d->a=a;d->x=x;d->y=y;}struct Hdr103{i32 x,y;Desc103 d;};static inline void initH(Hdr103*h,const i32&a,const i32&b,const Desc103&d){h->x=0;h->y=0;h->d=d;}
typedef struct {u16 a:10,b:6,c:10,d:6,e:10,f:6;} Item103;
typedef struct {u32 a:2,b:17,c:13;} Bits103;struct Nib103{u8 lo:4,hi:4;};struct F2C4A_103{u8 lo:3,b3:1,b4:1,b5:1,b6:1,b7:1;};
// Native Field/FieldPlot API from original include/field.hh.
// Physical ROM adds GetUnk8 rejection to the reference's occupancy predicate.
struct Plot103 {
 u32 kind:2;u32 id:6;u32 count:4;u32 flag:5;u32 cached:3;u32 rest:12;
 bool Occupied()const{return method_0800A78C__C9FieldPlot((void*)this);}
 int GetUnk8()const{return count;}
 void Put(int id,int amount){D_0800A13C(this,id,amount);}
};
template<unsigned Width,unsigned Height> struct Field103 {
 Plot103 plots[Width*Height];
 Plot103 const&PlotAt(int x,int y)const{return plots[x+y*Width];}
 Plot103&PlotAt(int x,int y){return plots[x+y*Width];}
 bool FindRandomSpotFor(int id,i32(&pos)[2])const{
  bool big=id>0x1A;
  for(u32 i=0;i<100;i++){
   int x,y;
   if(big){x=func_080D0706(API103::func_080D099C(),Width-1);y=func_080D0706(API103::func_080D099C(),Height-1);}
   else{x=func_080D0706(API103::func_080D099C(),Width);y=func_080D0706(API103::func_080D099C(),Height);}
   if(PlotAt(x,y).Occupied())continue;
   if(big){
    if(PlotAt(x+1,y).Occupied())continue;
    if(PlotAt(x,y+1).Occupied())continue;
    if(PlotAt(x+1,y+1).Occupied())continue;
   }
   if(PlotAt(x,y).GetUnk8())continue;
   if(big){
    if(PlotAt(x+1,y).GetUnk8())continue;
    if(PlotAt(x,y+1).GetUnk8())continue;
    if(PlotAt(x+1,y+1).GetUnk8())continue;
   }
   pos[0]=x;pos[1]=y;return true;
  }
  return false;
 }
 void PutAtRandom(int id){
  i32 pos[2];
  if(FindRandomSpotFor(id,pos)){
   bool big=id>0x1A;
   PlotAt(pos[0],pos[1]).Put(id,8);
   if(big){
    PlotAt(pos[0]+1,pos[1]).Put(id+1,8);
    PlotAt(pos[0],pos[1]+1).Put(id+2,8);
    PlotAt(pos[0]+1,pos[1]+1).Put(id+3,8);
   }
  }
 }
};
static inline void init103(u8*p,const i32*a,const i32*b,const Desc103*d){*(i32*)(p+8)=*b;*(i32*)(p+12)=*b;*(Desc103*)(p+16)=*d;}
static inline void clear103(u8*p,const i32*v,i32 n){do{*p=*v;n--;p++;}while(n>0);}
struct BD103{u8 v;}__attribute__((packed));extern "C" void *GameState_Construct(u8 *p,const char*farmName,const char*farmerName,BD103 birthDate,const char*dogName) {
i32 zero1,zero2; u32 i; i32 n; u8 *q; Item103 *item;
((Flags103*)p)->a=0;((Flags103*)p)->b=0;((Flags103*)p)->c=0;((Flags103*)p)->d=0;((Flags103*)p)->e=0;
*(u32*)p &= 0xFFFC1FFF;
((Flags103*)p)->j=0;((Flags103*)p)->k=0;((Flags103*)p)->l=0;((Flags103*)p)->n=0;
Args103 args;args.a=29;args.b=0;{u8 one=1;D1_103 x=MkD1(0,1);Desc103*d=&args.d;D2_103 y=MkD2(6,0);d->a=one;d->x=x;d->y=y;}initH((Hdr103*)(p+8),args.a,args.b,args.d);

D_08009A50(p+20,farmName);D_0809A5C4(p+0x1AA8);D_0800E334(p+0x1BD8,farmerName,&birthDate.v);D_0809B40C(p+0x1C70,dogName);D_0800FF6C(p+0x1CA0);
item=(Item103*)(p+0x1CCC);{u32 v=0x234;item->a=v;}item->b=0;item->c=0;item->d=0;item->e=0;
u32 chk=0;D_0809E920(p+0x1CD4);D_0809C0F4(p+0x214C);
i32 v21=D_08010328();if(*(u8*)&chk)p[1]=7;u8*q21=p+0x21CC;*(i32*)q21=v21;*(i32*)(q21+4)=0;p[0x21E0]=0;p[0x21F0]=0;p[0x2200]=0;
zero1=0;clear103(p+0x21D4,&zero1,8);
zero2=0;do{clear103(q21+16,&zero2,4);}while(0);
D_080114D8(p+0x2210);D_0809A2E4(p+0x2214);
{u8*o=p+0x2C1C;((Bits103*)(o+44))->a=3;((Bits103*)(o+44))->b=0;F2C4A_103*f=(F2C4A_103*)(o+46);f->b3=0;f->b4=0;f->b5=0;f->b6=0;f->b7=0;}

{u8*q=p+0x2C4C;i32 n=9;do{u32 z=0;q[0]=z;*(u16*)(q+2)=z;q+=4;n--;}while(n!=-1);}
D_080114F0(p+0x2C74);D_0809C7B0(p+0x2C80);D_0809C8C4(p+0x2E58);D_0809BB7C(p+0x3480);
q=p+0x3494;n=2;do{((Nib103*)q)->lo=0;q+=16;n--;}while(n!=-1);
p[0x34C4]=0;p[0x34C5]=0;D_080A1480(p+0x34C8);D_0809BF1C(p+0x34D8);D_0809BA20(p+0x34DC);AdjustStatusValueClamped(p+0x1C70,50);
i32 pd0,pd1,pd2,pd3,pd4,pd5,pd6,pd7,pd8,pd9,pd10,pd11,pd12,pd13,pd14,pd15,pd16,pd17,pd18,pd19,pd20,pd21,pd22,pd23,pd24,pd25,pd26,pd27,pd28,pd29,pd30,pd31,pd32,pd33,pd34,pd35,pd36,pd37,pd38,pd39,pd40,pd41,pd42,pd43,pd44,pd45,pd46,pd47,pd48,pd49,pd50,pd51,pd52,pd53,pd54,pd55,pd56,pd57,pd58,pd59,pd60,pd61,pd62,pd63,pd64,pd65,pd66,pd67,pd68,pd69,pd70,pd71,pd72,pd73,pd74,pd75,pd76,pd77,pd78,pd79,pd80,pd81,pd82,pd83,pd84,pd85,pd86,pd87,pd88,pd89,pd90,pd91,pd92,pd93,pd94,pd95,pd96,pd97,pd98,pd99;for(u32 i=0;i<10;i++) ((Field103<43,25>*)(p+0x9DC))->PutAtRandom(31);
for(u32 i=0;i<5;i++) ((Field103<43,25>*)(p+0x9DC))->PutAtRandom(35);
for(u32 i=0;i<10;i++) ((Field103<43,25>*)(p+0x9DC))->PutAtRandom(27);
for(u32 i=0;i<300;i++) ((Field103<43,25>*)(p+0x9DC))->PutAtRandom(21);
for(u32 i=0;i<50;i++) ((Field103<43,25>*)(p+0x9DC))->PutAtRandom(22);
for(u32 i=0;i<50;i++) ((Field103<43,25>*)(p+0x9DC))->PutAtRandom(23);
return p;}
