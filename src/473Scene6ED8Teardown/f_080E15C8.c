/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define SceneContext_Destroy func_080086C4
#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Destructor of the ~0x3BF0-byte UI object (func_080E14F4 family). Tears
 * down, back to front: two runs of ten 8-byte handler entries covering
 * 0x40D0..0x3BF0 (destroyB run first, then destroyA) and four single
 * embedded entries at 0x40B0..0x40C8 alternating A/B; walks the element
 * vectors at +0x3FA4 (12-byte) and +0x3EA0 (16-byte) whose elements have
 * trivial destructors; destroys the embedded object at +0x134
 * (func_08050A98, flags 2); resets the vtables at +0x54 and +0x24 to the
 extern * base vtable D_080E4E68; releases the owned pointer at +0x1C (its
 * sub-object at +0x28, its 64-byte-element vector at +0x18, then delete)
 * and the pointer at +8 through its own vtable destructor; finally chains
 * to the base destructor func_080086C4 (flags bit 0 frees the object). */
void TilePaletteManager_PalettePool_ReleaseHandle(void*,i32); void TilePaletteManager_PalettePool_Release(void*,i32);
void TilePaletteManager_TilePool_ReleaseHandle(void*,i32); void TilePaletteManager_Unresolved_080079F0(void*,i32);
void func_08050A98(void*,i32); void func_08075A48(void*,i32);
void func_080CFAE4(void*); void func_08000608(void*);
void func_080D30CC(void*,i32,void*); void SceneContext_Destroy(void*,i32);
#define W(p,o) (*(i32*)((u8*)(p)+(o)))
static inline void destroyA(u8 *p) { TilePaletteManager_PalettePool_ReleaseHandle(p,W(p,4)); TilePaletteManager_PalettePool_Release(p,2); }
static inline void destroyB(u8 *p) { TilePaletteManager_TilePool_ReleaseHandle(p,W(p,4)); TilePaletteManager_Unresolved_080079F0(p,2); }
static inline void freeOwned(u8*arg) { u8 *vec,*end,*q,*v; if(arg) { v=arg; func_08075A48(v+0x28,2); vec=v+0x18; end=*(u8**)(vec+4); q=*(u8**)vec; while(q!=end)q+=64; if(*(void**)vec)func_080CFAE4(*(void**)vec); func_08000608(v); } }
static inline void freeVirtual(u8*v) { if(v)func_080D30CC(v,3,*(void**)(*(u8**)v+8)); }
void func_080E15C8(u8 *p,i32 flags) {
 u8 *start,*it,*vec12,*vec16;
 start=p+0x3BA0;
 if(start) { it=p+0x3BF0; if(start!=it) { do {it-=8; destroyA(it);}while(p+0x3BA0!=it); } }
 start=p+0x3B50; vec12=p+0x3A28; vec16=p+0x3924;
 if(start) { it=p+0x3BA0; if(start!=it) { do {it-=8; destroyB(it);}while(p+0x3B50!=it); } }
 destroyA(p+0x3B48); destroyB(p+0x3B40); destroyA(p+0x3B38); destroyB(p+0x3B30);
 { u8 *base=p+0x3A24; u8 *last=base+(W(base,0)*12+4); u8 *iter=vec12; while(iter!=last)iter+=12; }
 { u8 *base=p+0x3920; u8 *last=base+(W(base,0)*16+4); u8 *iter=vec16; while(iter!=last)iter+=16; }
 func_08050A98(p+0x134,2);
 W(p,0x54)=(i32)D_080E4E68; W(p,0x24)=(i32)D_080E4E68;
 freeOwned(*(u8**)(p+0x1c)); freeVirtual(*(u8**)(p+8));
 SceneContext_Destroy(p,flags);
}
