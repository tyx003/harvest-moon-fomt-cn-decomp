#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u32 count;
    i16 value;
} Entry69D96;

typedef struct {
    u32 max;
    Entry69D96 entries[7];
} Sub69D96;

i16 func_0807684C(void *object);
void func_080767C4(void *object);
void func_08069AC8(void *object, i32 arg);
void func_08076840(void *object, i16 arg);

void func_08069C14(void *arg0, i32 arg1) {
    Sub69D96 *s = (Sub69D96 *)((u8 *)arg0 + 0x124);
    i32 *ip = (i32 *)((u8 *)arg0 + 0x160);
    Entry69D96 *e = &s->entries[*ip];
    Sub69D96 *t;
    i32 *iq;
    Entry69D96 *f;

    e->value = func_0807684C(arg0);
    func_080767C4(arg0);
    switch (arg1) {
    case 0:
        *ip = *ip + 1;
        if (*ip == s->max) {
            *ip = arg1;
        }
        break;
    case 1:
        *ip = (*ip == 0 ? s->max : *ip) - 1;
        break;
    }
    t = (Sub69D96 *)((u8 *)arg0 + 0x124);
    iq = (i32 *)((u8 *)arg0 + 0x160);
    f = &t->entries[*iq];
    func_08069AC8(arg0, f->count);
    t = (Sub69D96 *)&t->entries[*iq];
    func_08076840(arg0, ((Entry69D96 *)t)->value);
}
