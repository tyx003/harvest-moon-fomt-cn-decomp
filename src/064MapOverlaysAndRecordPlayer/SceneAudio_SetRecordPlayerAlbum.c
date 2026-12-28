#define SceneAudio_SetRecordPlayerAlbum func_0801DBE8
#define SceneAudio_RefreshWorldBackgroundMusic func_0801D8EC
#include "prelude.h"
/* ABI: D_0800DF34 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_0800DF34();

static inline i32 finish(u8*p,u8 v){*p=v;return D_0800DF34(p);}
i32 sub_0800C090(void *);
void sub_080A638C(void *);
void SceneAudio_RefreshWorldBackgroundMusic(void *);
u8 sub_0800E06C(void *);
i32 D_0800DF34(u8 *);
void __7ArticleUi(u8 *, i32);
i32 sub_0800BC04(void *, i32, void *);
i32 SceneAudio_SetRecordPlayerAlbum(void *arg, i32 arg1) {
 u8 *p = arg;
 u8 data[6];
 u8 *val;
 i32 n = sub_0800C090((void *)*(i32 *)(p + 0x1038) + 0x1F4);
 sub_080A638C(*(void **)(p + 4));
 val = data + 4;
 __7ArticleUi(val, arg1);
 sub_0800BC04((i32 *)data, n, val);
 SceneAudio_RefreshWorldBackgroundMusic(p);
 return finish(data+5,sub_0800E06C((i32*)data));
}
