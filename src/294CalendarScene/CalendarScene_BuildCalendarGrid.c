#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 type:4,col:4;} TC306;typedef struct {u8 row:4,pad:4;} RP306;
typedef struct CalEntry {u32 id:8,day:8,type:4,col:4,row:4,pad:4;} CalEntry;
extern u8 D_081049AE[];
i32 func_080D0688(i32,i32);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u8 pad[0x1EC];CalEntry ent[10];} Cal306;
#define E(s) (((Cal306*)a)->ent[s])
void func_080A2A74(u8 *a) {
 i32 d1,d2;i32 kk;u8 *t1; i32 i,j,row,slot,day,col,base,nextcol,nextday,k,t,type;
 i16 *month,*mp; u8 *q,*bits,*cur,*out,*table,*p;
 {i32 m,next;u8 z;u8 *b,*d; i=0;z=0;b=a+0x1B4;do {{i32 off,sh;sh=i<<3;next=i+1;off=sh-i;m=6;d=(u8*)(off+(u32)b);d+=6;}do {*d=z;d--;m--;}while(m>=0);i=next;}while(i<=5);}
 {i32 n;for(n=0;n<10;n++)E(n).id=255;}
 {i32 y,m;y=*(i16*)(a+0x1E0)*4;mp=(i16*)(a+0x1E2);m=*mp;i=y+m;col=func_080D0688(i*2,7);}
 table=(u8*)0x0810448A+1;row=0;slot=1;day=1;p=a+0x1DE;
 do {
 {i32 ix=row*7+col;u8*b=a+0x1B4;b[ix]=day;}
 if(((u32)(*p<<25)>>27)+1==day) {do{do{a[0x1E4]=col;}while(0);}while(0);a[0x1E5]=row;}
 for(k=0;k<=16;k++) {kk=k*2;
 if(table[kk]==*(i16*)(a+0x1E2) && (t1=table+1,*(u8*)(kk+(u32)t1)==day)) {
 {i32 o;o=0x1EC;(a+slot*4)[o]=k;o=0;}a[slot*4+0x1ED]=day;
 ((TC306*)(a+slot*4+0x1EE))->type=1;((TC306*)(a+slot*4+0x1EE))->col=col;
 ((RP306*)(a+slot*4+0x1EF))->row=row;
 d1=k^slot;d2=d1^row;d1=d2^day;d2=d1^col;d1=d2^k;d2=d1^slot;d1=d2^row;d2=d1^day;d1=d2^col;d2=d1^k;slot++;
 }
 }
 t=*(i16*)(a+0x1E0);
 if(t!=-1 && *(i16*)(a+0x1E2)==*(i16*)(a+0x1E8) && day==*(i16*)(a+0x1EA)) {
 if(t==*(i16*)(a+0x1E6)) {E(slot).id=17;E(slot).type=2;}else {E(slot).id=18;E(slot).type=3;}
 E(slot).day=day;E(slot).col=col;E(slot).row=row;
 slot++;
 }
 col++;if(col>6){col=0;row++;}
 day=(u8)(day+1);
 }while((u32)day<=30);
}
