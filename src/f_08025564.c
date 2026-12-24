/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SoundManager_PlaySongById(void *, i32);
i32 func_0800EB1C(i32);
i32 func_0800EBA4(i32);
void func_0802A56C(void *);
i32 SoundManager_Unresolved_08008CD8(i32);
void *func_080D30C8(void *, void *);

void func_08025564(void *arg0, i32 arg1) {
    i32 r;
    void **it;
    void **end;
    void *u;
    void *tmp;

    if ((arg1 << 24) == 0) {
        r = func_0800EB1C(*(i32 *)((u8 *)arg0 + 0x38));
    } else {
        r = func_0800EBA4(*(i32 *)((u8 *)arg0 + 0x38));
    }
    if (r == 0)
        return;
    *((u8 *)arg0 + 0x3C) = 0x13;
    func_0802A56C(arg0);
    {
        void *t = *(void **)arg0;
        u = func_080D30C8(t, *(void **)((u8 *)*(void **)t + 0x14C));
    }
    it = *(void **)u;
    end = *(void ***)((u8 *)u + 4);  /* careful: end is void** not void*** */
    /* Actually field +4 is pointer; assign to void** directly via cast? */
    if (it != end) {
        for (;;) {
            if ((SoundManager_Unresolved_08008CD8((i32)*it) << 24) == 0) {
                tmp = *it;
                goto done;
            }
            it++;
            if (it == end)
                break;
        }
    }
    tmp = *(void **)((u8 *)end - 4);
done:
    SoundManager_PlaySongById(tmp, 0x6B);
    return;
}
