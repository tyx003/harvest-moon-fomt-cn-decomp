/* HMcn semantic names: generated ABI aliases */
#define SoundManager_GetSongHeaderByte0 func_08008D64
/* 0x08008D64 (CN, 20 B) = US 0x08008D70: read *D_0813AC48[id].p.
 * D_0813AC48 is the project symbol for CN 0x0813BD34 (name inherited from US). */
#include "prelude.h"
#undef EC
typedef struct { u8 *p; u32 x; } SongEntry;
extern SongEntry D_0813AC48[];
u8 SoundManager_GetSongHeaderByte0(u16 i){ return *D_0813AC48[i].p; }
