/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Field readers for the 8-byte sprite table entries. */
static inline i16 ReadS16At(i32 i, u8 *p) { return *(i16 *)(p+i); }
static inline u16 ReadU16At(i32 i, u8 *p) { return *(u16 *)(p+i); }
static inline u8 ReadU8At(i32 i, u8 *p) { return *(u8 *)(p+i); }
/* Graphic-resource accessors: res is a {pointer, id} pair; these resolve
 * the id to the shared palette number / base tile index. */
i32 TilePaletteManager_PalettePool_HandleToIndex(i32, u32);
u32 TilePaletteManager_TilePool_ResolveHandle(i32, u32);
/* Sprite-list accessor: returns the frame's OAM list (u8 count + 8-byte records). */
i32 SceneContext_GetResourceQueue(i32 *);
static inline u16 ResolvePalette(u8 *p) { return TilePaletteManager_PalettePool_HandleToIndex((i32)p, *(u32 *)(p+4)); }
static inline u32 ResolveTileBase(u8 *p) { return TilePaletteManager_TilePool_ResolveHandle((i32)p, *(u32 *)(p+4)); }
/* attr1 of the prebuilt sprite record at +0x3c, so the x field can be patched. */
typedef struct { u16 x:9,rest:7; } OamAttr1;
/* Packed GBA OAM attributes: attr0 = y, rot/scale+double (2), OBJ mode (2),
 * mosaic, 8bpp, shape (2); attr1 = x, affine param (3+1+1), size (2);
 * attr2 = tile, priority, palette. */
typedef struct { u32 y:8,rotDbl:2,objMode:2,mosaic:1,bpp8:1,shape:2,x:9,paramLo:3,hflip:1,vflip:1,size:2; u32 tile:10,priority:2,palette:4,pad:16; } OamAttrs;
/* Appends one 8-byte OAM record built from o. */
static inline void PushOam(void *obj, OamAttrs *o) {
 u8 *q; u32 n; u8 *dst;
 q=(u8 *)SceneContext_GetResourceQueue((i32 *)obj); n=*q;
 if(n<=127) { dst=q+(n*8+4); *(u32 *)dst=*(u32 *)o; *(u16 *)(dst+4)=*(u16 *)((u8 *)o+4); *q=n+1; }
}
static inline u16 ReadU16(u8 *p) { return *(u16 *)p; }
/* Appends the prebuilt sprite record stored at obj+0x3c (u32 attr0+attr1,
 * u16 attr2 at +0x40). */
static inline void PushPrebuiltOam(u8 *obj) {
 u8 *q; u32 n; u8 *dst;
 q=(u8 *)SceneContext_GetResourceQueue((i32 *)obj); n=*q;
 if(n<=127) { dst=q+(n*8+4); *(u32 *)dst=*(u32 *)(obj+0x3c); *(u16 *)(dst+4)=ReadU16(obj+0x40); *q=n+1; }
}
static inline i8 ReadS8(u8 *p) { return *(i8 *)p; }
/* Emits this object's sprites into the frame's OAM list: one sprite per
 * entry of the 8-byte table at +0x46 (count i16 at +0x446; fields: x +0,
 * y +2, tile offset +4, priority +6; tile = base tile of the +0x18 graphic
 * + 2*offset, palette from the +0x20 graphic, mosaic on, shape 2).  Then,
 * when byte +0x44 is set, also the prebuilt sprite at +0x3c - plus two more
 * copies shifted +16 and +32 pixels when i8 +0x39 is zero, their x taken
 * from byte +0x38 * 16. */
void func_0806E4C8(u8 *obj) {
 OamAttrs oam;
 i32 i;
 oam.rotDbl=0;oam.objMode=0;oam.bpp8=0;oam.shape=0;oam.paramLo=0;oam.hflip=0;oam.vflip=0;oam.size=1;
 oam.palette=ResolvePalette(obj+0x20);oam.pad=0;
 oam.mosaic=1;
 for(i=*(i16 *)(obj+0x276)-1;i>=0;i--) {
 oam.priority=ReadU16At(i*8,obj+0x4c);
 oam.x=ReadS16At(i*8,obj+0x46);
 oam.y=ReadU8At(i*8,obj+0x48);
 oam.tile=(u16)(ResolveTileBase(obj+0x18)+ReadS16At(i*8,obj+0x4a)*4);
 PushOam(obj,&oam);
 }
 if(obj[0x44]) {
 PushPrebuiltOam(obj);
 }
}
