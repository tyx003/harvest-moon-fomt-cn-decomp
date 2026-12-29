# AnimalBehaviorVtable68DC

ROM vtable `0x080E68DC` identifies the behavior strategy. Its first slot calls `0x080392F0` and its second calls `0x08039488`. The original class name and the caller-level meanings of the numeric codes remain unconfirmed.

| Address | Function | Evidence |
|---|---|---|
| `0x080392F0` | `AnimalBehaviorVtable68DC_UpdateTimedSocialBehavior` | plays a call then checks a nearby animal and schedules another behavior when the timer expires |
| `0x08039488` | `AnimalBehaviorVtable68DC_GetCodeFromRecordFlag` | returns 3 or 0 according to the record byte at 0x12 |
