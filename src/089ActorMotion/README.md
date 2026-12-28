# Actor motion

The constructors install the base and derived actor vtables. The subsequent methods share the state byte at `+0x34` and motion record at `+0x38`. The actor virtual factory stays with the actor; its callee at `0x0802BCC0` initializes a separate sprite controller with a vtable at `+4`. The original actor class name and exact gameplay meaning of each state remain unconfirmed.

- `0x0802B6D8`: [ConstructBase](ActorMotion_ConstructBase.c) — initializes the base actor with map sentinel 0x234 and vtable 0x080E5B5C.
- `0x0802B754`: [Construct](ActorMotion_Construct.c) — installs derived vtable 0x080E5A34 and clears motion state.
- `0x0802B7A4`: [CreateSpriteController](ActorMotion_CreateSpriteController.c) — virtual factory allocates 0xD0 and calls constructor 0x0802BCC0.
- `0x0802B7BC`: [Update](ActorMotion_Update.c) — updates active motion and refreshes animation.
- `0x0802B808`: [AdvanceMotionState](ActorMotion_AdvanceMotionState.c) — five-state motion machine integrates hop and dispatches landing.
- `0x0802B9DC`: [SelectAnimation](ActorMotion_SelectAnimation.c) — maps motion state and secondary flag to animation IDs.
- `0x0802BA38`: [SetItemGraphicMotion](ActorMotion_SetItemGraphicMotion.c) — resolves item graphic and initializes motion state.
- `0x0802BAE4`: [SetIndexedGraphicMotion](ActorMotion_SetIndexedGraphicMotion.c) — selects archive by flag and initializes directional graphic motion.
- `0x0802BBFC`: [StartForwardMotion](ActorMotion_StartForwardMotion.cc) — sets facing-dependent velocity and enters state one.
- `0x0802BC90`: [StartAnimationWait](ActorMotion_StartAnimationWait.c) — enters state two to wait for animation completion.
