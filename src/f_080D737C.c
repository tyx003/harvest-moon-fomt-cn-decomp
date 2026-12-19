#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 a, b; } PairD;

typedef struct {
    u8 pad[0x24];
    u32 f0:1;
    u32 f1:5;
    u32 f2:5;
    u32 rest:21;
    i32 d;
    PairD pair;
    u8 h0:1;
    u8 hrest:7;
} RecC10;

void *func_080D73F8(void *, void *);

void *func_080D737C(RecC10 *dst, RecC10 *src) {
    func_080D73F8(dst, src);
    dst->f0 = src->f0;
    dst->f1 = src->f1;
    dst->f2 = src->f2;
    dst->d = src->d;
    dst->pair = src->pair;
    dst->h0 = src->h0;
    return dst;
}
