# Record-backed actor sprite controller

[Construct](RecordBackedActorSpriteController_Construct.c) at `0x08032794` initializes the base sprite controller and installs its own vtable at `0x080E5CA4`. The record-backed actor factory at `0x08032748` allocates this controller. Its update and draw entries reuse the base controller routines. The next ROM entry `0x080327C4` instead accesses actor timers and dispatches an update to the controller owned by the actor.
