#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

char *func_080D32E0(char *dst0, const char *src0)
{
    char *dst = dst0;
    const char *src = src0;
    long *aligned_dst;
    const long *aligned_src;

    if (!(((long)src & 3) | ((long)dst & 3))) {
        aligned_dst = (long *)dst;
        aligned_src = (const long *)src;
        while (!((*aligned_src - 0x01010101) & ~*aligned_src & 0x80808080))
            *aligned_dst++ = *aligned_src++;
        dst = (char *)aligned_dst;
        src = (const char *)aligned_src;
    }
    while ((*dst++ = *src++))
        ;
    return dst0;
}
