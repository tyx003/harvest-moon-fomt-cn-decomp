# MovingActorConstruction

Contiguous construction tail of the four MovingActor subclasses. The first four routines allocate and initialize a subclass; the last four initialize caller-provided storage. The two passes visit the same four vtables in opposite order: `0x080E6724`, `0x080E66E0`, `0x080E669C`, and `0x080E6658`. The first two factories use the linker aliases `D_080E7330` and `D_080E72EC`. This directory groups the contiguous tail, not an additional class or a confirmed original translation unit.

At `0x08037A58` a different constructor calls AEntity directly and installs `0x080E6884`; this is outside the MovingActor subclass block.

| Address | Function | Evidence |
|---|---|---|
| `0x080377F0` | `MovingActorConstruction_CreateVtable6724` | allocates 0x48 bytes and initializes subtype and movement bounds |
| `0x08037864` | `MovingActorConstruction_CreateVtable66E0` | allocates 0x48 bytes and initializes subtype and movement bounds |
| `0x080378DC` | `MovingActorConstruction_CreateVtable669C` | allocates 0x44 bytes and installs vtable 0x080E669C |
| `0x08037914` | `MovingActorConstruction_CreateVtable6658` | allocates 0x44 bytes and installs vtable 0x080E6658 |
| `0x0803794C` | `MovingActorConstruction_ConstructVtable6658` | initializes caller-provided storage for vtable 0x080E6658 |
| `0x08037974` | `MovingActorConstruction_ConstructVtable669C` | initializes caller-provided storage for vtable 0x080E669C |
| `0x0803799C` | `MovingActorConstruction_ConstructVtable66E0` | installs vtable 0x080E66E0 and sets subtype and movement bounds |
| `0x080379FC` | `MovingActorConstruction_ConstructVtable6724` | installs vtable 0x080E6724 and sets subtype and movement bounds |
