#include "prelude.h"
#undef EC

typedef struct {i32 a,b;u16 c,d;} ADOut;
typedef struct {i32 a,b;} ADPair;
static inline void ADset(void *p,i32 a,i32 b,u16 c,u16 d){ADOut *o=p;o->a=a;o->b=b;o->c=c;o->d=d;}
static inline void ADspecial(void *p,void *e,u16 c,u16 d){i32 b=0;i32 a=*(i32*)((u8*)e+44);ADset(p,a,b,c,d);}
/* machine draft (m2c), tried by autopilot */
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

i32 func_0803A638(i32, i32, i32, i32, i32);          /* extern */
i32 func_080A40D0(i32);                            /* extern */

void *func_080AD0D4(void *arg0, void *arg1, u32 arg2) {
    i32 temp_r7;
    i32 var_r0_2;
    u32 temp_r6;
    u16 temp_r8;
    u16 var_r0;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r4;

    if (arg2 > 0x233U) {
        var_r0 = 0;
        M2C_FIELD(arg0, i32 *, 0) = 0;
        M2C_FIELD(arg0, i32 *, 4) = 0;
        M2C_FIELD(arg0, u16 *, 8) = 0U;
        goto block_8;
    }
    temp_r0 = M2C_FIELD(arg1, void **, 4);
    temp_r7 = M2C_FIELD(temp_r0, i32 *, 0);
    if (temp_r7 == arg2) {
        var_r0_2 = M2C_FIELD(temp_r0, i32 *, 4);
    } else {
        var_r0_2 = func_0803A638(arg2, 1, 0, 0, 0);
    }
    temp_r0_2 = (void*)func_080A40D0(var_r0_2);
    temp_r6 = M2C_FIELD(temp_r0_2, u16 *, 0x20);
    temp_r8 = M2C_FIELD(temp_r0_2, u16 *, 0x22);
    if (temp_r7 == arg2) {
        temp_r4 = M2C_FIELD(arg1, void **, 4);
        func_080A40D0(M2C_FIELD(temp_r4, i32 *, 4));
        ADspecial(arg0,temp_r4,temp_r6,temp_r8);
    } else {
        *(ADPair*)arg0=*(ADPair*)((u8*)temp_r0_2+24);
        M2C_FIELD(arg0, u16 *, 8) = temp_r6;
        var_r0 = temp_r8;
block_8:
        M2C_FIELD(arg0, u16 *, 0xA) = var_r0;
    }
    return arg0;
}
