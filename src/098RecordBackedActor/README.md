# Record-backed actor

World entity slots 0x46 through 0x49 construct this 0x34-byte actor from 12-byte records. The actor installs vtable `0x080E5C68` and keeps a pointer to its record; the destructor writes back its location and animation. The original class name and the role of record field `+0xA` remain unconfirmed. The next entry `0x08032794` constructs a separate sprite controller.

- `0x080326C8`: [Construct](RecordBackedActor_Construct.c) - initializes the base actor and retains the record at offset 0x30.
- `0x080326F0`: [Destroy](RecordBackedActor_Destroy.c) - writes location and animation back to the record before releasing owned sprite and optional actor storage.
- `0x08032748`: [CreateSpriteController](RecordBackedActor_CreateSpriteController.c) - allocates 0x8C bytes and calls the companion controller constructor at 0x08032794.
- `0x08032760`: [GetRecordField0A](RecordBackedActor_GetRecordField0A.c) - reads the record halfword at offset 0xA; purpose unconfirmed.
- `0x08032768`: [SetRecordField0A](RecordBackedActor_SetRecordField0A.c) - writes the record halfword at offset 0xA; purpose unconfirmed.
- `0x08032770`: [GetBounds](RecordBackedActor_GetBounds.c) - builds the actor bounds using offsets -7 -10 +7 +4.
