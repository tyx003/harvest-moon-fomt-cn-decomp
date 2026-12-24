/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_08007ED0 func_08007ED0
#define TilePaletteManager_Unresolved_08007F8C func_08007F8C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 *MinRef(u32*a,u32*b){if(*a>*b)return b;return a;}
static inline u8 byte1(u8*p){return p[1];}
void TilePaletteManager_Unresolved_08007ED0(void*);void func_080D6B04(void*,u32,u32);
void TilePaletteManager_Unresolved_08007F8C(u8*p,u32 start,u32 count){
u32 room;u32*sel;u32 sum,off,rem;u8*q;
if(start>1023)return;if(count==0)return;
if(start==0&&count>1023){TilePaletteManager_Unresolved_08007ED0(p);return;}
{u32 limit=511;q=p+4;if(start<=limit){room=512-start;sel=MinRef(&count,&room);rem=*sel;func_080D6B04(q,start,rem);}
}
sum=start+count;
if(sum>512){if(start>511)off=start-512;else off=0;rem=sum;rem-=512;rem-=off;func_080D6B04(p+128,off,rem);}
p[0]=0;{u8 v=0;if(q[1]!=0)v=(0-(u32)byte1(p+128))>>31;p[1]=v;}
}
