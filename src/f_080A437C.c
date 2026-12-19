#include "prelude.h"
#undef EC

extern u8 D_080E8314[], D_080E8324[];
void *func_080A38A8(i32 *p,i32 *src,i32 a,i32 b,i32 c);
typedef struct {u16 time;u8 value,pad;} TimeEntry;
extern TimeEntry *D_08105760[][4];
u8 func_080A4088(u8 a,u8 b,i32 c,i32 d);
void sub_080D3960(void*,i32,void*);
void sub_08007C3C(void*,i32);
void sub_080079FC(void*,i32);
void sub_0800061C(void*);
void func_080A41EC(u8 *p,i32 flags);
void func_080A437C(u8 *p,u8 *src,u8 mode) {
u8 *data=*(u8**)src;u16 size=0;
if(data)size=*(u16*)(src+4);
if(size){void *obj=*(void**)p;u32 count=size>>5;u8 *cur=data;u32 i=0;
if(i<count){u8 *q=p+20;do{
((void(*)(void*,void*,u32,u32))(*(void*** )obj)[21])(obj,cur,*q,mode);
q++;i++;cur+=32;
}while(i<count);}}
}
