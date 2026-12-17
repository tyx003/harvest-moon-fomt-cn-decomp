#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(u32);
void *func_0805FC58(void*,void*,i32);
void *func_08064050(void*,void*,i32);
void *func_0806410C(void*,void*,i32);
void *func_08064220(void*,void*,i32);
void *func_08064320(void*,void*,i32);
void *func_0806617C(void*,void*,i32);
void *func_080681D4(void*,void*,i32);
void func_080767F4(void*,void*);
void func_080D30CC(void*,i32,void*);
static inline void Reset(void **slot,void *p) { void *old=*slot; if(p!=old && old)func_080D30CC(old,3,*(void**)(*(u8**)((u8*)old+0x5b4)+8)); *slot=p; }
static inline void *Take(void **slot) { void *p=*slot; *slot=0; return p; }
void func_08069AC8(u8 *self,u32 kind) {void *p;void *owned=0;void *tmp;
switch(kind) {
case 0:Reset(&owned,func_0805FC58(func_080005D4(7020),self,*(i32*)(self+0x120)));break;
case 1:Reset(&owned,func_08064050(func_080005D4(15772),self,*(i32*)(self+0x120)));break;
case 2:Reset(&owned,func_0806410C(func_080005D4(15772),self,*(i32*)(self+0x120)));break;
case 3:Reset(&owned,func_08064220(func_080005D4(15772),self,*(i32*)(self+0x120)));break;
case 4:Reset(&owned,func_08064320(func_080005D4(8888),self,*(i32*)(self+0x120)));break;
case 5:Reset(&owned,func_0806617C(func_080005D4(5504),self,*(i32*)(self+0x120)));break;
case 6:Reset(&owned,func_080681D4(func_080005D4(2548),self,*(i32*)(self+0x120)));break;
default:goto done;} done:tmp=Take(&owned);func_080767F4(self,&tmp);p=owned;if(p)func_080D30CC(p,3,*(void**)(*(u8**)((u8*)p+0x5b4)+8));}
