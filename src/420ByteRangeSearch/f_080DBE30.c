#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 *func_080DBE30(u8 *arg, u8 *last, u8 *value) {
    u8 *first = arg;
    i32 n = (last - first) >> 2;
    while (n > 0) {
        if (*first == *value) goto found; ++first;
        if (*first == *value) goto found; ++first;
        if (*first == *value) goto found; ++first;
        if (*first == *value) goto found; ++first;
        --n;
    }
    switch (last - first) {
    case 3: if (*first == *value) goto found; ++first;
    case 2: if (*first == *value) goto found; ++first;
    case 1: if (*first != *value) return last;
    found: return first;
    case 0: default: return last;
    }
}
