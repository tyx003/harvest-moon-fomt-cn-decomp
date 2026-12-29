#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 a:4,b:6,c:6; } Slot;
typedef struct { u32 h; u16 g[28][28]; } Grid;
static inline u8 *Row(u8 *p,u32 off){u8 *t=p+4;return t+off;}
static inline u8 *Row2(u8 *p,u32 off){return (u8 *)(off+(u32)(p+4));}
static inline u8 *Row3(u8 *p0,u32 off){u8 *p=p0;u8 *t=p+4;return t+off;}
void *func_0809C8C4(void *arg0) {
 u8 *p=(u8*)arg0; Slot *e; u32 i,j,a,b,c,d,f; u32 g; u8 *q; u32 next,off;
 *(u32*)p=0;
 q=p+0x624; a=-2;b=-3;c=-5;d=-9;f=-17;g=-33; {i16 z[1];z[0]=0;*q=z[0];}
 do{q=p+0x625;}while(0); *q=0;
 p[0x626]=p[0x626]&a&b&c&d&f&g;
 {u32 m1,m2,m3; i=0; m1=-16;m2=0xFFFFFC0F;m3=3; top: do{j=0;off=i<<3;next=i+1;off-=i;off<<=3;{u8 *t=p+4; e=(Slot*)(off+(u32)t);}do{*(u8*)e&=m1;*(u16*)e&=m2;((u8*)e)[1]&=m3;e=(Slot*)((u8*)e+2);j++;}while(j<=27);i=next;}while(0); if(i<=27) goto top;}
 return p; }
