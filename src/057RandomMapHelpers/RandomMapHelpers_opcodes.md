# Random map helper routines

This directory groups four address-named routines around the random-map
selector at `0x0803A8B8`. They are not direct event-script opcode handlers.

| ROM address | Classification | Behavior |
|---|---|---|
| `0x08019CCC` | `IsRandomMapAvailable` | Rejects the current map when it is indoor, or when a non-winter random-map candidate is unavailable. |
| `0x08019D10` | `GetRandomMapPixelWidth` | Selects a map using season and world-state inputs, then returns header width in pixels (`tiles * 8`). |
| `0x08019D7C` | `GetRandomMapPixelHeight` | Same selector, returning header height in pixels (`tiles * 8`). |
| `0x08019DE8` | `GetRandomMapResult` | Fills an output record with selected map dimensions and metadata; special map ID 2 uses a fixed result. |
