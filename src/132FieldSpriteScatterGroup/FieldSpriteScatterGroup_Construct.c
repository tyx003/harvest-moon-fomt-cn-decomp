/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#include "prelude.h"

#define FieldSpriteScatterGroup_Construct func_0803AC34
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;
typedef struct { u32 w[8]; } ScatterBlock;
typedef struct { u32 a, b; } ScatterHandle;
typedef struct { ScatterBlock block; ScatterHandle handle; } ScatterEntry;
typedef struct { u32 w[7]; } ScatterRecord;
typedef struct { u16 *ptr; u16 n, pad; struct { u8 q[3]; } e[0]; } ScatterSectionList;

void TilePaletteManager_TilePool_Construct(void*); u32 TilePaletteManager_TilePool_AllocHandle(void*,i32); u32 TilePaletteManager_Unresolved_08007CE0(void*,u32); void TilePaletteManager_TilePool_ReleaseHandle(void*,u32); void TilePaletteManager_Unresolved_080079F0(void*,i32); void func_080D35C4(void*,void*,u32,void*); u32 func_080D35BC(void*,void*); u8 func_080D35C0(void*,i32,void*); void func_0805E568(void*,void*,i32,i32); void func_0805E634(void*); void func_0803B1E8(void*,void*,u32,u32); u32 func_080D099C(void); u32 func_080D0706(u32,u32);
static inline void AppendRecord(ScatterRecord *dst, ScatterRecord *src){if(dst)*dst=*src;}
static inline void InitIndex(u32 *p) { *p=0; }

/* Builds the field/screen scatter group: copies each resource block from the
 * archive into the group with a tile-pool handle, records an icon byte chosen
 * by mode, then creates `amount` spawn records at random positions, picking
 * each one's animation from the section weights. */
void *FieldSpriteScatterGroup_Construct(u8 *group,void **owner,void **resources,i32 mode,u32 amount)
{
 u16 entryCount; u32 i; u32 totalWeight,arrayCount; u8 *entriesBase; u32 originX,originY,icon; u32 phaseIndex; u8 *icons; i32 kind;
 *(void**)group=owner; *(u32*)(group+4)=0; *(u32*)(group+0xd0)=0; group[0xe4]=mode; group[0xe5]=1; group[0xe6]=0; *(u32*)(group+0xe8)=0;
 ({ ScatterEntry e; ScatterBlock tmp; ScatterSectionList list;
 {void **vt=*resources; list=((ScatterSectionList (*)(void*,u32))vt[3])(resources,0);}
 entryCount=list.ptr ? list.n : 0;
 for(phaseIndex=0;phaseIndex<entryCount;phaseIndex++){
  ScatterEntry *dst; ScatterHandle *h;
  tmp=((ScatterBlock (*)(void*,u32))((void**)*resources)[4])(resources,*(u16*)((phaseIndex<<2)+(u8*)list.ptr));
  h=&e.handle;
  e.block=tmp;
  TilePaletteManager_TilePool_Construct(h);
  h->b=TilePaletteManager_TilePool_AllocHandle(h,0);
  entriesBase=group+4; arrayCount=*(u32*)entriesBase;
  if(arrayCount<=4){dst=(ScatterEntry*)(entriesBase+4+arrayCount*40); if(dst){ScatterHandle *dh; dst->block=e.block; dh=&dst->handle; TilePaletteManager_TilePool_Construct(dh); dh->b=TilePaletteManager_Unresolved_08007CE0(dh,h->b);} (*(u32*)entriesBase)++;}
  TilePaletteManager_TilePool_ReleaseHandle(h,h->b); TilePaletteManager_Unresolved_080079F0(h,2);
 }
 switch(mode){case 0: kind=16;break;case 1:kind=17;break;default:kind=16;break;}
 icon=((u32 (*)(void*,i32))((void**)*owner)[18])(owner,kind);
 icons=group+0xd0; {u32 k=*(u32*)icons;
 if(k<=15){u8 *p=icons+4+k; if(p)*p=icon; (*(u32*)icons)++;}}
 totalWeight=0; {u32 k; for(k=0;k<entryCount;k++)totalWeight+=list.ptr[k*2+1];}
 0; });
 originX=((u32 (*)(void*))((void**)*owner)[6])(owner); originY=((u32 (*)(void*))((void**)*owner)[7])(owner);
 ({ struct { u8 anim[20]; } work; ScatterRecord rec; for(i=0;i<amount;i++){
  i32 old; u32 *n; ScatterRecord *dst; u32 rr;
  func_0805E568(&work,resources,0,256);
  if(totalWeight)rr=func_080D0706(func_080D099C(),totalWeight);else rr=0;
  if(rr){old=*(i16*)((u8*)&work+16); *(i16*)((u8*)&work+16)=rr<<8; func_0805E634(&work); *(i16*)((u8*)&work+16)=old;}
  func_0803B1E8(&rec,&work,originX,originY);
  n=(u32*)(group+0xe8); arrayCount=*n;
  if(arrayCount<=31){dst=(ScatterRecord*)((u8*)n+4+arrayCount*28); AppendRecord(dst,&rec); (*n)++;}
 }
 0; });
 return group;
}
