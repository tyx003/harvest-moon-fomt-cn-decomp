#ifndef FARMER_HH
#define FARMER_HH

#include "prelude.h"

#include "utility/fixed_str.hh"
#include "unknown_types.hh" // GameDate
#include "actor.hh"
#include "item.hh"
#include "held_item.hh"
#include "rucksack.hh"

struct Farmer
{
    struct ToolLevel
    {
        enum
        {
            LEVEL_0,
            LEVEL_1,
            LEVEL_2,
            LEVEL_3,
            LEVEL_4,
            LEVEL_5,
        };

        ToolLevel();

        u32 unk_000 : 16;
        u32 unk_010 : 3;
        u32 unk_013 : 3;
    };

    enum
    {
        MAX_COUNT_STEPS = 1000000000
    };

    Farmer(char const * arg_1, GameDate const & arg_2);

    FixedStr<12> unk_00; /* name? */
    FixedStr<12> unk_10;
    GameDate unk_20; /* birthday */
    ActorLocation location;
    ToolLevel unk_2C[6]; /* tool level */
    u32 num_power_berries : 4;
    bool unk_44_04 : 1; /* ate_mysterious_berry? */
    bool unk_44_05 : 1;
    bool unk_44_06 : 1;
    u32 stamina : 8;
    u32 unk_44_0F : 8; /* fatigue? */
    u32 unk_44_17 : 8;
    u32 step_count : 30;
    u32 unk_48_1D : 3;
    u32 unk_4C_00 : 7;
    u32 unk_4C_07 : 8;
    u32 unk_4C_0F : 30;
    u32 unk_50_0D : 3;
    HeldItem unk_54;  /* held item? */
    ToolStack unk_5C; /* held tool? */
    Rucksack rucksack;
};

/* Farmer methods */
EC char const * func_0800E4C0(Farmer const & self);
EC char const * func_0800E4C4(Farmer const & self);
EC GameDate func_0800E4C8(Farmer const & self);
EC unsigned int func_0800E4D0(Farmer const & self);
EC unsigned int func_0800E4DC(Farmer const & self);
EC bool func_0800E4E4(Farmer const & self);
EC unsigned int func_0800E4FC(Farmer const & self);
EC unsigned int func_0800E510(Farmer const & self);
EC bool func_0800E51C(Farmer const & self);
EC Farmer::ToolLevel const & func_0800E528(Farmer const & self, unsigned int idx);
EC Tool func_0800E530(Farmer const & self, Tool tool);
EC ActorLocation func_0800E904(Farmer const & self);
EC bool func_0800E914(Farmer const & self);
EC bool func_0800E920(Farmer const & self);
EC unsigned int func_0800E92C(Farmer const & self);
EC unsigned int func_0800E938(Farmer const & self);
EC unsigned int func_0800E950(Farmer const & self);
EC unsigned int func_0800E95C(Farmer const & self);
EC unsigned int func_0800E968(Farmer const & self);
EC unsigned int func_0800E980(Farmer const & self);
EC void func_0800E988(Farmer & self, char const * arg_1);
EC void func_0800E9C4(Farmer & self, int increase);
EC void func_0800EA18(Farmer & self, int decrease);
EC void func_0800EA24(Farmer & self);
EC void func_0800EA48(Farmer & self, int arg_1);
EC void func_0800EAB4(Farmer & self, int decrease);
EC void func_0800EAC0(Farmer & self);
EC void func_0800EAD0(Farmer & self);
EC void func_0800EADC(Farmer & self);
EC Farmer::ToolLevel & func_0800EB0C(Farmer & self, int idx);
EC void func_0800EB14(Farmer & self, ActorLocation const & location);
EC unsigned int func_0800EB1C(Farmer & self);
EC unsigned int func_0800EBA4(Farmer & self);
EC unsigned int func_0800EC2C(Farmer & self);
EC unsigned int func_0800EC90(Farmer & self);
EC void func_0800ECF4(Farmer & self);
EC void func_0800ED00(Farmer & self);
EC void func_0800ED0C(Farmer & self);
EC void func_0800ED1C(Farmer & self, unsigned int arg_1);
EC void func_0800ED34(Farmer & self, int arg_1);
EC void func_0800ED6C(Farmer & self);
EC bool func_0800EE0C(Farmer & self);
EC void func_0800EE40(Farmer & self);
EC bool func_0800EEAC(Farmer & self, unsigned int arg_1);
EC void func_0800EED8(Farmer & self);

/* Farmer::ToolLevel methods */
EC unsigned int func_0800EF48(Farmer::ToolLevel const & self);
EC unsigned int func_0800EF4C(Farmer::ToolLevel const & self);
EC bool func_0800EF54(Farmer::ToolLevel const & self);
EC void func_0800EF68(Farmer::ToolLevel & self, int arg_1);
EC void func_0800EF94(Farmer::ToolLevel & self, unsigned int arg_1);
EC void func_0800EFB8(Farmer::ToolLevel & self);

#endif // FARMER_HH
