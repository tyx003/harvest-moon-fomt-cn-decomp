#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_0809BC64();
extern i32 func_0809BE18(i32, i32);
extern void func_0809BE58(i32, i32);

u8 func_0809BE7C(void *arg0, i32 arg1);

u8 func_0809BEAC(void *arg0, i32 arg1)
{
    i32 idx = func_0809BC64(arg0, arg1);
    u8 result = 0;

    if (((u8 *)arg0)[idx] != 0)
    {
        if (idx == 1 || idx == 4)
            result = func_0809BE18((i32)arg0, idx);
        if (idx == 0 || idx == 3)
            func_0809BE58((i32)arg0, idx);
    }
    return result;
}

u8 func_0809BEEC(void *arg0, i32 arg1);

void *sub_080005E8(i32 size);

void *func_080AD638(void *arg0);
