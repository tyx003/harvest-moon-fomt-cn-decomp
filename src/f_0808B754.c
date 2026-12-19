#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DF34(u8 *); void func_0800ED0C(i32); u32 func_0800F07C(u8 *); i32 func_0800F0C8(u8 *); u32 func_0800F1E4(u8 *); i32 func_0800F238(u8 *); void func_0800F370(u8 *); i32 func_0800FCC4(u8 *,i32,i32); void func_080CC5FC(i32,i32); void func_080CCCE4(i32); i32 func_080CD994(void *,i32,i32);
static inline u8 *Set(u8 *p,u8 v){*p=v;return p;}
void func_0808B754(u8 *arg0,i32 arg1){u8 buf[8];u8 *p;i32 v;
if(arg1==9){if(func_0800F1E4(*(u8**)(arg0+0x100))==1){v=func_0800F238(*(u8**)(arg0+0x100));p=Set(buf+4,v);if(func_0800DF34(p)==0x35)func_0800ED0C(*(i32*)(arg0+8)+0x1BD8);}func_0800F370(*(u8**)(arg0+0x100));func_080CCCE4(*(i32*)(arg0+0x7C));return;}
func_0800FCC4(buf,*(i32*)(arg0+0x104),func_080CD994(arg0,arg1,0));if(func_0800F07C(buf)==1){v=func_0800F0C8(buf);p=Set(buf+5,v);if(func_0800DF34(p)==0x35)func_0800ED0C(*(i32*)(arg0+8)+0x1BD8);}func_080CC5FC(*(i32*)(arg0+0x7C),func_080CD994(arg0,arg1,0));}
