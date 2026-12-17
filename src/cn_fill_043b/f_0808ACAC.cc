#include "prelude.h"
#include <new>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 a,b,c;} TransferEntry;
extern "C" {
TransferEntry *func_080CAAF8(void*,i32);
TransferEntry *func_080CAB0C(void*);
TransferEntry *func_080CBF1C(void*,i32);
i32 func_080CD994(void*,i32,i32);
u8 func_080CD9D4(void*,i32);
i32 func_080CA524(TransferEntry*);
void func_080CB5E4(void*,i32,i32,i32);
void func_080CAE4C(void*,i32,i32,i32,i32);
void func_080CB270(void*,i32);
void func_080CB1EC(void*,i32);
void func_080CB158(void*,i32,i32);
void func_080CB8C4(void*);
void func_080CC5FC(void*,i32);
void func_080CC250(void*,i32,i32,i32,i32);
i32 func_0800DC14(void*);
i32 func_0800DBF0(void*);
u32 func_0800DC28(void*);
void func_0800DC3C(void*,u32);
void func_0800DC6C(void*,u32);
i32 func_0800DB10(void*);
void func_0800DBA8(void*);
void *func_0800FDF8(void*,i32);
void func_0800FE04(void*,void*,i32);
void func_08050B54(void*,i32,i32,i32);
void func_080D314C(void*,const void*,u32);
i32 func_0800F04C(void*);
void func_0800EFCC(void*);
u32 *func_0800FCBC(void*,i32);
u8 func_0808A768(void*,i32);
extern i32 D_08118CF0;
}
static inline i32 transfer_empty(TransferEntry *p){i32 e=0;if(!p->b||!p->c)e=1;return e;}
static inline i32 HeldEmpty(u8*p,void***out){void **q;i32 r;q=(void**)(p+252);r=(u32)func_0800DC14(*q)<<24;*out=q;return r;}
static inline i32 equal_int(i32 a,i32 b){i32 r=0;if(a==b)r=1;return r;}
typedef struct {
 union {
  struct {TransferEntry cur;u32 out;TransferEntry selected;u32 stack,other,out2;} t;
  struct {u32 a,b;TransferEntry first,second;} s;
  struct {TransferEntry first,second;u32 a,b;} it;
 } u;
 u32 tmp;
 u32 empty;
 u8 id1,id2,id3,id4;
} TransferFrame;
#define EMPTY(x) ((u32)func_0800DC14(x)<<24)
#define REC(x) ((u32)func_0800F04C(x)<<24)
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define PTR(off) (*(void**)(p+(off)))
#define INDEX(s) func_080CD994(p,s,0)
typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;
extern "C" RetB func_0808ACAC(u8 *p,i32 from,i32 to){
TransferFrame f;
u32 result;
TransferEntry *first,*second;
TransferEntry *selected;
i32 b2;

result=1;
if(to==0||to==9){
result=func_0808A768(p,from);
}else if(from==0){
void **held;void **items;
if(HeldEmpty(p,&held)){
f.u.t.cur=*func_080CAAF8(PTR(120),INDEX(to));
if(!transfer_empty(&f.u.t.cur)){
func_080CB5E4(PTR(120),f.u.t.cur.b,f.u.t.cur.c,func_080CA524(&f.u.t.cur));
func_080CB270(PTR(120),INDEX(to));
{u32 *o=&f.u.t.out;void *it=PTR(260);func_0800FE04(o,it,INDEX(to));
func_080D314C(*held,o,2);}
}
}else{
f.u.t.cur=*func_080CAB0C(PTR(120));
{TransferEntry *selTmp;i32 chk;selTmp=&f.u.t.selected;
*selTmp=*func_080CAAF8(PTR(120),INDEX(to));
{u32 *st=&f.u.t.stack;func_080D314C(st,*held,2);
chk=(u32)func_080CD9D4(p,func_0800DBF0(st))<<24;selected=selTmp;
if(chk){
func_08050B54(p+128,D_08118CF0,0,0);
*(i32*)(p+264)=2;
result=0;
}else{i32 e;e=0;if(!f.u.t.selected.b||!f.u.t.selected.c)e=1;if(!e){
i32 type;u32 *ot=&f.u.t.other;u32 *st2;items=(void**)(p+260);
func_080D314C(ot,func_0800FDF8(*items,INDEX(to)),2);
st2=&f.u.t.stack;
f.id1=func_0800DBF0(st2);type=func_0800DB10(&f.id1);
f.id2=func_0800DBF0(ot);
if(equal_int(type,func_0800DB10(&f.id2))){
u32 space;
space=99-func_0800DC28(ot);
if(space>=func_0800DC28(st2)){
func_0800DC3C(func_0800FDF8(*items,INDEX(to)),func_0800DC28(st2));
{void *hv=*held;u32 *o=&f.u.t.out2;func_0800DBA8(o);func_080D314C(hv,o,2);}
{void *manager;i32 at;manager=PTR(120);at=INDEX(to);func_080CB158(manager,at,func_0800DC28(func_0800FDF8(*items,INDEX(to))));}
func_080CB8C4(PTR(120));
}else{
func_0800DC3C(func_0800FDF8(*items,INDEX(to)),space);
func_0800DC6C(*held,space);
func_080CB1EC(PTR(120),func_0800DC28(*held));
{void *manager;i32 at;manager=PTR(120);at=INDEX(to);func_080CB158(manager,at,func_0800DC28(func_0800FDF8(*items,INDEX(to))));}
}
}else{
func_080CB5E4(PTR(120),f.u.t.selected.b,f.u.t.selected.c,func_080CA524(selected));
{void *manager;i32 at,b,c;manager=PTR(120);at=INDEX(to);b=f.u.t.cur.b;c=f.u.t.cur.c;func_080CAE4C(manager,at,b,c,func_080CA524(&f.u.t.cur));}
{void *hv=*held;void *it=*items;i32 at=INDEX(to);u32 *o=&f.u.t.out2;func_0800FE04(o,it,at);func_080D314C(hv,o,2);}
func_080D314C(func_0800FDF8(*items,INDEX(to)),&f.u.t.stack,2);
}
}else{
void **h;
func_080CB8C4(PTR(120));
{void *manager;i32 at,b,c;manager=PTR(120);at=INDEX(to);b=f.u.t.cur.b;c=f.u.t.cur.c;func_080CAE4C(manager,at,b,c,func_080CA524(&f.u.t.cur));}
h=held;
func_080D314C(func_0800FDF8(PTR(260),INDEX(to)),*h,2);
{void *hv=*h;u32 *ot=&f.u.t.other;func_0800DBA8(ot);func_080D314C(hv,ot,2);}
}}}
}
}
}else{
if(from==9)goto nine;
b2=from+HZ(p);
if(b2<=8){
u32 *b;void **items;
items=(void**)(p+260);
func_080D314C(&f.u.s.a,func_0800FDF8(*items,INDEX(b2)),2);
b=&f.u.s.b;
func_080D314C(b,func_0800FDF8(*items,INDEX(to)),2);
first=&f.u.s.first;
*first=*func_080CAAF8(PTR(120),INDEX(from));
second=&f.u.s.second;
*second=*func_080CAAF8(PTR(120),INDEX(to));
if(EMPTY(&f.u.s.a)&&EMPTY(b))goto done;
if(EMPTY(&f.u.s.a)){
func_080D314C(func_0800FDF8(*items,INDEX(from)),b,2);
{void *it=*items;i32 at=INDEX(to);func_0800FE04(&f.tmp,it,at);}
func_080CB270(PTR(120),INDEX(to));
{void *manager;i32 at,bb,c;manager=PTR(120);at=INDEX(from);bb=f.u.s.second.b;c=f.u.s.second.c;func_080CAE4C(manager,at,bb,c,func_080CA524(second));}
}else if(EMPTY(b)){
func_080D314C(func_0800FDF8(*items,INDEX(to)),&f.u.s.a,2);
{void *it=*items;i32 at=INDEX(from);func_0800FE04(&f.tmp,it,at);}
func_080CB270(PTR(120),INDEX(from));
{void *manager;i32 at,bb,c;manager=PTR(120);at=INDEX(to);bb=f.u.s.first.b;c=f.u.s.first.c;func_080CAE4C(manager,at,bb,c,func_080CA524(first));}
}else{
i32 type;
f.id3=func_0800DBF0(&f.u.s.a);type=func_0800DB10(&f.id3);
f.id4=func_0800DBF0(b);
if(equal_int(type,func_0800DB10(&f.id4))){
u32 space;
space=99-func_0800DC28(b);
if(space>func_0800DC28(&f.u.s.a)){
func_0800DC3C(func_0800FDF8(*items,INDEX(to)),func_0800DC28(&f.u.s.a));
{void *slot=func_0800FDF8(*items,INDEX(from));u32 *o=&f.tmp;func_0800DBA8(o);func_080D314C(slot,o,2);}
{void *manager;i32 at;manager=PTR(120);at=INDEX(to);func_080CB158(manager,at,func_0800DC28(func_0800FDF8(*items,INDEX(to))));}
func_080CB270(PTR(120),INDEX(from));
}else{
func_0800DC3C(func_0800FDF8(*items,INDEX(to)),space);
func_0800DC6C(func_0800FDF8(*items,INDEX(from)),space);
{void *manager;i32 at;manager=PTR(120);at=INDEX(from);func_080CB158(manager,at,func_0800DC28(func_0800FDF8(*items,INDEX(from))));}
{void *manager;i32 at;manager=PTR(120);at=INDEX(to);func_080CB158(manager,at,func_0800DC28(func_0800FDF8(*items,INDEX(to))));}
}
}else{
func_080D314C(func_0800FDF8(*items,INDEX(from)),b,2);
func_080D314C(func_0800FDF8(*items,INDEX(to)),&f.u.s.a,2);
{void *manager;i32 at,bb,c;manager=PTR(120);at=INDEX(from);bb=f.u.s.second.b;c=f.u.s.second.c;func_080CAE4C(manager,at,bb,c,func_080CA524(second));}
{void *manager;i32 at,bb,c;manager=PTR(120);at=INDEX(to);bb=f.u.s.first.b;c=f.u.s.first.c;func_080CAE4C(manager,at,bb,c,func_080CA524(first));}
}
}
}else{
if(from+HZ(to)==9){nine:
result=func_0808A768(p,to);
}else{
u32 *a,*bp;void **items;
f.u.it.first=*func_080CBF1C(PTR(124),INDEX(from));
{TransferEntry *sec=&f.u.it.second;*sec=*func_080CBF1C(PTR(124),INDEX(to));}
a=&f.u.it.a;
items=(void**)(p+260);
*a=*func_0800FCBC(*items,INDEX(from));
bp=&f.u.it.b;
*bp=*func_0800FCBC(*items,INDEX(to));
if(REC(a)&&REC(bp))goto done;
if(REC(a)){
*func_0800FCBC(*items,INDEX(from))=f.u.it.b;
{u32 *slot=func_0800FCBC(*items,INDEX(to));func_0800EFCC(&f.empty);*slot=f.empty;}
{void *manager=PTR(124);func_080CC250(manager,INDEX(from),f.u.it.second.b,f.u.it.second.c,result);}
func_080CC5FC(PTR(124),INDEX(to));
}else if(REC(bp)){
{u32 *slot=func_0800FCBC(*items,INDEX(from));func_0800EFCC(&f.empty);*slot=f.empty;}
*func_0800FCBC(*items,INDEX(to))=f.u.it.a;
func_080CC5FC(PTR(124),INDEX(from));
{void *manager=PTR(124);func_080CC250(manager,INDEX(to),f.u.it.first.b,f.u.it.first.c,result);}
}else{
*func_0800FCBC(*items,INDEX(from))=f.u.it.b;
*func_0800FCBC(*items,INDEX(to))=f.u.it.a;
{void *manager=PTR(124);func_080CC250(manager,INDEX(from),f.u.it.second.b,f.u.it.second.c,result);}
{void *manager=PTR(124);func_080CC250(manager,INDEX(to),f.u.it.first.b,f.u.it.first.c,result);}
}
}
}
}
done:
{ResU r; r.w=result; return r.b;}
}
