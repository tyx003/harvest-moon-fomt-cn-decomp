#define FarmTaskTarget_ResolveMapId func_08033518
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080D30CC(void*,i32,void*);
typedef struct __attribute__((packed)){u8 kind:4;u8 pad:4;u8 idx;} Hdr;
i32 FarmTaskTarget_ResolveMapId(Hdr*self,i32 a,void*b){
i32 n;void*v;
switch(self->kind){
case 1:case 2:return 2;case 3:return 0x11;case 4:case 5:return 0x25;
case 6:n=self->idx;n+=54;break;case 7:n=self->idx;n+=46;break;case 8:n=self->idx;n+=76;break;
case 0:default:return 0x234;
}
v=func_080D30CC(b,n,*(void**)((u8*)*(void**)b+0x44));
if(v)return *(u16*)((u8*)v+4);return 0x234;
}
