#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 Less(u32 a, volatile u32 *b) { u8 r = 0; if (a < *b) r = 1; return r != 0; }
u8 *func_080E0620(u8 *first, u8 *last, volatile u32 *value) {
    i32 n;
    i32 half;
    i32 less;
    u8 *mid;
    u32 v;
    n = last - first;
    while (1) {
        if (n <= 0) break;
        half = n >> 1;
        mid = first + half;
        v = *mid;
        if (Less(*mid, value)) { first = mid + 1; n = n - half - 1; }
        else n = half;
    }
    return first;
}
