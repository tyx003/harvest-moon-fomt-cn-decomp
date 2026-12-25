/* HMcn semantic names: generated ABI aliases */
#define SceneTransitionCommands_opsA6_OpenTownMap func_08013BD8
#include "prelude.h"

void *__builtin_new(i32);
void _call_via_r2(void *, i32, void *);
static inline void Replace13(void **slot, void *p) { void *old=*slot; if(p!=old && old) _call_via_r2(old,3,(*(void ***)old)[2]); *slot=p; }

typedef struct {
    void *vt;
    u8 f4;
    u8 f5;
    u16 a:10;
    u16 b:6;
    u16 c:10;
    u16 d:6;
    u16 e:10;
    i32 wC;
    i32 w10;
} Obj13D18;
typedef struct { void *vt; i32 w4; void *w8; i32 wC; } Obj16_13D18;
typedef struct { u16 a:10; u16 b:6; u16 c:10; u16 d:6; u16 e:10; } Bits13D18;

void SceneTransitionCommands_opsA6_OpenTownMap(u8 *arg0, u8 arg1) {
    Obj16_13D18 *o16;
    Obj16_13D18 *newObject;
    void **slot;
    u8 *base = *(u8 **)(arg0 + 4);
    i32 mask;
    i32 value;
    Obj13D18 *o;
    Bits13D18 *p;
    void *old;
    i32 *vt;

    o16 = __builtin_new(0x10);
    mask = arg1 ? 2 : 0;
    value = *(i32 *)(base + 0x8C);
    o16->vt = (void *)0x080E5054;
    o16->w4 = value;
    o = __builtin_new(0x14);
    o->vt = (void *)0x080E5284;
    o->f4 = 0;
    p = (Bits13D18 *)((u8 *)o + 6);
    { u32 v = 0x234; p->a = v; }
    p->b = 0;
    p->c = 0;
    p->d = 0;
    p->e = 0;
    o->vt = (void *)0x080E5064;
    o->wC = value;
    o->w10 = mask;
    o16->w8 = o;
    o16->wC = mask;
    slot=(void **)(base+0xA4);
    newObject=o16;
    Replace13(slot,newObject);
    *(i32 *)(base + 0x9C) = 0x18;
}
