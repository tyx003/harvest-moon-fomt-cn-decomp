#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 Add(u32 a,u32 b){return b+a;}
static inline u32 *MinRef(u32 *a,u32 *b){if(*a>*b)return b;return a;}
void func_080D66F4(u8*);
void func_080D69F8(u8*,u32,u32);
void func_080D6A7C(u8 *p,u32 start,u32 count){
u32 *roomPtr;u32 room;u32 *sel;u32 sum;u32 off;u32 rem;u8 *q;
if(start>255)return;if(count==0)return;
if(start==0 && count>255){func_080D66F4(p);return;}
q=p+4;
if(start<=127){room=128-start;sel=MinRef(&count,&room);rem=*sel;func_080D69F8(q,start,rem);}
sum=Add(count,start);
if(sum>128){off=0;if(start>127)off=start-128;rem=sum;rem-=128;rem-=off;func_080D69F8(p+32,off,rem);}
p[0]=0;{u8 v=0;if(q[1]!=0){u8 *b=p+32;v=(0-(u32)b[1])>>31;}p[1]=v;}
}
