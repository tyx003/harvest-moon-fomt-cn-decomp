#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F9FD6[];
u32 func_080D3330(void*);
void func_0804E98C(i32 value, u8 *dst, u32 minLen);
void func_080D314C(void*,void*,u32);
void func_080D32E0(void*,void*);

u8 *func_080E0C58(u8 *obj, u8 *src, u32 mode)
{
    u8 num[8];
    u8 text[32];
    u8 *p;
    u8 *dst;
    u32 len;
    i32 id;

    switch (mode) {
    case 0xFA:
        func_0804E98C(*(i32 *)(src + 0x14), num, 0);
        p = text;
        len = func_080D3330(num);
        if (len > 0x1F) len = 0x1F;
        func_080D314C(p, num, len);
        p[len] = 0;
        obj[0] = 1;
        func_080D32E0(obj + 4, p);
        break;
    case 0xFC:
        id = *(i32 *)(src + 4);
        goto checkId;
    case 0xFD:
        id = *(i32 *)(src + 8);
        goto checkId;
    case 0xFE:
        id = *(i32 *)(src + 0xC);
        goto checkId;
    case 0xFF:
        id = *(i32 *)(src + 0x10);
    checkId:
        if (id == 0x80) goto copy;
        dst = text;
        p = (void *)(id * 13);
        p += (u32)D_080F9FD6;
        len = func_080D3330(p);
        if (len > 0x1F) len = 0x1F;
        func_080D314C(dst, p, len);
        dst[len] = 0;
        obj[0] = 1;
        func_080D32E0(obj + 4, dst);
        break;
    default:
        text[0] = 0;
        obj[0] = 0;
        func_080D32E0(obj + 4, text);
        break;
    case 0xFB:
    copy:
        p = *(u8 **)(src + 0x18);
        len = func_080D3330(p);
        if (len > 0x1F) len = 0x1F;
        func_080D314C(num, p, len);
        num[len] = 0;
        obj[0] = 1;
        func_080D32E0(obj + 4, num);
        break;
    }
    return obj;
}
