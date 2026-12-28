#ifndef NPC_ENTITY_COMMON_HH
#define NPC_ENTITY_COMMON_HH

#include "prelude.h"

EC void func_08034A80(void * self, void * game, void * npc, u32 kind,
                      const void * schedule, u32 standing, u32 walking, u32 script);
EC void * __builtin_new(u32 size);
// Keep the final bool: the original passes it with a byte store.
EC void * func_08032250(void * obj, void * self, u32 a, u32 b, u32 c, u32 d, u32 e, bool f);

// Each slot needs its own entry points and vtable even when the code is identical.
#define DEFINE_NPC_CONSTRUCTOR(entry, table, schedule, standing, walking, script) \
    extern void * table[];                                                      \
    extern u8 schedule[];                                                       \
    DEFINE_NPC_CONSTRUCTOR_IMPL(entry, table, schedule, standing, walking, script)

// Later slots use literal ROM pointers, including three without a schedule.
#define DEFINE_NPC_CONSTRUCTOR_AT(entry, table, schedule, standing, walking, script) \
    DEFINE_NPC_CONSTRUCTOR_IMPL(entry, (void *)(table), (const void *)(schedule), standing, walking, script)

#define DEFINE_NPC_CONSTRUCTOR_IMPL(entry, table, schedule, standing, walking, script) \
    EC void * entry(void * self, void * game, void * npc, u32 kind)              \
    {                                                                           \
        func_08034A80(self, game, npc, kind, schedule, standing, walking, script); \
        *(void **)((char *)self + 0x14) = table;                                \
        return self;                                                            \
    }

#define DEFINE_NPC_SPRITE_CONTROLLER(entry, variant)                            \
    EC void * entry(void * self)                                                \
    {                                                                           \
        return func_08032250(__builtin_new(0x8C), self, 4, 0x1B, 1, variant, 0, false); \
    }

// Refresh on schedule changes; type-5 controllers also need the initial pose.
EC void func_08034C94(void * self, i32 mode);

#define DEFINE_NPC_SCHEDULE_REFRESH(UPDATE, REFRESH, TYPE) \
    EC void UPDATE(void * self, i32 mode)                  \
    {                                                     \
        func_08034C94(self, mode);                        \
        if (mode > 1)                                     \
            REFRESH((TYPE *)self);                        \
    }

#define DEFINE_NPC_TYPE5_CONTROLLER(CREATE, REFRESH, TYPE) \
    EC void * CREATE(void * self)                          \
    {                                                     \
        REFRESH((TYPE *)self);                            \
        return func_08032250(__builtin_new(0x8C), self, 5, 0x1B, 1, 0, 0, false); \
    }

#endif
