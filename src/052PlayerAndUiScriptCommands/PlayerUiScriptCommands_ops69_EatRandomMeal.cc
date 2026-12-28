#define PlayerUiScriptCommands_ops69_EatRandomMeal func_08016B44
#include "prelude.h"

class Food {
public:
    Food(unsigned int id);
    void AddBonuses(signed char a, signed char b);
    u8 d[3];
} __attribute__((packed));
struct Rec { u16 w0; u16 w1; i8 b4; u8 pad[0xF]; };
extern "C" {
i32 D_0809A50C(void *list);
Rec D_0809A540(void *list, i32 idx);
int func_080D099C(void);
}
typedef void *(*GetFn)(void *, i32);
typedef void (*SetFn)(void *, Food *);
static inline Food PickFood(u8 *obj) {
    u32 n = D_0809A50C(*(u8 **)(obj + 0x8C) + 0x2214) + 2;
    u32 v = func_080D099C() % n;
    if (v == 0) goto L3F;
    if (v == 1) goto L40;
    {
        i32 j = v - 2;
        Rec rec = D_0809A540(*(u8 **)(obj + 0x8C) + 0x2214, j);
        if (rec.w0 == 0) goto L40B;
        {
            Food f(rec.w0 - 1);
            f.AddBonuses((i8)rec.w1, rec.b4);
            return f;
        }
    }
L3F:
    return Food(0x3F);
L40:
    return Food(0x40);
L40B:
    return Food(0x40);
}
static inline void Give(u8 *res, u8 *vt, Food f) {
    (*(SetFn *)(vt + 0x58))(res, &f);
}
extern "C" void PlayerUiScriptCommands_ops69_EatRandomMeal(u8 *arg0) {
    u8 *obj = *(u8 **)(arg0 + 4);
    u8 *q = *(u8 **)(obj + 0xA8);
    u8 *res = (u8 *)(*(GetFn *)(*(u8 **)q + 0x40))(q, 0);
    u8 *vt = *(u8 **)(res + 0x14);
    Give(res, vt, PickFood(obj));
    *(u32 *)(obj + 0x9C) = 0x19;
}
