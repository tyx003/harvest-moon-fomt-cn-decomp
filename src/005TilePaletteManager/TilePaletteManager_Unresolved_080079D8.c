/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079D8 func_080079D8
/* 0x080079D8 (CN, 24 B) = US 0x080079E4: increments the handle-pool manager
 * reference count at *(u32*)0x03000408 + 0x924.  The non-void return type with
 * no return statement is intentional (it reproduces the US/ROM register
 * allocation); same pattern as US sub_080329F0 old_agbcc source. */
#include "prelude.h"
#include "gbaio.h"
#undef EC
u32 TilePaletteManager_Unresolved_080079D8(void){ *(u32 *)(*(u32 *)(MEM_IWRAM + 0x408) + 0x924) += 1; }
