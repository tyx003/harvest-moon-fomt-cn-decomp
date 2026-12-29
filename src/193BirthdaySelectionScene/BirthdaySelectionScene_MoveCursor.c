/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define KEY_RIGHT 0x10
#define KEY_LEFT  0x20
#define KEY_UP    0x40
#define KEY_DOWN  0x80
#define SONG_CURSOR 0xCB

typedef struct {
    u8 pad[0x14];
    u8 soundPlayer[0x24]; /* +0x14: sound object for func_08008B74 */
    i8 cursorCol;         /* +0x38 */
    i8 cursorRow;         /* +0x39 */
} KeyboardScene;

i32 SceneContext_InputGetRepeatKeys();
void SoundManager_PlaySongById(void *object, i32 id);

/* func_0806DCB8 "MoveKeyboardCursor": dpad handler for a naming-screen
 * keyboard cursor (scene+0x38/+0x39 = col/row), playing song 0xCB on each
 * move. Layout: row 0 = 4 wide tab slots (cols 0,4,8,12, step 4); rows 1-3
 * = character rows (odd cols 1..13, step 2); rows 4-5 = bottom rows with
 * only cols 0..3 usable. Up is blocked on row 0; rows wrap cyclically
 * (down from 5 -> 1, up from 1 -> 4/5, left off row 1 -> row 5 col 3,
 * right off the bottom rows -> row 1 col 1). */
void func_0806DCB8(KeyboardScene *p)
{
    i32 keys = SceneContext_InputGetRepeatKeys();

    if (keys & KEY_UP) {
        if (p->cursorRow == 0)
            return;
        SoundManager_PlaySongById(p->soundPlayer, SONG_CURSOR);
        if (p->cursorRow > 1) {
            p->cursorRow--;
        } else if (p->cursorRow == 1) {
            if (p->cursorCol > 1)
                p->cursorRow = 4;
            else
                p->cursorRow = 5;
        }
    } else if (keys & KEY_DOWN) {
        if (p->cursorRow != 0) {
            SoundManager_PlaySongById(p->soundPlayer, SONG_CURSOR);
            p->cursorRow++;
            if (p->cursorRow == 6 || (p->cursorRow == 5 && p->cursorCol > 1))
                p->cursorRow = 1;
        }
    } else if ((u32)((keys & KEY_LEFT) << 24) >> 24) {
        SoundManager_PlaySongById(p->soundPlayer, SONG_CURSOR);
        p->cursorCol--;
        if (p->cursorRow == 0) {
            if (p->cursorCol < 0)
                p->cursorCol = 3;
        } else if (p->cursorCol < 0) {
            p->cursorRow--;
            if (p->cursorRow <= 0) {
                p->cursorRow = 5;
                p->cursorCol = 1;
            } else {
                p->cursorCol = 6;
            }
        }
    } else if (keys & KEY_RIGHT) {
        SoundManager_PlaySongById(p->soundPlayer, SONG_CURSOR);
        p->cursorCol++;
        if (p->cursorRow == 0) {
            if (p->cursorCol > 3)
                p->cursorCol = 0;
        } else if (p->cursorRow == 5) {
            if (p->cursorCol > 1) {
                p->cursorRow = 1;
                p->cursorCol = 0;
            }
        } else if (p->cursorCol > 6) {
            p->cursorRow++;
            p->cursorCol = 0;
        }
    }
}
