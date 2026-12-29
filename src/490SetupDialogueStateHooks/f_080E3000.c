/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetNewKeys func_080088D4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080E2FF4 (matched), with its names changed by decomp.wtf */
i32 SceneContext_InputGetNewKeys(i32);
u32 func_080D30C8(void *, u32);
i32 func_080CFF54(void);
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef u32 (*Method)(void *);
#define V(p,o) (F(F(p,u8 *,0),Method,o)(p))
i32 func_080E3000(i32 p) { return SceneContext_InputGetNewKeys(p-8); }
i32 func_080E300C(void *p);
u8 func_080E3078(void *p);
i32 func_080E30D0(void *p);
