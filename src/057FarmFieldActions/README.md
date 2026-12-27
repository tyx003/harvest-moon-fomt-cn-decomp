# Farm field actions

Address-ordered field routines verified from their callers:

| Address | Classification | Behavior |
|---|---|---|
| `0x0801C480` | `WaterFarmFieldTile` | Applies water to one crop-grid tile, redraws soil/plant graphics, and returns the crop result code. |
| `0x0801CB50` | `TillFarmFieldTile` | Applies the hoe/tilling operation to a tile, including neighboring tile graphics. |
| `0x0801CE98` | `FindForagePickup` | Searches field cells for a requested forage/pickup result and fills an output record. |

These are field action helpers rather than event-script opcode handlers. Their
original address symbols remain as ABI aliases.
