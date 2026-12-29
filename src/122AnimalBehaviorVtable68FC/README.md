# AnimalBehaviorVtable68FC

Both slots of ROM vtable 0x080E68FC are defined here. The first updates the supplied actor; the second returns one. The next update at 0x080390A4 belongs to the separate table 0x080E68EC.

| Address | Function | Evidence |
|---|---|---|
| `0x08038F98` | `AnimalBehaviorVtable68FC_UpdateExitMovement` | steers the actor toward one of two exit points on map 2 and sets map 0x234 at exit |
| `0x080390A0` | `AnimalBehaviorVtable68FC_ReturnTrue` | vtable slot 0x0C returns one |
