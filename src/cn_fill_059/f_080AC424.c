#include "prelude.h"
#undef EC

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
M2C_UNK func_080ACED4(void *, u32);
i32 func_080005D4(i32);
i32 func_0803A8C4(i32, void *);
M2C_UNK func_0803AA0C(i32, i32);
M2C_UNK func_080A5114(void *, M2C_UNK *, i32, i32, i32);
i32 func_080AAA00(i32, void *, i32);
M2C_UNK func_080AAD1C(i32, i32);
M2C_UNK func_080AC0AC(i32, void **);
M2C_UNK func_080D30CC(void *, i32, i32);
static __inline__ void SetSlot28(i32 *slot, i32 value) { i32 old = *slot; if (value != old && old != 0) func_080AAD1C(old, 3); *slot = value; }
static __inline__ void SetSlot24(i32 *slot, i32 value) { i32 old = *slot; if (value != old && old != 0) func_0803AA0C(old, 3); *slot = value; }
typedef struct {u16 a:10;u8 b:6;u16 c:10;u8 d:6;u16 e:10;u8 f:6;} Desc5;
static inline void InitDesc5(Desc5 *d,u16 value) {d->a=value;d->b=0;d->c=0;d->d=0;d->e=0;}
void *func_080AC424(void *arg0, void **arg1) {
    struct { void *sp4; u16 sp8[3]; } frame;
    u8 *desc;
    i32 mask;
    void *obj4;
    i32 *slot24;
    i32 *slot28;
    i32 value30;
    i32 temp_r0;
    i32 temp_r0_2;
    i32 temp_r0_3;
    i32 temp_r0_4;
    i32 temp_r0_5;
    u32 var_r4;
    void *temp_r1;
    void *temp_r2;
    M2C_FIELD(arg0, i32 *, 0) = 0x080E7870;
    M2C_FIELD(arg0, i32 *, 0) = 0x080E7774;
    temp_r2 = *arg1;
    *arg1 = NULL;
    frame.sp4 = temp_r2;
    func_080AC0AC((i32)((u8*)arg0 + 4), &frame.sp4);
    obj4 = M2C_FIELD(arg0, void **, 4);
    desc = (u8 *)frame.sp8;
    value30=0x30;
    InitDesc5((Desc5*)desc,value30);
    func_080A5114(obj4, (M2C_UNK *)desc, 0, 0, 0x1E);
    SetSlot24((i32 *)((u8 *)arg0 + 0x1024), (value30=func_0803A8C4(func_080005D4(0xA0), arg0)));
    slot28 = (i32 *)((u8 *)arg0 + 0x1028);
    SetSlot28(slot28, 0);
    SetSlot28((i32 *)((u8 *)arg0 + 0x1028), func_080AAA00(func_080005D4(4), arg0, M2C_FIELD(M2C_FIELD(arg0, void **, 4), i32 *, 4)));
    var_r4 = 0;
    do {
        func_080ACED4(arg0, var_r4);
        var_r4 += 1;
    } while (var_r4 <= 0x63U);
    temp_r1 = *arg1;
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 0x90), i32 *, 8));
    }
    return arg0;
}
