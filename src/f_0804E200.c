#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08009C44(void *);
u32 func_0800CE54(void *);
i32 func_0800D3B0(void *, u32);
i32 func_0800D3D8(void *, u32);
void *func_0800C874(u8 *, u32);
u32 func_0800C550(u8 *);

i32 func_0804E200(u8 *arg0, i32 arg1, i32 arg2) {
    i32 result = 0;
    switch (arg1) {
    case 0:
        result = func_08009C44((void *)(*(i32 *)(arg0 + 0x350) + 0x14));
        break;
    case 1:
        if ((i32)arg2 < (i32)func_0800CE54((void *)(*(i32 *)(arg0 + 0x350) + 0x5F0)))
            result = func_0800D3B0((void *)(*(i32 *)(arg0 + 0x350) + 0x5F0), arg2);
        break;
    case 2:
        if ((i32)arg2 < (i32)func_0800CE54((void *)(*(i32 *)(arg0 + 0x350) + 0x5F0)))
            result = func_0800D3D8((void *)(*(i32 *)(arg0 + 0x350) + 0x5F0), arg2);
        break;
    case 3:
        if ((i32)arg2 < (i32)func_0800C550((u8 *)(*(i32 *)(arg0 + 0x350) + 0x410)))
            result = (i32)func_0800C874((u8 *)(*(i32 *)(arg0 + 0x350) + 0x410), arg2);
        break;
    case 4:
        result = *(i32 *)(arg0 + 0x350) + 0x1C70;
        break;
    }
    return result;
}
