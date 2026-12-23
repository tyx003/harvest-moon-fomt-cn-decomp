#include "prelude.h"

// CN 08034C94, corresponding to US sub_08034F14. The two route formats share
// the same 8-byte stride. Timed keys use minutes; steps use speed and duration.
typedef struct {
    u16 time;
    i16 value;
    u32 vertical : 1;
    u32 reserved : 31;
} TimedKey;

typedef struct {
    i16 value;
    u16 speed, duration;
    u8 flags, pad;
} RouteStep;

typedef struct {
    TimedKey *keys;
    u16 count;
    i16 x, y;
    u16 map : 10;
    u16 facing : 2;
    i16 stepMode : 1;
    u16 reserved : 3;
} Route;

typedef struct { u16 time, pad; Route *route; } ScheduleEvent;
typedef struct { u16 count, pad; ScheduleEvent *events; } Schedule;
typedef struct {
    u32 (*select)(void *);
    u32 pad;
    Schedule **schedules;
} ScheduleSet;

// C view of ANpcEntity in npc_entity.cc (old agbcp ABI).
typedef struct {
    /* +00 */ void *root;
    u8 pad04[16];
    /* +14 */ u32 *vtable;
    /* +18 */ i32 dx, dy;
    /* +20 */ u8 direction, pad21;
    /* +22 */ u16 animation;
    u8 pad24[12];
    /* +30 */ void *npc;
    /* +34 */ void *selector;
    /* +38 */ ScheduleSet *set;
    /* +3C */ u8 schedule, event, key, stopped;
    /* +40 */ u16 elapsed, pad42, standing, walking;
} NpcEntity;

extern void SetLocation__7AEntityUiii(void *, u32, i32, i32);
extern void SetMap__7AEntityUi(void *, u32);
extern void SetAnimFacing__12AActorEntityUi(void *, u32);
extern void SetAnim__12AActorEntityUi(void *, u32);
extern void GetLocation__C12AActorEntity(void *, void *);
extern void SetLocation__3NpcRC13ActorLocation(void *, void *);
extern i32 __divsi3(i32, i32);
extern ScheduleEvent *func_080D7684(ScheduleEvent *, ScheduleEvent *, u32 *, i32, i32);
extern TimedKey *func_080DC120(TimedKey *, TimedKey *, u32 *, i32, i32);

static inline void SetNpcMap(void *actor, i32 map) { SetMap__7AEntityUi(actor, map); }
static inline i32 Mul(i32 a, i32 b) { return a * b; }

// Always zero. Retain the narrowing expressions for agbcc register allocation.
#define HIGH_HALF_16(x) (((u32)(u16)(u32)(x)) >> 16)

void func_08034C94(NpcEntity *actor, int mode)
{
    // Eight-byte ActorLocation return buffer. The empty tail preserves the stack layout.
    struct { i32 words[2]; struct { u8 bytes[3]; } tail[0]; } location;
    u32 nowCopy, relative;
    Schedule *schedule;
    ScheduleEvent *event;
    Route *route;
    i32 moving;
    u32 count;
    i32 x, y;
    u32 facing, now;
    i32 hour;
    u32 clock;
    TimedKey *key, *cursor, *first;
    RouteStep *step, *prior;
    u32 previous;
    i32 delta, speed, horizontal;
    i32 ticksPerMinute;
    u16 *anim;
    void *npc;
    u8 *scheduleIndex, *direction, *eventIndex, *keyIndex;

    if (mode <= 0)
        return;
    {
        ScheduleSet *set = actor->set;
        scheduleIndex = &actor->schedule;
        eventIndex = &actor->event;
        if (!set)
            goto invalid;
    }
    if (mode > 2)
        actor->schedule = actor->set->select(actor->selector);
    schedule = actor->set->schedules[*scheduleIndex];
    if (!schedule)
        goto invalid;

    // Schedule times are minutes since 06:00, including after midnight.
    {
        void *root = actor->root;
        void *calendar = ((void *(*)(void *))(*(u32 **)root)[81])(root);
        clock = *(u16 *)((u8 *)calendar + 10);
    }
    hour = ((clock << 27) >> 27) - 6;
    if (hour < 0)
        hour += 24;
    now = hour * 60 + ((clock << 21) >> 26);
    if (mode > 2) {
        nowCopy = now;
        {
            ScheduleEvent *events = schedule->events;
            *eventIndex = func_080D7684(events, events + schedule->count, &nowCopy, 0, 0) - events - 1;
        }
        actor->key = 0;
    }
    if (*eventIndex >= schedule->count)
        goto invalid;
    event = schedule->events + *eventIndex;
    route = event->route;
    if (!route)
        goto invalid;
    moving = 0;
    key = route->keys;
    if (!key)
        goto stationary;
    count = route->count;
    if (!count)
        goto stationary;
    {
        u8 *index = &actor->key;
        u32 current = *index;
        keyIndex = index;
        if (current >= count)
            goto invalid;
    }
    x = route->x;
    y = route->y;
    facing = route->facing;
    if (route->stepMode >= 0) {
        ticksPerMinute = 25;
        first = key;
        {
            u32 minutes;
            u32 start = event->time;
            minutes = 0;
            if (now >= start)
                minutes = now - start;
            relative = minutes + HIGH_HALF_16(now) + HIGH_HALF_16(now);
        }
        if (mode > 2) {
            *keyIndex = func_080DC120(key, key + route->count, &relative, 0, moving) - key;
            if (*keyIndex >= route->count)
                *keyIndex = route->count - 1;
        }
        {
            u32 index = *keyIndex;
            key = first + index;
            cursor = first;
        }
        previous = 0;
        direction = &actor->direction;
        // Replay earlier keys to find the start of the current segment.
        while (cursor != key) {
            i32 value;
            previous = cursor->time;
            value = cursor->value;
            if (!cursor->vertical) {
                if (x != value) {
                    facing = 3;
                    if (x > value)
                        facing = 2;
                    x = value;
                }
            } else if (y != value) {
                facing = 0;
                if (y > value)
                    facing = 1;
                y = value;
            }
            cursor++;
        }
        {
            u32 flag = 0;
            if (!key->vertical)
                flag = 1;
            horizontal = flag;
        }
        {
            i32 distance = key->value - y;
            if (horizontal)
                distance = key->value - x;
            delta = distance;
        }
        if (delta) {
            i32 velocity, ticks;
            do {
                ticks = Mul(key->time - previous, ticksPerMinute);
            } while (0);
            if (!actor->stopped)
                velocity = __divsi3((i32)((u32)delta << 16), ticks);
            else
                velocity = 0;
            if (horizontal) {
                facing = 3;
                if (delta < 0)
                    facing = 2;
                actor->dx = velocity;
                velocity = 0;
            } else {
                facing = (u32)delta >> 31;
                actor->dx = horizontal;
            }
            actor->dy = velocity;
            moving = 0;
            if (!actor->stopped)
                moving = 1;
        } else {
            actor->dx = delta;
            actor->dy = delta;
        }
        if (mode > 2) {
            actor->elapsed = 0;
            if (horizontal) {
                if (relative < key->time) {
                    i32 dx = actor->dx;
                    x += (i32)((u32)Mul(relative - previous, ticksPerMinute) * dx) >> 16;
                } else
                    x = key->value;
            } else {
                if (relative < key->time) {
                    i32 dy = actor->dy;
                    y += (i32)((u32)Mul(relative - previous, ticksPerMinute) * dy) >> 16;
                } else
                    y = key->value;
            }
        } else if (mode > 1)
            actor->elapsed = Mul(relative - previous, ticksPerMinute);
    } else {
        // Fixed-speed steps: flag bit 2 selects Y, bits 0..1 give the final facing.
        u16 *elapsed;
        i32 distance;
        step = (RouteStep *)key + *keyIndex;
        prior = (RouteStep *)key;
        elapsed = &actor->elapsed;
        direction = &actor->direction;
        while (prior != step) {
            i32 value = prior->value;
            if ((i32)((u32)prior->flags << 29) >= 0) {
                if (x != value)
                    x = value;
            } else if (y != value)
                y = value;
            (void)((volatile RouteStep *)prior)->duration;
            prior++;
        }
        if (mode > 1)
            *elapsed = 0;
        {
            u32 flag = 0;
            if ((i32)((u32)step->flags << 29) >= 0) {
                flag = 1;
                distance = 0;
            }
            facing = flag;
        }
        distance = step->value - y;
        if (facing)
            distance = step->value - x;
        if (*elapsed == 0 && distance != 0) {
            if (!actor->stopped)
                speed = 0x8000;
            else
                speed = 0;
            if (step->speed)
                speed *= step->speed;
            if (facing) {
                if (distance < 0) {
                    facing = 2;
                    actor->dx = -speed;
                } else {
                    facing = 3;
                    actor->dx = speed;
                }
                actor->dy = 0;
            } else {
                if (distance < 0) {
                    facing = 1;
                    actor->dy = -speed;
                } else {
                    facing = HIGH_HALF_16(distance);
                    actor->dy = speed;
                }
                actor->dx = 0;
            }
            moving = 0;
            if (!actor->stopped)
                moving = 1;
        } else {
            if (facing)
                x = step->value;
            else
                y = step->value;
            actor->dx = 0;
            actor->dy = 0;
            facing = ((u32)step->flags << 30) >> 30;
        }
    }
    if (mode > 1)
        SetLocation__7AEntityUiii(actor, route->map, x, y);
    if (*direction != facing)
        SetAnimFacing__12AActorEntityUi(actor, facing);
    goto finish;

stationary:
    if (mode > 1)
        SetLocation__7AEntityUiii(actor, route->map, route->x, route->y);
    {
        u32 initial = route->facing;
        if (actor->direction != initial)
            SetAnimFacing__12AActorEntityUi(actor, initial);
    }
    actor->dx = 0;
    actor->dy = 0;
finish:
    if (mode > 1) {
        npc = actor->npc;
        GetLocation__C12AActorEntity(location.words, actor);
        SetLocation__3NpcRC13ActorLocation(npc, location.words);
    }
    if (!moving || ((u8 (*)(void *))actor->vtable[10])(actor))
        anim = &actor->standing;
    else
        anim = &actor->walking;
    {
        u32 id = *anim;
        if (actor->animation != id)
            SetAnim__12AActorEntityUi(actor, id);
    }
    return;

invalid:
    if (mode > 1) {
        SetNpcMap(actor, 0x234);
        npc = actor->npc;
        GetLocation__C12AActorEntity(location.words, actor);
        SetLocation__3NpcRC13ActorLocation(npc, location.words);
    }
    if (actor->direction)
        SetAnimFacing__12AActorEntityUi(actor, 0);
    actor->dx = 0;
    actor->dy = 0;
    {
        u32 id = actor->standing;
        if (actor->animation != id)
            SetAnim__12AActorEntityUi(actor, id);
    }
    *scheduleIndex = 0;
    *eventIndex = 0;
    actor->key = 0;
    actor->elapsed = 0;
}
