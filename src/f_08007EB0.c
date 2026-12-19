#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D66A4(void *arg0);
void func_080D6E78(void *arg0, u32 flags, u32 mode);
void func_08007ED0(void *p);

void func_08007EB0(void *arg0) {
    u8 *p = arg0;
    func_080D66A4(p + 4);
    func_080D66A4(p + 0x80);
    {
        u8 v = 0;
        p[0] = 1;
        p[1] = v;
    }
}

void func_080080A8(u8 *p, u32 flags, u32 mode);

void func_0800784C(i32 *arg0, i32 arg1, u32 arg2);

void func_080073E8(void *entry, void *payload);
void sub_08007198(void *entry, i32 mode);
void func_080CFAE4(void *p);
void func_08000608(void *p);

typedef struct { void *begin; void *end; u8 pad[4]; } Vec;
typedef struct { void *a; void *b; } Ent;

void func_0800771C(Vec **arg0, i32 flags);
