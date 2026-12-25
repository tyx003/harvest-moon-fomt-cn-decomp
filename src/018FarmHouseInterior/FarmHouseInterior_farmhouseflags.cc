#include "furniture.hh"

Unk_0800BC58::Unk_0800BC58() {}

void Unk_0800BC58::method_0800BCB0(u32 event_id)
{
    u32 index = event_id - 0x4D;

    pending_events.Set(index);
}

void Unk_0800BC58::method_0800BCD0(u32 event_id)
{
    u32 index = event_id - 0x4D;

    pending_events.Clear(index);
    processed_events.Set(index);
}

bool Unk_0800BC58::method_0800BD14(u32 event_id) const
{
    u32 index = event_id - 0x4D;

    return pending_events.Test(index);
}

bool Unk_0800BC58::method_0800BD40(u32 event_id) const
{
    u32 index = event_id - 0x4D;

    return processed_events.Test(index);
}

u32 Unk_0800BC58::method_0800BD6C() const
{
    return pending_events.Count();
}

u32 Unk_0800BC58::method_0800BDEC() const
{
    return processed_events.Count();
}

EC void func_0800BC38() ALIAS(__12Unk_0800BC58);
EC void func_0800BC90() ALIAS(method_0800BCB0__12Unk_0800BC58Ui);
EC void func_0800BCB0() ALIAS(method_0800BCD0__12Unk_0800BC58Ui);
EC void func_0800BCF4() ALIAS(method_0800BD14__C12Unk_0800BC58Ui);
EC void func_0800BD20() ALIAS(method_0800BD40__C12Unk_0800BC58Ui);
EC void func_0800BD4C() ALIAS(method_0800BD6C__C12Unk_0800BC58);
EC void func_0800BDCC() ALIAS(method_0800BDEC__C12Unk_0800BC58);
