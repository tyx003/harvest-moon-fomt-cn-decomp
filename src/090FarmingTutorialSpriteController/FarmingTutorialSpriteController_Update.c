#include "prelude.h"
#define FarmingTutorialSpriteController_Update func_0802BD34
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* 2BFB4 - hoist address to local BEFORE flag=0 */
i32 func_0805E634(void *);
void func_080323A0(void);
void FarmingTutorialSpriteController_Update(void *p) {
    i8 *dest;
    i8 val;
    i32 flag;
    u8 *addr;
    func_080323A0();
    addr = (u8 *)(*(void **)p + 0x38);
    flag = 0;
    if (*addr == 1)
        flag = 1;
    if (flag != 0) {
        dest = (i8 *)((u8 *)p + 0xCB);
        if (*(u8 *)((u8 *)p + 0xCB) == 0) {
            if ((func_0805E634((u8 *)p + 0xB4) << 30) < 0) {
                dest = (i8 *)((u8 *)p + 0xC8);
                val = 1;
                goto store;
            }
        } else {
            val = 0;
store:
            *dest = val;
        }
    }
}

/* 126F8 - declare a before base */
void *func_0809F874(void *);
void sub_08050E7C(void *, i32);
void sub_080126F8(void *p);

/* 126A0 - i32 arg2 so truncation happens at call site inside if */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

M2C_UNK func_08050B54(i32, i32, u16, i32);
void Script_TalkMessage(void *arg0, i32 arg1, i32 arg2);
