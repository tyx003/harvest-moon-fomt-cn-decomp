#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 pad0[4];u16 seq;u8 pad6[62];u8 active,p45,f46,flag;u8 pad48[8];i32 dir;i16 x,y;i32 fx,fy;u16 timer;i8 state;u8 p63,p64[4];i16 tx,ty;i32 destx,desty;u8 p74[4],prev;i8 next;u8 p7a[2];i32 dx,dy;i8 speed;u8 p85;u16 delay;} MoveObj;
/* RandBelow(n): (func_080D099C() & 0xFFFF) * n >> 16, i.e. a random value in [0, n). */
u32 func_080AB1C0(i32);
/* Path step: chooses the next target tile for step `next` and stores it in
 * the entity's target field (o+0x64); returns the chosen step index. */
i8 func_08039ED8(void *, u16 *, i8);
/* func_08008B74 on a func_080CFAE4 music player picked from the screen's player
 * list (id = song/sound id, e.g. 0xCE). */
void func_0803A0E4(void **, i32);
/* Entity animation update; returns flags whose bit 1 (tested `<< 30 < 0`)
 * means the current frame just changed. */
i32 func_0805E634(void *);
i32 func_080D0680(i32, i32);
i32 func_080D099C();
void func_0805E5A4(void *, i32);
/* |v| >> 17: absolute value of a 24.16 fixed-point coordinate, halved. */
static __inline__ i32 absHalf(i32 v) { i32 a=v; if (v<0) a=-v; return a>>17; }
/* NPC wander state machine (AnimEntity family; layout matches
 * AnimEntity080DDCC4 through +0x68). st 0 (idle): set a wait timer of
 * (RandBelow(2) + 30) * 60 frames. st 1 (waiting): count the timer down;
 * while it is still above 0x168, every 0x168 frames play song 0xCE with
 * probability 3/4. st 2: ask the path helper for the next target tile,
 * face along the dominant axis (dir 0/1/2/3 = down/up/left/right),
 * normalise the 24.16 step vector by the longer axis, start walk
 * animation 0x2A9 with speed 8. st 3 (walking): add the step vector every
 * tick until the step timer runs out, then snap to the target tile, go
 * back to idle animation 0x2A4 with speed 0xF8 and to st 0. Finally
 * x/y = fx/fy >> 16, and the one-shot flag set when the animation changed
 * re-arms the sprite on the tick after a frame change. */
void func_080DD180(MoveObj *o) {
    i32 absDx, absDy, st, dx;
    st = o->state;
    switch (st) {
    case 0:
        o->timer = (func_080AB1C0(2) + 0x1E) * 0x3C;
        o->delay = st;
        o->state = 1;
        break;
    case 1: { i32 t = o->timer - 1; o->timer = t;
        if ((i16)t < 0) o->state = 2;
        else if ((i16)t > 0x168) { i32 u = o->delay - 1; o->delay = u; if ((i16)u <= 0) { o->delay = 0x168; if ((func_080D099C() >> 4) & 3) func_0803A0E4((void **)o, 0xCE); } }
        break; }
    case 2:
        if (o->next == -1) o->next = (o->prev + 1) & 3;
        func_08039ED8(o, (u16 *)((u8 *)o + 0x64), o->next);
        o->destx = o->tx << 16; o->desty = o->ty << 16;
        o->dx = o->destx - o->fx; o->dy = o->desty - o->fy;
        dx = o->dx;
        absDx = absHalf(dx);
        absDy = absHalf(o->dy);
        if (absDx > absDy) { if (dx < 0) o->dir = st; else o->dir = 3; o->dx = func_080D0680(o->dx, absDx); o->dy = func_080D0680(o->dy, absDx); o->timer = absDx; }
        else { if (o->dy < 0) o->dir = 1; else o->dir = 0; o->dx = func_080D0680(o->dx, absDy); o->dy = func_080D0680(o->dy, absDy); o->timer = absDy; }
        { i32 desired = 0x2A9;
        if (o->seq != desired) { func_0805E5A4((u8 *)o + 0x30, desired); o->active = 1; o->f46 = 0; o->flag = 1; o->seq = desired; } }
        o->state = 3; o->speed = 8;
        goto s3;
    case 3:
    s3:
        o->fx += o->dx; o->fy += o->dy;
        { i32 t = o->timer - 1; o->timer = t;
        if ((i16)t <= 0) { o->prev = o->next; o->next = -1; o->fx = o->destx; o->fy = o->desty; o->state = 0; o->speed = 0xF8;
            { i32 desired = 0x2A4;
            if (o->seq != desired) { func_0805E5A4((u8 *)o + 0x30, desired); o->active = 1; o->f46 = 0; o->flag = 1; o->seq = desired; } } } }
        break;
    }
    o->x = o->fx >> 16; o->y = o->fy >> 16;
    if (o->flag == 0) { if ((func_0805E634((u8 *)o + 0x30) << 30) < 0) o->active = 1; }
    else { o->flag = 0; }
}
