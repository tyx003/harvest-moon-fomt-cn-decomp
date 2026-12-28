# MovingActorBase

Direct AActorEntity subclass with vtable `0x080E6768`. The constructor stores the Actor record and initializes movement state, and the destructor writes the position back. The vtable links the update, bounds and lifecycle hooks to this block. Several later actor constructors call this constructor. At `0x08037228` the next routine selects idle behavior from a family-specific table and uses the shared velocity setter; it is not a slot in this base vtable. The original source-level class name remains unknown.

| Address | Function | Evidence |
|---|---|---|
| `0x08036D9C` | `MovingActorBase_Construct` | initializes the AActorEntity base and installs vtable 0x080E6768 |
| `0x08036DDC` | `MovingActorBase_Destroy` | writes location back to the Actor record and releases the owned controller |
| `0x08036E2C` | `MovingActorBase_SetSpeedAlongFacing` | sets signed axis velocity using the facing byte |
| `0x08036E6C` | `MovingActorBase_IsControllerPlaybackFinished` | tests controller playback state and returns true with no controller |
| `0x08036EAC` | `MovingActorBase_ApplyClampedMotion` | integrates velocity with directional bounds |
| `0x08036FD8` | `MovingActorBase_SetMovementBounds` | copies the rectangle into the actor at 0x34 |
| `0x08036FE4` | `MovingActorBase_ClearMovementBounds` | resets the rectangle at 0x34 |
| `0x08037000` | `MovingActorBase_Update` | evaluates movement and collision bounds and advances timers and attached controller |
| `0x080371C4` | `MovingActorBase_GetField3C` | reads the halfword initialized by the constructor at 0x3C |
| `0x080371C8` | `MovingActorBase_ResetMotionCountdown` | conditionally calls the initialization hook and clears the countdown before calling the base hook |
| `0x080371F0` | `MovingActorBase_ClearFlag40AfterBaseHook` | calls the base hook and clears byte 0x40 |
| `0x08037204` | `MovingActorBase_GetBounds` | returns the actor rectangle from signed X and Y |
