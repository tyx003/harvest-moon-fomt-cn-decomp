#include "prelude.h"
#undef EC

/* Packed record of fifteen 3-bit counters starting at byte 7 (ids 96-110
 * select f0-f14). */
typedef struct __attribute__((packed, aligned(2))) { u8 pad[7]; u32 f0:3; u32 f1:3; u32 f2:3; u32 f3:3; u32 f4:3; u32 f5:3; u32 f6:3; u32 f7:3; u32 f8:3; u32 f9:3; u32 f10:3; u32 f11:3; u32 f12:3; u32 f13:3; u32 f14:3; } CountersA;
/* CounterAdd counterpart: subtracts `amount` from the 3-bit counter
 * selected by id (96 -> f0 .. 110 -> f14), clamping at zero. Ids outside
 * 96..110 do nothing. */
void func_080A19FC(CountersA *p,u32 id,i32 amount){ if(id>95) switch(id){case 96: {i32 n; n=p->f0-amount;if(n<0)n=0;p->f0=n;break;}case 97: {i32 n; n=p->f1-amount;if(n<0)n=0;p->f1=n;break;}case 98: {i32 n; n=p->f2-amount;if(n<0)n=0;p->f2=n;break;}case 99: {i32 n; n=p->f3-amount;if(n<0)n=0;p->f3=n;break;}case 100: {i32 n; n=p->f4-amount;if(n<0)n=0;p->f4=n;break;}case 101: {i32 n; n=p->f5-amount;if(n<0)n=0;p->f5=n;break;}case 102: {i32 n; n=p->f6-amount;if(n<0)n=0;p->f6=n;break;}case 103: {i32 n; n=p->f7-amount;if(n<0)n=0;p->f7=n;break;}case 104: {i32 n; n=p->f8-amount;if(n<0)n=0;p->f8=n;break;}case 105: {i32 n; n=p->f9-amount;if(n<0)n=0;p->f9=n;break;}case 106: {i32 n; n=p->f10-amount;if(n<0)n=0;p->f10=n;break;}case 107: {i32 n; n=p->f11-amount;if(n<0)n=0;p->f11=n;break;}case 108: {i32 n; n=p->f12-amount;if(n<0)n=0;p->f12=n;break;}case 109: {i32 n; n=p->f13-amount;if(n<0)n=0;p->f13=n;break;}case 110: {i32 n; n=p->f14-amount;if(n<0)n=0;p->f14=n;break;}}}
