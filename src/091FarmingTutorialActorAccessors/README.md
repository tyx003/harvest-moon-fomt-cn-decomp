# Farming tutorial actor accessor

[IsMotionActive](FarmingTutorialActor_IsMotionActive.c) at `0x0802C068` returns the actor motion-active byte at `+0x54`. Its entry is in the actor vtable, not the preceding sprite controller. This is an isolated ROM-order tail of the earlier actor class, not a new class; the next function `0x0802C070` is an empty hook called by the saved player actor constructor.
