#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Link99 { void *next; void *prev; } Link99;
typedef struct List99 { u32 a,b,c; void *head; void *tail; } List99;
void func_08009970(void *unused, Link99 *p);
void func_08009948(List99 *l, Link99 *p);
void func_080099B8(List99 *l, List99 *s){
 void *t=l->tail; void *t2;
 *(void **)t=s->head; *(void **)s->head=t;
 t2=s->tail; *(void **)t2=&l->tail; l->tail=t2;
 s->head=(Link99 *)&s->tail;s->tail=(Link99 **)&s->head;
}
extern u8 D_080E5C00[],D_080E5C24[];
void **func_08009A0C(void **p);
