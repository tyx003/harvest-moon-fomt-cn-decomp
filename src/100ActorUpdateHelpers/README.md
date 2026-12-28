# Shared actor update helpers

[TickAnimationAndUpdateSprite](ActorEntity_TickAnimationAndUpdateSprite.c) at `0x080327C4` is shared by the base actor and record-backed actor vtables. It decrements or reloads the animation countdown, then calls the attached sprite controller update if one exists. It operates on the actor, not on the preceding derived sprite controller. This is an address-order tail of existing actor code, not a new class.

[WillMainAnimationEndOnNextTick](EntitySpriteController_WillMainAnimationEndOnNextTick.c) at `0x080327EC` checks whether the main sprite animation would reach the end on the next tick without advancing playback. This adjacent helper operates on the sprite controller rather than the actor.

- `0x080327F8`: [IsMainAnimationRunning](EntitySpriteController_IsMainAnimationRunning.c) tests whether the main animator has a nonzero timer and playback speed.
- `0x08032818`: [GetMainSpriteUploadPending](EntitySpriteController_GetMainSpriteUploadPending.c) reads the main sprite's upload flag at `+0x44`.
- `0x08032820`: [SetPriorityMode](EntitySpriteController_SetPriorityMode.c) writes the draw priority mode at `+0x8B`.
- `0x08032828`: [SetField89](EntitySpriteController_SetField89.c) writes `+0x89`; the field's purpose is not confirmed.
- `0x08032830`: [SetShadowMode](EntitySpriteController_SetShadowMode.c) writes the shadow mode at `+0x88`.
- `0x08032838`: [ClearAuxiliaryAnimationMode](EntitySpriteController_ClearAuxiliaryAnimationMode.c) clears the two mode bits at `+0x8A` without changing the other bits.
- `0x08032848`: [SetAuxiliaryAnimation](EntitySpriteController_SetAuxiliaryAnimation.c) - sets auxiliary sequence and resets upload flags and mode.
- `0x08032888`: [SetAuxiliaryOffsetGroup](EntitySpriteController_SetAuxiliaryOffsetGroup.c) - sets upper six bits used to index the draw offset table.
- `0x08032898`: [SetMainAnimation](EntitySpriteController_SetMainAnimation.c) - sets main sequence and resets upload flags.
- `0x080328BC`: [GetAnimationCountdown](AActorEntity_GetAnimationCountdown.c) - reads animation countdown at +0x24.
- `0x080328C0`: [IsAnimationFinished](AActorEntity_IsAnimationFinished.c) - tests whether animation countdown is zero.
- `0x080328D4`: [DefaultNoOpHook](AActorEntity_DefaultNoOpHook.c) - empty shared actor virtual hook; purpose unconfirmed.
- `0x080328D8`: [SetAnimationIfChanged](AActorEntity_SetAnimationIfChanged.c) - calls SetAnim only if animation ID differs.
- `0x080328EC`: [GetAnimationId](AActorEntity_GetAnimationId.c) - reads animation ID at +0x22.
- `0x080328F0`: [GetFacingAnimationId](AActorEntity_GetFacingAnimationId.c) - adds facing to base animation ID.
- `0x080328FC`: [SetFacingIfChanged](AActorEntity_SetFacingIfChanged.c) - calls SetAnimFacing only if facing differs.
- `0x08032914`: [GetFacing](AActorEntity_GetFacing.c) - reads facing at +0x20.
- `0x0803291C`: [GetDepthSortKey](AActorEntity_GetDepthSortKey.c) - subtracts integer Y from 0x8000.
- `0x08032928`: [SetField21](AActorEntity_SetField21.c) - writes actor byte +0x21.
- `0x08032930`: [GetField21](AActorEntity_GetField21.c) - reads actor byte +0x21.
- `0x08032938`: [SetYSpeedQ16](AActorEntity_SetYSpeedQ16.c) - writes Y velocity at +0x1C.
- `0x0803293C`: [GetYSpeedQ16](AActorEntity_GetYSpeedQ16.c) - reads Y velocity at +0x1C.
- `0x08032940`: [SetXSpeedQ16](AActorEntity_SetXSpeedQ16.c) - writes X velocity at +0x18.
- `0x08032944`: [GetXSpeedQ16](AActorEntity_GetXSpeedQ16.c) - reads X velocity at +0x18.
