#define SavedActorVariant_DestroyAndSaveLocation func_080214D0
#include "prelude.h"
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();
#undef EC
void SavedActorVariant_DestroyAndSaveLocation(void *object, i32 flags);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define FIELD(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 func_08000608(void *);
i32 func_0809AB5C(i32, i32 *);
i32 func_080D30CC(void *, i32, i32);
void SavedActorVariant_DestroyAndSaveLocation(void *arg0, i32 arg1) {
    i32 sp0[2];
    i32 temp_r4;
    void *temp_r1;
    FIELD(arg0,i32,0x14) = 0x080E5868;
    if (FIELD(arg0,u8,0x3D) != 0) {
        FIELD(arg0,i32,8) = FIELD(arg0,i16,0x38) << 16;
        FIELD(arg0,i32,0xC) = FIELD(arg0,i16,0x3A) << 16;
    }
    temp_r4 = FIELD(arg0,i32,0x34);
    func_08031F04(sp0,arg0);
    func_0809AB5C(temp_r4,sp0);
    FIELD(arg0,i32,0x14) = 0x080E5690;
    temp_r1 = FIELD(arg0,void *,0x10);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1,3,FIELD(FIELD(temp_r1,void *,4),i32,8));
    }
    if (1 & arg1) func_08000608(arg0);
}
