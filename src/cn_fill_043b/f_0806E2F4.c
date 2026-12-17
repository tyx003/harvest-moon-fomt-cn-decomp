#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0806E474(u8*,i32,i32,i32,i32);
i32 func_080D0680(i32,i32);i32 func_080D0688(i32,i32);
i32 func_080D0692(u32,i32);i32 func_080D0706(u32,i32);
void func_0806E2F4(u8*p){
 i32 vals[3];
 i32 row,col,i,tmp,end; u32 day; u8 *q;
 *(u16*)(p+0x276)=0;
 vals[0]=(i8)p[0x279]+10;
 { i32 *digits=(i32 *)((u8 *)vals + (((u32)end<<6)&32)); tmp=(i8)func_080D0680((i8)*(volatile u8*)(p+0x27a),10); if(tmp==0) tmp=20; digits[1]=tmp; }
 q=p-1; vals[2]=(i8)func_080D0688((i8)*(volatile u8*)(q+0x27b),10);
 func_0806E474(p,144,8,vals[0],1);
 func_0806E474(p,192,8,vals[1],1);
 func_0806E474(p,208,8,vals[2],1);
 for(i=0;i<=2;i++) func_0806E474(p,80+i*16,8,i+14,1);
 func_0806E474(p,160,8,17,1);
 func_0806E474(p,176,8,18,1);
 func_0806E474(p,224,8,16,1);
 for(i=0;i<=3;i++) func_0806E474(p,18+i*34,40,i+10,3);
 day=1; row=0;
 do { i32 nextRow;
  col=0;
  do {
   nextRow=row+1;
   if(day>9) func_0806E474(p,col*34+2,row*18+64,(u8)func_080D0692(day,10),3);
   func_0806E474(p,col*34+18,row*18+64,(u8)func_080D0706(day,10),3);
   day=(u8)(day+1);
   if(day<=30){ col++; } else break;
  } while(col<=6);
  row=nextRow;
 } while(row<=4);
}
