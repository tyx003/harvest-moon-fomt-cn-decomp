# NpcScheduleQuery

`0x080349F8` selects a schedule from `D_080F221C` through the supplied object callback. It converts the packed time to minutes relative to 06:00, then takes the last key not later than the query using the upper-bound helper `0x080D7684`. It returns false for missing schedules or records, and otherwise tests the selected record's low ten bits against 29. The gameplay meaning of code 29 is not established.

This is a standalone lookup: it has no `ANpcEntity` instance fields and is called by several later NPC routines. The adjacent `ANpcEntity` constructor at `0x08034A80` begins an object lifecycle and does not call this lookup. The preceding Harvest Sprite presentation tail uses a different object layout and data.
