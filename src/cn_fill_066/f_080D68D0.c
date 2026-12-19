#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 *MinRef(u32 *a,u32 *b){if(*a>*b)return b;return a;}
void func_080D66A4(void *p);
void func_080D684C(u8 *p,u32 start,u32 count);
void func_080D68D0(u8 *p,u32 start,u32 count){
u32 room; u32 *sel; u32 sum; u32 off; u32 rem;
if(start>511)return;
if(count==0)return;
if(start==0 && count>511){func_080D66A4(p);return;}
if(start<=255){room=256-start;sel=MinRef(&count,&room);rem=*sel;func_080D684C(p+4,start,rem);}
sum=start+count;
if(sum>256){if(start>255)off=start-256;else off=0;rem=sum;rem-=256;rem-=off;func_080D684C(p+64,off,rem);}
{u8 v=0;if(p[4]!=0)v=(0-(u32)p[64])>>31;{u8 z=0;p[0]=v;p[1]=z;}}
}
