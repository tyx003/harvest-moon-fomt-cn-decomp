#include "prelude.h"
#include "entity_actor.hh"
#include "npc.hh"

// CN 0x08034A80..0x0803588F: keep function definitions in ROM order.
#define NpcEntity_MarkLocationChanged func_08034C20
#define NpcEntity_ClearFlag06AndRefreshSchedule func_08034C34
#define NpcEntity_Update func_08034C48
#define NpcEntity_GetNpcField10OrDefault func_08034C74
#define NpcEntity_SetNpcField10 func_08034C8C
#define NpcEntity_AdvanceScheduledMovement func_08035114
#define NpcEntity_SetAnimationField44 func_0803569C
#define NpcEntity_SetAnimationField46 func_080356D4
#define NpcEntity_IsRouteAdvanceDue func_0803570C
#define NpcEntity_TryPauseNearPosition func_080357DC
#define NpcEntity_IsOnMap1DAtY55OrAbove func_08035874

// Shared tail at +0x3C in ANpcEntity and its C ABI views.
#define NPC_SCHEDULE_FIELDS \
    u8 scheduleIndex, eventIndex, keyIndex, pauseFrames; \
    u16 elapsed, defaultField10, standingAnim, walkingAnim

// NPC base class and persisted state
struct UnkNpcSchedule;

struct ANpcEntity : public AActorEntity
{
    ANpcEntity(GameObject * game_object, Npc * npc, u32 arg_3, void const * arg_4, u32 anim_id, u32 arg_6, u32 arg_7);
    ~ANpcEntity();

    /* vt+3C */ virtual void vfunc_3C(u32 unk_arg_1);

    /* +30 */ Npc * npc;
    /* +34 */ u32 unk_34;
    /* +38 */ UnkNpcSchedule const * unk_38;
    NPC_SCHEDULE_FIELDS;
};

struct NpcEntity;
EC void func_08034C94(NpcEntity *, int);
struct MoveObj;
EC void NpcEntity_AdvanceScheduledMovement(MoveObj *);

static inline void ChangeAnimationIfNeeded(ANpcEntity & self, u32 new_anim_id)
{
    if (self.anim_id != new_anim_id)
    {
        self.SetAnim(new_anim_id);
    }
}

static inline u32 GetCurrentAnimation(ANpcEntity & self)
{
    return self.anim_id;
}

ANpcEntity::ANpcEntity(GameObject * game_object, Npc * npc, u32 arg_3, void const * arg_4, u32 anim_id, u32 arg_6, u32 arg_7)
    : AActorEntity(game_object, npc->GetLocation(), 2, npc->anim_id == NO_ANIM ? anim_id : npc->anim_id),
      npc(npc),
      unk_34(arg_3),
      unk_38(reinterpret_cast<UnkNpcSchedule const *>(arg_4)),
      scheduleIndex(npc->unk_0C_0),
      eventIndex(npc->unk_0C_5),
      keyIndex(npc->unk_0D_2),
      pauseFrames(0),
      elapsed(npc->unk_0D_7),
      defaultField10(arg_7),
      standingAnim(anim_id),
      walkingAnim(arg_6)
{
    if (this->npc->anim_id == NO_ANIM)
    {
        func_08034C94(reinterpret_cast<NpcEntity *>(this), true);
    }
    else
    {
        unk_06 = true;
        ChangeAnimationIfNeeded(*this, npc->anim_id);
    }
}

ANpcEntity::~ANpcEntity()
{
    npc->SetLocation(GetLocation());

    if (unk_06)
    {
        npc->anim_id = GetCurrentAnimation(*this);
    }
    else
    {
        npc->anim_id = NO_ANIM;
    }

    if (unk_38 != nullptr)
    {
        npc->unk_0C_0 = scheduleIndex;
        npc->unk_0C_5 = eventIndex;
        npc->unk_0D_2 = keyIndex;
        npc->unk_0D_7 = elapsed;
    }
}

EC void NpcEntity_MarkLocationChanged(ANpcEntity & self)
{
    self.AActorEntity::vfunc_14();
    self.npc->SetChangedLocation();
}

EC void NpcEntity_ClearFlag06AndRefreshSchedule(ANpcEntity & self)
{
    self.unk_06 = false;
    self.vfunc_3C(1);
}

EC void NpcEntity_Update(ANpcEntity & self)
{
    NpcEntity_AdvanceScheduledMovement(reinterpret_cast<MoveObj *>(&self));

    if (self.unk_24 != 0)
        self.unk_24--;
    else
        self.unk_24 = self.unk_26;

    if (self.unk_10.Get() != nullptr)
    {
        self.unk_10->vfunc_0C();
    }
}

EC u32 NpcEntity_GetNpcField10OrDefault(ANpcEntity & self)
{
    if (self.npc->unk_10 == 0)
        return self.defaultField10;

    return self.npc->unk_10;
}

EC void NpcEntity_SetNpcField10(ANpcEntity & self, u32 unk_arg_1)
{
    self.npc->unk_10 = unk_arg_1;
}

// Schedule selection and route setup
// CN 08034C94, corresponding to US sub_08034F14. The two route formats share
// the same 8-byte stride. Timed keys use minutes; steps use speed and duration.
typedef struct {
    u16 time;
    i16 value;
    u8 flags; // Test bit 0 with a left shift to match the Thumb branch.
    u8 reserved[3];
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

// Schedule view of ANpcEntity (old agbcp ABI).
struct NpcEntity {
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
    NPC_SCHEDULE_FIELDS;
};

extern "C" {
extern void SetLocation__7AEntityUiii(void *, u32, i32, i32);
extern void SetMap__7AEntityUi(void *, u32);
extern void SetAnimFacing__12AActorEntityUi(void *, u32);
extern void SetAnim__12AActorEntityUi(void *, u32);
extern void GetLocation__C12AActorEntity(void *, void *);
extern void SetLocation__3NpcRC13ActorLocation(void *, void *);
extern i32 __divsi3(i32, i32);
extern ScheduleEvent *func_080D7684(ScheduleEvent *, ScheduleEvent *, u32 *, i32, i32);
extern TimedKey *func_080DC120(TimedKey *, TimedKey *, u32 *, i32, i32);
}

static inline void SetNpcMap(void *actor, i32 map) { SetMap__7AEntityUi(actor, map); }
static inline i32 Mul(i32 a, i32 b) { return a * b; }

// Always zero. Retain the narrowing expressions for agbcc register allocation.
#define HIGH_HALF_16(x) (((u32)(u16)(u32)(x)) >> 16)

EC void func_08034C94(NpcEntity *actor, int mode)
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
        scheduleIndex = &actor->scheduleIndex;
        eventIndex = &actor->eventIndex;
        if (!set)
            goto invalid;
    }
    if (mode > 2)
        actor->scheduleIndex = actor->set->select(actor->selector);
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
        actor->keyIndex = 0;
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
        u8 *index = &actor->keyIndex;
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
            if (((u32)cursor->flags << 31) == 0) {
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
            if (((u32)key->flags << 31) == 0)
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
            if (!actor->pauseFrames)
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
            if (!actor->pauseFrames)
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
            if (!actor->pauseFrames)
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
            if (!actor->pauseFrames)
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
        anim = &actor->standingAnim;
    else
        anim = &actor->walkingAnim;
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
        u32 id = actor->standingAnim;
        if (actor->animation != id)
            SetAnim__12AActorEntityUi(actor, id);
    }
    *scheduleIndex = 0;
    *eventIndex = 0;
    actor->keyIndex = 0;
    actor->elapsed = 0;
}

extern "C"
{
    // Movement: fixed-point positions and collision bounds
    struct MoveRect
    {
        i16 x, y, X, Y;
        MoveRect()
        {
        }
        MoveRect(const MoveRect &a, int dx, int dy)
        {
            int ax = a.x, ay = a.y, aX = a.X, aY = a.Y;
            x = dx+ax;
            y = dy+ay;
            X = dx+aX;
            Y = dy+aY;
        }
        MoveRect(int a, int b, int c, int d)
        {
            x = a;
            y = b;
            X = c;
            Y = d;
        }
    };
    typedef struct MoveObj
    {
        void **root;
        u16 id, pad;
        i32 x, y, z;
        void **vt;
        i32 dx, dy;
        u8 pad20[24];
        void *schedule;
        NPC_SCHEDULE_FIELDS;
    } MoveObj;
    typedef struct MoveList
    {
        u16 count, pad;
        void *entries;
    } MoveList;
    typedef struct MovePhase
    {
        u32 unused;
        void *path;
    } MovePhase;
    typedef struct MovePath
    {
        void *entries;
        u16 count;
        u8 pad[5];
        u8 flags;
    } MovePath;
    typedef struct MoveStep
    {
        i16 a, b;
        u16 duration;
        u8 flags, pad;
    } MoveStep;
    void *_call_via_r1(void *, void *);
    void *_call_via_r2(void *, i32, void *);
}

static inline int OverlapSign(const MoveRect &a, const MoveRect &b)
{
    return ((a.x-b.X)&(b.x-a.X)&(a.y-b.Y)&(b.y-a.Y));
}

typedef MoveRect (*RectFn)(MoveObj *);
static inline MoveRect GetActorBounds(MoveObj *o)
{
    return ((RectFn)o->vt[3])(o);
}

static inline int IsNextEventDue(MoveObj *p, MoveList *list, MovePhase *phase, u32 time)
{
    int r = 0;
    if (p->eventIndex + 1 < list->count && time >= *(u16 *)(phase + 1))
        r = 1;
    return r;
}

// 0x08035114: advance the route and notify the schedule handler.
extern "C" void NpcEntity_AdvanceScheduledMovement(MoveObj *p)
{
    void **root;
    MoveList *list;
    MovePhase *phase;
    MovePath *path;
    MoveStep *step;
    u32 clock;
    int hour;
    u32 time;
    int refreshKind;
    do
    {
        root = p->root;
    }
    while (0);
    if (!p->schedule)
        return;
    list = ((MoveList **)((void **)p->schedule)[2])[p->scheduleIndex];
    if (!list)
        return;
    if (p->eventIndex >= list->count)
        return;
    phase = (MovePhase *)list->entries+p->eventIndex;
    path = (MovePath*)phase->path;
    if (!path)
        return;
    clock = *(u16 *)((u8 *)_call_via_r1(root, (*(void ***)root)[81])+10);
    hour = ((clock << 27) >> 27)-6;
    if (hour<0)
        hour += 24;
    time = hour*60+((clock << 21) >> 26);
    refreshKind = 0;
    if (path->entries && path->count)
    {
        if (p->keyIndex >= path->count)
            return;
        // Timed keys: interpolate one axis using fixed-point velocity.
        if ((i32)(path->flags << 27) >= 0)
        {
            MoveStep *step;
            i32 positionX, velocityX, positionY, velocityY;
            i32 *x, *v;
            int horizontal, useX, currentPixel, nextPosition, nextPixel, delta, skipCollision, canMove, target;
            step = (MoveStep *)path->entries+p->keyIndex;
            useX = 0;
            if ((i32)((u8)step->duration << 31) == 0)
                useX = 1;
            horizontal = useX;
            positionX = p->x;
            positionY = p->y;
            velocityX = p->dx;
            velocityY = p->dy;
            if (useX)
            {
                x = &positionX;
                v = &velocityX;
            }
            else
            {
                x = &positionY;
                v = &velocityY;
            }
            currentPixel = *x >> 16;
            nextPosition = *x+*v;
            nextPixel = nextPosition >> 16;
            delta = nextPixel-currentPixel;
            skipCollision = 0;
            {
                i32 t = p->elapsed;
                i32 lim = 750;
                if (t >= lim)
                    skipCollision = 1;
            }
            canMove = 1;
            if (p->pauseFrames)
            {
                canMove = 0;
                if (skipCollision)
                    p->pauseFrames = 0;
                else p->pauseFrames--;
                if (!p->pauseFrames)
                    refreshKind = 1;
            }
            if (!skipCollision && delta)
            {
                MoveObj *other;
                other = (MoveObj*)_call_via_r2(root, 0, (*((void ***)root))[16]);
                if (other && other->id == p->id)
                {
                    const MoveRect &a = GetActorBounds(p);
                    const MoveRect &b = GetActorBounds(other);
                    int dx, dy;
                    if (horizontal)
                    {
                        dx = delta;
                        dy = 0;
                    }
                    else
                    {
                        dx = 0;
                        dy = delta;
                    }
                    if (OverlapSign(a, b) >= 0)
                    {
                        if (OverlapSign(MoveRect(a, dx, dy), b)<0)
                            canMove = 0;
                    }
                }
            }
            if (canMove)
            {
                target = step->b;
                int targetBeforeCurrent;
                if (currentPixel == target || nextPixel == target || (targetBeforeCurrent = (target<currentPixel), (target<nextPixel && !targetBeforeCurrent) || (target >= nextPixel && targetBeforeCurrent)))
                {
                    *x = target << 16;
                    *v = 0;
                    if (++p->keyIndex<path->count)
                        refreshKind = 1;
                    else
                    {
                        if (p->eventIndex+1 >= list->count)
                            return;
                        p->keyIndex = 0;
                        p->eventIndex++;
                        refreshKind = 2;
                    }
                }
                else *x = nextPosition;
                p->x = positionX;
                p->y = positionY;
                p->dx = velocityX;
                p->dy = velocityY;
            }
            else p->elapsed++;
        }
        else
        {
            MoveStep *step;
            i32 positionX, velocityX, positionY, velocityY;
            i32 *x, *v;
            int horizontal;
            int skipCollision, currentPixel, nextPosition, nextPixel, delta, canMove, target;
            step = (MoveStep *)path->entries+p->keyIndex;
            int useX = 0;
            if (((step->flags << 29)&0x80000000u) == 0)
                useX = 1;
            horizontal = useX;
            // Fixed-speed steps may wait at the destination.
            skipCollision = IsNextEventDue(p, list, phase, time);
            if (skipCollision && p->id != (i32)_call_via_r1(root, (*(void ***)root)[5]))
            {
                p->keyIndex = 0;
                p->eventIndex++;
                refreshKind = 2;
                goto notify;
            }
            if (!p->elapsed)
            {
                positionX = p->x;
                positionY = p->y;
                velocityX = p->dx;
                velocityY = p->dy;
                if (horizontal)
                {
                    x = &positionX;
                    v = &velocityX;
                }
                else
                {
                    x = &positionY;
                    v = &velocityY;
                }
                currentPixel = *x >> 16;
                nextPosition = *x+*v;
                nextPixel = nextPosition >> 16;
                delta = nextPixel-currentPixel;
                canMove = 1;
                if (p->pauseFrames)
                {
                    canMove = 0;
                    if (skipCollision)
                        p->pauseFrames = 0;
                    else p->pauseFrames--;
                    if (!p->pauseFrames)
                        refreshKind = 1;
                }
                if (!skipCollision && delta)
                {
                    MoveObj *other;
                    other = (MoveObj*)_call_via_r2(root, 0, (*((void ***)root))[16]);
                    if (other && other->id == p->id)
                    {
                        const MoveRect &a = GetActorBounds(p);
                        const MoveRect &b = GetActorBounds(other);
                        int dx, dy;
                        if (horizontal)
                        {
                            dx = delta;
                            dy = 0;
                        }
                        else
                        {
                            dx = 0;
                            dy = delta;
                        }
                        if (OverlapSign(a, b) >= 0)
                        {
                            if (OverlapSign(MoveRect(a, dx, dy), b)<0)
                                canMove = 0;
                        }
                    }
                }
                if (canMove)
                {
                    target = step->a;
                    if (nextPixel == target || ((target-currentPixel)^(target-nextPixel))<0)
                    {
                        *x = target << 16;
                        *v = 0;
                        if (skipCollision || !step->duration)
                        {
                            if (++p->keyIndex >= path->count)
                            {
                                p->keyIndex = 0;
                                if (skipCollision)
                                    p->eventIndex++;
                                refreshKind = 2;
                            }
                            else refreshKind = 1;
                        }
                        else
                        {
                            p->elapsed = 1;
                            refreshKind = 1;
                        }
                    }
                    else *x = nextPosition;
                    p->x = positionX;
                    p->y = positionY;
                    p->dx = velocityX;
                    p->dy = velocityY;
                }
            }
            else if (skipCollision || ++p->elapsed>step->duration)
            {
                p->elapsed = 0;
                if (++p->keyIndex >= path->count)
                {
                    p->keyIndex = 0;
                    if (skipCollision)
                        p->eventIndex++;
                    refreshKind = 2;
                }
                else refreshKind = 1;
                goto notify;
            }
        }
    }
    else if (p->eventIndex+1<list->count && time >= *(u16 *)(phase+1))
    {
        p->keyIndex = 0;
        p->eventIndex++;
        refreshKind = 2;
    }
    if (refreshKind <= 0)
        return;
    notify: _call_via_r2(p, refreshKind, p->vt[15]);
}

// Standing and walking animation changes
// CN 0x0803569C（56 字节）
//
// ANpcEntity 家族的一个「状态字」设置器：先比 +0x44，值相同就直接返回；
// 不同就存进去，然后问一次虚函数（+0x14 指向的对象的 +0x28 槽），
// 只有「+0x22 之前等于旧值、现在不等于新值」时，才把新值交给
// AActorEntity::SetAnim（0x08031F44）去改动画。

struct NpcAnimationVTable
{
    STRUCT_PAD(0x00, 0x28);
    /* +28 */ void * unk_28;
};

struct StandingAnimationView
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ NpcAnimationVTable * unk_14;
    STRUCT_PAD(0x18, 0x22);
    /* +22 */ u16 anim_id;
    STRUCT_PAD(0x24, 0x44);
    /* +44 */ u16 standingAnim;
};

EC bool func_080D30C8(void * obj, void * fn); // bx r1：以 r0 为 this 调 fn
EC void func_08031F44(void * self, u32 anim);  // AActorEntity::SetAnim

EC void NpcEntity_SetAnimationField44(StandingAnimationView * self, u32 value)
{
    u16 old = self->standingAnim;

    if (value == old)
        return;

    self->standingAnim = value;

    if (func_080D30C8(self, self->unk_14->unk_28))
        return;

    if (self->anim_id == old && self->anim_id != value)
        func_08031F44(self, value);
}

// CN 0x080356D4（56 字节）——与 0x0803569C 同构，只有字段偏移不同（+0x46）。

struct WalkingAnimationView
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ NpcAnimationVTable * unk_14;
    STRUCT_PAD(0x18, 0x22);
    /* +22 */ u16 anim_id;
    STRUCT_PAD(0x24, 0x46);
    /* +46 */ u16 walkingAnim;
};

EC void NpcEntity_SetAnimationField46(WalkingAnimationView * self, u32 value)
{
    u16 old = self->walkingAnim;

    if (value == old)
        return;

    self->walkingAnim = value;

    if (func_080D30C8(self, self->unk_14->unk_28))
        return;

    if (self->anim_id == old && self->anim_id != value)
        func_08031F44(self, value);
}

typedef struct
{
  u8 pad0[0x3C];
  NPC_SCHEDULE_FIELDS;
} NpcRouteState;
// 0x0803570C: check route timeout and next event time.
EC i32 NpcEntity_IsRouteAdvanceDue(NpcRouteState *p)
{
    u8 *scheduleSet;
    u8 *schedule;
    int timeout;
    u8 *event;
    u16 *keyCount;
    u8 *route;
    u32 eventIndex;
    u32 clock;
    i32 hour;
    u32 minutes;
    i32 due;
    i32 elapsed;
    u8 *root;
    if (((i32)_call_via_r1(p, *((void **) ((*((u8 **) (((u8 *) p) + 0x14))) + 0x28))) << 24) == 0)
    {
        scheduleSet = *((u8 **) (((u8 *) p) + 0x38));
        if (scheduleSet != 0)
        {
            schedule = *((u8 **) ((*((u8 **) (scheduleSet + 8))) + (p->scheduleIndex * 4)));
            if (schedule != 0)
            {
                eventIndex = p->eventIndex;
                if (eventIndex < (*((u16 *) schedule)))
                {
                    event = (*((u8 **) (schedule + 4))) + (eventIndex * 8);
                    route = *((u8 **) (event + 4));
                    if (route != 0)
                    {
                        root = *((u8 **) p);
                        clock = *((u16 *) (((u8 *) (i32)_call_via_r1(root, *((void **) ((*((u8 **) root)) + 0x144)))) + 0xA));
                        keyCount = (u16 *) (route + 4);
                        hour = ((i32) (((u32) (clock << 27)) >> 27)) - 6;
                        if (hour < 0)
                        {
                            hour += 0x18;
                        }
                        minutes = (hour * 0x3C) + (((u32) (clock << 21)) >> 26);
                        if (((*((i32 *) route)) != 0) && ((*keyCount) != 0))
                        {
                            if (((u32) p->keyIndex) < ((u32) (*keyCount)))
                            {
                                if (((i32) (route[0xB] << 27)) >= 0)
                                {
                                    due = 0;
                                    elapsed = p->elapsed;
                                    timeout = 0x2EE;
                                    if (elapsed >= timeout)
                                    {
                                        due = 1;
                                    }
                                    return due;
                                }
                                goto other;
                            }
                            return 0;
                        }
                        other:
                        due = 0;
                        if ((((i32) (p->eventIndex + 1)) < ((i32) (*((u16 *) schedule)))) && (minutes >= (*((u16 *) (event + 8)))))
                        {
                            due = 1;
                        }
                        return due;
                    }
                }
            }
        }
    }
    return 0;
}

// 0x080357DC: pause a nearby NPC for 120 frames.
EC void func_08032118(void *, i32, i32);
typedef struct __attribute__((packed, aligned(2)))
{
    u32 id:10;
    i32 x:16;
    i32 y:16;
} Pos;

typedef u8 (*PauseGuard)(void*);
typedef void (*RefreshSchedule)(void*, i32);
EC void NpcEntity_TryPauseNearPosition(void *actor, Pos *position)
{
    i32 distance;
    i32 currentX;
    i32 currentY;
    void **vtable;
    if (*(u16*)((u8*)actor+4) != position->id)
        return;
    currentX = *(i16*)((u8*)actor+10);
    distance = position->x-currentX;
    if (distance<0)
        distance = -distance;
    if (distance>151)
        return;
    currentY = *(i16*)((u8*)actor+14);
    distance = position->y-currentY;
    if (distance<0)
        distance = -distance;
    if (distance>111)
        return;
    if ((u8)NpcEntity_IsRouteAdvanceDue((NpcRouteState *)actor))
        return;
    vtable = *(void***)((u8*)actor+20);
    if (((PauseGuard)vtable[10])(actor))
        return;
    func_08032118(actor, 2, 0);
    *((u8*)actor+63) = 120;
    vtable = *(void***)((u8*)actor+20);
    ((RefreshSchedule)vtable[15])(actor, 1);
}

// CN 0x08035874（28 字节）
//
// 谓词：+0x04 == 0x1D 且 +0x0E（有符号 16 位）<= 55。

struct NpcPositionView
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u16 location_map;
    STRUCT_PAD(0x06, 0x0E);
    /* +0E */ i16 pixelY;
};

EC bool NpcEntity_IsOnMap1DAtY55OrAbove(NpcPositionView * self)
{
    bool ret = false;

    if (self->location_map == 0x1D && self->pixelY <= 55)
        ret = true;

    return ret;
}
