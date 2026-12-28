/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation func_08016D38
#include "prelude.h"

typedef struct __attribute__((packed, aligned(2))) Pos { u32 id:10; u16 x:16; u16 y:16; } Pos;
typedef struct __attribute__((packed, aligned(2))) ReadPos { u32 id:10; i32 x:16; i32 y:16; } ReadPos;
typedef struct Rec { Pos pos; u8 direction; } Rec;
void *_call_via_r2(void *, i32, void *);
void _call_via_r1(void *, void *);
void func_080D314C(void *, void *, i32);
void sub_08032130(void *, void *);
void D_0801FC0C(void *, u32, i16, i16);
void D_080A04C8(void *);
void D_0800EEAC(void *, i32);

static inline void set(Pos *position, i32 id, i16 x, i16 y) {
    position->id = id;
    position->x = x;
    position->y = y;
}

/* Move an indexed actor and update the player's related progress when applicable. */
void PlayerUiScriptCommands_ops12E_SetPlayerScriptedAnimation(u8 *host, i32 index, i32 inputId, i32 x, i32 y, i32 direction) {
    i32 id;
    Rec placement;
    Rec *placementPtr;
    Pos position;
    void *actor;
    void *base;
    i32 item;
    u8 *scene;

    scene = *(u8 **)(host + 4);
    id = inputId;
    if (index <= 73) {
        actor = _call_via_r2(*(void **)(scene + 168), index, *(void **)(**(u8 ***)(scene + 168) + 64));
        if (actor) {
            set(&position, id, x, y);
            placementPtr = &placement;
            func_080D314C(placementPtr, &position, 6);
            placementPtr->direction = direction;
            sub_08032130(actor, &placement);
            _call_via_r1(actor, *(void **)(*((u8 **)actor + 5) + 32));
        }
    } else {
        actor = _call_via_r2(*(void **)(scene + 168), index, *(void **)(**(u8 ***)(scene + 168) + 64));
        if (actor) {
            set(&placement.pos, id, x, y);
            D_0801FC0C(actor, ((ReadPos *)&placement)->id, ((ReadPos *)&placement)->x, ((ReadPos *)&placement)->y);
            _call_via_r1(actor, *(void **)(*((u8 **)actor + 5) + 32));
        }
    }
    if (index == 0) {
        if (id == 25)
            D_080A04C8(*(u8 **)(scene + 140) + 7380);
        item = 0;
        if ((u32)(id - 53) <= 254)
            item = id - 52;
        else if ((u32)(id - 309) <= 254)
            item = id - 308;
        if (item > 0)
            D_0800EEAC(*(u8 **)(scene + 140) + 7128, item);
    }
}
