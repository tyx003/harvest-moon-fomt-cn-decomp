#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u32 Add(u32 a,u32 b){return b+a;}
extern void func_080D66D4(void *);
extern void func_080D6964(u8 *, u32, u32);
static inline const u32 *minptr(const u32 *a,const u32 *b){return *a > *b ? b:a;}
void func_080D69F8(u8 *obj, u32 start, u32 count) {
u32 room;u32 *q;u32 *p;u32 end;u32 off;u32 n;u32 v;u8 *base;
if (start > 0x7F) return;
if (count == 0) return;
if (start == 0 && count > 0x7F) {func_080D66D4(obj);return;}
base = obj + 4;
if (start <= 0x3F) {room=64-start;p=(u32 *)minptr(&count,&room);func_080D6964(base,start,*p);}
end = Add(count,start);
if (end > 0x40) {off=0;if (start > 0x3F) off=start-0x40;n=end;n-=0x40;n-=off;func_080D6964(obj+0x10,off,n);}
obj[0]=0;v=0;if (base[1]) v=(u32)(-(i32)obj[0x11])>>31;obj[1]=v;
}
