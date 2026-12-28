# MovingActorVtable6724

The vtable at `0x080E6724` shares movement and bounds with MovingActorBase. Its offsets `+0x30`, `+0x3C`, and `+0x40` point to the controller factory, placement hook, and idle-action selection in this block. The last two routines are directly called by the idle-action selector. The next vtable (`0x080E66E0`) has corresponding overrides starting at `0x080373D0`; the character identity and original class name are not assumed.

| Address | Function | Evidence |
|---|---|---|
| `0x08037228` | `MovingActorVtable6724_ChooseIdleAction` | selects a weighted idle action and applies facing speed and animation before returning its duration |
| `0x080372D0` | `MovingActorVtable6724_CreateSpriteController` | allocates a 0x8C-byte controller and calls the common constructor with kind 2 and resource 9 |
| `0x080372FC` | `MovingActorVtable6724_RefreshPlacement` | checks calendar conditions and applies a record-derived position and animation or moves to map 0x234 |
| `0x080373AC` | `MovingActorVtable6724_LookupIdleAnimation` | returns a halfword animation ID from the idle animation table |
| `0x080373BC` | `MovingActorVtable6724_GetIdleActionSpeed` | returns 0x8000 for action index 1 and zero otherwise |
