/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_ExecuteDescriptorsSplit func_0800909C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void DmaTransfer_ExecuteDescriptorsSplit(void *begin, void *end);

typedef struct { i32 a, b, c, d; } Elem16;
typedef struct { Elem16 *cur; Elem16 *end; } Iter16;

i32 func_080E06E8(void *arg0) {
    i32 *v = *(i32 **)((u8 *)arg0 + 0xC);
    Elem16 *b;
    Elem16 *e;
    i32 n;
    i32 flag = 0;
    if (*v == 0) flag = 1;
    if (flag == 0) {
        b = (Elem16 *)(v + 1);
        DmaTransfer_ExecuteDescriptorsSplit(b, b + *v);
        e = (Elem16 *)((u8 *)v + (*v * 16 + 4));
        {
            Iter16 it = { 0, e };
            it.cur = b;
            n = *(volatile i32 *)v;
            while (it.cur != it.end) it.cur++;
        }
        *v = n - (e - b);
    }
    return 0;
}
