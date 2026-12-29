#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Selection adjuster for layout kind `layout` (0-7): returns the new
 * selection (1-6) for requested `selection` when the key-mask bits in
 * `keys` (0x80, 0x40 or 0x30) are active. Each layout+mask combination
 * applies a fixed permutation of the selection (the tables below); bits
 * outside the three masks are ignored ((u16) result casts), and a layout
 * or selection that matches no case returns 1. */
i32 func_080505F4(i32 layout, i32 selection, i32 keys)
{
    switch (layout) {

    case 0: case 5:
        if((u16)(keys & 0xC0)) {
        check1to2:
            if(selection==1) goto ret2;
            goto ret1;
        }
        goto horizontalDirect;
    case 1:
        if((u16)(keys & 0x80)) {
            if(selection==2) goto ret3;
            if(selection<=2) goto check1to2;
            goto ret1;
        }
        if((u16)(keys & 0x40)) {
            if(selection==2) goto ret1;
            if(selection>2) goto check3to2;
        check1to3:
            if(selection==1) goto ret3;
            goto ret1;
        check3to2:
            if(selection!=3) goto ret1;
            goto ret2;
        }
    horizontalDirect:
        if((u16)(keys & 0x30)) return selection;
        goto ret1;
    case 6:
        if((u16)(keys & 0x80)) {
        vertical6:
            if(selection==2) goto ret1;
            if(selection<=2) goto check1to2;
            goto check3to2;
        }
        if((u16)(keys & 0x40)) goto vertical6;
        if((u16)(keys & 0x30)) {
            if(selection==2) goto ret3;
            if(selection<=2) goto check1to3;
        }
        goto ret1;
    case 2: case 7:
        if((u16)(keys & 0x80)) {
        vertical4:
            if(selection==2) goto ret1;
            if(selection<=2) goto check1to2;
            if(selection==3) goto ret4;
            if(selection!=4) goto ret1;
            goto ret3;
        }
        if((u16)(keys & 0x40)) goto vertical4;
        if((u16)(keys & 0x30)) {
            if(selection==2) goto ret4;
            if(selection<=2) goto check1to3;
            if(selection==3) goto ret1;
            if(selection!=4) goto ret1;
            goto ret2;
        }
        goto ret1;
    case 3:
        if ((u16)(keys & 0x80)) {
            switch (selection) {
            case 1:
                goto ret2;
            case 2:
                goto ret3;
            case 3:
                goto ret1;
            case 4:
                goto ret5;
            case 5:
                goto ret4;
            }
        } else if ((u16)(keys & 0x40)) {
            switch (selection) {
            case 1:
                goto ret3;
            case 2:
                goto ret1;
            case 3:
                goto ret2;
            case 4:
                goto ret5;
            case 5:
                goto ret4;
            }
        } else if ((u16)(keys & 0x30)) {
            switch (selection) {
            case 1:
                goto ret4;
            case 2:
                goto ret5;
            case 3:
                goto ret5;
            case 4:
                goto ret1;
            case 5:
                goto ret2;
            }
        }
        goto ret1;
    case 4:
        if ((u16)(keys & 0x80)) {
            switch (selection) {
            case 1:
                goto ret2;
            case 2:
                goto ret3;
            case 3:
                goto ret1;
            case 4:
                goto ret5;
            case 5:
                goto ret6;
            case 6:
                goto ret4;
            }
        } else if ((u16)(keys & 0x40)) {
            switch (selection) {
            case 1:
                goto ret3;
            case 2:
                goto ret1;
            case 3:
                goto ret2;
            case 4:
                goto ret6;
            case 5:
                goto ret4;
            case 6:
                goto ret5;
            }
        } else if ((u16)(keys & 0x30)) {
            switch (selection) {
            case 1:
                goto ret4;
            case 2:
                goto ret5;
            case 3:
                goto ret6;
            case 4:
                goto ret1;
            case 5:
                goto ret2;
            case 6:
                goto ret3;
            }
        }
        goto ret1;
    }
    goto ret1;

ret4:return 4;
ret5:return 5;
ret6:return 6;
ret2:return 2;
ret3:return 3;
ret1:return 1;
}
