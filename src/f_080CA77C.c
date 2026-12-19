#include "prelude.h"
#undef EC

typedef struct N{struct N*next,*prev;u8*obj;}N; void func_080CFAE4(void*);void func_080D30CC(void*,i32,void*);
void func_080CA77C(u8*p){volatile struct{N*cur;N*end;N*result;N*old;}it;N*e;N*n;N*t;N*prev;u8*o;i32 x;
e=*(N**)(p+8);it.cur=e->next;it.end=e;x=(i32)e->next^(i32)e;
while((-x|x)<0){n=it.cur;o=n->obj;x=*(i32*)o;if((-x|x)>=0){func_080D30CC(o,3,*(void**)(*(u8**)(o+8)+12));{N*k;N*v;k=it.cur;it.old=k;t=k->next;v=k->prev;v->next=t;t->prev=v;func_080CFAE4(k);}it.result=t;it.cur=t;}else{N*q;q=n->next;it.cur=q;}x=(i32)it.cur^(i32)it.end;}}
