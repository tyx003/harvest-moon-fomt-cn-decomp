# Field scene runtime

The [main scene update](FieldSceneRuntime_MainUpdate.c) ticks the world clock during normal play.

- `0x0801E834`: [AdvanceClockTo](FieldSceneRuntime_AdvanceClockTo.c) advances the clock until the requested hour and minute. It updates separate entity groups on sub-minute ticks and minute boundaries, restores the prior suspension state, refreshes outdoor palettes, and refreshes background music when active and not overridden by an event.
