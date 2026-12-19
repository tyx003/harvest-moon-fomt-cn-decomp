#include "prelude.h"
#undef EC

i32 func_0800AF3C(void*,void*,void*);
void func_080CF72C(void*,i32,i32,void*,i32);
typedef struct {u8 header[0x94];u32 cells[84];} GridFF;
static inline i32 validFF(i32 x,i32 y){i32 b=0;if(x>=0&&y>=0&&x<=11&&y<=6)b=1;return b;}
static inline u32 *cellBaseFF(u32 *base,i32 x,i32 y){if(validFF(x,y))return base+(x+y*12);return 0;}
static inline u32 *cellFF(GridFF*p,i32 x,i32 y){return cellBaseFF(p->cells,x,y);}
static inline void updateFF(GridFF *p,i32 x,i32 y){u32 *cur,*down,*up;i32 r;u32 *copy;u32 *base=p->cells;cur=base+(x+y*12);{u32 *b=base;i32 yc=y;copy=cur;down=cellBaseFF(b,x,y+1);yc-=1;up=cellBaseFF(b,x,yc);}r=func_0800AF3C(copy,down,up);func_080CF72C(p,x*2,y*2+7,cur,r);}
static inline void updateFFm(GridFF *p,i32 x,i32 y){u32 *cur,*down,*up;i32 r;u32 *copy;u32 *base=p->cells;cur=base+(x+(y-1)*12);{u32 *b=base;i32 yc=y-1;copy=cur;down=cellBaseFF(b,x,yc+1);yc-=1;up=cellBaseFF(b,x,yc);}r=func_0800AF3C(copy,down,up);func_080CF72C(p,x*2,(y-1)*2+7,cur,r);}
static inline void updateFFc(GridFF *p,i32 x,i32 y){u32 *cur,*down,*up;i32 r;u32 *copy;u32 *base=p->cells;cur=base+(x+y*12);{u32 *b=base;copy=cur;down=cellBaseFF(b,x,y+1);up=cellBaseFF(b,x,y-1);}r=func_0800AF3C(copy,down,up);func_080CF72C(p,x*2,y*2+7,cur,r);}
void func_080CF844(GridFF *p,i32 x,i32 y,u32 *value){{u32 *base;base=p->cells;*(u32 *)((u32)base + ((x+y*12)<<2))=*value;}if(cellFF(p,x,y-1))updateFFm(p,x,y);updateFFc(p,x,y);if(cellBaseFF(p->cells,x,y+1))updateFF(p,x,y+1);}
