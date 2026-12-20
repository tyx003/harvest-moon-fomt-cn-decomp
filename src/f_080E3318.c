#include "prelude.h"
/* ABI: func_0800DC88 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DC88();
/* ABI: func_0800DC98 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DC98();
/* ABI: func_0800DF30 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DF30();
/* ABI: func_0800DF38 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0800DF38();
void * func_080D32E0(void *, const void *);
u32 func_080D3330(const void *);
void * func_080D314C(void *, const void *, u32);
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_081005EA[];
extern u8 D_081006EF[];
struct Item { u8 pad[4]; u16 id; u8 a; u8 b; };

u8 *func_080E3318(u8 *out, struct Item *item, i32 type)
{
    u8 buf[0x20];
    u8 food[4];
    u8 art[4];
    u8 *src;
    u8 *p;
    u32 len;

    switch (type) {
    case 0xF0:
        src = &D_081005EA[item->a * 29];
        len = func_080D3330(src);
        goto common;
    case 0xF1:
        src = &D_081006EF[item->b * 29];
        len = func_080D3330(src);
        goto common;
    case 0xFF:
        if (item->id <= 0xAB) {
            func_0800DC88(food, item->id - 1);
            p = (u8 *)func_0800DC98(food);
        } else {
            func_0800DF30(art, item->id - 0xAC);
            p = (u8 *)func_0800DF38(art);
        }
        src = p;
        len = func_080D3330(p);
        goto common;
    default:
        goto fail;
    }
common:
    if (len > 31)
        len = 31;
    func_080D314C(buf, src, len);
    buf[len] = 0;
    out[0] = 1;
    func_080D32E0(out + 4, buf);
    goto end;
fail:
    buf[0] = 0;
    out[0] = 0;
    func_080D32E0(out + 4, buf);
end:
    return out;
}
