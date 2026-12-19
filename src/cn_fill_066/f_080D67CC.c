#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 Add(u32 a,u32 b){return a+b;}
static inline u32 *MinPtr(u32 *a,u32 *b){if(*a > *b)return b;return a;}
void func_080D6734(void *, u32, u32);
void func_080D6664(void *);

void func_080D67CC(u8 *p, u32 start, u32 count) {
    u32 *roomPtr;
    u32 room;
    u32 *sel;
    u32 sum;
    u32 off;
    u32 rem;
    if (start > 0x7F) return;
    if (count == 0) return;
    if (start == 0 && count > 0x7F) {
        func_080D6664(p);
        return;
    }
    if (start <= 0x3F) {
        room = 0x40 - start;
        sel = MinPtr(&count, &room);
        rem = *sel;
        func_080D6734(p + 4, start, rem);
    }
    sum = Add(start,count);
    if (sum > 0x40) {
        off = 0;
        if (start > 0x3F) off = start - 0x40;
        rem = sum - 0x40;
        rem -= off;
        func_080D6734(p + 0x10, off, rem);
    }
    {
        u8 v = 0;
        if (p[4] != 0) v = (0 - (u32)p[0x10]) >> 31;
        {
            u8 z = 0;
            p[0] = v;
            p[1] = z;
        }
    }
}
