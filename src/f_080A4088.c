#include "prelude.h"
#undef EC

typedef struct {u16 time;u8 value,pad;} TimeEntry; extern TimeEntry *D_08105250[][4];
u8 func_080A4088(u8 a,u8 b,i32 c,i32 d){TimeEntry *p;u16 time;u8 result;u16 t;u32 stop;p=D_08105250[c][d];time=a*60+b;result=0;t=p->time;stop=65535;loop:if(t!=stop && (u32)t<=time){result=p->value;p++;t=p->time;goto loop;}return result;}
