#include "prelude.h"

typedef struct {u32 a:6; u32 b:7; u32 c:8; int flag:1; u32 rest:10;} FieldsA0AC0;
static inline const u32 *minA0AC0(const u32 *a,const u32 *b) {return *a>*b?b:a;}
extern "C" void func_080A04C8(FieldsA0AC0 *p) {
 if(p->flag>=0) {u32 a=p->c+1;u32 b=255;p->c=*minA0AC0(&a,&b);p->flag=1;}
}
