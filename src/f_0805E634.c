#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 id, weight; } AnimFrame904;
typedef struct { AnimFrame904 *frames; u16 count; u16 pad; } AnimSeq904;
typedef struct {
    u32 unk0;
    AnimSeq904 seq;
    u16 index;
    u16 timer;
    i16 speed;
    u8 changed;
} Anim904;

static inline u32 SeqCount904(AnimSeq904 *s) { return s->frames ? s->count : 0; }

u32 func_0805E634(Anim904 *a)
{
    u32 flags = 0;
    i32 speed;
    i32 timer;
    u32 idx;
    u32 count;
    u16 id;
    AnimSeq904 *seq;
    AnimFrame904 *frames;
    u16 w;

    if (a->changed) {
        flags = 2;
        a->changed = 0;
    }
    speed = a->speed;
    timer = a->timer;
    if (speed != 0 && timer != 0) {
        timer -= speed < 0 ? -speed : speed;
        if (timer <= 0) {
            idx = a->index;
            seq = &a->seq;
            id = ((AnimFrame904 *)((u8 *)seq->frames + (idx << 2)))->id;
            flags |= 1;
            {struct {u32 count:16;} initial;u32 n;
             initial.count=0;n=initial.count;
             frames=seq->frames;
             if(frames)n=seq->count;
             count=n;}
            for (;;) {
                if (speed > 0) {
                    if (++idx >= count) {
                        idx = 0;
                        flags |= 4;
                    }
                } else {
                    if (idx == 0) {
                        idx = count;
                        flags |= 4;
                    }
                    idx--;
                }
                w = ((AnimFrame904 *)((u8 *)frames + (idx << 2)))->weight;
                if (w != 0) {
                    timer += w << 8;
                    if (timer > 0)
                        break;
                } else {
                    timer = 0;
                    break;
                }
            }
            if (((AnimFrame904 *)((u8 *)frames + (idx << 2)))->id != id)
                flags |= 2;
            a->index = idx;
        }
        a->timer = timer;
    }
    return flags;
}
