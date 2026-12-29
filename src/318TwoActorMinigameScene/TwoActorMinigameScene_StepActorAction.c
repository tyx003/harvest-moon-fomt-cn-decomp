/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

typedef struct WordSlot {u32 value;u8 pad[60];} WordSlot;
typedef union ActorSlots {struct {u8 pad[108];WordSlot a[2];} state;struct {u8 pad[116];WordSlot a[2];} pos;struct {u8 pad[128];WordSlot a[2];} mode;} ActorSlots;
void SoundManager_PlaySongById(void*,i32);
static inline void SetFrame(u8 *q, u16 v) { q[143] = v; }
#define SetState(p, slot, v) (((ActorSlots*)(p))->state.a[slot].value = (v))
static inline void ShowFrame(u8 *p, u8 slot, u32 field) { SetFrame(p + slot * 64, *(u16*)(p + field)); SetState(p, slot, 1); }
static inline void ResetActor(u8 *p, u8 slot, int clr) {
    u8 *q = p + slot * 64;
    u32 z;
    u8 *r = q + 171;
    z = 0;
    if (clr) *r = z;
    q[144] = z;
    ((ActorSlots*)p)->mode.a[slot].value = z;
    q[156] = 1;
    q[154] = z;
    SetFrame(q, p[0xB5E]);
    { u8 v = p[0xB59] + 1; q[145] = v; }
}
/* Per-actor action state machine of the dialog-driven minigame scene (see the
 * per-actor layout note in context.h). Drives one of the scene's two actors:
 * shows the frame from the scene's frame table that matches its action mode (+128)
 * while the mode timer (+144) is inside the mode's duration from the scene config
 * bytes, resets the actor (frame, timer, mode word, flags) when the mode expires,
 * lets mode 4/5 sync the position word with the other actor, and lets mode 3 enter
 * the charging state 5 whose 60-frame counter (+136) ends in song 181. */
void func_080B9278(u8 *scene, u8 slot)
{
    u8 otherSlot;
    u8 *actor;
    otherSlot = slot + 1;
    if (otherSlot > 1) otherSlot = 0;
    {
    u8 *actor = scene + slot * 64;
    if ((u8)(actor[136] - 1) <= 58 && ((ActorSlots*)scene)->state.a[slot].value == 5) {
        actor[136]++;
        if (actor[136] > 59) {
            actor[136] = 0;
            SoundManager_PlaySongById(scene + 0x710, 181);
        }
        return;
    }
    }
    switch (((ActorSlots*)scene)->mode.a[slot].value) {
    case 0:
        {
            u32 z;
            u8 *actor = scene + slot * 64;
            actor[156] = (z = 0) + 1;
            actor[154] = z;
        }
        break;
    case 1:
        actor = scene + slot * 64;
        if (actor[144] < scene[0xB75]) ShowFrame(scene, slot, 0xB60);
        else ResetActor(scene, slot, 0);
        break;
    case 2:
        actor = scene + slot * 64;
        if (actor[144] < scene[0xB74] - 60) ShowFrame(scene, slot, 0xB62);
        else ResetActor(scene, slot, 0);
        break;
    case 3:
        actor = scene + slot * 64;
        if (actor[144] <= 59) {
            SetState(scene, slot, 5);
            actor[136] = 1;
            actor[144] = 60;
        } else if (actor[144] < scene[0xB76]) ShowFrame(scene, slot, 0xB64);
        else ResetActor(scene, slot, 0);
        break;
    case 4:
        actor = scene + slot * 64;
        if (actor[144] <= 59) {
            if (actor[144] == 0) {
                if (((ActorSlots*)scene)->state.a[slot].value <= 1) SetFrame(actor, *(u16*)(scene + 0xB66));
                if (((ActorSlots*)scene)->state.a[slot].value == 2 || ((ActorSlots*)scene)->state.a[slot].value == 4) SetFrame(actor, *(u16*)(scene + 0xB64));
            }
            SetState(scene, slot, 3);
        } else if (actor[144] < scene[0xB74]) {
            if (actor[144] == 60) ((ActorSlots*)scene)->pos.a[slot].value = ((ActorSlots*)scene)->pos.a[otherSlot].value;
            SetState(scene, slot, 1);
        } else {
            ResetActor(scene, slot, 1);
        }
        break;
    case 5:
        actor = scene + slot * 64;
        if (actor[144] <= 29) {
            SetState(scene, slot, 3);
        } else if (actor[144] < scene[0xB77] - 60) {
            if (actor[144] == 30) ((ActorSlots*)scene)->pos.a[slot].value = ((ActorSlots*)scene)->pos.a[otherSlot].value;
            ShowFrame(scene, slot, 0xB68);
        } else {
            ResetActor(scene, slot, 1);
        }
        break;
    }
    {u8 *timer=scene+slot*64+144;*timer=(u8)(*timer+1);}
}
