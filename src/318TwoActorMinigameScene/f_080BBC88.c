#include "prelude.h"
#undef EC

i32 UpdateSceneFrame(void *);
i16 *GetDisplayRegs();
i32 MusicPlaySongById(void *,i32);
i32 func_080BD974(void *);
void func_080BED20(u8 *p);
u8 *func_080BBC88(u8 *p,i32 count,i32 offset,u8 *src) {
 i32 i=0; i32 n=count*2;
 if(i<n) { u8 *dest=p+0xB35; u8 *q=(u8 *)(offset*2+(i32)src);
 do { dest[i]=*q; q++; i++; } while(i<n); }
 return p+0xB35;
}
