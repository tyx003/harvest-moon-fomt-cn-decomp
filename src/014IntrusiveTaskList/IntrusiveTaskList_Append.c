/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_Append func_08009948
#define IntrusiveTaskList_Remove func_08009970
#define IntrusiveTaskList_Splice func_080099B8
#define IntrusiveTaskList_Construct func_08009A0C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct Link99 { void *next; void *prev; } Link99;
typedef struct List99 { u32 a,b,c; void *head; void *tail; } List99;
void IntrusiveTaskList_Remove(void *unused, Link99 *p);
void IntrusiveTaskList_Append(List99 *l, Link99 *p) {
 Link99 *n=p->next;
 if(n){ *(void **)n=p->prev; *(void **)p->prev=n; }
 { void *tail=l->tail; *(void **)tail=p; p->next=tail; } p->prev=(Link99 **)&l->tail; l->tail=(Link99 **)&p->prev;
}
void IntrusiveTaskList_Splice(List99 *l, List99 *s);
extern u8 D_080E5C00[],D_080E5C24[];
void **IntrusiveTaskList_Construct(void **p);
