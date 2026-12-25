/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops21_ShowDialogueText func_0801255C
#include "prelude.h"

/* 2BFB4 - hoist address to local BEFORE flag=0 */
i32 UpdateAnimationPlayback(void *);
void sub_08032620(void);
void sub_0802BFB4(void *p);

/* 126F8 - declare a before base */
void *sub_0809FE6C(void *);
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

M2C_UNK fn_08050B54(i32, i32, u16, i32);
void FieldScriptCommands_ops21_ShowDialogueText(void *arg0, i32 arg1, i32 arg2) {
    i32 temp_r1;
    void *temp_r4;
    temp_r4 = M2C_FIELD(arg0, void **, 4);
    temp_r1 = M2C_FIELD(temp_r4, i32 *, 0xAC);
    if (temp_r1 != 0) {
        fn_08050B54(temp_r1, arg1, arg2, M2C_FIELD((temp_r4 + 0xAC), i32 *, 4));
        M2C_FIELD(temp_r4, i32 *, 0x9C) = 0x10;
    }
}
