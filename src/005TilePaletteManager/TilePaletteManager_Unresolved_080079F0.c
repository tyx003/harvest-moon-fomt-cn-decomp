/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#include "prelude.h"
#include "gbaio.h"

/* 美版 sub_080079FC（0x080079FC, 64 B）；CN = US - 0xC。
 * 调用 func_08000608 -> func_08000608。 */

typedef i32 M2C_UNK;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))

M2C_UNK func_08000608(void *);

void TilePaletteManager_Unresolved_080079F0(void *arg0, i32 arg1) {
    void *temp_r2;
    void *temp_r4;

    temp_r2 = *(void **)(MEM_IWRAM + 0x408);
    temp_r4 = M2C_FIELD(temp_r2, void **, 0x924) - 1;
    M2C_FIELD(temp_r2, void **, 0x924) = temp_r4;
    if (temp_r4 == NULL) {
        if (temp_r2 != NULL) {
            func_08000608(temp_r2);
        }
        *(void **)(MEM_IWRAM + 0x408) = temp_r4;
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
