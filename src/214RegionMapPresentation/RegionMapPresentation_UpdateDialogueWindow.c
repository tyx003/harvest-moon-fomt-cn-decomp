/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define InputManager_ConstructDefault func_080091F0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i16 func_08077008(void *p);
i32 SceneContext_GetResourceQueue(void*); i32 SceneContext_GetDisplayRegs(void*);i32 SceneContext_GetTaskQueue(void*);i32 SceneContext_GetEvents(void*);
void InputManager_ConstructDefault(void*,i32); void func_08050AC8(void*,void*,i32,i32,i32,i32,void*);
void func_08077960(u8*p){i32 tmp[9]; i32 a,b,c,d; void *z=0; InputManager_ConstructDefault(tmp,0); a=SceneContext_GetResourceQueue(p); b=SceneContext_GetDisplayRegs(p); c=SceneContext_GetTaskQueue(p); d=SceneContext_GetEvents(p); func_08050AC8(p+24,tmp,a,b,c,d,z);}
void func_080779BC(void*unused,u32 bank,u16*src);
void func_080779EC(void*unused,u32 bank,u32 x,u32 y,u32 w,u32 h,u16*src);
