#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0800D3B0(void *object, i32 index);
void *func_0800D3D8(void *object, i32 index);
i32 func_0809AF70(void *object);

i32 func_0808645C(void *arg0, i32 arg1, i32 arg2) {
    i32 v = 3000;

    if (arg2 == 0) {
        switch (func_0809AF70(func_0800D3B0(*(u8 **)((u8 *)arg0 + 8) + 0x5F0, arg1))) {
        case 0: v = 3000; break;
        case 1: v = 4000; break;
        case 2: v = 5000; break;
        case 4: v = 6000; break;
        case 3: v = 7000; break;
        }
    } else if (arg2 == 1) {
        switch (func_0809AF70(func_0800D3D8(*(u8 **)((u8 *)arg0 + 8) + 0x5F0, arg1))) {
        case 0: v = 2000; break;
        case 1: v = 2500; break;
        case 2: v = 3000; break;
        case 4: v = 4000; break;
        case 3: v = 5000; break;
        }
    }
    return v;
}
