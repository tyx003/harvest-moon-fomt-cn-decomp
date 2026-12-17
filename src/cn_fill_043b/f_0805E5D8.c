#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
    u16 tile;
    u16 duration;
} Entry;

typedef struct {
    Entry *frames;
    u16 count;
    u16 pad;
} AnimInfo;

typedef struct {
    void *field0;
    AnimInfo anim;
    u16 frame;
    u16 timer;
    i16 speed;
    u8 active;
} SpriteAnim;

typedef struct {
    u32 pad[3];
    void (*load)(AnimInfo *out, void *self, i32 seq);
} MgrVt;

typedef struct {
    MgrVt *vt;
} Mgr;

void func_080D336C(void *out, void *self, i32 seq, void (*fn)(AnimInfo *, void *, i32));

void func_0805E5A4(SpriteAnim *a, i32 seq);

i32 func_0805E5D8(SpriteAnim *a) {
    i32 speed;
    i32 timer;
    i32 step;
    i32 idx;
    i32 count;
    u32 dur;
    AnimInfo *info;
    Entry *frames;
    Entry *tmp;
    Entry *e;

    speed = a->speed;
    timer = a->timer;
    if (speed == 0)
        return 0;
    if (timer == 0)
        return 0;
    step = speed;
    if (speed < 0)
        step = -speed;
    timer = timer - step;
    if (timer > 0)
        return 0;
    idx = a->frame;
    info = &a->anim;
    tmp = a->anim.frames;
    count = 0;
    if (tmp != 0)
        count = info->count;
    frames = tmp;
    do {
        if (speed > 0) {
            idx = idx + 1;
            if ((u32)idx >= (u32)count)
                return 1;
        } else {
            if (idx == 0)
                return 1;
            idx = idx - 1;
        }
        e = frames + idx;
        dur = e->duration;
        if (dur == 0)
            return 0;
        timer = timer + (dur << 8);
    } while (timer <= 0);
    return 0;
}

void Fill4bppTiles(u32 size, void *dest, u32 color);
void func_0804E67C(u32 size, void *dest, i32 a, i32 b, i32 c);

i32 func_08063B3C(i32 arg0, u32 idx, i32 arg2);
