#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u32 solid:1; u32 rest:31; } CollisionTile;
typedef struct { CollisionTile *tiles; u8 *indices; u16 width; u16 height; } CollisionMap;
typedef struct { i16 x1, y1, x2, y2; } CollisionRect;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Sweep a pixel rect outward in all four directions, reporting the pixel
 * distance to the nearest solid tile (or map edge) within each caller limit. */
void func_080ABDC0(CollisionMap *m, CollisionRect *r, i32 *down, i32 *up, i32 *left, i32 *right)
{
    i32 minTileX = r->x1 >> 3;
    i32 maxTileX = (r->x2 + 7) >> 3;
    i32 minTileY = r->y1 >> 3;
    i32 maxTileY = (r->y2 + 7) >> 3;
    CollisionTile *tiles = m->tiles;
    u16 width = m->width;
    u8 *indices = m->indices;

    if (down) {
        i32 distance, limit, tx, ty, lastTile; CollisionTile *tile;
        limit = *down;
        distance = maxTileY * 8 - r->y2;
        if (distance < limit) {
            lastTile = m->height - 1;
            for (ty = maxTileY; ty <= lastTile; ty++) {
                for (tx = minTileX; tx < maxTileX; tx++) {
                    if (indices)
                        tile = &tiles[indices[ty * width + tx]];
                    else
                        tile = &tiles[ty * width + tx];
                    if (tile->solid)
                        goto hit_down;
                }
                distance += 8;
                if (distance >= limit)
                    goto end_down;
            }
        hit_down:
            *down = distance;
        }
    }
end_down:
    if (up) {
        i32 distance, limit, tx, ty; CollisionTile *tile;
        limit = *up;
        distance = minTileY * 8 - r->y1;
        if (distance > limit) {
            for (ty = minTileY - 1; ty >= 0; ty--) {
                for (tx = minTileX; tx < maxTileX; tx++) {
                    if (indices)
                        tile = &tiles[indices[ty * width + tx]];
                    else
                        tile = &tiles[ty * width + tx];
                    if (tile->solid)
                        goto hit_up;
                }
                distance -= 8;
                if (distance <= limit)
                    goto end_up;
            }
        hit_up:
            *up = distance;
        }
    }
end_up:
    if (left) {
        i32 distance, limit, tx, ty; CollisionTile *tile;
        limit = *left;
        distance = minTileX * 8 - r->x1;
        if (distance > limit) {
            for (tx = minTileX - 1; tx >= 0; tx--) {
                for (ty = minTileY; ty < maxTileY; ty++) {
                    if (indices)
                        tile = &tiles[indices[ty * width + tx]];
                    else
                        tile = &tiles[ty * width + tx];
                    if (tile->solid)
                        goto hit_left;
                }
                distance -= 8;
                if (distance <= limit)
                    goto end_left;
            }
        hit_left:
            *left = distance;
        }
    }
end_left:
    if (right) {
        i32 distance, limit, tx, ty, lastTile; CollisionTile *tile;
        limit = *right;
        distance = maxTileX * 8 - r->x2;
        if (distance < limit) {
            lastTile = width - 1;
            for (tx = maxTileX; tx <= lastTile; tx++) {
                for (ty = minTileY; ty < maxTileY; ty++) {
                    if (indices)
                        tile = &tiles[indices[ty * width + tx]];
                    else
                        tile = &tiles[ty * width + tx];
                    if (tile->solid)
                        goto hit_right;
                }
                distance += 8;
                if (distance >= limit)
                    return;
            }
        hit_right:
            *right = distance;
        }
    }
}
