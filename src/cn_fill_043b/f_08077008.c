#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 getheight(void*p){return *(i16*)((u8*)*((void**)p+1)+14);}
i16 func_08077008(void*p){return getheight(p)-160;}
void func_080779BC(void*unused,u32 bank,u16*src);
void CopyTilemapRectToVram(void*unused,u32 bank,u32 x,u32 y,u32 w,u32 h,u16*src);
