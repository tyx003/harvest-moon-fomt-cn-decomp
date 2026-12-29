#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 pad[0x10]; void (*handler)(void *, void *); } HandlerTable;
typedef struct { u8 pad[8]; HandlerTable *table; } Sub;
void func_08075824(u8 *obj, i32 start, i32 end) {
u8 *rect=obj+0x28; i32 word,count,frac,part; Sub *sub; HandlerTable *ht;
word=*(i32*)(obj+0x28);
if((i32)((0-word)|word)<0)return;
if(start==0&&end==0)return;
if(end-start>0x20)start=end+0x20;
frac=end&0x1F; count=end-start;
if((u32)frac<(u32)count&&frac!=0){
i32 base,a,b,c,d,e,f;
part=count-frac; base=*(i32*)(obj+0x18); a=base+(start<<6); b=0x20-part; c=base+((start+part)<<6); b=b<<6; e=*(i32*)(obj+0x10); b=b+e; d=part<<6; f=frac<<6;
*(i32*)(rect+0xC)=a; *(i32*)(rect+0x10)=b; *(i32*)(rect+0x14)=d; *(i32*)(rect+0x18)=c; *(i32*)(rect+0x1C)=e; *(i32*)(rect+0x20)=f;
{ Sub *q = *(Sub**)obj; HandlerTable *t=q->table; t->handler(q,rect); }
}else{
u8 *r; i32 a,b,d,e;
a=*(i32*)(obj+0x18);a=a+(start<<6);b=start&31;r=obj+0x28;b=b<<6;b=b+*(i32*)(obj+0x10);count=count<<6;e=0;
*(i32*)(r+0xC)=a;*(i32*)(r+0x10)=b;*(i32*)(r+0x14)=count;*(i32*)(r+0x18)=e;*(i32*)(r+0x1C)=e;*(i32*)(r+0x20)=e;
sub=*(Sub**)obj;ht=sub->table;ht->handler(sub,r);
}
{i16 x=*(i16*)(obj+0xC);i32 rem;rem=x-(x/8)*8;*(volatile u16*)(obj+0xA)=*(volatile u16*)(obj+0xC)-rem;}
}
