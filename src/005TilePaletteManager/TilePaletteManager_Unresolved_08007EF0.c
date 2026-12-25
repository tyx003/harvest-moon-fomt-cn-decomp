/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_08007EB0 func_08007EB0
#define TilePaletteManager_Unresolved_08007EF0 func_08007EF0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 Add(u32 a,u32 b){return b+a;}
static inline u32 *MinRef(u32 *a,u32 *b){if(*a>*b)return b;return a;}
void TilePaletteManager_Unresolved_08007EB0(void *p);
void func_080D68D0(void *p,u32 start,u32 count);
void TilePaletteManager_Unresolved_08007EF0(u8 *p,u32 start,u32 count){
u32 *roomPtr; u32 room; u32 *sel; u32 sum; u32 off; u32 rem;
if(start>1023)return;
if(count==0)return;
if(start==0 && count>1023){TilePaletteManager_Unresolved_08007EB0(p);return;}
if(start<=511){room=512-start;sel=MinRef(&count,&room);rem=*sel;func_080D68D0(p+4,start,rem);}
sum=start+count;
if(sum>512){if(start>511)off=start-512;else off=0;rem=sum;rem-=512;rem-=off;func_080D68D0(p+128,off,rem);}
{u8 v=0;if(p[4]!=0)v=(0-(u32)p[128])>>31;{u8 z=0;p[0]=v;p[1]=z;}}
}
