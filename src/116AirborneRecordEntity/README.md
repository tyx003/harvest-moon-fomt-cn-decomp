# AirborneRecordEntity

Field slot 0x4B creates a 0x2C-byte entity backed by the saved location at game-state +0x1CCC. Vtable 0x080E67F4 ties the destructor, bounds, flight update hooks and controller factory to this type. The remaining functions operate on its elevation, active-flight flag or linked animation. The next constructor at 0x080382D0 installs controller vtable 0x080E6828 at +0x04 instead. Original class name is not established.

| Address | Function | Evidence |
|---|---|---|
| `0x08037DBC` | `AirborneRecordEntity_Construct` | initializes from a persistent location and installs vtable 0x080E67F4 |
| `0x08037E2C` | `AirborneRecordEntity_Destroy` | writes location back and releases the attached controller |
| `0x08037E80` | `AirborneRecordEntity_Launch` | stores the direction and initializes elevation and vertical velocity |
| `0x08037E9C` | `AirborneRecordEntity_IsAirborne` | reads the active-flight byte at 0x25 |
| `0x08037EA4` | `AirborneRecordEntity_AdvanceFlight` | integrates gravity and checks collision edges and landing tile |
| `0x08038094` | `AirborneRecordEntity_Update` | ticks the attached controller before advancing flight |
| `0x080380B4` | `AirborneRecordEntity_AdvanceFlightAfterBaseHook` | runs the inherited hook before advancing flight |
| `0x080380C8` | `AirborneRecordEntity_CreateSpriteController` | allocates 0x48 bytes and calls the controller constructor |
| `0x080380E0` | `AirborneRecordEntity_GetBounds` | builds the bounds rectangle from the entity position |
| `0x08038100` | `AirborneRecordEntity_GetElevation` | reads the signed upper halfword of the elevation accumulator |
| `0x08038108` | `AirborneRecordEntity_SetLinkedPose` | sets position and pose flag then applies the linked animation and facing |
| `0x0803812C` | `AirborneRecordEntity_ApplyLinkedAnimation` | maps source animation and facing to controller animation |
| `0x08038290` | `AirborneRecordEntity_ResetLinkedPose` | restores default animation 0x31 and clears the linked pose flag |
