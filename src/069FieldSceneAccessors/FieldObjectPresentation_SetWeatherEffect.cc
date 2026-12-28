#include "prelude.h"
#define FieldObjectPresentation_SetWeatherEffect func_0801F85C

extern "C" {
void *__builtin_new(u32 size);
void *D_0803AC34(void *self, void *owner, i32 sel, i32 kind, i32 vol);
void D_0803AE3C(void *self, i32 flags);
}
struct Holder {
    void *p;
    void Reset(void *n) { if (n != p && p != 0) D_0803AE3C(p, 3); p = n; }
};
struct Ent { u16 pad[2]; u16 key; };
struct Owner {
    u8 pad0[4];
    i32 *cfg;
    Ent *slots[100];
};
extern "C" void FieldObjectPresentation_SetWeatherEffect(u8 *arg0, i32 arg1) {
    i32 sel = 0;
    i32 vol;
    i32 key;
    if (arg1 != 0) {
        if (arg1 == 1) sel = (i32)arg0 + 0xED4;
    } else {
        sel = (i32)arg0 + 0xEA4;
    }
    if (sel == 0) return;
    vol = 0x20;
    key = *((Owner *)arg0)->cfg;
    if (key == 2) {
        u32 n = 0;
        Ent **p = ((Owner *)arg0)->slots;
        Ent **end = (Ent **)(arg0 + 0x198);
        for (; p != end; p++) {
            if (*p != 0 && (*p)->key == key) n++;
        }
        if (n + 10 > 10) {
            if (n <= 21) vol = 0x20 - n;
            else vol = 10;
        }
    }
    ((Holder *)(arg0 + 0x107C))->Reset(D_0803AC34(__builtin_new(0x46C), arg0, sel, arg1, vol));
}
