/* HMcn semantic names: generated ABI aliases */
#define SavedPlayerActorActions_AdvanceToolCharge func_0802C69C
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SoundManager_PlaySongById(void *, i32);
i32 SoundManager_Unresolved_08008CD8(void **);
typedef struct { void **begin, **end; } Vec;
Vec *func_080D30C8(void *, void *);
typedef struct {
    void *obj;
    u8 pad[0x3C];
    u8 f40;
    u8 f41;
    u8 f42;
} Self;

void SavedPlayerActorActions_AdvanceToolCharge(Self *self) {
    i32 n;
    void *p, *chosen;
    Vec *v;
    void **it, **end;

    if (self->f41 != 0 && self->f40 < self->f41 - 1) {
        n = self->f42 + 1;
        self->f42 = n;
        if ((u8)n == 0x14) {
            self->f42 = 0;
            n = self->f40 + 1;
            self->f40 = n;
            if ((u8)n == 5) {
                p = self->obj;
                v = func_080D30C8(p, *(void **)((u8 *)*(void **)p + 0x14C));
                it = v->begin;
                end = v->end;
                while (it != end) {
                    if ((u8)SoundManager_Unresolved_08008CD8(*it)) {
                        it++;
                    } else {
                        chosen = *it;
                        goto found;
                    }
                }
                chosen = end[-1];
            found:
                SoundManager_PlaySongById(chosen, 0xB8);
            }
        }
    }
}
