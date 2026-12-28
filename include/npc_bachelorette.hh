#ifndef NPC_BACHELORETTE_HH
#define NPC_BACHELORETTE_HH

#include "npc_entity_common.hh"

// Partial layouts for the references used by the five NPC animation selectors.
struct NpcWorldVTableView
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * GetClock;
};

struct NpcWorldView
{
    NpcWorldVTableView * vtable;
};

struct NpcScheduleContextView
{
    /* +00 */ NpcWorldView * game_object;
    /* +04 */ u16 location_map;
    STRUCT_PAD(0x06, 0x34);
    /* +34 */ const u8 * schedule_context; // GameStateSaveImage byte view
};

struct NpcClockView
{
    STRUCT_PAD(0x00, 0x0A);
    /* +0A */ u16 calendar_time;
};

EC u32 func_0809FEC8(const u8 *);
EC u32 func_0809FDBC(const u8 *);
EC u32 func_0809E510();
EC bool func_08035874(void *);
EC void func_0803569C(void *, u32);
EC void func_080356D4(void *, u32);
EC NpcClockView * func_080D30C8(NpcWorldView *, void *);
#define IsChildScheduleOutsideFarmhouse func_080349F8
EC bool IsChildScheduleOutsideFarmhouse(const u8 *, const u16 *);

static inline const u16 * GetNpcCalendarTime(NpcWorldView * world)
{
    return &func_080D30C8(world, world->vtable->GetClock)->calendar_time;
}

// The position/state override changes only the standing animation.
#define DEFINE_BACHELORETTE_ANIMATIONS(ENTRY, SLOT, IDLE, WALK, SPECIAL, ALT_IDLE, ALT_WALK, STATE) \
    EC void ENTRY(NpcScheduleContextView * self) \
    { \
        u32 standing = IDLE; \
        u32 walking = WALK; \
        const u8 * game = self->schedule_context; \
        if (func_0809FEC8(game + 0x1CD4) == SLOT && self->location_map == 0x1D) \
        { \
            if (func_08035874(self) || (STATE) == 1) \
                standing = SPECIAL; \
            else if (func_0809FDBC(game + 0x1CD4) && func_0809E510() <= 59 \
                     && IsChildScheduleOutsideFarmhouse(game, GetNpcCalendarTime(self->game_object))) \
            { \
                standing = ALT_IDLE; \
                walking = ALT_WALK; \
            } \
        } \
        func_0803569C(self, standing); \
        func_080356D4(self, walking); \
    }

#define DEFINE_BACHELORETTE_UPDATES(UPDATE, CREATE, REFRESH) \
    DEFINE_NPC_SCHEDULE_REFRESH(UPDATE, REFRESH, NpcScheduleContextView) \
    DEFINE_NPC_TYPE5_CONTROLLER(CREATE, REFRESH, NpcScheduleContextView)

#endif
