# EggEntity

At `0x08037A58` the field egg-slot factory constructs a 0x18-byte entity, calling the AEntity constructor and installing vtable `0x080E6884`. Its bounds slot points to `0x08037A70`, which returns a point rectangle at `(X, Y + 1)`. Both functions remain in one C++ translation unit. Vtable `+0x30` points to `0x08037A84`, the factory for a separate 0x54-byte attached object whose constructor installs `0x080E68B8`. That object is outside this interval. The original class name is not known.
