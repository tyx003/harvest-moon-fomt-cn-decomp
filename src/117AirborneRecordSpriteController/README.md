# AirborneRecordSpriteController

The AirborneRecordEntity factory at `0x080380C8` allocates a `0x48`-byte controller and invokes `0x080382D0`. Vtable `0x080E6828` binds its update and draw overrides at `+0x0C` and `+0x10`. Drawing consults the owner elevation and linked-pose flag. The next constructor at `0x080384D4` calls AEntity directly and installs the distinct vtable `0x080E67C0`. The original class name is not established.

| Address | Function | Evidence |
|---|---|---|
| `0x080382D0` | `AirborneRecordSpriteController_Construct` | installs vtable 0x080E6828 and initializes sprite animation from the owner |
| `0x08038314` | `AirborneRecordSpriteController_Update` | clears the restart latch or advances the animator and marks the sprite dirty |
| `0x08038344` | `AirborneRecordSpriteController_Draw` | draws the sprite with elevation and shadow and uploads dirty sprite data |
