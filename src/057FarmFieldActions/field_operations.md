# Farm field operations

| ROM address | Classification | Observed behavior |
|---|---|---|
| `0x0801C230` | `ApplyFarmFieldToolAction` | Validates a field tool action, updates the field cell, and invokes the matching tile effect. |
| `0x0801C2E4` | `CreateFarmFieldEffect` | Builds a packed field-effect record and creates/replaces the corresponding visual object. |
| `0x0801C430` | `ClearFarmFieldEffect` | Clears a field-effect record and destroys its associated visual object. |
| `0x0801C944` | `TryPickForageAtFieldPosition` | Resolves a forage target, checks eligibility, and produces the pickup command/result. |

These functions are provisionally classified with the crop-tile helpers in
this module; they are not registered as direct VM opcodes in the dispatcher.
