#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D32E0(u8 *dst, u8 *src);
void *func_080D314C(void *dst, void *src, u32 n);

typedef struct {
    u32 a : 1;
    u32 b : 10;
    u32 c : 1;
    u32 d : 1;
    u32 e : 16;
    u32 f : 2;
    u32 g : 1;
    u32 h : 4;
    u32 i : 10;
    u32 j : 10;
} Hdr080D65C8;

/* Copy a fixed-size character record: header bitfields, then subrecords and sixteen entries. */
u8 *func_080D5D34(u8 *dst, u8 *src)
{
    Hdr080D65C8 *dstHdr = (Hdr080D65C8 *)dst;
    Hdr080D65C8 *srcHdr = (Hdr080D65C8 *)src;

    dstHdr->a = srcHdr->a;
    dstHdr->b = srcHdr->b;
    dstHdr->c = srcHdr->c;
    dstHdr->d = srcHdr->d;
    dstHdr->e = srcHdr->e;
    dstHdr->f = srcHdr->f;
    dstHdr->g = srcHdr->g;
    dstHdr->h = srcHdr->h;
    dstHdr->i = srcHdr->i;
    dstHdr->j = srcHdr->j;

    {
        u8 *dstByte = dst + 7;
        i32 remaining = 1;
        u8 *srcByte = src + 7;
        do {
            *dstByte = *srcByte;
            dstByte++;
            srcByte++;
        } while (--remaining != -1);
    }

    func_080D32E0(dst + 0xC, src + 0xC);
    func_080D32E0(dst + 0x1C, src + 0x1C);

    {
        u8 *dstEntry = dst + 0x2C;
        i32 remaining = 0xF;
        u8 *srcEntry = src + 0x2C;
        do {
            func_080D314C(dstEntry, srcEntry, 0x3C);
            dstEntry += 0x3C;
            srcEntry += 0x3C;
        } while (--remaining != -1);
    }

    return dst;
}
