# ActorEntity

The existing [base actor compilation unit](entity_actor.cc) starts at `0x08031E70` and contains 16 indexed functions through `0x080321A0`. It retains the original C++ symbols and object grouping. Responsibilities include location and facing, animation and sprite refresh, terrain-aware velocity, axis motion setup, and bounds. The adjacent `0x080321C0` is a candidate continuation, not a confirmed boundary.
