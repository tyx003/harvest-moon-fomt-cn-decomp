#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080D7684 (matched), with its names changed by decomp.wtf */
typedef struct { u16 key; u16 pad; u32 value; } Entry;

Entry *func_080DC120(Entry *p, Entry *end, u32 *key)
{
    i32 half;
    Entry *mid;
    i32 less;

    end = (Entry *)((i32)end - (i32)p);
    end = (Entry *)((i32)end >> 3);

    if ((i32)end > 0)
    {
        u32 k = *key;
        while ((i32)end > 0)
        {
            half = (i32)end >> 1;
            mid = p + half;
            less = 0;
            if (k < mid->key)
                less = 1;
            if (less)
            {
                end = (Entry *)half;
            }
            else
            {
                p = mid + 1;
                end = (Entry *)((i32)end - half - 1);
            }
        }
    }
    return p;
}
