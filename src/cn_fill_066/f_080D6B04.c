#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 Add(u32 a,u32 b){return b+a;}
static inline u32 *MinRef(u32 *a,u32 *b){if(*a>*b)return b;return a;}
typedef struct {u8 a,b;u8 rest[58];} Part;
static inline u8 second(Part *p){return p->b;}
void func_080D6714(void *p);
void func_080D6A7C(void *p,u32 start,u32 count);
void func_080D6B04(u8 *p,u32 start,u32 count){
u32 *roomPtr;u32 room;u32 *sel;u32 sum;u32 off;u32 rem;Part *first;
if(start>511)return;
if(count==0)return;
if(start==0 && count>511){func_080D6714(p);return;}
first=(Part*)(p+4);
if(start<=255){room=256-start;sel=MinRef(&count,&room);rem=*sel;func_080D6A7C(first,start,rem);}
sum=start+count;
if(sum>256){if(start>255)off=start-256;else off=0;rem=sum;rem-=256;rem-=off;func_080D6A7C(p+64,off,rem);}
p[0]=0;
{u8 v=0;if(first->b!=0)v=(0-(u32)second((Part*)(p+64)))>>31;p[1]=v;}
}
