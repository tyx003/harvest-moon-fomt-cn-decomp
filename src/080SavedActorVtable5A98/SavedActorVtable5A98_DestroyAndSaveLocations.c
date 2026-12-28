#define SavedActorVtable5A98_DestroyAndSaveLocations func_08024814
#include "prelude.h"
/* ABI: func_08031F04 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_08031F04();
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800EB14(void *a, void *b);
void func_0801FC28(i32 *out, void *obj);
void func_080D314C(i32 a, void *b, i32 c);
void func_080D30CC(void *a, i32 b, void *c);
void func_08000608(void *obj);
void func_0809AB5C(void *dst, void *src);
void func_0800FFF4(void *dst, void *src);
i32 func_0800C874(void *a, i32 b);
i32 func_0800F170(void *p);
i32 func_0800F1E4(void *p);
i32 func_0800F238(void *p);
i32 func_0800F324(void *p);
i32 func_0800DF34(u8 *p);

void SavedActorVtable5A98_DestroyAndSaveLocations(u8 *obj, i32 flags)
{
    struct Local { i32 pos[2]; u8 kind; } b;
    u8 *base;
    u8 *p;

    *(i32 *)(obj + 0x14) = 0x080E5A98;
    base = *(u8 **)(obj + 0x38);
    func_08031F04(b.pos, obj);
    func_0800EB14(base, b.pos);
    p = *(u8 **)(obj + 0x38) + 0x54;
    if ((u8)func_0800F170(p) != 0)
        goto end;
    switch (func_0800F1E4(p)) {
    case 1:
        {
            i32 x = func_0800F238(p);
            u8 *kp = &b.kind;
            *kp = x;
            if (func_0800DF34(&b.kind) == 0x35) {
                u8 *dst = *(u8 **)(obj + 0x34);
                dst += 0x1CCC;
                func_0801FC28(b.pos, obj);
                func_080D314C((i32)dst, b.pos, 6);
            }
        }
        break;
    case 2:
        {
            u8 *dst = *(u8 **)(obj + 0x34);
            dst += 0x1C70;
            func_08031F04(b.pos, obj);
            func_0809AB5C(dst, b.pos);
        }
        break;
    case 3:
        {
            u8 *ent = *(u8 **)(obj + 0x34);
            i32 hit;
            ent += 0x410;
            hit = func_0800C874(ent, func_0800F324(p));
            if (hit != 0) {
                func_08031F04(b.pos, obj);
                func_0809AB5C((u8 *)hit, b.pos);
            }
        }
        break;
    case 4:
        {
            u8 *dst = *(u8 **)(obj + 0x34);
            dst += 0x1CA0;
            func_0801FC28(b.pos, obj);
            func_0800FFF4(dst, b.pos);
        }
        break;
    case 0:
    case 5:
        break;
    }
end:
    *(i32 *)(obj + 0x14) = 0x080E5690;
    if (*(void **)(obj + 0x10) != 0) {
        void *owned = *(void **)(obj + 0x10);
        func_080D30CC(owned, 3, *(void **)((u8 *)*(void **)((u8 *)owned + 4) + 8));
    }
    if (1 & flags)
        func_08000608(obj);
}
