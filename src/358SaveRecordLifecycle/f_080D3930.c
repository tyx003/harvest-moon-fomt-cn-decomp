#include "prelude.h"
void * func_080D5C80(void *, void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u8 a:1; u8 b:1; u8 c:1; u8 d:1; u8 e:1;
    u16 f:8;
    u32 g:5;
    u16 :6;
    u8 :1;
    u8 i:6; u8 j:1;
    u8 k:1;
} Bits41;
typedef struct { u32 v[3]; } Copy12;
typedef struct { u32 v[4]; } Copy16;
typedef struct { u32 v[5]; } Copy20;
typedef struct { u32 v[6]; } Copy24;
typedef struct { u32 v[10]; } Copy40;
typedef struct { u32 v[12]; } Copy48;

void func_080D314C(void *dst, void *src, u32 size);
void func_080D32E0(void *, void *);
void *func_080D3C8C(void *, void *);
void *func_080D5868(void *, void *);
void *func_080D5F80(void *, void *);
void *func_080D6078(void *, void *);
void *func_080D62F8(void *, void *);

static inline void cp41(u8 *s, u8 *e, u8 *d)
{
    while (s != e) {
        if (d)
            *d = *s;
        s++;
        d++;
    }
}

static inline void block41(u32 *d, u32 *s)
{
    u32 n;
    u8 *p;
    u8 *e;

    *d = 0;
    n = *s;
    p = (u8 *)(s + 1);
    e = p + n;
    cp41(p, e, (u8 *)(d + 1));
    *d = n;
    func_080D314C((u8 *)d + 0x24, (u8 *)s + 0x24, 6);
}

static inline void CopyTail41(void *dst, void *src, u8 *dst_tail, u8 *src_tail)
{
    u8 *var_r2;
    u8 *var_r1;
    u8 *var_r3;
    u8 *var_r2b;
    u8 *d14;
    u8 *s14;
    u8 *d24;
    u8 *s24;
    u8 *sp0;
    u8 *sp4;
    i32 var_r3i;
    i32 var_r1i;

    *(i32 *)&dst_tail[0] = *(i32 *)&src_tail[0];
    *(i32 *)&dst_tail[4] = *(i32 *)&src_tail[4];
    var_r2 = (u8 *)dst + 0x21D4;
    var_r3i = 7;
    var_r1 = (u8 *)src + 0x21D4;
    do {
        *var_r2 = *var_r1;
        var_r2 += 1;
        var_r1 += 1;
        var_r3i -= 1;
    } while (var_r3i != -1);
    var_r3 = dst_tail + 0x10;
    var_r1i = 3;
    var_r2b = src_tail + 0x10;
    d14 = dst_tail + 0x14;
    s14 = src_tail + 0x14;
    d24 = dst_tail + 0x24;
    s24 = src_tail + 0x24;
    sp0 = dst_tail + 0x34;
    sp4 = src_tail + 0x34;
    do {
        *var_r3 = *var_r2b;
        var_r3 += 1;
        var_r2b += 1;
        var_r1i -= 1;
    } while (var_r1i != -1);
    func_080D32E0(d14, s14);
    func_080D32E0(d24, s24);
    func_080D32E0(sp0, sp4);
}

// Copies one whole save/game state from src to dst, field by field.
// Each nested part is copied by its own helper; the bitfields are merged by hand.
void *func_080D3930(void *dst, void *src)
{
    u32 src_bits;
    u32 dst_bits;
    u8 tmp_u8;

    ((Bits41 *)dst)->a = ((Bits41 *)src)->a;
    ((Bits41 *)dst)->b = ((Bits41 *)src)->b;
    ((Bits41 *)dst)->c = ((Bits41 *)src)->c;
    ((Bits41 *)dst)->d = ((Bits41 *)src)->d;
    ((Bits41 *)dst)->e = ((Bits41 *)src)->e;
    ((Bits41 *)dst)->f = ((Bits41 *)src)->f;
    ((Bits41 *)dst)->g = ((Bits41 *)src)->g;
    src_bits = *(u16 *)((u8 *)src + 2) & 0x1FC;
    dst_bits = (*(volatile u16 *)((u8 *)dst + 2) & 0xFFFFFE03) | src_bits;
    *(u16 *)((u8 *)dst + 2) = dst_bits;
    ((Bits41 *)dst)->i = ((Bits41 *)src)->i;
    ((Bits41 *)dst)->j = ((Bits41 *)src)->j;
    ((Bits41 *)dst)->k = ((Bits41 *)src)->k;
    *(Copy12 *)((u8 *)dst + 8) = *(Copy12 *)((u8 *)src + 8);
    func_080D5C80((u8 *)dst + 0x14, (u8 *)src + 0x14);
    func_080D62F8((u8 *)dst + 0x1AA8, (u8 *)src + 0x1AA8);
    func_080D6078((u8 *)dst + 0x1BD8, (u8 *)src + 0x1BD8);
    func_080D5F80((u8 *)dst + 0x1C70, (u8 *)src + 0x1C70);
    block41((u32 *)((u8 *)dst + 0x1CA0), (u32 *)((u8 *)src + 0x1CA0));
    func_080D314C((u8 *)dst + 0x1CCC, (u8 *)src + 0x1CCC, 6);
    func_080D5868((u8 *)dst + 0x1CD4, (u8 *)src + 0x1CD4);
    func_080D3C8C((u8 *)dst + 0x214C, (u8 *)src + 0x214C);
    CopyTail41(dst, src, (u8 *)dst + 0x21CC, (u8 *)src + 0x21CC);
    *(i32 *)((u8 *)dst + 0x2210) = *(i32 *)((u8 *)src + 0x2210);
    func_080D314C((u8 *)dst + 0x2214, (u8 *)src + 0x2214, 0xA08);
    *(Copy48 *)((u8 *)dst + 0x2C1C) = *(Copy48 *)((u8 *)src + 0x2C1C);
    *(Copy40 *)((u8 *)dst + 0x2C4C) = *(Copy40 *)((u8 *)src + 0x2C4C);
    *(Copy12 *)((u8 *)dst + 0x2C74) = *(Copy12 *)((u8 *)src + 0x2C74);
    func_080D314C((u8 *)dst + 0x2C80, (u8 *)src + 0x2C80, 0x1D8);
    func_080D314C((u8 *)dst + 0x2E58, (u8 *)src + 0x2E58, 0x628);
    *(Copy20 *)((u8 *)dst + 0x3480) = *(Copy20 *)((u8 *)src + 0x3480);
    *(Copy48 *)((u8 *)dst + 0x3494) = *(Copy48 *)((u8 *)src + 0x3494);
    tmp_u8 = *(u8 *)((u8 *)src + 0x34C4);
    *(u8 *)((u8 *)dst + 0x34C4) = tmp_u8;
    tmp_u8 = *(u8 *)((u8 *)src + 0x34C5);
    *(u8 *)((u8 *)dst + 0x34C5) = tmp_u8;
    *(Copy16 *)((u8 *)dst + 0x34C8) = *(Copy16 *)((u8 *)src + 0x34C8);
    *(i32 *)((u8 *)dst + 0x34D8) = *(i32 *)((u8 *)src + 0x34D8);
    *(Copy24 *)((u8 *)dst + 0x34DC) = *(Copy24 *)((u8 *)src + 0x34DC);
    return dst;
}
