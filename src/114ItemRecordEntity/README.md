# ItemRecordEntity

The field factory passes the same game-state record at `+0x1CA0` initialized by the ItemRecords constructor. This entity stores it at `+0x18` and writes its position back on destruction. Vtable `0x080E683C` connects its destructor, bounds routine and controller factory. The controller factory belongs to the owner via its virtual slot; the next routine at `0x08037C84` starts the separately allocated controller and installs `0x080E6870`. Original class name and precise gameplay identity are not established.

| Address | Function | Evidence |
|---|---|---|
| `0x08037BAC` | `ItemRecordEntity_Construct` | initializes AEntity from the item record and stores the record pointer at 0x18 |
| `0x08037BDC` | `ItemRecordEntity_Destroy` | writes location back to the record and releases the attached controller |
| `0x08037C30` | `ItemRecordEntity_CreateSpriteController` | vtable slot 0x30 allocates 0x58 bytes and calls the separate controller constructor |
| `0x08037C48` | `ItemRecordEntity_AppendRecordByte` | appends the supplied byte to the linked item record and notifies the attached controller |
| `0x08037C64` | `ItemRecordEntity_GetBounds` | vtable slot 0x0C builds a rectangle from the entity position |
