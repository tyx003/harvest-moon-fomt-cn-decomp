# NpcInteractionEffectController

The constructor at `0x080385B4` installs `0x080E67AC`; its update and draw slots point to `0x080386BC` and `0x08038804`. The controller manages effects and lists at `+0x0C` through `+0x14`. Its last confirmed member here is `0x08038E64`. The existing five-function C++ unit is preserved intact: its four trailing helpers have observable behavior but are not asserted to be controller members. `0x08038EC8` instead searches scene entity slots and does not use the controller layout.

| Address | Function | Evidence |
|---|---|---|
| `0x080385B4` | `Construct` | initializes the owner and owned sprite groups and installs vtable 0x080E67AC |
| `0x080386BC` | `Update` | advances sprite animations and effect descent and releases the completed list |
| `0x08038804` | `Draw` | draws the owned sprite groups and queues pending uploads |
| `0x08038B84` | `CreatePrimaryEffect` | allocates a sprite effect and replaces the owned pointer at 0x0C |
| `0x08038C24` | `StartEffectDescent` | sets the primary effect height and enables descent |
| `0x08038C34` | `IsEffectDescentFinished` | checks whether the primary effect descent flag is cleared |
| `0x08038C4C` | `ClearPrimaryEffect` | releases the object owned at 0x0C |
| `0x08038C74` | `BuildSecondaryEffectEntries` | builds and installs a five-entry animation list |
| `0x08038E64` | `HasSecondaryEffectEntries` | tests the owned list pointer at 0x10 |
| `0x08038E70` | `RestartAttachedAnimation` | restarts the animator at 0x30 and updates playback flags; owning type unconfirmed |
| `0x08038E94` | `GetField26` | returns the byte at 0x26; owning type unconfirmed |
| `0x08038E9C` | `SetBoundsFromPosition` | writes four bounds halfwords from X and Y; owning type unconfirmed |
| `0x08038EB0` | `IsRecordValue30` | tests whether the value read from the record at 0x18 equals 30; owning type unconfirmed |
