# HarvestSpriteController

The controller has a separate allocation and vtable 0x080E5D44, whose update and draw slots point into this range. Its timed effect lives at 0x8C–0xD0. The three trailing functions operate on the actor side of the presentation interface; they are not controller methods and stay here as a contiguous tail. The following 0x080349F8 instead looks up a scheduled record by time and is called from multiple later NPC routines.

| Address | Function | Evidence |
|---|---|---|
| `0x080347A8` | `HarvestSpriteController_Construct` | initializes the base controller and installs controller vtable 0x080E5D44 |
| `0x08034834` | `HarvestSpriteController_Update` | ticks base playback and the timed task effect |
| `0x0803487C` | `HarvestSpriteController_Draw` | draws the base sprite and conditionally draws the task effect |
| `0x08034990` | `HarvestSpriteController_StartTaskEffect` | selects a per-sprite animation and sets coordinates and a 60-frame duration |
| `0x080349D4` | `HarvestSpriteActor_GetIndex` | reads the owning actor index byte at 0x30 in the contiguous controller-facing tail |
| `0x080349DC` | `HarvestSpriteActor_GetController` | reads the actor controller pointer at 0x10 in the contiguous controller-facing tail |
| `0x080349E0` | `HarvestSpriteActor_StartIndexedEffect` | forwards the actor index and coordinates to the guarded effect dispatcher |
