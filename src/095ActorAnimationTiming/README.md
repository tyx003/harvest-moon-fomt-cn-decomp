# Actor animation timing

[GetDuration](ActorAnimationTiming_GetDuration.c) at `0x08031E24` takes the animation archive and an animation ID, obtains the frame range, and sums the frame durations (zero for no frames). The following AActorEntity code uses it to initialize the animation timer. This entry is kept separate from the player accessors because it takes an archive rather than a player object, and from the adjacent actor class because it is an archive helper.
