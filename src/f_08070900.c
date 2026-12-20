#include "prelude.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 getidx(u8 *o,i32 off){u8 *p=o+0x5DC;return *(i32*)(p+off);}
void func_0804E718(u32,void*,u32,void*,u8*);
i32 func_08076AE0(void*);
i32 func_08070900(u8 *o) {
 i32 i=0;
 i16 *p=(i16*)(o+0x5B8);
 u8 *f;
 i16 *y;
 if(*p>=0){
 if(*p+0x30<*(i16*)(o+0x590)){
 f=o+0x5E0;
 do{*f=0;p+=22;f+=44;i++;if(*p<0)goto done;}while(*p+48<*(i16*)(o+0x590));
 }
 while((y=(i16*)(o+i*44+0x5B8),*y>=0)){
 i32 off=i*44;
 u8 *e=o+off;
 if(*(i16*)(e+0x5B8)<=*(i16*)(o+0x590)+160){
 u8 *fl=e+0x5E0;
 if(*fl==0){
 u32 a,b;u16 *qa=(u16*)&a;u16 *qb=(u16*)&b;
 i32 idx=getidx(o,off);
 i32 doff=idx*0x504;
 u8 *dest; u8 *chars;
 dest=(u8 *)((u32)doff+(u32)o);
 dest+=0x1A58;
 qa[0]=20;qa[1]=2;
 func_0804E5C8(a,dest+4,0);
 chars=e+0x5BC;
 doff+=(i32)o;
 doff+=0x1A58;
 qb[0]=20;qb[1]=2;
 func_0804E718(b,(void *)(doff+4),0,0,chars);
 *fl=1;
 }
 }else{*(e+0x5E0)=0;}
 i++;
 }
 }
 done:func_08076AE0(o);return 1;
}
