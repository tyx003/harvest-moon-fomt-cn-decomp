#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800C874(void*,i32);u32 func_0809AF70(void);
i32 func_0807BA18(u8 *p,i32 a){i32 r;
func_0800C874(*(u8**)(p+8)+0x410,a);
r=500;
switch(func_0809AF70()){case 0:r=500;break;case 1:r=500;break;case 2:r=500;break;case 3:r=1000;break;case 4:r=2000;break;}return r;}
