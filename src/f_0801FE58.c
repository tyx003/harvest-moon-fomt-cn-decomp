/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u8 func_0801FDF4(void *p);
void *func_080D30C8(void *a, i32 b);
i32 SoundManager_Unresolved_08008CD8(void *p);
void SoundManager_PlaySongById(void **p, u16 id);

typedef struct { void **begin; void **end; } Vec;

void func_0801FE58(void *obj, i32 arg1) {
    if (*(u8 *)((u8 *)obj + 0x30) == 0 && (u8)func_0801FDF4(obj)) {
        void *first = *(void **)obj;
        Vec *v = (Vec *)func_080D30C8(first, *(i32 *)((u8 *)*(void **)first + 0x14C));
        void **it = v->begin;
        void **end = v->end;
        void *chosen;
        while (it != end) {
            if (!(u8)SoundManager_Unresolved_08008CD8(*it)) {
                chosen = *it;
                goto found;
            }
            it++;
        }
        chosen = end[-1];
    found:
        SoundManager_PlaySongById((void **)chosen, (u16)arg1);
        *(u8 *)((u8 *)obj + 0x30) = 1;
    }
}
