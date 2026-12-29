#include "prelude.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct{u16 w,h;}Sz;static inline Sz*SetSz(Sz*s,u16 w,u16 h){s->w=w;s->h=h;return s;}
static inline u8 *BlankRow(u32 size, u8 *base) { u8 *p=base+0x1F8; func_0804E5C8(size,p,0); return p; }
i32 func_080D3330(u8 *);void func_0804E718(u32,void*,u32,void*,u8*);void func_080509A4(void*);
void func_080508DC(u8*obj,u8*str){
u8 buf[5];Sz sz,sz2;
u8 *d,*src,*dest;u32 i;i32 n;
if(str)n=func_080D3330(str);else n=0;
if((u32)(n-1)>11){func_080509A4(obj);return;}
src=str;i=0;
do{
do{do{do{do{do{do{dest=(u8*)(((i<<6)+i)*4);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);dest+=(u32)obj;dest=BlankRow(*(u32*)SetSz(&sz,4,2),dest);
i++;
if(n){
{u8*row;d=buf;row=dest;do{*d=*src;src++;d++;n--;}while(n!=0&&d!=&buf[4]);
*d=0;func_0804E718(*(u32*)SetSz(&sz2,4,2),row,0,0,buf);}
}
}while(i<=2);
obj[0x1F0]|=1;obj[0x1F0]|=2;
}
