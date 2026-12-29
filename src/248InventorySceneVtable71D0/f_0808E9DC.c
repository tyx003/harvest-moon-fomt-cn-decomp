#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_0800B580(i32,i32);
extern void func_080D314C(void*,void*,u32);
extern i32 func_0800DC14(void*);
extern i32 func_0800DBF0(void*);
extern i32 func_0800E530(i32,i32);
extern u16 func_0800DB40(void*);
extern i32 func_0800DC28(void*);
extern void func_080CBF38(i32,u32,i32,u16,i32);
extern void func_080CC5FC(i32,u32);
static inline void *init_byte(u8 *p,i32 v){*p=v;return p;}
void func_0808E9DC(void *arg0,i32 arg1){
i32 sp4,sp8;u16 id;u32 i;i32 dc; i32 obj;
i=0;
do{
func_080D314C(&sp4,(void*)func_0800B580(*(i32*)((u8*)arg0+0x104),arg1*8+i),2);
if((func_0800DC14(&sp4)<<24)==0){
dc=func_0800DBF0(&sp4);
id=func_0800DB40(init_byte((u8*)&sp8,func_0800E530(*(i32*)((u8*)arg0+8)+0x1bd8,dc)));
obj=*(i32*)((u8*)arg0+0x7c);
func_080CBF38(obj,i,0x083ED9FC,id,func_0800DC28(&sp4));
}else func_080CC5FC(*(i32*)((u8*)arg0+0x7c),i);
i++;
}while(i<=7);
}
