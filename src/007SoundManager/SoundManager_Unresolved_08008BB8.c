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
void SoundManager_Unresolved_08008BB8(void **p,u16 id) {
void *song=D_0813AC48[id][0]; i32 *info=*p;
if ((void *)info[0]!=song) m4aMPlayStart(info,song);
else if(info[1]<0) m4aMPlayContinue(info);
}
void SceneContext_SetDisplayFlagAndWait(u8 **p);
