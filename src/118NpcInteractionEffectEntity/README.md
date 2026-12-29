# NpcInteractionEffectEntity

Field slot `0x5D` allocates this AEntity-derived object, which installs `0x080E67C0`. Its `+0x30` virtual factory creates a separate controller. The script-facing routines in this interval all use the controller pointer at `+0x10`; the adjacent constructor at `0x080385B4` instead installs the controller vtable `0x080E67AC` at `+0x04`. The name describes the observed script role, not a recovered original class name.

| Address | Function | Evidence |
|---|---|---|
| `0x080384D4` | `NpcInteractionEffectEntity_Construct` | constructs field slot 0x5D and saves game state pointer at 0x18 |
| `0x08038534` | `NpcInteractionEffectEntity_CreateEffectController` | allocates the attached 0x18-byte effect controller |
| `0x0803854C` | `NpcInteractionEffectEntity_ShowInteractionEffect` | forwards the script show-effect request to the attached controller |
| `0x0803855C` | `NpcInteractionEffectEntity_StartEffectDescent` | starts the controller effect descent when attached |
| `0x0803856C` | `NpcInteractionEffectEntity_IsEffectDescentFinished` | checks the controller descent flag and defaults to true without a controller |
| `0x08038580` | `NpcInteractionEffectEntity_ClearPrimaryEffect` | clears the controller owned effect at 0x0C |
| `0x08038590` | `NpcInteractionEffectEntity_BuildSecondaryEffectEntries` | asks the controller to build the five-entry effect list |
| `0x080385A0` | `NpcInteractionEffectEntity_HasSecondaryEffectEntries` | tests whether the secondary list exists and defaults to false without a controller |
