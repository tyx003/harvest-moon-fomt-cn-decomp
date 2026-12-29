# AnimalBehaviorVtable68EC

ROM vtable `0x080E68EC` identifies the behavior strategy. Its first slot calls `0x080390A4` and its second calls `0x08039C1C`. The original class name and the caller-level meanings of the numeric codes remain unconfirmed.

The second slot is outside this continuous interval. It remains at its original address and will be classified in ROM order; this class is not counted as complete yet.

| Address | Function | Evidence |
|---|---|---|
| `0x080390A4` | `AnimalBehaviorVtable68EC_UpdateFollowTarget` | steers toward a valid target or schedules fallback movement or idle |
