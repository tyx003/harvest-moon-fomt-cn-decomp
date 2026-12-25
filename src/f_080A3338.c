/* HMcn semantic names: generated ABI aliases */
#define GameState_RaiseCounterB func_08011478
#include "prelude.h"
#undef EC

typedef struct Actor {
    u8 pad0[4];
    u8 *item;
    u8 *base;
    u32 kind;
} Actor;

typedef struct Temp8 {
    u32 type;
    u8 flags;
    u8 pad[3];
} Temp8;

typedef struct Stage {
    u32 vtable;
    void *inner;
} Stage;

typedef struct Transfer {
    void **from;
    void *value;
} Transfer;

typedef struct Frame {
    Stage s;
    void *tmp;
    Temp8 tbl;
    Transfer t;
} Frame;

u8 *func_080A0368(u8 *p, u32 kind);
u8 func_0809E0C0(void *p, i32 n);
void func_0809E134(void *p, i32 n, i32 v);
void func_080B3618(void *a, void *b);
void func_080B3640(void *a, i32 b);
void func_080B3670(void *dest, void *src);
i32 func_080B36AC(void *p);
i32 func_080B36B8(void *p);
void GameState_RaiseCounterB(void *base, i32 value);

u8 *func_080A3338(u8 *out, Actor *actor)
{
    Frame f;
    Temp8 *entry; u8 *tbl;
    void *zero;
    void *info;
    void *item;
    i32 v; u32 kind;

    tbl = (u8 *)&f.tbl;
    f.tbl.type = 2;
    tbl[4] = 0x12;

    kind=actor->kind-0x24;entry=&f.tbl;
    switch (kind) {
    case 0:
        f.tbl.type = 0;
        break;
    case 1:
        f.tbl.type = 2;
        break;
    case 2:
        f.tbl.type = 3;
        break;
    case 3:
        f.tbl.type = 4;
        break;
    case 4:
        f.tbl.type = 5;
        break;
    case 5:
        f.tbl.type = 6;
        break;
    case 6:
        f.tbl.type = 1;
        break;
    }

    info = func_080A0368(actor->base + 0x1CD4, actor->kind);
    v = func_0809E0C0(info, 2);
    zero = NULL;
    entry->flags=v;

    func_080B3618(&f.s, entry);
    func_080B3670(&f.tmp, &f.s);

    if (f.tmp != NULL)
        (*(void (**)(void *, i32))(*(u8 **)f.tmp + 8))(f.tmp, 3);

    v = func_080B36AC(&f.s);
    v <<=24;v=(u32)v>>24;
    func_0809E134(info, 2, v);
    actor->item[0xC] = v;
    GameState_RaiseCounterB(actor->base, func_080B36B8(&f.s));

    item = actor->item;
    actor->item = zero;
    f.t.from = &f.tmp;
    f.t.value = item;
    f.tmp = zero;
    *(void **)out = item;

    func_080B3640(&f.s, 2);
    return out;
}
