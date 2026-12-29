#define AnimalBehaviorVtable68DC_UpdateTimedSocialBehavior func_080392F0
#include "prelude.h"

void func_0801FE58(void *, i32);   /* PlaySongOnce(actor, songId) */
i32 func_08038EC8(void *, i32, i32, i32); /* nearest active animal of kind near (x,y); 0x64 = none */
i32 func_0809BA98(void *);         /* GetAnimalAffection(ai): 7-bit value at ai+8 */
void func_0809BAA0(void *, i32);   /* LowerAnimalAffection(ai, delta), clamped 0..100 */
void func_0809BAD8(void *, i32 *); /* schedule handler 1 (idle) with word record at ai+0x10 */
void func_0809BAE4(void *, i32 *); /* schedule handler 2 (walk to target) with 8-byte record */
void func_0809BAF4(void *, i32 *); /* schedule handler 3 (wait/follow) with word record */
u32 func_080AB1C0(i32);            /* random value below the argument */
i32 _call_via_r1(void *, void *); /* indirect call helper: fn(object) */
void *_call_via_r2(void **, i32, void *); /* indirect call helper: fn(scene, id) */

/* Idle-state handler of a wandering animal's AI (actor layout shared with the
 * 08039324 follow / 0803971C approach handlers, driven by UpdateActorEntity).
 * The AI state block at actor+0x34 holds the handler index at +0xC and a
 * packed word at +0x10: while this handler runs it is {u16 timer; u8 started;
 * u8 rememberedTargetId}. Each call ticks the timer down; on expiry the first
 * time it just plays the animal's cry (song 0xAB) and restarts a 36-tick
 * timer. On later expiries it looks up the nearest active animal of the same
 * kind (falling back to the remembered id), and if one stands within 15 px on
 * both axes invokes that animal's callback at +0x80 (a social poke, its +0x60
 * callback being the active test). It then lowers this animal's affection by
 * 4 (clamped at 0; song 0xAA once it reaches 0) and schedules the next
 * behaviour: 70% walk-to-target for 3..10 ticks (handler 2), 30% wait
 * 120..179 ticks (handler 3), or idle 180 ticks (handler 1) when no animal is
 * nearby. */
void AnimalBehaviorVtable68DC_UpdateTimedSocialBehavior(void *unused, void *actor) {
    struct {u32 duration:16, unused0:16; u32 unused1:16, ticks:8, targetId:8;} walkCmd;
    struct {u32 duration:16, mode:8, targetId:8;} waitCmd;
    struct {u32 duration:16, unused0:16;} idleCmd;
    i16 y;
    i16 x;
    i32 dx;
    i32 dy;
    i32 targetY;
    i32 timer;
    i32 targetId;
    i32 kind;
    i32 nextTargetId;
    void **scene;
    void *ai;
    void *target;
    void *aiAgain;
    void *stateWord;

    ai = *(void **)((u8 *)actor + 0x34);
    stateWord = ai + 0x10;
    timer = *(u16 *)((u8 *)ai + 0x10);
    if (timer != 0) {
        timer = timer - 1;
        if (timer != 0) {
            goto store_timer;
        }
    }
    if (*(u8 *)((u8 *)stateWord + 2) == 0) {
        goto first_expiry;
    }
    scene = *(void ***)((u8 *)actor + 0);
    kind = *(u16 *)((u8 *)actor + 4);
    x = *(i16 *)((u8 *)actor + 0xA);
    y = *(i16 *)((u8 *)actor + 0xE);
    targetId = func_08038EC8(scene, kind, x, y);
    if (targetId == 0x64) {
        targetId = *(u8 *)((u8 *)stateWord + 3);
    }
    target = _call_via_r2(scene, targetId, *(void **)((u8 *)*scene + 0x40));
    if ((target != NULL) && (*(u16 *)((u8 *)target + 4) == kind) && ((_call_via_r1(target, *(void **)((u8 *)*(void **)((u8 *)target + 0x14) + 0x60)) << 0x18) != 0)) {
        dx = *(i16 *)((u8 *)target + 0xA);
        targetY = *(i16 *)((u8 *)target + 0xE);
        dx -= x;
        if (dx < 0) {
            dx = 0 - dx;
        }
        if (dx <= 0xF) {
            dy = targetY - y;
            if (dy < 0) {
                dy = 0 - dy;
            }
            if (dy <= 0xF) {
                _call_via_r1(target, *(void **)((u8 *)*(void **)((u8 *)target + 0x14) + 0x80));
            }
        }
    }
    func_0809BAA0(ai, 4);
    aiAgain = *(void **)((u8 *)actor + 0x34);
    nextTargetId = 0x64;
    if (func_0809BA98(aiAgain) != 0) {
        nextTargetId = func_08038EC8(*(void ***)((u8 *)actor + 0), *(u16 *)((u8 *)actor + 4), *(i16 *)((u8 *)actor + 0xA), *(i16 *)((u8 *)actor + 0xE));
    } else {
        func_0801FE58(actor, 0xAA);
    }
    if (nextTargetId != 0x64) {
        if (func_080AB1C0(0x64) <= 0x45U) {
            walkCmd.duration = 0;
            walkCmd.ticks = func_080AB1C0(8) + 3; walkCmd.targetId = nextTargetId;
            func_0809BAE4(aiAgain, (i32 *)&walkCmd);
            return;
        }
        waitCmd.duration = func_080AB1C0(0x3C) + 0x78; waitCmd.mode = 0; waitCmd.targetId = nextTargetId;
        func_0809BAF4(aiAgain, (i32 *)&waitCmd);
        return;
    }
    idleCmd.duration = 0xB4;
    func_0809BAD8(aiAgain, (i32 *)&idleCmd);
    return;
first_expiry:
    timer = 0x24;
    *(u8 *)((u8 *)stateWord + 2) = 1;
    func_0801FE58(actor, 0xAB);
store_timer:
    *(u16 *)((u8 *)stateWord + 0) = timer;
}
