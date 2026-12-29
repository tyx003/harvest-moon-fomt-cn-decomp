/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"

#define FieldSpriteFrameSet_Destroy func_0803AA0C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0805E628(void *);
void func_0805E5A4(void *, i32);
void func_080D30CC(void *,i32,void *);
i32 TilePaletteManager_TilePool_ReleaseHandle(void *,i32);
i32 TilePaletteManager_Unresolved_080079F0(void *,i32);
i32 func_08000608(void *);
typedef struct { u16 a[8]; u16 value; } AnimTail;
static inline void setTail(AnimTail *p,i32 v) {p->value=v;}
void func_0803A5A0(u8 *p,i32 v);
i32 func_0803A5A6(u8 *p);
static inline void resetAnim(u8 *q) { u32 zero=0,one=1; *q=one; q+=2; *q=zero; q++; *q=one; }
void func_0803A604(u8 *p,i32 v);
void FieldSpriteFrameSet_Destroy(u8 *p,i32 flags) {
u8 *end; u8 *start; u8 *cur; u8 *q;
void *obj=*(void **)p; void *table=*(void **)obj;
end=p+0x88;
func_080D30CC(obj,p[0x8C],*(void **)((u8 *)table+0x4C));
start=p+4;
if(start) {cur=end;if(start!=cur) {u8 *begin=start; do {cur-=0x2C;q=cur+0x20;TilePaletteManager_TilePool_ReleaseHandle(q,*(i32 *)(q+4));TilePaletteManager_Unresolved_080079F0(q,2);}while(begin!=cur);}}
if(flags&1)func_08000608(p);
}
