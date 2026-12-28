#include "prelude.h"
#define FarmingTutorialSpriteController_Construct func_0802BCC0
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F0A84[], D_080E5A84[];
typedef struct { i32 a; i32 b; u8 c; } Opt3;
typedef struct { i32 m; i32 n; i32 a; i32 b; u8 c; } Opt5;
void func_080322F4(void *p, void *a, i32 kind, u8 *table, Opt5 o);
void func_080A4438(void *p, i32 r, i32 zz, void *obj, Opt3 t);
void *FarmingTutorialSpriteController_Construct(void *p, void *a) {
    i32 v, z, res, w;
    u16 *q;
    void *obj;
    void *obj2;
    func_080322F4(p, a, 6, D_080F0A84, (Opt5){3, (v = 1, v), (z = 0, z), z, v});
    *(void **)((u8 *)p + 4) = D_080E5A84;
    obj = *(void **)a;
    res = ((i32 (*)(void *))((i32 *)*(i32 **)obj)[25])(obj);
    obj2 = *(void **)a;
    func_080A4438((u8 *)p + 0x8C, res, 0, obj2, (Opt3){2, v, z});
    q = (u16 *)((u8 *)p + 0xCC);
    w = 0xFFFF;
    *q = w;
    return p;
}
