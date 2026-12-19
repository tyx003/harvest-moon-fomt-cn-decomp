#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u16 x,y;} PairE; static inline void initE(PairE *p,u16 x,u16 y){p->x=x;p->y=y;}
u32 func_0804E2D4(i32,i32,i32,i32,i32);u32 func_080D0706(u32,i32);typedef struct{i32 w0;u8 pad[4];i32 w8;u8 bC;} E;static inline u32 emitE(E *entry,u32 sub,i32 arg1){PairE buf;u32 res;i32 a2,a3;switch(sub){case 0:case 1:case 2:case 3:a2=entry->w0;a3=(sub&3)*8;initE(&buf,4,2);res=func_0804E2D4(*(i32*)&buf,a2+4,a3,0,arg1);if((u32)(res-1)<=1U)entry->bC=(entry->w8!=0);return res;default:return 0;}}
u8 func_0804ED38(void *arg0,i32 arg1){PairE buf;u16 idx=*(u16*)((u8*)arg0+0x14);i32 dir=*(u16*)((u8*)arg0+0x16)+*(u8*)((u8*)arg0+0x18);E *entry;u8 *base;u32 sub;u32 res;u32 t;i32 a2,a3;if(dir>2)dir-=3;base=*(u8**)((u8*)arg0+dir*4+8);entry=(E*)(base+(idx>>2)*16);sub=idx&3;res=emitE(entry,sub,arg1);if(res==0)return 0;if(res>2U)return 0;t=res+idx;if(t>0x1B)t=func_080D0706(t,0x1C);*(u16*)((u8*)arg0+0x14)=t;if(arg1!=0x20&&arg1!=0x8140)*(u8*)((u8*)arg0+0x1B)=1;res=1;*(u8*)((u8*)arg0+0x1A)=res;return res;}
