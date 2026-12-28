# Field map transition

[ChangeMap](FieldMapTransition_ChangeMap.cc) (`0x08019980`) is the field-world map-change callback. It runs entity exit/entry hooks, switches map resources, rebuilds map-local objects, and conditionally refreshes background music and lighting. It is neither a random-map selector nor a clock/daylight helper, and is not directly dispatched by the script VM.
