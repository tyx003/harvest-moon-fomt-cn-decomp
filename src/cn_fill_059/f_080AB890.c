#include "prelude.h"
#undef EC

/* Chooses the next walking direction toward (tx,ty) - twin of func_080AB678 with
 * the away/toward scoring inverted: the four directions are taken in the order
 * given by func_080AB1DC(order, j) and each is scored (-/+2 toward the target on
 * the dominant axis, else -/+1, +8 when its bounds direction at b is dead,
 * + rank 0..2 by tie-break order); the lowest score wins and ties are picked
 * randomly via func_080AB1C0. BoundsAC v[i] holds each direction's distance
 * value (reset through 080AB88C/080AB900/080AB978/080AB9F4 once past its
 * limit), flags[i] its wrapped flag. */
typedef struct {i32 v[4];u8 flags[4];u8 pad[20];i32 limit;} BoundsAC;
i32 func_080AB1DC(i32,i32);
i32 func_080AB1C0(u32);
void func_080AB294(BoundsAC*);
void func_080AB308(BoundsAC*);
void func_080AB380(BoundsAC*);
void func_080AB3FC(BoundsAC*);
static inline i32 getAC0(BoundsAC*b){i32 v,r;v=b->v[0];if(v>b->limit){func_080AB294(b);r=b->v[0];}else r=v;return r;}
static inline i32 flagAC0(BoundsAC*b){i32 v;v=b->v[0];if(v>b->limit)func_080AB294(b);return b->flags[0];}
static inline i32 getAC1(BoundsAC*b){i32 v,r;v=b->v[1];if(v< -b->limit){func_080AB308(b);r=b->v[1];}else r=v;return r;}
static inline i32 flagAC1(BoundsAC*b){i32 lim,v;lim=b->limit;v=b->v[1];if(v< -lim)func_080AB308(b);return b->flags[1];}
static inline i32 getAC2(BoundsAC*b){i32 v,r;v=b->v[2];if(v< -b->limit){func_080AB380(b);r=b->v[2];}else r=v;return r;}
static inline i32 flagAC2(BoundsAC*b){i32 lim,v;lim=b->limit;v=b->v[2];if(v< -lim)func_080AB380(b);return b->flags[2];}
static inline i32 getAC3(BoundsAC*b){i32 v,r;v=b->v[3];if(v>b->limit){func_080AB3FC(b);r=b->v[3];}else r=v;return r;}
static inline i32 flagAC3(BoundsAC*b){i32 v;v=b->v[3];if(v>b->limit)func_080AB3FC(b);return b->flags[3];}
static inline i32 clearAC0(BoundsAC*b){i32 r=0;if(getAC0(b)==0&&flagAC0(b)==0)r=1;return r;}
static inline i32 clearAC1(BoundsAC*b){i32 r=0;if(getAC1(b)==0&&flagAC1(b)==0)r=1;return r;}
static inline i32 clearAC2(BoundsAC*b){i32 r=0;if(getAC2(b)==0&&flagAC2(b)==0)r=1;return r;}
static inline i32 clearAC3(BoundsAC*b){i32 r=0;if(getAC3(b)==0&&flagAC3(b)==0)r=1;return r;}
i32 func_080AB890(i32 x,i32 y,i32 tx,i32 ty,BoundsAC*b,i32 order){
i32 choices[4];i32 dx,dy,ax,ay,axis,best,d,pos,major,ok,sign,penalty,rank,score,index;u32 count;i32 i;
dx=tx-x;dy=ty-y;ax=dx;if(ax<0)ax=-ax;ay=dy;if(ay<0)ay=-ay;
axis=0;if(ax*2>ay*3)axis=1;else if(ax*3<ay*2)axis=-1;
best=0x7fffffff;count=0;i=0;
do{
i32 j=i;
d=func_080AB1DC(order,j);pos=1;major=0;ok=1;
switch(d){
case 0:{i32 v=0;if(dy<=0)v=1;pos=v;}major=axis<0;ok=clearAC0(b);break;
case 1:pos=dy>=0;major=axis<0;ok=clearAC1(b);break;
case 2:pos=dx>=0;{i32 v=0;if(axis>0)v=1;major=v;}ok=clearAC2(b);break;
case 3:{i32 v=0;if(dx<=0)v=1;pos=v;}{i32 v=0;if(axis>0)v=1;major=v;}ok=clearAC3(b);break;
}
sign=1;if(pos)sign=-1;penalty=ok?8:0;
switch(j){case 0:rank=0;break;case 1:case 2:rank=1;break;case 3:default:rank=2;break;}
if(major)score=penalty+sign*2;else score=penalty+sign;score+=rank;
if(score==best){choices[count]=d;count++;}else if(score<best){choices[0]=d;count=1;best=score;}
i++;
}while(i<=3);
{i32 *base=choices; if(count>1)index=func_080AB1C0(count)*4;else index=0;return *(i32*)((u8*)base+index);}
}
