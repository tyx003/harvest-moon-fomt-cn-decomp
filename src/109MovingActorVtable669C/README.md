# MovingActorVtable669C

Vtable `0x080E669C` points to the controller factory, placement hook and idle-action selector at `+0x30`, `+0x3C` and `+0x40`. The idle selector calls both local lookup helpers; the placement hook also uses the animation lookup. The following routine at `0x080376EC` instead uses a three-entry action table and distinct helpers. The original class name and actor identity remain unconfirmed.

| Address | Function | Evidence |
|---|---|---|
| `0x0803757C` | `MovingActorVtable669C_ChooseIdleAction` | chooses a weighted action from thirteen entries and applies facing speed and animation |
| `0x08037620` | `MovingActorVtable669C_CreateSpriteController` | constructs a 0x8C-byte controller with kind 2 and resource 27 |
| `0x0803764C` | `MovingActorVtable669C_RefreshPlacement` | reads the location into an eight-byte buffer and sets the location and default idle animation |
| `0x08037680` | `MovingActorVtable669C_LookupIdleAnimation` | looks up an animation ID in table 0x080F0E7C |
| `0x08037690` | `MovingActorVtable669C_GetIdleActionSpeed` | maps action 1 to 0x8000 and 2 or 11 to 0x10000 and otherwise returns zero |
