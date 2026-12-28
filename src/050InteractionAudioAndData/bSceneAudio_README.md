# Scene audio

These functions operate on the scene BGM player at `scene + 0xBC`, not on NPC interaction records or player UI.

| ROM address | Entry | Behavior |
|---|---|---|
| `0x080164EC` | [StartWorldBackgroundMusic](SceneAudio_StartWorldBackgroundMusic.c) | Gets the world default BGM ID and starts playback if the sequence changed or the player is paused. No direct VM opcode found. |
| `0x08016518` | [FadeOutBackgroundMusic](SceneAudio_FadeOutBackgroundMusic.c) | Opcode `0x1D` requests a fade at speed `5` only if the scene BGM player is active. |
| `0x08016560` | [IsBackgroundMusicActive](SceneAudio_IsBackgroundMusicActive.c) | Shared by field runtime; queries whether the scene BGM player is active. |
| `0x0801D750` | [GetWorldBgmSequence](SceneAudio_GetWorldBgmSequence.c) | Selects the world BGM sequence from weather; map; time; season and the record-player override. |
| `0x0801D8EC` | [RefreshWorldBackgroundMusic](SceneAudio_RefreshWorldBackgroundMusic.c) | Selects the world BGM through the virtual callback and plays it with map- and state-dependent parameters. |

This is a semantic group, not a contiguous ROM interval. The intervening `0x08016540` belongs to [050](../050NpcInteractionCommands/NpcInteractionCommands_ops11B_GetNpcInteractionData.c): opcode `0x11B` reads interaction data for dialogue text, not BGM.

- `0x0801DB18`: [RemoveRecordPlayerAlbum](SceneAudio_RemoveRecordPlayerAlbum.c). Updates the map overlay; removes the record-player album; refreshes world BGM and returns the removed article ID.

- `0x0801DBE8`: [SetRecordPlayerAlbum](SceneAudio_SetRecordPlayerAlbum.c). Sets the record-player album from an article ID; updates map graphics and BGM and returns the previous album article ID.
