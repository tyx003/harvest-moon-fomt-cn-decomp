#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 a[4]; } PairD;
typedef struct {
    PairD hdr;
    char name[16];
    u32 index:10;
    u32 f4:1;
    u32 f8:1;
    u32 f16:1;
    u32 next:8;
    u32 rest:11;
} RecD;
u8 *func_080D32E0(u8 *dest, u8 *src);

void *func_080D6004(void *dest, void *src) {
    RecD *d = dest;
    RecD *s = src;
    d->hdr = s->hdr;
    func_080D32E0(d->name, s->name);
    d->index = s->index;
    d->f4 = s->f4;
    d->f8 = s->f8;
    d->f16 = s->f16;
    d->next = s->next;
    return d;
}
