/* HMcn semantic names: generated ABI aliases */
#define SoundManager_GetSongHeaderByte2 func_08008D78
/* 0x08008D78 (CN, 20 B) = US 0x08008D84: read D_0813AC48[id].p[2]. */
#include "prelude.h"
#undef EC
typedef struct { u8 *p; u32 x; } SongEntry;
extern SongEntry D_0813AC48[];
u8 SoundManager_GetSongHeaderByte2(u16 i){ return D_0813AC48[i].p[2]; }
