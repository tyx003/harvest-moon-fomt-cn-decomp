#include "prelude.h"
#undef EC

/* Returns the address of the 0x28-byte map/area header record for `area`
 * (table at 0x08105A24; e.g. map tile width is the u16 at +0x20). */
i32 func_080A40D0(i32 area) {
    return (area * 0x28) + 0x08105A24;
}
