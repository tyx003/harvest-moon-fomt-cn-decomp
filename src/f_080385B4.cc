#include "prelude.h"

extern "C" {
extern u8 D_080E73B8[], D_080E6078[];
void *func_080005D4(i32);
void func_08000608(void *);
void sub_080A4770(void *, void *, i32, i32);
void sub_080A47E4(void *, i32);
void **func_080D30C8(void *, void *);
void sub_080D3964(void *, void *, u16, void *);
void *sub_080DCBC8(void *, void *, i32);
}
struct Data388 {u8 bytes[32];static void *operator new(unsigned long,void*p){return p;}};
extern "C" void *func_080385B4(u8 *obj, u8 *arg)
{
    struct Ret388 { u16 *p; u32 b; } tmp;
    void *result; void *returned;
    u8 *owned;
    void **part;
    void *parent;
    void *table;
    u8 *newitem;
    u8 *olditem;
    u8 *end;
    u8 *it;
    
    i32 flag; void *parent2;
    u32 kind;
    *(void **)obj = arg;
    *(void **)(obj + 4) = D_080E73B8;
    kind = (u32)(*(u8 *)(*(u8 **)(arg + 0x18) + 0x54) << 25) >> 30;
    if (kind == 1) {
        owned = (u8*)func_080005D4(0x4C);
        parent = *(void **)arg;
        part = func_080D30C8(parent, *(void **)(*(u8 **)parent + 0x74));
        sub_080A4770(owned, parent, 6, 0x1B);
        *(void **)(owned + 0x24) = D_080E6078;
        result=owned+0x28;
        table = *part;
        tmp=((struct Ret388 (*)(void*,i32))(*(void**)((u8*)table+0xC)))(part,0);
        new(result) Data388(((Data388(*)(void*,u16))(*(void**)((u8*)table+0x10)))(part,*tmp.p));
        owned[0x48] = kind;
    } else {
        owned = 0;
    }
    *(void **)(obj + 8) = owned;
    *(u32 *)(obj + 0xC) = 0;
    *(u32 *)(obj + 0x10) = 0;
    table=obj+0x14; *(void**)table=NULL;
    newitem = (u8*)func_080005D4(0x194); parent2=**(void***)obj;
    flag = 0;
    if (((u32)(*(u8 *)(*(u8 **)(arg + 0x18) + 0x5D) << 28) >> 30) == 1)
        flag = 1;
    returned = sub_080DCBC8(newitem, parent2, flag); arg=(u8*)table; result=returned;
    olditem = *(u8 **)(obj + 0x14);
    if (result != olditem && olditem != NULL) {
        end = olditem + (*(u32 *)olditem * 0x50 + 4);
        it = olditem + 4;
        if (it != end) {
            do {
                sub_080A47E4(it, 2);
                it += 0x50;
            } while (it != end);
        }
        func_08000608(olditem);
    }
    *(void**)arg=result;
    return obj;
}
