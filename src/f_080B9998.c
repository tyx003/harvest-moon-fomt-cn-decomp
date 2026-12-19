#include "prelude.h"
#undef EC

/* Eight-way direction from entity `from` toward entity `to`, both entries in
 * the 0x40-stride table at `list` (u16 x/y at +0x8A/+0x8C plus 0x40*index).
 * The octant is picked from the sign and magnitude of dx/dy (dy counts
 * north as positive), the raw code (cardinal 4..7 / diagonal 12..15) is
 * reduced by the per-entity base i32 at +0x74, then normalised to
 * 0=up, 1=right, 2=down, 3=left, 4=up-right, 5=down-right, 6=down-left,
 * 7=up-left. */
u8 func_080B9998(u8 *list, u8 from, u8 to) {
    u8 *q;
    i32 o;
    u8 dir = 0;
    i32 dx = *(u16 *)(list + (to << 6) + 0x8A) - *(u16 *)(list + (from << 6) + 0x8A);
    i32 dy = *(u16 *)(list + (from << 6) + 0x8C) - *(u16 *)(list + (to << 6) + 0x8C); /* north-positive */
#define V(k) { o = from << 6; q = list + 0x74; dir = (k) - *(i32 *)(q + o); } /* raw code minus this entity's direction base */
    if ((dx > 0 && dy > 0 && dy > dx) || (dx < 0 && dy > 0 && dy > -dx) || (dy > 0 && dx == 0))
        V(4) /* up */
    else if (dx > 0 && ((dy > 0 && dx > dy) || (dy < 0 && dx > -dy) || dy == 0))
        V(5) /* right */
    else if ((dx > 0 && dy < 0 && dx < -dy) || (dx < 0 && dy < 0 && dx > dy) || (dy < 0 && dx == 0))
        V(6) /* down */
    else if (dx < 0 && ((dy < 0 && dx < dy) || (dy > 0 && dx < -dy) || dy == 0))
        V(7) /* left */
    else if (dx > 0 && dy > 0 && dx == dy)
        V(12) /* up-right */
    else if (dx > 0 && dy < 0 && dx == -dy)
        V(13) /* down-right */
    else if (dx < 0 && dy < 0 && dx == dy)
        V(14) /* down-left */
    else if (dx < 0 && dy > 0 && dx == -dy)
        V(15) /* up-left */
    {
        u8 norm = dir - 4;
        if (norm <= 7) dir = norm;        /* cardinal 4..7 -> 0..3 */
        else if (dir > 11) dir = dir - 8; /* diagonal 12..15 -> 4..7 */
    }
    return dir;
}
