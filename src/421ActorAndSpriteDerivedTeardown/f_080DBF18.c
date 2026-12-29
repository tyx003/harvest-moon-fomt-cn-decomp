#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E5A20[];
void func_08000608(void *);
void func_080A41EC(u8 *p, i32 flags);

void func_080DBF18(u8 *obj, i32 flags) {
    u32 *pcount = (u32 *)(obj + 0xCC);
    u8 *end = (u8 *)pcount + (*pcount * 0x48 + 4);
    u8 *it;

    for (it = obj + 0xD0; it != end; it += 0x48) {
        func_080A41EC(it + 4, 2);
    }
    func_080A41EC(obj + 0x8C, 2);
    func_080A41EC(obj + 0x48, 2);
    func_080A41EC(obj + 8, 2);
    *(u32 *)(obj + 4) = (u32)D_080E5A20;
    if (flags & 1) {
        func_08000608(obj);
    }
}
