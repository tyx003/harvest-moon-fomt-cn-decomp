#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 Add(u32 a,u32 b){return b+a;}
static inline u32 *MinRef(u32 *a,u32 *b){if(*a>*b)return b;return a;}
void func_080D6684(u8 *p);
void func_080D67CC(u8 *p,u32 start,u32 count);
void func_080D684C(u8 *p,u32 start,u32 count){
u32 *roomPtr; u32 room; u32 *sel; u32 sum; u32 off; u32 rem;
if(start>255)return;
if(count==0)return;
if(start==0 && count>255){func_080D6684(p);return;}
if(start<=127){room=128-start;sel=MinRef(&count,&room);rem=*sel;func_080D67CC(p+4,start,rem);}
sum=Add(count,start);
if(sum>128){off=0;if(start>127)off=start-128;rem=sum;rem-=128;rem-=off;func_080D67CC(p+32,off,rem);}
{u8 v=0;if(p[4]!=0)v=(0-(u32)p[32])>>31;{u8 z=0;p[0]=v;p[1]=z;}}
}
