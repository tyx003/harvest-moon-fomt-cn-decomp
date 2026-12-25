/* HMcn semantic names: generated ABI aliases */
#define AnimalNameText_BuildFilteredNames func_08011914
#include "prelude.h"
/* ABI: GetCapacity__C4Coop full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 GetCapacity__C4Coop();

extern u8 D_080F06A0[], D_080F06A4[];
u32 func_080D3330(const void *object);
u32 D_0800CE54(void *object);
u8 *D_0800C874(u8 *object, u32 index);
i32 D_0800D3B0(void *object, u32 index);
i32 D_0800D3D8(void *object, u32 index);
i32 D_0809AF4C(void *object);
u8 *D_0809AC2C(void *object);
void memcpy_(void *dst, const void *src, u32 n) asm("memcpy");

static inline u8 *append(u8 *dst, const u8 *src)
{
    u32 len; u32 n; u32 remaining; u8 *end;
    len = func_080D3330(dst);
    end = dst + len;
    remaining = 899 - len;
    if (remaining != 0) {
        n = func_080D3330(src);
        if (n > remaining) n = remaining;
        memcpy_(end, src, n);
        end[n] = 0;
    }
    return dst;
}
static inline u8 *appendC(const u8 *sc, u8 *dst, i32 z)
{
    u32 len; u32 n; u32 remaining; u8 *end;
    len = func_080D3330(dst);
    end = dst + len;
    remaining = 899 - len;
    if (remaining != 0) {
        do{n = func_080D3330(sc);}while(0);
        if (n > remaining) n = remaining;
        do{memcpy_(end, sc, n);}while(0);
        end[n] = z;
    }
    return dst;
}
static inline u8 *append2(u8 *dst, const u8 *s1, const u8 *s2){u32 len,n,rem; u8 *end; len=func_080D3330(dst); end=dst+len; rem=899-len; if(rem!=0){n=func_080D3330(s1); if(n>rem)n=rem; memcpy_(end,s2,n); end[n]=0;} return dst;}
void AnimalNameText_BuildFilteredNames(u8 *arg0, i32 arg1, u8 *dst)
{
    u8 a[4], b[4];
    i32 first;
    u32 count, cap, i, cap2, i2, i3;
    u8 **slot;

    memcpy_(a, D_080F06A0, 3);
    memcpy_(b, D_080F06A4, 2);
    first = 1;
    count = 0;
    cap = GetCapacity__C4Coop(*(u8 **)(arg0 + 0x8C) + 0x410);
    for (i = 0; i < cap; i++) {
        u8 *item; do{item = D_0800C874(*(u8 **)(arg0 + 0x8C) + 0x410, i);}while(0);
        if (item != 0 && D_0809AF4C(item) == arg1) {
            if (first) first = 0;
            else appendC(D_080F06A0, dst, first);
            {const u8 *nm=D_0809AC2C(item); append2(dst, (const u8*)((u32)nm + ((u32)(u16)(u32)nm>>16)), nm);}
            if (++count > 2) { append(dst, D_080F06A4); count = 0; }
        }
    }
    {
        u8 **s = (u8 **)(arg0 + 0x8C);
        cap2 = D_0800CE54(*s + 0x5F0);
        i2 = 0;
        slot = s;
    }
    for (; i2 < cap2; i2++) {
        u8 *item; do{item = (u8 *)D_0800D3B0(*slot + 0x5F0, i2);}while(0);
        if (item != 0 && D_0809AF4C(item) == arg1) {
            if (first) first = 0;
            else appendC(D_080F06A0, dst, first);
            {const u8 *nm=D_0809AC2C(item); append2(dst, (const u8*)((u32)nm + ((u32)(u16)(u32)nm>>16)), nm);}
            if (++count > 2) { append(dst, D_080F06A4); count = 0; }
        }
    }
    for (i3 = 0; i3 < cap2; i3++) {
        u8 *item; do{item = (u8 *)D_0800D3D8(*slot + 0x5F0, i3);}while(0);
        if (item != 0 && D_0809AF4C(item) == arg1) {
            if (first) first = 0;
            else appendC(D_080F06A0, dst, first);
            {const u8 *nm=D_0809AC2C(item); append2(dst, (const u8*)((u32)nm + ((u32)(u16)(u32)nm>>16)), nm);}
            if (++count > 2) { append(dst, D_080F06A4); count = 0; }
        }
    }
    if (count != 0) append(dst, D_080F06A4);
}
