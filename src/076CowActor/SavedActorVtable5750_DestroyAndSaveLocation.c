#define SavedActorVtable5750_DestroyAndSaveLocation func_080229F4
#include "prelude.h"
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809AC68(void *);
i32 func_08022278();
i32 func_080D30C8(void *, i32);

i32 func_08021EE8(void *arg0);

typedef struct {u8 pad[16];void *q;u8 pad2[16];u16 n,max;u8 pad3[8];u8 flag;} Obj2249C;

void func_0802221C(Obj2249C *p);

i32 func_0801FDCC(void *, i32, i32 *, i32);
i32 func_0802309C(void *, i32, u8);
i32 func_0802310C(void *);

void *func_080229AC(void *arg0, i32 arg1, i32 arg2);

i32 func_08000608(void *);
i32 func_0809AB5C(i32, i32 *);
i32 func_080D30CC(void *, i32, i32);

void SavedActorVtable5750_DestroyAndSaveLocation(void *arg0, i32 arg1) {
    i32 sp0[2];
    i32 temp_r4;
    void *temp_r1;

    *(i32 *)((u8 *)arg0 + 0x14) = 0x080E5750;
    temp_r4 = *(i32 *)((u8 *)arg0 + 0x34);
    func_08031F04(sp0, arg0);
    func_0809AB5C(temp_r4, sp0);
    *(i32 *)((u8 *)arg0 + 0x14) = 0x080E5690;
    temp_r1 = *(void **)((u8 *)arg0 + 0x10);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, *(i32 *)((u8 *)(*(u8 **)((u8 *)temp_r1+4))+8));
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
