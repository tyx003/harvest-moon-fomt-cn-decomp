#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i16 func_0807684C(void *);
void func_080767C4(void *);
void func_080750F8(void *, i32);
void func_08076840(void *, i16);

typedef struct { i32 a; i16 b; i16 c; } E;
typedef struct { i32 limit; E slots[10]; } W;

#define WR ((W *)((u8 *)arg0 + 0x124))
#define CR (*(i32 *)((u8 *)arg0 + 0x178))

static inline E *slot(W *w,i32 i){return (E*)((u8*)w+(i*8+4));}
static inline void restore(void *o,W*w,i32*c){func_080750F8(o,slot(w,*c)->a);func_08076840(o,slot(w,*c)->b);}
void func_080751B8(void *arg0, i32 arg1) {
    W *w = WR;
    i32 *cnt = &CR;
    E *e = &w->slots[*cnt];
    i32 c;

    e->b = func_0807684C(arg0);
    func_080767C4(arg0);
    switch (arg1) {
    case 0:
        *cnt = *cnt + 1;
        if (*cnt == w->limit)
            *cnt = arg1;
        break;
    case 1:
        c = *cnt;
        if (c == 0)
            c = w->limit;
        *cnt = c - 1;
        break;
    }
    restore(arg0,WR,&CR);
}
