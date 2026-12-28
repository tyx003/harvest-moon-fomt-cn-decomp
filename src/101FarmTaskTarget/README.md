# FarmTaskTarget

This contiguous block selects, revalidates, and locates farm task targets. The 8-byte target descriptor encodes its kind in the low nibble of byte 0. Kinds 1–2 use field coordinates, 3–5 use coop or barn slots, and 6–8 use world entity slots. The gameplay meanings of all search modes and entity subtypes remain open.

| Address | Function | Evidence |
|---|---|---|
| `0x08032948` | `FarmTaskTarget_FindNearestAnimalCareTarget` | ranks eligible coop or barn slots and animal-related entities by squared distance |
| `0x08032E88` | `FarmTaskTarget_FindForTaskMode` | scans the 43 by 25 field or dispatches animal-care searches with map fallback |
| `0x08033318` | `FarmTaskTarget_IsStillEligible` | rechecks target kind against current farm cell or slot or entity state |
| `0x08033518` | `FarmTaskTarget_ResolveMapId` | returns the fixed map ID for a farm cell or building slot or reads the live entity map |
| `0x08033594` | `FarmTaskTarget_ReadEntityPosition` | reads X and Y from a world entity slot or returns zero coordinates |
| `0x080335C4` | `FarmTaskTarget_ResolvePosition` | decodes a target as a farm cell center or building slot position or live entity position |

The search at `0x08032E88` calls the animal-care search. The actor update at `0x08033928` resolves and rechecks the resulting descriptor. The scalar threshold helper at `0x08033684` instead feeds the actor decision flow; the constructor at `0x080336BC` starts the corresponding object lifecycle. This grouping does not assert an original class name.
