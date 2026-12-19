#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E8304[];
extern i32 D_080FD708[][2];
void func_0800DC88(void *, i32);
i32 func_0800DDB4(void *);
void func_080CA3FC(void *, i32);
void *CoopGetChicken(void *);
u32 func_0809AF70(void);

void func_080A3710(i32 *p, i32 *src, i32 v);

typedef i32 (*Fn080A4A7C)(i32, i32, i32, i32, i32, i32, i32, i32, i32);

i32 func_080A4484(u8 *obj, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, i32 a6, i32 a7);

void func_0807D974(void *p, i32 i) {
    u8 v;

    func_0800DC88(&v, D_080FD708[i][0]);
    func_080CA3FC(p, func_0800DDB4(&v));
}

i32 func_0807BA18(u8 *p);
