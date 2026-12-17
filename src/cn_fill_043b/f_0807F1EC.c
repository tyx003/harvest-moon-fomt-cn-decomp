#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800DB0C(void *,i32);
i32 func_0800DB6C(void *);
void func_0800DF30(void *,i32);
i32 func_0800DFB4(void *);
void func_080CA3FC(void *,i32);
extern i32 D_080FDBF0[][2];
static inline i32 le2(i32 a) { return a <= 2; }
void func_0807F1EC(u8 *p, i32 idx) {
    u8 buf[4];
    i32 v = *(i32 *)(p + idx * 4 + 0x2A8);
    i32 r;
    if (le2(v) == 0) {
        func_0800DB0C(buf, D_080FDBF0[v][0]);
        r = func_0800DB6C(buf);
    } else {
        func_0800DF30(buf + 1, D_080FDBF0[v][0]);
        r = func_0800DFB4(buf + 1);
    }
    func_080CA3FC(p, r);
}
