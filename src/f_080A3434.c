/* HMcn semantic names: generated ABI aliases */
#define GameState_RaiseCounterA func_08011444
#include "prelude.h"
#undef EC

void func_080D30CC(void*,i32,void*);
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
void func_080C0748(void *a, void *b);
void func_080C0770(void *a, i32 b);
void func_080C07BC(void *dest, void *src);
i32 func_080C07A0(void *p);
i32 func_080C07AC(void *p);
void GameState_RaiseCounterA(void *base, i32 value);

u8 *func_080A3434(u8 *out, Actor *actor)
{
    Frame f;
    Temp8 *entry; u8 *tbl;
    void *zero;
    void *info;
    void *item;
    i32 v; u32 kind;

    tbl = (u8 *)&f.tbl;
    f.tbl.type = 4;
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
    v = func_0809E0C0(info, 0);
    zero = NULL;
    entry->flags=v;

    func_080C0748(&f.s, entry);
    func_080C07BC(&f.tmp, &f.s);

    if (f.tmp != NULL)
        func_080D30CC(f.tmp,3,(*(void***)f.tmp)[2]);

    v = func_080C07A0(&f.s);
    v <<=24;v=(u32)v>>24;
    func_0809E134(info, 0, v);
    actor->item[0xC] = v;
    GameState_RaiseCounterA(actor->base, func_080C07AC(&f.s));

    item = actor->item;
    actor->item = zero;
    f.t.from = &f.tmp;
    f.t.value = item;
    f.tmp = zero;
    *(void **)out = item;

    func_080C0770(&f.s, 2);
    return out;
}
