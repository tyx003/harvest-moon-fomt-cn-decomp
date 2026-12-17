#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    void *vt;
    u8 *p4, *p8, *pC, *p10, *p14, *p18, *p1C;
    u16 c20, c22, c24, c26, c28, c2A, c2C;
} Obj;
extern u8 D_080E6DF8[];

Obj *func_0805E410(Obj *arg0, u8 *arg1) {
    arg0->vt = D_080E6DF8;
    if (arg1 != 0) {
        arg0->c20 = *(u16 *)arg1;
        arg1 += 4;
        arg0->p4 = arg1;
        arg1 = arg1 + arg0->c20 * 4;
        arg0->c22 = *(u16 *)arg1;
        arg1 += 4;
        arg0->p8 = arg1;
        arg1 = arg1 + arg0->c22 * 16;
        arg0->c24 = *(u16 *)arg1;
        arg1 += 4;
        arg0->pC = arg1;
        arg1 = arg1 + arg0->c24 * 8;
        arg0->c26 = *(u16 *)arg1;
        arg1 += 4;
        arg0->p10 = arg1;
        arg1 = arg1 + (arg0->c26 << 5);
        arg0->c28 = *(u16 *)arg1;
        arg1 += 4;
        arg0->p14 = arg1;
        arg1 = arg1 + (arg0->c28 << 5);
        arg0->c2A = *(u16 *)arg1;
        arg1 += 4;
        arg0->p18 = arg1;
        arg1 = arg1 + arg0->c2A * 8;
        arg0->c2C = *(u16 *)arg1;
        arg0->p1C = arg1 + 4;
    } else {
        arg0->c20 = (u16)(u32)arg1;
        arg0->p4 = arg1;
        arg0->c22 = (u16)(u32)arg1;
        arg0->p8 = arg1;
        arg0->c24 = (u16)(u32)arg1;
        arg0->pC = arg1;
        arg0->c26 = (u16)(u32)arg1;
        arg0->p10 = arg1;
        arg0->c28 = (u16)(u32)arg1;
        arg0->p14 = arg1;
        arg0->c2A = (u16)(u32)arg1;
        arg0->p18 = arg1;
        arg0->c2C = (u16)(u32)arg1;
        arg0->p1C = arg1;
    }
    return arg0;
}
