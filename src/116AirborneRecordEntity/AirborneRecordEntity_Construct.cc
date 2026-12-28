#define AirborneRecordEntity_Construct func_08037DBC
#include "prelude.h"
#include "entity.hh"
#include "unknown_types.hh"

// 0x08037DBC  112 bytes -- ctor (class with vtable 0x080E67F4)
EC void func_0801FB0C(void * self, GameObject * go, Location const & loc) asm("__7AEntityP10GameObjectRC8Location");
EC bool func_080201F4(void * entity);
EC void func_08038108(void * entity, i32 x, i32 y, u32 anim, u32 facing);

struct Unk_08037DBC
{
    STRUCT_PAD(0x00, 0x04);
    /* +04 */ u16 location_map;
    STRUCT_PAD(0x06, 0x14);
    /* +14 */ void * vtable;
    /* +18 */ void * unk_18;
    /* +1C */ u32 unk_1C;
    STRUCT_PAD(0x20, 0x25);
    /* +25 */ u8 unk_25;
    /* +26 */ u8 unk_26;
    STRUCT_PAD(0x27, 0x28);
    /* +28 */ u16 unk_28;
};

EC void * AirborneRecordEntity_Construct(Unk_08037DBC * self, GameObject * game_object, void * arg)
{
    func_0801FB0C(self, game_object, *(Location const *)arg);

    self->vtable = (void *)0x080E67F4;
    self->unk_18 = arg;
    self->unk_1C = 0;
    self->unk_25 = 0;
    self->unk_26 = 0;
    self->unk_28 = 0x31;

    void * entity = game_object->GetEntity(0x2B);

    if (entity != nullptr)
    {
        if (*(u16 *)((char *)entity + 4) == self->location_map)
        {
            if (func_080201F4(entity))
            {
                func_08038108(self, *(i32 *)((char *)entity + 8), *(i32 *)((char *)entity + 0xC),
                              *(u16 *)((char *)entity + 0x22), *(u8 *)((char *)entity + 0x20));
            }
        }
    }

    return self;
}
