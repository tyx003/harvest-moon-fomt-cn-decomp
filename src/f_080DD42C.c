#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;
typedef struct {
    u8 pad0[4];
    u16 anim;
    u8 pad6[0x2A];
    u8 sprite[0x14];
    u8 f44, f45, f46, f47;
    u8 pad48[0xC];
    i16 sx, sy;
    i32 x, y;
    i16 timer;
    i8 state;
    u8 pad63;
    u16 phase;
    u16 speed;
    i32 h;
} AnimEntity080DDCC4;

/* Direction lookups for the circling flight: x-step and y-step (in pixels)
 * for an 8-bit angle index taken from the entity's phase. */
i16 func_0803A0B4(void *, i16);
i16 func_0803A0C8(void *, i16);
i32 func_0805E634(void *);
/* Random number in [0, n). */
u32 func_080AB1C0(i32);
i32 func_080D099C(void);
void func_0805E5A4(void *, i32);
/* Per-frame behaviour of the circling flyer entity (bird). State 0 picks
 * randomly: 1 = circle (anim 0x205/0x204 depending on the start angle 0 /
 * 0x800), 2 = hover. State 1 advances the phase by speed and steps x/y
 * along the circle (16.16 fixed point) while the shadow height rises in
 * 0x2000 steps; state 2 lowers it again. When the i16 timer runs out the
 * entity returns to state 0. Sets the dirty flag when the sprite animation
 * reports a new frame (unless the lock byte swallows it this frame). */
void func_080DD42C(AnimEntity080DDCC4 *bird)
{
    i32 state, nextState, angle, seq, dx, dy;

    state = bird->state;
    switch (state) {
    case 0:
        nextState = (bird->state = ((func_080D099C() >> 8) & 1) + 1);
        if (nextState == 1) {
            bird->timer = (func_080AB1C0(4) << 8) + 256;
            bird->phase = ((func_080D099C() >> 8) & nextState) << 11;
        } else {
            bird->timer = func_080AB1C0(2) * 60 + 180;
        }
        bird->speed = func_080AB1C0(2) * 4 + 12;
        break;
    case 1:
        angle = bird->phase & 0xFF0;
        if (angle == 0) {
            seq = 0x205;
            if (bird->anim != seq) {
                func_0805E5A4(bird->sprite, seq);
                bird->f44 = 1;
                bird->f46 = angle;
                bird->f47 = 1;
                bird->anim = seq;
            }
        } else if (angle == 0x800) {
            seq = 0x204;
            if (bird->anim != seq) {
                func_0805E5A4(bird->sprite, seq);
                bird->f44 = 1;
                bird->f46 = 0;
                bird->f47 = 1;
                bird->anim = seq;
            }
        }
        dx = func_0803A0B4(bird, ((i16)bird->phase >> 4) & 0xFF);
        dy = func_0803A0C8(bird, (((i16)bird->phase >> 4) << 1) & 0xFF);
        bird->phase += bird->speed;
        bird->x += dx << 6;
        bird->y += dy << 6;
        bird->sx = bird->x >> 16;
        bird->sy = bird->y >> 16;
        if (bird->h <= 0x7FFFF)
            bird->h += 0x2000;
        break;
    case 2:
        if (bird->h > 0)
            bird->h -= 0x2000;
        break;
    }
    if ((i16)--bird->timer < 0)
        bird->state = 0;
    if (bird->f47 == 0) {
        if (func_0805E634(bird->sprite) << 30 < 0)
            bird->f44 = 1;
    } else {
        bird->f47 = 0;
    }
}
