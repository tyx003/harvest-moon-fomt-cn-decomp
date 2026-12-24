/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_08025BCC (matched), with its names changed by decomp.wtf */
typedef struct { void **first, **last; } Range;
typedef struct { i32 a, x, y, b, c, z; } Motion;
extern void func_0800F4B8(void *);
extern void func_0802A31C(void *);
extern i32 SoundManager_Unresolved_08008CD8(void **);
extern void SoundManager_PlaySongById(i32, i32);
void func_08025D58(u8 *p) {
    void **it, **end; void *obj, *found; i32 zero; u8 mode;
    func_0800F4B8(*(u8 **)(p + 0x38) + 0x54);
    func_0802A31C(p);
    { u8 *state = p + 0x3c; zero = 0; *state = 0x11; }
    mode = p[0x20];
    switch (mode) {
    case 2: { Motion *m = (Motion *)(p + 0x88); i32 x = -0xa0000; i32 y = zero; i32 y2 = zero; i32 z = 0xc0000; m->x = x; m->y = y; m->z = z; } break;
    case 3: { Motion *m = (Motion *)(p + 0x88); i32 x = 0xa0000; i32 y = zero; i32 z = 0xc0000; m->x = x; m->y = y; m->z = z; } break;
    case 1: { Motion *m = (Motion *)(p + 0x88); i32 x = zero; i32 y = -0xa0000; i32 z = 0xc0000; m->x = x; m->y = y; m->z = z; } break;
    case 0: { Motion *m = (Motion *)(p + 0x88); i32 x = mode; i32 y = 0xa0000; i32 z = 0xc0000; m->x = x; m->y = y; m->z = z; } break;
    }
    obj = *(void **)p;
    {
        Range *range = ((Range *(*)(void *)) *(void **)(*(void **)obj + 0x14C))(obj);
        it = range->first; end = range->last;
    }
    for (; it != end; it++) {
        if ((SoundManager_Unresolved_08008CD8(*it) << 0x18) == 0) { found = *it; goto done; }
    }
    found = *(end - 1);
done:
    SoundManager_PlaySongById((i32)found, 0x6A);
}
