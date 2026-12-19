#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080779BC(void*unused,u32 bank,u16*src){u32 y=0;u32 off=bank<<11;u32 base=MEM_VRAM;do {u32 x=0;u32 row=y<<6;u32 next=y+1;u16*d=(u16*)((u8*)off+(row+base));do{*d++=*src++;x++;}while(x<=29);y=next;}while(y<=12);}
static inline u16* rowptr(u32 bank,u32 y){return (u16*)((u8*)(bank<<11)+((y<<6)+MEM_VRAM));}
void func_080779EC(void*unused,u32 bank,u32 x,u32 y,u32 w,u32 h,u16*src);
