/* HMcn semantic names: generated ABI aliases */
#define SoundManager_Unresolved_08008B5C func_08008B5C
#define SoundManager_GetPlayerForSong func_08008D44
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 header; u8 player; u8 rest[3]; } SongEntryLocal;
extern SongEntryLocal D_0813AC48[];
i32 *SoundManager_Unresolved_08008B5C(i32 *, u8);
i32 SoundManager_GetPlayerForSong(u16 id) { i32 result; SoundManager_Unresolved_08008B5C(&result, D_0813AC48[id].player); return result; }
i32 func_080D0674(i32, i32, i32, i32);
void DmaTransfer_CopyMemoryDma3(i32 src, i32 dst, i32 size);
