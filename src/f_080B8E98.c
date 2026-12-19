#include "prelude.h"
#undef EC

void func_080B925C(u8 *p,u8 b);
void func_080B9230(u8 *p,u8 b);
i32 func_080B8E98(void *p,u16 x,u16 y) { i32 a=(x>>8)-120; i32 b=(y>>8)-76; i32 v=0x384000-(a*a*1600+b*b*2304); if((u32)(v-1)<=0x2c6fe) v=0; return v; }
void MusicPlaySongById(void *,i32);
void func_080B8E5C(u8 *p);
