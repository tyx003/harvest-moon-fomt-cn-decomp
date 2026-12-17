#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline i32 band(i32 v,i32 m){i32 out;out=m;out&=v;return out;}
static inline void fill(u8*p){i32 k;i32 mask; k=0;mask=255;do{ i32 v;v=p[k];v|=mask;p[k]=v;k++;}while(k<=11);}
void func_08057CF4(void *, i32);
i32 func_080D099C(void);i32 func_080D0688(i32,i32);
void func_08057C20(u8*p,u8 arg1,i32 arg2){u8*q;i32 k,i,j,dup,next;u8*row;u8*cur;i32 mask;
q=p+0x2c;*q=band(*q,-4);q+=2;{i32 v;v=(arg1&1)<<5;*q=band(*q,-33)|v;}
fill(p);
i=0;do{row=p+i;next=i+1;cur=row;do{*row=func_080D0688(func_080D099C()>>8,40);dup=0;for(j=0;j<=11;j++){if(i!=j&&p[j]==*cur)dup=1;}}while(dup!=0);i=next;}while(i<=11);func_08057CF4(p,arg2);}
