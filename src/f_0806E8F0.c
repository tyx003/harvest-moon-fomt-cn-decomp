/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#include "gbaio.h"
void func_0806FD14(i32, u32, u32, u32, u32, u32, u32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u16 *tileptr(u32 layer,u32 x,u32 y){u16 *p; p=(u16*)(MEM_VRAM+((y&31)<<6)); p+=((y>>5)*2+(x>>5)+layer)*1024; return p+(x&31);}
static inline u16 *tileptr2(u32 layer,u32 x,u32 y,u32 m){u32 p=MEM_VRAM+((y&m)<<6); return (u16*)((((y>>5)*2+(x>>5)+layer)<<11)+p)+(x&m);}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline u16 *tileptr1h(u32 layer,u32 x,u32 hy,u32 y,u32 z,u32 m){u32 a=((hy+(x>>5)+layer)<<11); u32 r=MEM_VRAM+(((y+z)&m)<<6); return (u16*)(a+r)+(x&m);}
static inline u16 *tileptr1(u32 layer,u32 x,u32 y,u32 z){u32 a=(((y>>5)*2+(x>>5)+layer)<<11); u32 r=MEM_VRAM+(((y+z)&31)<<6); return (u16*)(a+r)+(x&31);}
void DmaTransfer_CopyMemoryDma3(const void*,void*,u32); void func_080D07E4(const void*,void*);
i32 func_0800BEF4(void*); i32 func_0800BF4C(void*); i32 func_0800BF54(void*); i32 func_0800BF5C(void*); i32 func_0800C540(void*); i32 func_0800CE44(void*); i32 GameDate_GetEffectiveSeason(void*);
void func_0806E7CC(void*,i32,const void*); void func_0806E884(void*,i32,u16,u16,i32,i32,u32);
typedef struct {u32 images[2];u16 x,y;u8 w,h;u16 pad;} MapIcon;
extern u16 D_080FB68C[];
extern MapIcon D_080FB6DC[],D_080FB70C[],D_080FB72C[];
extern u8 D_080FB74C[],D_080FB74E[];
void func_0806E8F0(u8 *obj) {
i32 season; u32 zz; u32 m31; u32 y,x,xx,yy,v,raw; u32 k; u8 *base; volatile u32 *cell;  const u8 *p; i32 index; MapIcon *icon;
{i32 result;result=GameDate_GetEffectiveSeason(*(u8**)(obj+8)+16);{i32 r=0;if(result==3)r=1;season=r;}}
func_080D07E4((void*)(season?0x082B0BC8:0x082AD72C),(void*)MEM_VRAM);
DmaTransfer_CopyMemoryDma3((void*)(season?0x082B2B9C:0x082AF8F0),(void*)MEM_PALETTE,512);
func_0806E7CC(obj,28,(void*)(season?0x082B0834:0x082AD394));
func_0806E7CC(obj,24,(void*)(season?0x082B0948:0x082AD4A4));
func_0806E7CC(obj,20,(void*)(season?0x082B0B18:0x082AD67C));
for(y=0;y<25;y++){
 x=0;base=*(u8**)(obj+8)+0x9DC;m31=31;yy=y+11;zz=HZ(y);
 for(;x<43;x++){
 xx=x+17;cell=(volatile u32*)(y*172+(u32)base)+x;
 switch((i32)((*cell<<30)>>30)){case 0: break;
 case 1: *tileptr1h(28,xx,(yy>>5)*2+zz,yy,HZ(xx),m31)=0x9186;break;
 case 2: *tileptr2(28,xx,yy,m31)=0x9187;break;
 }
 raw=*cell;v=(raw<<20)>>28;
 switch((i32)v){case 1 ... 8: k=(raw<<24)>>26;if(k<=38) *tileptr2(24,xx,yy,m31)=D_080FB68C[k];}

 }
}
{MapIcon *ic=&D_080FB6DC[func_0800BEF4(*(u8**)(obj+8)+500)];
func_0806E884(obj,24,ic->x,ic->y,ic->w,ic->h,ic->images[season]);}
{MapIcon *ic=&D_080FB70C[func_0800C540(*(u8**)(obj+8)+1040)];
func_0806E884(obj,24,ic->x,ic->y,ic->w,ic->h,ic->images[season]);}
{MapIcon *ic=&D_080FB72C[func_0800CE44(*(u8**)(obj+8)+1520)];
func_0806E884(obj,24,ic->x,ic->y,ic->w,ic->h,ic->images[season]);}
index=func_0800BF5C(*(u8**)(obj+8)+500);
{const u8 *pa=(void*)(season?0x082B2D9C:0x082AFAF0);const u8 *d=pa+4;DmaTransfer_CopyMemoryDma3(d+((*(u16*)pa*index)<<5),(void*)(MEM_VRAM + 0x2C0),*(u16*)pa<<5);}
func_0806FD14((i32)obj,20,24,3,2,2,D_080FB74C[index]);
index=func_0800BF54(*(u8**)(obj+8)+500);
{const u8 *pb=(void*)(season?0x082B2FB0:0x082AFD04);const u8 *d=pb+4;DmaTransfer_CopyMemoryDma3(d+((*(u16*)pb*index)<<5),(void*)(MEM_VRAM + 0x340),*(u16*)pb<<5);}
func_0806FD14((i32)obj,20,17,3,1,2,({const u8 *tb=D_080FB74E+1; u32 ix=index+(season*2+season); tb[ix];}));
p=(void*)(season?0x082B31AC:0x082AFF00);
{i32 ix3=func_0800BF4C(*(u8**)(obj+8)+500);
{const u8 *d=p+4;DmaTransfer_CopyMemoryDma3(d+((ix3* *(u16*)p)<<5),(void*)MEM_VRAM,*(u16*)p<<5);}}
}
