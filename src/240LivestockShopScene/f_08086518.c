#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0800CE54(void *object);
i32 func_0800D3B0(void *p, u32 index);
i32 func_0800D3D8(void *p, u32 index);
i32 func_0809B2E8(void);

i32 func_08086518(u8 *arg0) {
    i32 count;
    u32 i;

    count = 0;
    i = 0;
    while (i < func_0800CE54((void *)(*(i32 *)(arg0 + 8) + 0x5F0))) {
        if (func_0800D3B0((void *)(*(i32 *)(arg0 + 8) + 0x5F0), i) != 0) {
            func_0800D3B0((void *)(*(i32 *)(arg0 + 8) + 0x5F0), i);
            if (func_0809B2E8() << 24 != 0) {
                count++;
            }
        } else if (func_0800D3D8((void *)(*(i32 *)(arg0 + 8) + 0x5F0), i) != 0) {
            func_0800D3D8((void *)(*(i32 *)(arg0 + 8) + 0x5F0), i);
            if (func_0809B2E8() << 24 != 0) {
                count++;
            }
        }
        i++;
    }
    return count;
}
