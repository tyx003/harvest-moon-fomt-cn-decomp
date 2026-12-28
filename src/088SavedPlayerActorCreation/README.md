# Saved player actor creation

This contiguous block backs the world entity-slot-zero creation path. The factory at `0x0802B680` allocates `0xC8` bytes and calls the derived constructor at `0x08024708`. That constructor calls `0x0802B69C`, which initializes the actor base from the saved farmer location and installs the intermediate vtable at `0x080E5BAC`. The factory and base initializer stay here in ROM order rather than being moved back to the derived constructor directory.

At `0x0802B6D8`, a separate constructor starts from map sentinel `0x234` and installs a different vtable (`0x080E5B5C`). The original class name of the intermediate base is not established.

- [Create](SavedPlayerActorCreation_Create.c)
- [ConstructBaseFromSave](SavedPlayerActorCreation_ConstructBaseFromSave.c)
