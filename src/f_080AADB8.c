// WCFLAGS: -fno-strength-reduce
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void Release__14TilePoolRef756Ui(i32,u32);
void func_080AADB8(i32 *arg0) {
i32 sp0; i32 *src; i32 tmp,count,expired; u32 i,j,k; u8 t,z; u8 *entry,*p,*base;
base=(u8*)*arg0;count=0;expired=0;j=0;z=0;p=base+0x368;
do {if(p[4]) {count++;t=p[5];if(t>1)p[5]=t-1;else{p[4]=z;expired++;}}p+=8;j++;}while(j<=15);
if(count && expired==count){i=0;do{entry=base+(84*i+8);if(entry[0]){k=0;tmp=0;src=(i32*)(entry+72);do{sp0=tmp;Release__14TilePoolRef756Ui((i32)(k*8+(u32)entry+68),*src);*src=sp0;src+=2;k++;}while(k<=1);entry[0]=0;entry[1]=0;}i++;}while(i<=9);}
}

