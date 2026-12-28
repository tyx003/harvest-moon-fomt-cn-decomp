# MovingActorVtable6658

Vtable `0x080E6658` reuses the MovingActorBase update and bounds and overrides the controller factory, placement hook and idle action selector at `+0x30`, `+0x3C` and `+0x40`. The selector and placement hook use local lookup helpers. The following `0x080377F0` is an allocation and initialization routine, not another idle-action routine. Original class name and actor identity are unconfirmed.

| Address | Function | Evidence |
|---|---|---|
| `0x080376EC` | `MovingActorVtable6658_ChooseIdleAction` | selects one of three weighted actions and applies facing speed and animation before returning duration |
| `0x0803776C` | `MovingActorVtable6658_CreateSpriteController` | allocates a 0x8C-byte controller with kind 2 and resource 27 |
| `0x08037798` | `MovingActorVtable6658_RefreshPlacement` | loads actor location through 0x080A1424 and applies the first idle animation |
| `0x080377CC` | `MovingActorVtable6658_LookupIdleAnimation` | reads the indexed halfword animation ID from table 0x080F0EA4 |
| `0x080377DC` | `MovingActorVtable6658_GetIdleActionSpeed` | returns 0x8000 for action 1 and zero otherwise |
