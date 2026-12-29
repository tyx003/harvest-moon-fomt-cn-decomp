#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline void Clear83(u8*p){u8*q=p+0x6a4;i32 z=0;*q=z;*(i32*)(p+0x708)=z;p[0x70c]=z;*(i32*)(p+0x710)=z;}
void func_080C797C(u8*,i32);u32 func_080D3330(const void*);void *func_080D314C(void*,const void*,u32);
extern u8 D_080E7144[],D_080FF214[];
void *func_0808374C(u8*p,i32 a){i32 i,z;u32 n;u8*q;func_080C797C(p,a);*(void**)(p+4)=D_080E7144;Clear83(p);i=19;z=0;do{i--;}while(i!=z-1);q=p+0x6170;n=func_080D3330(D_080FF214);if(n>127)n=127;func_080D314C(q,D_080FF214,n);q[n]=0;z=0;p[0x61f0]=z;return p;}
