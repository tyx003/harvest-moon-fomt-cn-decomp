#include "prelude.h"
#undef EC

extern i32 D_08103F00[][3];
void func_0800EFCC(void *); i32 func_080A1758(); void func_0800DC88(); void func_0800EFE4(); void func_0800DF30(); void func_0800F020(); void func_080A16CC();
void *func_080A1570(u32 *out,i32 a,i32 b,i32 c,i32 d) {
 struct {u32 res,tmp; u8 rec[3]; u8 pad; u8 one;} f;
 i32 idx,type,id; u32 *tmp; u8 *rec; u8 *p1; u8 *p2; u32 v;
 func_0800EFCC(&f.res);
 idx=func_080A1758(a,b,c,d);
 if(idx>=0) {type=D_08103F00[idx][0]; if(type<=18) {
 if(type<=13) {id=42; switch(type) {
 case 0:id=42;break; case 1:id=43;break; case 2:id=44;break; case 3:id=45;break;
 case 4:id=46;break;case 5:id=47;break; case 6:id=48;break; case 7:id=49;break;
 case 8:id=50;break;case 9:id=51;break; case 10:id=52;break; case 11:id=53;break;
 case 12:id=55;break; case 13:id=40;break;}
 tmp=&f.tmp;rec=f.rec;func_0800DC88(rec,id);
 v=rec[0]; p1=(u8 *)&f; p1+=9; {u32 hi=*p1<<8; hi|=v; p2=(u8 *)&f; p2+=10; v=(*p2<<16)|hi;}
 func_0800EFE4(tmp,v);
 } else { id=0;switch(type-14){case 0:id=0;break;case 1:id=1;break;case 2:id=2;break;case 3:id=4;break;case 4:id=50;break;}
 tmp=&f.tmp;rec=&f.one;func_0800DF30(rec,id);func_0800F020(tmp,*rec);}
 f.res=f.tmp;func_080A16CC(a,idx,d);
 }} *out=f.res; if (f.res) return out; return out;
}
