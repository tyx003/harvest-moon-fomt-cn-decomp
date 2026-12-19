#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F9798[];
u8 func_0805055C(u32 a, u32 b);

void func_080503F0(void *a, i32 b, i32 c, i32 d, i32 e, i32 f, i32 g);
void func_08050BBC(void **p, i32 a, i32 b, i32 c, i32 d, i32 e, i32 f) {
    func_080503F0(*p, a, b, c, d, e, f);
}

i32 __umodsi3(i32 a, i32 b);
void func_08050D00(u8 *p, u32 a, u32 b);

extern u32 D_080E792C[];
typedef struct {
    i32 pad0;
    i32 pad1;
    u32 vt;
    i32 a;
    i32 b;
    u16 f:14;
    u16 g:2;
    u8 h:6;
    u8 i:1;
    u8 j:1;
} Obj12EC;
void func_08051064(Obj12EC *obj, i32 a, i32 b, i32 c, u8 d);
