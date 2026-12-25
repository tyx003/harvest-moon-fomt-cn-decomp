/* HMcn semantic names: generated ABI aliases */
#define InputManager_ReadKeys func_08009134
#define InputManager_SampleKeysAndGet func_08009160
#define InputManager_InitFromHardware func_08009170
#define InputManager_InitFromValue func_08009184
#define InputManager_UpdateNewKeys func_08009198
#define InputManager_Construct func_080091AC
#define InputManager_ConstructDefault func_080091F0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 InputManager_ReadKeys(void);
void *InputManager_InitFromHardware(void *);
void *InputManager_InitFromValue(void *);
i32 InputManager_SampleKeysAndGet(u16 *p);
i32 InputManager_UpdateNewKeys(u16 *p) { u16 old = p[0]; i32 v = InputManager_SampleKeysAndGet(p) & ~old; p[2] = v; return v; }
void *InputManager_Construct(u16 *p, u16 a, u16 b);
void *InputManager_ConstructDefault(u16 *p);
