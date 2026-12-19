#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080938E4 (matched), with its names changed by decomp.wtf */
typedef struct {i16 offset,count;union{i32 value;i16 offset;}target;} Member;
typedef struct {void(**vtable)(void*);Member *state,*next;} Obj;
void func_08093D80(Obj*p){
 Member *m; i32 n; i32 value; void(*fn)(void*); i32(*get)(void*);void(*apply)(void*,i32);
 p->vtable[9](p);
 m=p->next;
 if(m){p->state=m;p->next=0;
 n=m[2].count;if(n>0)fn=(*(void(***)(void*))((u8*)p+m[2].target.offset))[n-1];else fn=(void(*)(void*))m[2].target.value;
 fn((u8*)p+p->state[2].offset);
 {Member *m=p->state;i32 n=m[0].count;if(n>0)fn=(*(void(***)(void*))((u8*)p+m[0].target.offset))[n-1];else fn=(void(*)(void*))m[0].target.value;
 fn((u8*)p+p->state[0].offset);}
 }
 {Member *m=p->state;i32 n=m[3].count;if(n>0)get=(*(i32(***)(void*))((u8*)p+m[3].target.offset))[n-1];else get=(i32(*)(void*))m[3].target.value;
 value=get((u8*)p+p->state[3].offset);}
 {Member *m=p->state;i32 n=m[1].count;if(n>0)apply=(*(void(***)(void*,i32))((u8*)p+m[1].target.offset))[n-1];else apply=(void(*)(void*,i32))m[1].target.value;
 apply((u8*)p+p->state[1].offset,value);}
}
