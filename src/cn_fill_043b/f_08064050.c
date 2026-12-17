#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0800C550(u8 *);
i32 func_0800C5AC(void *, u32);
void func_08062BE0(void *, i32, i32, i32, void *);
void func_08063BF0(void *, i32, i32, i32, i32);
void func_08075A80(i32, i16);
i32 func_0809B6E4(void);

extern u8 D_080E6E88[];
extern u8 D_080FB174[];
extern u8 D_084D8638[], D_084D86B8[], D_08752788[], D_084D8758[];

void *func_08064050(void *arg0, i32 arg1, i32 arg2) {
    i32 count;
    u32 i;
    u32 cap;
    i32 entry;
    i32 kind;
    i32 pa, pb;

    func_08062BE0(arg0, arg1, arg2, 0x2D, D_080FB174);
    *(i32 *)((u8 *)arg0 + 0x5B4) = (i32)D_080E6E88;

    count = 0;
    i = 0;

    cap = func_0800C550(*(u8 **)((u8 *)arg0 + 0x58C) + 0x410);
    if (count < cap) {
        do {
            entry = func_0800C5AC(*(u8 **)((u8 *)arg0 + 0x58C) + 0x410, i);
            if (entry != 0) {
                kind = func_0809B6E4();
                if (kind == 0) {
                    pa = (i32)(u8*)0x084D86D8;
                    pb = (i32)D_084D8758;
                } else if (kind == 1) {
                    pa = (i32)D_084D8638;
                    pb = (i32)D_084D86B8;
                } else {
                    pa = (i32)(u8*)0x084D86D8;
                    pb = (i32)D_084D8758;
                }
                func_08063BF0(arg0, count, entry, pa, pb);
                count++;
            }
            i++;
        } while (i < cap);
    }
    func_08075A80(*(i32 *)((u8 *)arg0 + 4), (i16)(((count * 5 + 5) << 19) >> 16));
    return arg0;
}
