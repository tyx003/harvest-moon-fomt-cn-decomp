/* HMcn semantic names: generated ABI aliases */
#define SceneAudio_RemoveRecordPlayerAlbum func_0801DB18
#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#include "prelude.h"

i32 sub_0800C090(void *);
void sub_080A6330(void *);
void SceneAudio_RefreshWorldBackgroundMusic(void *);
u8 sub_0800E06C(void *);
i32 D_0800DF34(u8 *);
i32 sub_0800BBB8(void *, i32);
static inline i32 finish(u8*p,u8 v){*p=v;return D_0800DF34(p);}
i32 SceneAudio_RemoveRecordPlayerAlbum(void *arg) {
u8 *p=arg;
u8 data[5];
i32 n=sub_0800C090((void *)*(i32 *)(p+0x1038)+0x1f4);
sub_080A6330(*(void**)(p+4));
sub_0800BBB8((i32*)data,n);
SceneAudio_RefreshWorldBackgroundMusic(p);
return finish(data+4,sub_0800E06C((i32*)data));
}
