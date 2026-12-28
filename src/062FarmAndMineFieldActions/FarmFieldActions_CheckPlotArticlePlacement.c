/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_CheckPlotArticlePlacement func_0801D620
#include "prelude.h"

typedef struct {void *v; u16 a,b,c,d;} RecD8;
i32 DecodePlotChange(void*,void*,void*);
i32 sub_0800A6DC(void*,i32);
i32 FarmFieldActions_CheckPlotArticlePlacement(void *a,void *b,i32 c){
RecD8 r; RecD8 *p=&r;
p->v=0;p->a=0;p->b=0;p->c=0;p->d=0;
if((u8)DecodePlotChange(a,b,&r)){if((u8)sub_0800A6DC(r.v,c))return 0;return 1;}return 2;
}
