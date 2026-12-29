# AnimalBehaviorVtable68CC

ROM vtable `0x080E68CC` identifies the behavior strategy. Its first slot calls `0x0803949C` and its second calls `0x08039634`. The original class name and the caller-level meanings of the numeric codes remain unconfirmed.

| Address | Function | Evidence |
|---|---|---|
| `0x0803949C` | `AnimalBehaviorVtable68CC_UpdateTrackedTargetFacing` | periodically turns toward the tracked animal and schedules a fallback once tracking ends |
| `0x08039634` | `AnimalBehaviorVtable68CC_ReturnCode2` | returns constant 2 |
