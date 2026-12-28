/* HMcn semantic names: generated ABI aliases */
#define FieldObjectAndCollision_FindNearestOverlappingFieldObject func_0801B22C
#include "prelude.h"

struct __attribute__((packed, aligned(2))) Rec {u32 id:10; i32 x:16; i32 y:16;};
typedef struct { i16 x0, y0, x1, y1; } Rect;
typedef struct { i16 v[4]; } Box;
typedef Box (*GetRectFn)(u8 *);
static inline i32 squared_distance(u8 *a, struct Rec *q)
{
    i32 dx, dy;
    dx = *(i16 *)(a + 10) - q->x;
    if (dx < 0) dx = -dx;
    dy = *(i16 *)(a + 14) - q->y;
    if (dy < 0) dy = -dy;
    return dx * dx + dy * dy;
}
i32 FieldObjectAndCollision_FindNearestOverlappingFieldObject(u8 *manager, struct Rec *target, Rect *bounds)
{
    Box candidateBox;
    i16 *edges;
    i32 bestSlot;
    u32 slotIndex;
    u8 **slotTable;
    u8 **cursor;
    u8 *candidate;
    /* Scan the manager's 99-entry list for the overlapping entry with target's
       id that is nearest the target; return its 1-based slot index (100 = none). */
    bestSlot = 100; slotIndex = 1; slotTable = (u8 **)(manager + 8); edges = candidateBox.v; cursor = (u8 **)(manager + 0xC);
    do {
        candidate = *cursor;
        if (candidate != NULL && target->id == *(u16 *)(candidate + 4)) {
            candidateBox = (*(GetRectFn *)(*(u8 **)(candidate + 0x14) + 0xC))(candidate);
            if (((bounds->x0 - edges[2]) & (edges[0] - bounds->x1) & (bounds->y0 - edges[3]) & (edges[1] - bounds->y1)) < 0) {
                if (bestSlot == 100 || squared_distance(*(u8 **)((char *)slotTable + (bestSlot << 2)), target) >= squared_distance(candidate, target)) bestSlot = slotIndex;
            }
        }
        cursor++; slotIndex++;
    } while (slotIndex <= 99);
    return bestSlot;
}
