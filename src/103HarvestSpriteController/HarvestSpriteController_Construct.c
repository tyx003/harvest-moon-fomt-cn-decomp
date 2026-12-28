#define HarvestSpriteController_Construct func_080347A8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 D_080F1504[];
extern u16 D_080F153C[];
extern u32 D_080E5D44[];

typedef struct { i32 a; i32 b; u8 c; } Opt3;

void func_08032250(void *p, void *a, i32 kind, i32 table, i32 m, Opt3 o);
void func_080A4438(void *p, i32 r, i32 zz, void *obj, Opt3 t);

void *HarvestSpriteController_Construct(void *arg0, void *arg1) {
    i32 *tab = D_080F1504;
    u8 *p30 = (u8 *)arg1 + 0x30;
    i32 *t;
    i32 z, res;
    u8 b;
    u16 w;
    u16 *q;
    void *obj, *o2;

    func_08032250(arg0, arg1, 3, tab[*p30], (z = 0, z), (Opt3){4, z, (u8)z});
    *(void **)((u8 *)arg0 + 4) = (void *)D_080E5D44;
    obj = *(void **)arg1;
    res = ((i32 (*)(void *))((i32 *)*(i32 **)obj)[26])(obj);
    w = D_080F153C[b = *p30];
    o2 = *(void **)arg1;
    t = tab + b;
    func_080A4438((u8 *)arg0 + 0x8C, res, w, o2, (Opt3){2, *t, (u8)z});
    q = (u16 *)((u8 *)arg0 + 0xD0);
    *q = z;
    return arg0;
}
