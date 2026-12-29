/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StartTowardZero func_08009354
#include "prelude.h"
#undef EC

void ScreenFade_StartTowardZero(void *, i32, i32, i32);
i32 SceneContext_GetTaskQueue(i32 *);
void func_080D30CC(void *, void *, void *);
void func_080C2780(void *);
void SoundManager_PlaySongById(void **, u16);
void SceneContext_UpdateFrame(u8 **);
static inline i32 readstate(u8 *p) { return *(i32 *)(p + 0x89C); }
void func_080C506C(u8 *obj) {
    i32 counter = 0;
    u8 z0 = 0;
    u8 *p = obj + 0x904;
    i32 n = 0x18;
    do { p[0] = z0; p[1] = z0; p += 4; n--; } while (n >= 0);
    { u8 zd;
      obj[0x8B4] = (zd = 0, 0x78); obj[0x8B5] = 0x51;
      obj[0x8B7] = 2; obj[0x8B6] = 2;
      obj[0x8B9] = zd; obj[0x8B8] = zd;
    }
    { i32 v = 0x8B9; i32 p = *(i32 *)(obj + 0x544); v -= 0x30; ScreenFade_StartTowardZero((void *)(p + 0xC), v, 1, 1); }
    { u8 *t = (u8 *)SceneContext_GetTaskQueue((i32 *)obj);
      void *a = *(void **)(t + 8);
      i32 b = *(i32 *)(obj + 0x544);
      func_080D30CC(t, (void *)b, *(void **)((u8 *)a + 0x10));
    }
    func_080C2780(obj);
    SoundManager_PlaySongById((void **)(obj + 0x818), 0xBB);
    if (readstate(obj) == 3) {
      i32 *st = (i32 *)(obj + 0x89C);
      i32 four = 4;
      do { SceneContext_UpdateFrame((u8 **)obj);
        if (counter == 0x78) *st = four;
        counter++; func_080C2780(obj);
      } while (*st == 3);
    }
}
