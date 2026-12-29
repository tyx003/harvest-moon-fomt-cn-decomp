#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef volatile u16 vu16;
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D02D8(void);
i32 __umodsi3(i32,i32);
void func_080D0318(void);
void func_080D0340(void);
void func_080D0364(void) {
 u16 saved=REG_IME;
 REG_IME=0;
 REG_IE &= 0xFF7F;
 REG_IF=0x80;
 REG_IME=saved;
}
typedef struct {i32 words[8];} Cmd;
void func_080D0434(Cmd *arg);
