#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 *func_0800BA80(i32 a,i32 b);
u16 func_0800DF64(void *p);
i32 func_0800E038(void *p);
i32 func_0800E05C(void *p);
i32 func_0800E070(void *p);
void func_080CBF38(i32 a,u32 b,i32 c,u16 d,i32 e);
void func_080CC5FC(i32 a,u32 b);
void *func_080D314C(void *a,const void *b,u32 c);
static inline void *byte_init(u8 *p,i32 v){*p=v;return p;}
void func_0808C380(void *arg0,i32 arg1) {
i32 sp4; i32 sp8; u16 id; u32 i;
i=0;
do {
func_080D314C(&sp4,func_0800BA80(*(i32 *)((u8 *)arg0+0x104),arg1*8+i),2);
if ((func_0800E05C(&sp4)<<24)==0) {
id=func_0800DF64(byte_init((u8 *)&sp8,func_0800E038(&sp4)));
func_080CBF38(*(i32 *)((u8 *)arg0+0x7c),i,0x083ED9FC,id,func_0800E070(&sp4));
} else func_080CC5FC(*(i32 *)((u8 *)arg0+0x7c),i);
i++;
}while(i<=7);
}
