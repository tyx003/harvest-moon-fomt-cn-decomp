/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_Unresolved_08008AE8 func_08008AE8
#define SoundManager_Unresolved_08008B90 func_08008B90
#define SoundManager_Unresolved_08008BB8 func_08008BB8
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *D_0813AC48[][2];
void m4aMPlayStart(void *, void *);
void m4aMPlayContinue(void *);
void *SceneContext_Unresolved_08008AE8(void *);
void WaitForVBlank(void *);
void IntrusiveTaskList_NodeDestroy(void *,i32);
void func_080D30CC(void *,void *,void *);
extern u8 D_080E5B3C[];
void MusicPlaySongById(void **p,u16 id);
void SoundManager_Unresolved_08008B90(void **p,u16 id);
void SoundManager_Unresolved_08008BB8(void **p,u16 id);
void SceneContext_SetDisplayFlagAndWait(u8 **p) {
u8 *b=*p; u16 *flag=(u16 *)(b+0x34);
u32 zero=0;
struct {u32 a,b; void *vt,*ptr;} t;
*flag |= 0x80;
t.a=zero; t.b=zero; t.vt=D_080E5B3C; t.ptr=flag;
b+=0x490;
{u8 *v=SceneContext_Unresolved_08008AE8(b); func_080D30CC(v,&t,*(void **)(*(u8 **)(v+8)+16));}
WaitForVBlank(b); IntrusiveTaskList_NodeDestroy(&t,2);
}
