#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080FB184[], D_080E6E68[];
extern u8 D_084D91B8[], D_084D9238[], D_087533A8[], D_08753428[];
extern u8 D_084D9258[], D_084D92D8[], D_08753448[], D_084D9418[];

void func_08062BE0(void *, i32, i32, i32, void *);
void *func_0800CF18(void *, i32);
void func_08063BF0(void *, i32, void *, void *, void *);
i32 func_0809B914(void *);
i32 func_0809B2E8(void *);
i32 func_0809B938(void *);
void func_08075A80(void *, i16);
u32 func_0800CE54(void *);

void *func_08064220(void *obj, i32 a, i32 b) {
    u8 *t5;
    u8 *t6;
    u8 *entry;
    i32 kind;
    u32 count;
    u32 i;
    u32 cap;

    func_08062BE0(obj, a, b, 0x55, D_080FB184);
    *(void **)((char *)obj + 0x5B4) = D_080E6E68;
    count = 0;
    i = 0;
    cap = func_0800CE54((u8 *)*(void **)((char *)obj + 0x58C) + 0x5F0);
    while (i < cap) {
        entry = func_0800CF18((u8 *)*(void **)((char *)obj + 0x58C) + 0x5F0, i);
        if (entry != NULL) {
            kind = func_0809B914(entry);
            switch (kind) {
            case 1:
                t6 = D_084D91B8;
                t5 = D_084D9238;
                if ((u8)func_0809B2E8(entry) != 0) {
                    t6 = (u8*)0x084D92F8;
                    t5 = (u8*)0x084D9378;
                } else if ((u8)func_0809B938(entry) != 0) {
                    t6 = D_084D9258;
                    t5 = D_084D92D8;
                }
                break;
            default:
            case 0:
                t6 = (u8*)0x084D9398;
                t5 = D_084D9418;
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
