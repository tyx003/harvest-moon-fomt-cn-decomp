/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_ExecuteDescriptorsSplit func_0800909C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    i32 mode;
    u32 src;
    u32 dst;
    u32 ctrl;
} DmaEntry;

extern void func_080D2F04(u32 a, u32 b, u32 c);
extern void func_080D2F08(u32 a, u32 b, u32 c);

void DmaTransfer_ExecuteDescriptorsSplit(DmaEntry *p, DmaEntry *end) {
    DmaEntry *cur;
    u32 tmp;
    u32 a;
    u32 b;
    u32 c;
    u32 w;
    u32 r;
    for (cur = p; cur != end; cur++) {
        a = cur->src;
        if (cur->mode == 1) {
            tmp = a;
            a = (u32)&tmp;
        }
        c = cur->ctrl;
        b = cur->dst;
        if (c & 0x04000000) {
            w = c & 0xFFFF;
            r = w & 7;
            w -= r;
            if (w != 0 || r == 0) {
                func_080D2F04(a, b, c - r);
                b += w * 4;
                if (!(c & 0x01000000)) a += w * 4;
            }
            if (r != 0) func_080D2F08(a, b, c - w);
        } else {
            func_080D2F08(a, b, c);
        }
    }
}
