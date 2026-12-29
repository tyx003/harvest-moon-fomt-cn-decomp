#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0010(i32 *arg);
i32 func_080D01A0(void);
void func_080D0298(void);
void func_080D02D8(i32 arg);

void func_080CFF88(void)
{
    i32 result;
    i32 flags;
    i32 stackArg;

    result = 0;
    flags = REG_JOYCNT;
    if (*(i32 *)((u8 *)*(void **)(MEM_IWRAM + 0x420) + 0x17C) == 0)
    {
        if (flags & 2)
        {
            stackArg = REG_JOY_RECV;
            result = func_080D0010(&stackArg);
        }
        if (result == 0)
            if (flags & 4)
                result = func_080D01A0();
        if (flags & 1)
            func_080D0298();
    }
    if (result != 0)
    {
        REG_JOYSTAT = 0;
        func_080D02D8(result);
    }
    REG_JOYCNT = flags;
    {
        void *base = *(void **)(MEM_IWRAM + 0x420);
        *(i32 *)((u8 *)base + 0xC) = 0;
        *(i32 *)((u8 *)base + 0x10) = 0;
    }
}
