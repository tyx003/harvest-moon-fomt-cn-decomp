/* HMcn semantic names: generated ABI aliases */
#define RandomMapHelpers_GetRandomMapResult func_08019DE8
#include "prelude.h"

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 D_0800BEF4(i32); i32 D_0800C540(i32); i32 D_0800CE44(i32); i32 GetSeason(i32);
i32 sub_0803A8B8(u32,i32,i32,i32,i32); void *GetMapHeader(i32);
typedef struct {i32 a,b;u16 x,y;} ResultA068;
static inline void SetResultA068(ResultA068 *p,i32 a,i32 b,u16 x,u16 y){p->a=a;p->b=b;p->x=x;p->y=y;}
static inline void SpecialA068(ResultA068 *p,i32 a,u16 x,u16 y){p->a=a;p->b=0;p->x=x;p->y=y;}
void *RandomMapHelpers_GetRandomMapResult(ResultA068 *out,void *obj,u32 id){
i32 kind,a,b,c,v,va,vb;u16 x,y;void *cur,*record,*cur2;
if(id>0x233){SetResultA068(out,0,0,0,0);}
else{cur=F(obj,void*,4);kind=F(cur,i32,0);
if(id==2 && kind!=2){SpecialA068(out,F(obj,i32,0x1050),128,88);}
else{
if(kind==id)v=F(cur,i32,4);
else{a=GetSeason(F(obj,i32,0x1038)+16);b=D_0800BEF4(F(obj,i32,0x1038)+0x1f4);c=D_0800C540(F(obj,i32,0x1038)+0x410);v=sub_0803A8B8(id,a,b,c,D_0800CE44(F(obj,i32,0x1038)+0x5f0));}
record=GetMapHeader(v);x=F(record,u16,32);y=F(record,u16,34);
if(kind==id){cur2=F(obj,void*,4);GetMapHeader(F(cur2,i32,4));vb=0;va=F(cur2,i32,44);}
else{vb=F(record,i32,28);va=F(record,i32,24);}
SetResultA068(out,va,vb,x,y);
}}return out;}
