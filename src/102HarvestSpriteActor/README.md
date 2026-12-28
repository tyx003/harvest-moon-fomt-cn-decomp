# HarvestSpriteActor

The field factory allocates 0x44 bytes and constructs seven instances. Actor vtable 0x080E5D08 contains the destructor, update, and sprite-controller factory. Fields 0x30/0x34/0x38/0x3C link the sprite index, task state, target slots and farm data; task execution calls HarvestSpriteAddTaskExp. The first two scalar helpers are used by the actor retry and pursuit paths, not by the target descriptor module. The exact purpose of the vtable hook at 0x080338A4 remains open.

| Address | Function | Evidence |
|---|---|---|
| `0x08033684` | `HarvestSpriteActor_TestTaskRetryThreshold` | compares a bounded random roll against the input plus 256 before task retry |
| `0x080336A8` | `HarvestSpriteActor_ComputeTaskMoveSpeed` | scales task experience into the movement speed used by target pursuit |
| `0x080336BC` | `HarvestSpriteActor_Construct` | initializes per-sprite task data and installs actor vtable 0x080E5D08 |
| `0x080337C0` | `HarvestSpriteActor_Destroy` | saves the actor location and restores the base vtable before optional deallocation |
| `0x08033814` | `HarvestSpriteActor_CreateSpriteController` | allocates 0xD4 bytes and initializes the matching sprite controller |
| `0x08033878` | `HarvestSpriteActor_ClearFlag06AndQueueRefresh` | clears byte 0x06 and marks animation refresh and clears search latch |
| `0x08033890` | `HarvestSpriteActor_GetIndexedConfigValue` | reads the per-sprite halfword from 0x080F1520 |
| `0x080338A4` | `HarvestSpriteActor_Unknown_080338A4` | actor vtable hook calls a base routine then updates the state record at 0x34; exact role unconfirmed |
| `0x080338B8` | `HarvestSpriteActor_HasNoAvailableTaskTarget` | returns true only if neither the current entry nor a fresh search gives a target |
| `0x08033910` | `HarvestSpriteActor_ClearTaskSearchLatch` | clears 0x41 which otherwise suppresses target search |
| `0x08033918` | `HarvestSpriteActor_StartTaskEffectIfAttached` | forwards the effect request when the controller pointer is nonzero |
| `0x08033928` | `HarvestSpriteActor_Update` | advances six task states and integrates velocity before ticking the controller |
| `0x08033F14` | `HarvestSpriteActor_ApplyMotionMode` | updates animation and facing then sets velocity and motion mode |
| `0x08033FDC` | `HarvestSpriteActor_LookupModeAnimation` | reads one of five animation identifiers for the sprite index |
| `0x08033FF4` | `HarvestSpriteActor_TryAssignTaskTarget` | finds and stores a target or latches a failed search |
| `0x0803406C` | `HarvestSpriteActor_RetryTaskOrIdle` | tries another target probabilistically or initializes an idle timer |
| `0x08034100` | `HarvestSpriteActor_TryExecuteTaskTarget` | revalidates the assigned target and dispatches its action and task experience |
| `0x080346D4` | `HarvestSpriteActor_TryLeaveWorkByTime` | checks the late-day cutoff and clears the assignment before starting departure |
