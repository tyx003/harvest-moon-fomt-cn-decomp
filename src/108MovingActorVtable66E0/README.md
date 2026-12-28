# MovingActorVtable66E0

The vtable at `0x080E66E0` reuses the MovingActorBase update and bounds functions. Its `+0x30`, `+0x3C`, and `+0x40` overrides are the controller factory, placement refresh, and idle action selector. The selector calls both lookup helpers in this interval. The next selector at `0x0803757C` belongs to vtable `0x080E669C`. Neither the original class name nor actor identity is asserted.

| Address | Function | Evidence |
|---|---|---|
| `0x080373D0` | `MovingActorVtable66E0_ChooseIdleAction` | chooses a weighted idle action from seven entries and applies direction speed and animation |
| `0x08037478` | `MovingActorVtable66E0_CreateSpriteController` | allocates a 0x8C-byte sprite controller with kind 4 and resource 12 |
| `0x080374A8` | `MovingActorVtable66E0_RefreshPlacement` | checks calendar and record state before applying position and animation or sets map 0x234 |
| `0x08037558` | `MovingActorVtable66E0_LookupIdleAnimation` | returns the idle animation ID indexed in table 0x080F0E04 |
| `0x08037568` | `MovingActorVtable66E0_GetIdleActionSpeed` | returns 0x8000 for action index 1 and zero otherwise |
