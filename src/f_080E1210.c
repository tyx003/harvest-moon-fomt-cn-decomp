/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 *SceneContext_GetResourceQueue(i32);
typedef struct { u32 a; u16 b; } OutU;
typedef struct { u32 w[2]; } RetU;
RetU func_0804E8BC(i32, i32, i32, i32, i32, i32, i32);
/* appendSpriteRecord: adds an 8-byte OAM-style record to the scene display
 * list (byte 0 is the count, capped at 127; records start at +4). */
static inline void appendSpriteRecord(u8 *list, OutU *v){ u32 n = list[0]; if (n < 128) { OutU *q = (OutU *)(list + (n * 8 + 4)); q->a = v->a; q->b = v->b; list[0] = n + 1; } }
void func_08076AE0(void *);
static inline i16 firstY(u8 *o) { return *(i16 *)(o + 0x0DEC); }

/* func_080E1210: renders the text window's two sorted sprite
 * record arrays after func_08076AE0's window update. Each array is a count
 * word followed by 0x10-byte entries {i16 y; u32 key at +4}: array 1 at
 * o+0x0DE8/o+0x0DEC, array 2 at o+0x11BC/o+0x11C0. Entries are scrolled by
 * the window's y at o+0x590: leading entries with y + 0x30 above the window
 * top are skipped, and the loop stops at the first entry below the visible
 * 0xA0-tall band. Each visible entry becomes an OAM record via func_0804E8BC
 * (key, y - windowY, then 0x10/2/1/1/0 for array 1, 5/1/1/0/0 for array 2)
 * appended to the scene display list. Returns 1. */
i32 func_080E1210(u8 *o) {
    u8 *list;
    u8 *q;
    u32 i; u32 *countPtr;
    u32 c; u32 offset;
    u8 *entries2; u32 *count1; u32 c1; u32 *count2; i32 *result1, *result2;

    func_08076AE0(o);
    i = 0;
    if (firstY(o) + 0x30 < *(i16 *)(o + 0x590)) {
        do { i++; } while (*(i16 *)(o + 0x0DEC + i * 0x10) + 0x30 < *(i16 *)(o + 0x590));
    }
    count1 = (u32 *)(o + 0x0DE8); c1 = *count1; entries2 = o + 0x11C0;
    if (i < c1) {
        do { countPtr = (u32 *)(o + 0x0DE8);
            if (*(i16 *)(o + 0x0DEC + i * 0x10) <= *(i16 *)(o + 0x590) + 0xA0) {
                list = SceneContext_GetResourceQueue(*(i32 *)o);
                { i32 y = *(i16 *)(o + 0x0DEC + i * 0x10) - *(i16 *)(o + 0x590); appendSpriteRecord(list, (OutU *)({ func_0804E8BC(*(i32 *)(o + 0x0DEC + i * 0x10 + 4), y, 0x10, 2, 1, 1, 0).w; })); }
            }
            i++;
        } while (i < *countPtr);
    }
    i = 0;
    if (*(i16 *)(entries2) + 0x30 < *(i16 *)(o + 0x590)) {
        do {
            i++;
        } while (*(i16 *)(o + 0x11C0 + i * 0x10) + 0x30 < *(i16 *)(o + 0x590));
    }
    count2 = (u32 *)(o + 0x11BC);
    if (i < *count2) {
        do { countPtr = (u32 *)(o + 0x11BC);
            if (*(i16 *)(o + 0x11C0 + i * 0x10) <= *(i16 *)(o + 0x590) + 0xA0) {
                list = SceneContext_GetResourceQueue(*(i32 *)o);
                { i32 y = *(i16 *)(o + 0x11C0 + i * 0x10) - *(i16 *)(o + 0x590); appendSpriteRecord(list, (OutU *)({ func_0804E8BC(*(i32 *)(o + 0x11C0 + i * 0x10 + 4), y, 5, 1, 1, 0, 0).w; })); }
            }
            i++;
        } while (i < *countPtr);
    }
    return 1;
}
