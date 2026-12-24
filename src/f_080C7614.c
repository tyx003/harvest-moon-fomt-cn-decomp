/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetHeldKeys func_080088CC
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

/* Harvest Sprites' watering minigame (screen family of func_080C5134), A-button
 * handler for the replay phase. Screen fields (base p):
 *   +0x8B6/+0x8B7 cursor column/row on the 5x5 field grid,  +0x8BC i32 cursor
 *   state (0..3 idle, 4..7 scrolling, 8 revealing a watered plant, 9 miss),
 *   +0x8C0 state to restore afterwards,  +0x8C4 redraw flag,  +0x968 latch set
 *   once A is released after a reveal (input guard),  +0x969 mistake-made flag,
 *   +0x96F total A presses,  +0x970 in-order streak,  +0x978 miss count,
 *   +0x97F plants watered this round,  music players +0x818/+0x820.
 * The shown pattern is 15 step records at +0x8C8+4*i: byte0 step inactive
 * (already completed / beyond this round's length), byte1 already watered,
 * byte2 the field cell the step points at. Pressing A waters the plant under
 * the cursor: an inactive step, an already-watered step or an empty cell is a
 * miss (state 9, song 199, misses++); otherwise the step is marked watered and
 * revealed (state 8, songs 188/190) -- if it is the next step of the pattern
 * and no mistake was made yet the streak grows, else the mistake flag is set. */
i32 SceneContext_InputGetHeldKeys(void*);
void SoundManager_PlaySongById(void*, i32);
#define W(p, o) (*(i32 *)((p) + (o)))
void func_080C7614(u8 *game)
{
    i32 state, cell, i;

    if (!(SceneContext_InputGetHeldKeys(game) & 1)) /* A button */
        return;
    state = W(game, 0x8bc);
    if (state > 3) /* only while the cursor rests (0..3) */
        return;
    if (!game[0x968]) /* A must have been released since the last reveal */
        return;
    W(game, 0x8c0) = state;
    game[0x96f]++;
    cell = game[0x8b6] + game[0x8b7] * 5; /* column + row * 5 */
    i = 0;
    while (i <= 14) {
        if (game[0x8c8 + 4 * i]) { /* inactive pattern step */
            game[0x978]++;
            W(game, 0x8bc) = 9;
            game[0x8c4] = 1;
            game[0x969] = 1;
            SoundManager_PlaySongById(game + 0x820, 199);
            break;
        }
        if (game[0x8ca + 4 * i] == cell) { /* step points at the cursor's cell */
            if (game[0x8c9 + 4 * i]) { /* already watered */
                W(game, 0x8bc) = 9;
                game[0x8c4] = 1;
                game[0x978]++;
                game[0x969] = 1;
                SoundManager_PlaySongById(game + 0x820, 199);
            } else {
                game[0x8c9 + 4 * i] = 1;
                if (i == game[0x96f] - 1 && !game[0x969]) /* next step in order */
                    game[0x970]++;
                else
                    game[0x969] = 1;
                W(game, 0x8bc) = 8;
                game[0x8c4] = 1;
                SoundManager_PlaySongById(game + 0x820, 188);
                SoundManager_PlaySongById(game + 0x818, 190);
                game[0x97f]++;
            }
            break;
        }
        i++;
    }
    if (i == 15) { /* no pattern step under the cursor: empty cell */
        game[0x978]++;
        W(game, 0x8bc) = 9;
        game[0x8c4] = 1;
        game[0x969] = 1;
        SoundManager_PlaySongById(game + 0x820, 199);
    }
}
