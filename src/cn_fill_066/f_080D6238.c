#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void copyRange(i32 *end,i32 *s,i32 *d) {while(s != end){if(d)*d=*s;s++;d++;}}
void *func_080D314C(void *dst, const void *src, u32 n);

void *func_080D6238(void *arg0, void *arg1) {
    i32 *d;
    i32 *s;
    i32 *end;
    i32 *p;
    i32 n;
    i32 *c2;
    i32 n2;
    i16 *s2;
    i16 *end2;
    i16 *p2;
    i16 *d2;

    d = (i32 *)arg0;
    s = (i32 *)arg1;
    *d++ = 0;
    n = *s++;
    copyRange(s+n,s,d);
    *(i32 *)arg0 = n;

    c2 = (i32 *)((u8 *)arg0 + 0x24);
    *c2 = 0;
    n2 = *(i32 *)((u8 *)arg1 + 0x24);
    s2 = (i16 *)((u8 *)arg1 + 0x28);
    end2 = (i16 *)((u32)(n2*2)+(u32)s2);
    for (p2 = s2, d2 = (i16 *)((u8 *)arg0 + 0x28); p2 != end2; p2++, d2++) {
        if (d2 != NULL)
            func_080D314C(d2, p2, 2);
    }
    *c2 = n2;
    return arg0;
}
