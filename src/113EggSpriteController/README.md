# EggSpriteController

The EggEntity vtable at `0x080E6884` points to the factory at `0x08037A84`. The separately allocated controller installs `0x080E68B8`, whose `+0x0C` and `+0x10` slots point to the no-op and draw routines. The constructor and no-op remain in one translation unit. The next constructor at `0x08037BAC` instead installs entity vtable `0x080E683C`. Original class name is not known.

| Address | Function | Evidence |
|---|---|---|
| `0x08037A84` | `EggSpriteController_Create` | allocates 0x54 bytes and calls the attached controller constructor |
| `0x08037A9C` | `EggSpriteController_Construct` | installs vtable 0x080E68B8 and initializes sprite resources using the owner |
| `0x08037B04` | `EggSpriteController_NoOpHook` | empty virtual hook at vtable offset 0x0C |
| `0x08037B08` | `EggSpriteController_Draw` | draws at owner-relative coordinates and conditionally uploads sprite data |
