#include "prelude.h"
#define ActorMotion_ConstructBase func_0802B6D8
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E5B5C[]; void *func_080D314C(void *, const void *, u32); void func_08031E70(void *, i32, void *, i32, i32);
typedef struct { u16 map:10; i16 x:16; i16 y:16; } __attribute__((packed,aligned(2))) Loc;
typedef struct { Loc l; u8 facing; } ALoc;
static inline void Loc_Init(Loc *l, u32 m, u32 a, u32 b) { l->map = m; l->x = a; l->y = b; }
static inline void ALoc_Init(ALoc *al, const Loc *l, i32 f) { func_080D314C(&al->l, l, 6); al->facing = f; }
void *ActorMotion_ConstructBase(void *arg0, i32 arg1) {
    ALoc al;
    Loc l;
    Loc_Init(&l, 0x234, 0, 0);
    ALoc_Init(&al, &l, 0);
    func_08031E70(arg0, arg1, &al, 2, 0);
    *(void **)((u8 *)arg0 + 0x14) = D_080E5B5C;
    return arg0;
}
