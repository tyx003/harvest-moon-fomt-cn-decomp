#define ActorToolSlot_HasToolKindBlockingCycle func_080256D8
#define ActorToolSlot_TryCycleToolSlot func_080257D4
/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 ActorToolSlot_HasToolKindBlockingCycle(u8 *arg0);
void *func_080D30C8(void *obj, void *fn);
i32 SoundManager_Unresolved_08008CD8(i32 elem);
void SoundManager_PlaySongById(i32 val, i32 code);
i32 func_0800EC2C(i32 x);
i32 func_0800EC90(i32 x);
void func_0802A2A4(u8 *arg0);

typedef struct Vec { i32 *begin, *end; } Vec;

void ActorToolSlot_TryCycleToolSlot(u8 *arg0, u8 arg1) {
    Vec *vec;
    i32 *p;
    i32 *end;
    i32 *end2;
    i32 v;
    i32 r;

    if ((ActorToolSlot_HasToolKindBlockingCycle(arg0) << 24) != 0) {
        vec = func_080D30C8(*(void **)arg0, (void *)*(u32 *)(*(u32 *)(*(u32 *)arg0) + 0x14C));
        p = vec->begin;
        end = vec->end;
        if (p != end) {
            do {
                if ((SoundManager_Unresolved_08008CD8(*p) << 24) == 0) { v = *p; goto done; }
                p++;
            } while (p != end);
        }
        v = end[-1];
    done:
        SoundManager_PlaySongById(v, 0xC7);
        arg0[0x3C] = 0;
        return;
    }

    if (arg1 == 0) {
        r = func_0800EC2C(*(i32 *)(arg0 + 0x38));
    } else {
        r = func_0800EC90(*(i32 *)(arg0 + 0x38));
    }
    if (r == 0) return;

    arg0[0x3C] = 0x15;
    arg0[0x3D] = 0x14;
    func_0802A2A4(arg0);

    vec = func_080D30C8(*(void **)arg0, (void *)*(u32 *)(*(u32 *)(*(u32 *)arg0) + 0x14C));
    p = vec->begin;
    end2 = vec->end;
    if (p != end2) {
        do {
            if ((SoundManager_Unresolved_08008CD8(*p) << 24) == 0) { v = *p; goto done2; }
            p++;
        } while (p != end2);
    }
    v = end2[-1];
done2:
    SoundManager_PlaySongById(v, 0xBC);
}
