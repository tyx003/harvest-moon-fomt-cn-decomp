/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetHeldKeys func_080088CC
#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_08000310 (matched), with its names changed by decomp.wtf */
void *SceneContext_InputGetHeldKeys(u32 size);
void *func_080CFC30(u32 size);
extern void (*gAllocationFailureHandler)(void);
void *func_0809385C(u32 size) { return SceneContext_InputGetHeldKeys(size); }
void *func_0800030C(u32 size,void *ptr);
void *func_08000308(u32 size,void *ptr);
void *AllocateWithFailureHandler(u32 size);
