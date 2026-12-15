#include "prelude.h"
#undef EC

typedef struct { u32 *cells; u8 *map; u16 w; u16 h; } CollisionGrid;
typedef struct { i16 left, top, right, bottom; } PixelRect;
static inline u32 *CellAt(u32 *cells, u8 *map, i32 i)
{
    if (map != 0)
        return &cells[map[i]];
    return &cells[i];
}
/* Collision-grid slide probe: for each non-NULL output, measures how far the rect can
 * move in that direction before crossing a solid cell and stores the distance back into
 * the output (down/right are positive, up/left negative; the inputs double as movement
 * limits - the output is only updated when an obstacle or the grid edge is closer than
 * the limit). Coordinates are pixels, grid cells are 8x8 tiles; a cell is solid when
 * bit 0 or bit 1 of its u32 flag word is set. grid->map, when present, remaps a linear
 * cell index to the real cell index (layer indirection). Scans the columns spanned by
 * the rect, row by row (or the rows spanned, column by column), starting at the row
 * just past the rect's edge in the probed direction. */
void func_080ABB5C(CollisionGrid *grid, PixelRect *rect, i32 *maxDown, i32 *maxUp, i32 *maxLeft, i32 *maxRight)
{
    i32 tileLeft, tileRight, tileTop, tileBottom;
    u32 *cells;
    u32 gridW;
    u8 *map;
    tileLeft = rect->left >> 3;
    tileRight = (rect->right + 7) >> 3;
    tileTop = rect->top >> 3;
    tileBottom = (rect->bottom + 7) >> 3;
    cells = grid->cells;
    gridW = grid->w;
    map = grid->map;
    if (maxDown != 0)
    {
        i32 moveDist, moveLimit, col, row;
        moveLimit = *maxDown;
        moveDist = tileBottom * 8 - rect->bottom;
        if (moveDist < moveLimit)
        {
            i32 lastRow = grid->h - 1;
            for (row = tileBottom; row <= lastRow; row++)
            {
                for (col = tileLeft; col < tileRight; col++)
                {
                    u32 cellFlags = *CellAt(cells, map, gridW * row + col);
                    if ((cellFlags << 31) || (i32)(cellFlags << 30) < 0)
                        goto hitDown;
                }
                moveDist += 8;
                if (moveDist >= moveLimit)
                    goto doneDown;
            }
        hitDown:
            *maxDown = moveDist;
        }
    }
doneDown:
    if (maxUp != 0)
    {
        i32 moveDist, moveLimit, col, row;
        moveLimit = *maxUp;
        moveDist = tileTop * 8 - rect->top;
        if (moveDist > moveLimit)
        {
            for (row = tileTop - 1; row >= 0; row--)
            {
                for (col = tileLeft; col < tileRight; col++)
                {
                    u32 cellFlags = *CellAt(cells, map, gridW * row + col);
                    if ((cellFlags << 31) || (i32)(cellFlags << 30) < 0)
                        goto hitUp;
                }
                moveDist -= 8;
                if (moveDist <= moveLimit)
                    goto doneUp;
            }
        hitUp:
            *maxUp = moveDist;
        }
    }
doneUp:
    if (maxLeft != 0)
    {
        i32 moveDist, moveLimit, col, row;
        moveLimit = *maxLeft;
        moveDist = tileLeft * 8 - rect->left;
        if (moveDist > moveLimit)
        {
            for (col = tileLeft - 1; col >= 0; col--)
            {
                for (row = tileTop; row < tileBottom; row++)
                {
                    u32 cellFlags = *CellAt(cells, map, gridW * row + col);
                    if ((cellFlags << 31) || (i32)(cellFlags << 30) < 0)
                        goto hitLeft;
                }
                moveDist -= 8;
                if (moveDist <= moveLimit)
                    goto doneLeft;
            }
        hitLeft:
            *maxLeft = moveDist;
        }
    }
doneLeft:
    if (maxRight != 0)
    {
        i32 moveDist, moveLimit, col, row;
        moveLimit = *maxRight;
        moveDist = tileRight * 8 - rect->right;
        if (moveDist < moveLimit)
        {
            i32 lastCol = gridW - 1;
            for (col = tileRight; col <= lastCol; col++)
            {
                for (row = tileTop; row < tileBottom; row++)
                {
                    u32 cellFlags = *CellAt(cells, map, gridW * row + col);
                    if ((cellFlags << 31) || (i32)(cellFlags << 30) < 0)
                        goto hitRight;
                }
                moveDist += 8;
                if (moveDist >= moveLimit)
                    return;
            }
        hitRight:
            *maxRight = moveDist;
        }
    }
}
