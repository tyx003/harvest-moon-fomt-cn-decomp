#define FarmFieldActions_ApplyAxeToFarmPlot func_0801CA78
#include "prelude.h"

i32 D_080AB0C4();
void D_08009B70();
i32 method_0800A78C__C9FieldPlot();
i32 func_080171A0();
i32 FarmFieldActions_ApplyAxeToFarmPlot();
i32 _call_via_r1();

/* Hits one plot or a four-cell obstacle with an axe, then awards lumber and spawns break effects. */
#define FarmFieldActions_HitFarmPlotWithAxe func_0801CB50
i32 FarmFieldActions_HitFarmPlotWithAxe(void *field, i32 cell_x, i32 cell_y, i32 tile) {
    i32 cells;
    i32 cell;
    i32 x_right;
    i32 y_down;
    i32 x;
    i32 y;
    i32 kind;

    cells = *(i32 *)((u8 *)field + 0x1038) + 0x9DC;
    cell = cells + ((cell_x + (0x2B * cell_y)) * 4);
    x = cell_x;
    y = cell_y;
    if ((u8)method_0800A78C__C9FieldPlot(cell) != 0) {
        i32 quadrant = func_080171A0(cell);
        if (quadrant == 1) goto left;
        if (quadrant > 1) {
            if (quadrant == 2) goto up;
            if (quadrant == 3) goto up_left;
        }
        goto plot;
    left:
        x -= 1;
        goto plot;
    up:
        y -= 1;
        goto plot;
    up_left:
        x -= 1;
        y -= 1;
    plot:
        kind = FarmFieldActions_ApplyAxeToFarmPlot(field, x, y, tile);
        x_right = x + 1;
        FarmFieldActions_ApplyAxeToFarmPlot(field, x_right, y, tile);
        y_down = y + 1;
        FarmFieldActions_ApplyAxeToFarmPlot(field, x, y_down, tile);
        FarmFieldActions_ApplyAxeToFarmPlot(field, x_right, y_down, tile);
    } else {
        kind = FarmFieldActions_ApplyAxeToFarmPlot(field, x, y, tile);
    }
    if (_call_via_r1(field, *(i32 *)(*(i32 *)field + 0x14)) == 2) {
        if (kind == 1) goto sound_a;
        if (kind > 1) {
            if (kind == 2) goto sound_b;
        }
        goto out;
    sound_a:
        D_08009B70(*(i32 *)((u8 *)field + 0x1038) + 0x14, 1);
        D_080AB0C4(*(i32 *)((u8 *)field + 0x1028), (x * 0x10) + 0x118, (y * 0x10) + 0xBB, 4);
        goto out;
    sound_b:
        D_08009B70(*(i32 *)((u8 *)field + 0x1038) + 0x14, 6);
        D_080AB0C4(*(i32 *)((u8 *)field + 0x1028), (x * 0x10) + 0x120, (y * 0x10) + 0xD0, 7);
    }
out:
    return 0;
}
