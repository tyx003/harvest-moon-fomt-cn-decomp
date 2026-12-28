# PlayerSpriteController

The constructor installs CN vtable `0x080E5B48` at `+4`; the associated update and draw routines share the held sprite at `+0x8C` and footprint list at `+0xCC`. The next function (`0x0802B680`) instead allocates a saved actor and calls its constructor at `0x08024708`.

- `0x0802AFF4`: [Construct](PlayerSpriteController_Construct.c) — base controller and distinct CN vtable 080E5B48 plus six footprint slots.
- `0x0802B148`: [Update](PlayerSpriteController_Update.c) — base sprite update and held sprite plus footprint animation ticks.
- `0x0802B200`: [AddFootprint](PlayerSpriteController_AddFootprint.c) — position and facing select alternating animations in six-slot ring.
- `0x0802B2B0`: [Draw](PlayerSpriteController_Draw.c) — draws held sprite and footprints with base actor and palette updates.
