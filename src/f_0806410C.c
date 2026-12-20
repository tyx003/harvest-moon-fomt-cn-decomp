#include "prelude.h"
/* ABI: func_0800CE54 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800CE54();
/* ABI: func_0800CEF0 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800CEF0();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080FB17C[], D_080E6E78[];
extern u8 D_084D7AF8[], D_084D7B78[], D_08751C48[], D_084D7C18[];
extern u8 D_08751CE8[], D_08751D68[], D_08751D88[], D_084D7D58[];
extern u8 D_084D7D78[], D_084D7DF8[];

void func_08062BE0(void *, i32, i32, i32, void *);
void func_08063BF0(void *, i32, void *, void *, void *);
u32 func_0809B7C8(void *);
i32 func_0809B2E8(void *);
i32 func_0809B870(void *);
void func_08075A80(void *, i16);

void *func_0806410C(void *obj, i32 a, i32 b) {
    u8 *t5;
    u8 *t6;
    u8 *entry;
    u32 kind;
    u32 count;
    u32 i;
    u32 cap;

    func_08062BE0(obj, a, b, 0x55, D_080FB17C);
    *(void **)((char *)obj + 0x5B4) = D_080E6E78;
    count = 0;
    i = 0;
    cap = func_0800CE54((u8 *)*(void **)((char *)obj + 0x58C) + 0x5F0);
    while (i < cap) {
        entry = (u8 *)func_0800CEF0((u8 *)*(void **)((char *)obj + 0x58C) + 0x5F0, i);
        if (entry != NULL) {
            kind = func_0809B7C8(entry);
            switch (kind) {
            case 2:
                t6 = D_084D7AF8;
                t5 = D_084D7B78;
                if ((u8)func_0809B2E8(entry) != 0) {
                    t6 = (u8*)0x084D7C38;
                    t5 = (u8*)0x084D7CB8;
                } else if ((u8)func_0809B870(entry) != 0) {
                    t6 = D_084D7D78;
                    t5 = D_084D7DF8;
                }
                break;
            case 1:
                t6 = (u8*)0x084D7B98;
                t5 = D_084D7C18;
                break;
            default:
            case 0:
                t6 = (u8*)0x084D7CD8;
                t5 = D_084D7D58;
                break;
            }
            func_08063BF0(obj, count, entry, t6, t5);
            count++;
        }
        i++;
    }
    func_08075A80(*(void **)((char *)obj + 4), (i16)((count * 5 + 5) << 3));
    return obj;
}
