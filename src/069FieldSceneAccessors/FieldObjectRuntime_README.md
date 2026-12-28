# Field object runtime

`FieldObjectRuntime_Construct` is a complex object/resource constructor at ROM address `0x08017348`. It is classified by allocation, resource-bank setup, map/season lookup, and virtual-object initialization; its ABI body is preserved unchanged.

- `0x0801F910`: [Create](FieldObjectRuntime_Create.c) allocates the runtime and its auxiliary object, calls the constructor, and transfers the resulting runtime pointer to the caller. Scene setup and the new-day map rebuild use this factory.
- `0x0801F97C`: [GetSpriteArchiveFC4](FieldObjectRuntime_GetSpriteArchiveFC4.c) returns the embedded archive at runtime offset `+0xFC4` (resource-bank offset `+0xFC0`), initialized from ROM resource `0x084ABF08`. The name identifies the slot without assuming which sprites it contains.
- `0x0801F988`: [GetSpriteArchiveF94](FieldObjectRuntime_GetSpriteArchiveF94.c) returns the archive at `+0xF94`, initialized from ROM resource `0x084AD4D0`.
- `0x0801F994`: [GetSpriteArchiveF64](FieldObjectRuntime_GetSpriteArchiveF64.c) returns the archive at `+0xF64`, initialized from ROM resource `0x084ACE34`.
- [Four adjacent archive getters](FieldObjectRuntime_GetSpriteArchivesF34ToEA4.cc) stay in one linked block. Their runtime slots and the ROM resources used to initialize them are:

  | Function address | Runtime offset | ROM resource |
  | --- | --- | --- |
  | `0x0801F9A0` | `+0xF34` | `0x084ADBDC` |
  | `0x0801F9AC` | `+0xF04` | `0x083ED1BC` |
  | `0x0801F9B8` | `+0xED4` | `0x084A4E14` |
  | `0x0801F9C4` | `+0xEA4` | `0x084A4F3C` |
