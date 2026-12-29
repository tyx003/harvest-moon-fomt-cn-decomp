#include "prelude.h"

#define ActorEntityVtable691C_Construct func_08039638
extern void func_0809AB4C(void *, void *);
extern i32 func_08039AF0(void *, i32);
extern i32 func_08039AE0(void *, i32);


extern i32 func_0801FDCC(void *object, i32 arg1, void *arg2, i32 arg3);
extern void *__builtin_new(i32 size);
extern void func_08000608(void *p);
extern void func_0801FE14(void *object, i32 value);
extern void func_08031F44(void *object, i32 value);
extern i32 _call_via_r2(void *slot, void *object, void *callback);
extern u8 D_080E7528[], D_080E7518[], D_080E7508[], D_080E74F8[], D_080E74E8[], D_080E74D8[];

void *ActorEntityVtable691C_Construct(void *obj, i32 arg1, void *arg2)
{
    i32 buf[2];
    void *p;
    void *slot;
    void *old;
    i32 i;
    i32 *q;
    i32 r;
    i32 v;
    u32 idx;

    func_0809AB4C(buf, arg2);
    func_0801FDCC(obj, arg1, buf, 0x9C7);
    *(i32 *)((u8 *)obj + 0x14) = (i32)D_080E7528;
    *(void **)((u8 *)obj + 0x34) = arg2;
    q = (i32 *)((u8 *)obj + 0x38);
    for (i = 4; i != -1; i--) {
        *q++ = 0;
    }

    p = __builtin_new(4);
    *(i32 *)p = (i32)D_080E7518;
    old = *(void **)((u8 *)obj + 0x38);
    if (p != old) {
        func_08000608(old);
    }
    *(void **)((u8 *)obj + 0x38) = p;

    p = __builtin_new(4);
    *(i32 *)p = (i32)D_080E7508;
    old = *(void **)((u8 *)obj + 0x3C);
    if (p != old) {
        func_08000608(old);
    }
    *(void **)((u8 *)obj + 0x3C) = p;

    p = __builtin_new(4);
    *(i32 *)p = (i32)D_080E74F8;
    old = *(void **)((u8 *)obj + 0x40);
    if (p != old) {
        func_08000608(old);
    }
    *(void **)((u8 *)obj + 0x40) = p;

    p = __builtin_new(4);
    *(i32 *)p = (i32)D_080E74E8;
    old = *(void **)((u8 *)obj + 0x44);
    if (p != old) {
        func_08000608(old);
    }
    *(void **)((u8 *)obj + 0x44) = p;

    p = __builtin_new(4);
    *(i32 *)p = (i32)D_080E74D8;
    old = *(void **)((u8 *)obj + 0x48);
    if (p != old) {
        func_08000608(old);
    }
    *(void **)((u8 *)obj + 0x48) = p;

    idx = *(u32 *)((u8 *)(*(void **)((u8 *)obj + 0x34)) + 0xC);
    slot = *(void **)((u8 *)obj + 0x38 + idx * 4);
    r = _call_via_r2(slot, obj, *(void **)(*(u32 *)slot + 0xC));
    func_0801FE14(obj, func_08039AF0(obj, r));
    v = ((i32 (*)(void *, i32))func_08039AE0)(obj, r);
    if (*(u16 *)((u8 *)obj + 0x22) != v) {
        func_08031F44(obj, v);
    }
    *(i32 *)((u8 *)obj + 0x4C) = r;
    *(u32 *)((u8 *)obj + 0x50) = *(u8 *)((u8 *)obj + 0x20);
    return obj;
}
