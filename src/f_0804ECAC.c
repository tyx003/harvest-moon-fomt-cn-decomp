#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u8 pad[0xC];
    u32 *src;
    u32 *dst;
    u16 count : 14;
    u16 nibble : 1;
    u16 useMask : 1;
} FadeCtrl;

i32 func_080D2F04(void *, void *, u32);

i32 func_0804ECAC(FadeCtrl *a) {
    u32 *src = a->src;
    u32 *dst = a->dst;
    if (a->useMask) {
        u32 *end = (u32 *)((u8 *)dst + (a->count << 5));
        u32 nib = a->nibble ^ 1;
        u32 mask, inv;
        a->nibble = nib;
        mask = 0x0F0F0F0F << (nib << 2);
        inv = ~mask;
        do {
            *dst++ = *src++ & mask;
            *dst++ = *src++ & inv;
            *dst++ = *src++ & mask;
            *dst++ = *src++ & inv;
            *dst++ = *src++ & mask;
            *dst++ = *src++ & inv;
            *dst++ = *src++ & mask;
            *dst++ = *src++ & inv;
        } while (dst != end);
        return 1;
    }
    func_080D2F04(src, dst, a->count << 3);
    return 0;
}
