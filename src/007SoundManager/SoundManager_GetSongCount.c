/* HMcn semantic names: generated ABI aliases */
#define SoundManager_GetSongCount func_08008E24
/* 0x08008E24 (CN, 12 B) = US 0x08008E30: return constant 0xD3.
 * D_000000D3 is the standard constant-address placeholder (US uses
 * D_00000005 in the same way for sub_08008E24); it makes agbcc keep the value
 * in a literal pool, exactly as the ROM does. */
#include "prelude.h"
#undef EC
extern u8 D_000000D3[];
u32 SoundManager_GetSongCount(void){ return (u8)(u32)D_000000D3; }
