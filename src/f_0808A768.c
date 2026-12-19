#include "prelude.h"
#undef EC
i32 func_0800F170();
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {i32 a,b,c;} TransferEntry;
TransferEntry *func_080CAAF8(void*,i32);
TransferEntry *func_080CAB0C(void*);
TransferEntry *func_080CBF1C(void*,i32);
TransferEntry *func_080CBF30(void*);
i32 func_080CD994(void*,i32,i32);
u8 func_080CD9D4(void*,i32);
i32 func_080CA524(TransferEntry*);
void func_080CB5E4(void*,i32,i32,i32);
void func_080CAE4C(void*,i32,i32,i32,i32);
void func_080CB270(void*,i32);
void func_080CB1EC(void*,i32);
void func_080CB158(void*,i32,i32);
void func_080CB8C4(void*);
void func_080CCCE4(void*);
void func_080CC95C(void*,i32,i32,i32);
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
void func_080D314C(void*,void*,i32);
void func_08050B54(void*,i32,i32,i32);
i32 func_0800F1E4(void*);
void func_0800F274(void*,void*);
void func_0800F370(void*);
void func_0800F3F8(void*,i32);
void func_0800FCC4(void*,void*,i32);
i32 *func_0800FCBC(void*,i32);
extern i32 D_08118CF0;
static inline i32 transfer_empty(TransferEntry *p){i32 e=0;if(!p->b||!p->c)e=1;return e;}
typedef struct {TransferEntry cur;union {struct{u32 out;TransferEntry selected;}small;struct{TransferEntry selected;u32 saved;}large;}u;u32 stack,other,out,copy;u8 id1,id2;u16 pad;} TransferFrame;
static inline i32 HeldEmpty(u8*p,void***out){void **q;i32 r;q=(void**)(p+252);r=(u32)func_0800DC14(*q)<<24;*out=q;return r;}
static inline i32 equal_int(i32 a,i32 b){i32 r=0;if(a==b)r=1;return r;}
static inline void ApplyHeld(void *h,u32 *value,u32 *temp){*temp=*value;func_0800F3F8(h,*temp);}
#define PTR(off) (*(void**)(p+(off)))
#define INDEX() func_080CD994(p,slot,0)
typedef struct { u8 v; } __attribute__((packed)) RetB;
typedef union { u32 w; RetB b; } ResU;
RetB func_0808A768(u8 *p,i32 slot){
TransferFrame f;
ResU result;
void **items;
TransferEntry *selected;

result.w=1;
if(slot!=9&&slot!=0){
if(slot<=8){
void **held;
if(HeldEmpty(p,&held)){
f.cur=*func_080CAAF8(PTR(120),INDEX());
if(!transfer_empty(&f.cur)){
func_080CB5E4(PTR(120),f.cur.b,f.cur.c,func_080CA524(&f.cur));
func_080CB270(PTR(120),INDEX());
{u32 *o=&f.u.small.out;void *it=PTR(260);func_0800FE04(o,it,INDEX());
func_080D314C(*held,o,2);}
}
}else{
f.cur=*func_080CAB0C(PTR(120));
{TransferEntry *selTmp;i32 chk;selTmp=&f.u.small.selected;
*selTmp=*func_080CAAF8(PTR(120),INDEX());
{u32 *st=&f.stack;func_080D314C(st,*held,2);
chk=(u32)func_080CD9D4(p,func_0800DBF0(st))<<24;selected=selTmp;
if(chk){
func_08050B54(p+128,D_08118CF0,0,0);
*(i32*)(p+264)=2;
result.w=0;
}else{i32 e;e=0;if(!f.u.small.selected.b||!f.u.small.selected.c)e=1;if(!e){
i32 type;u32 *ot=&f.other;u32 *st2;items=(void**)(p+260);
func_080D314C(ot,func_0800FDF8(*items,INDEX()),2);
st2=&f.stack;
f.id1=func_0800DBF0(st2);type=func_0800DB10(&f.id1);
f.id2=func_0800DBF0(ot);
if(equal_int(type,func_0800DB10(&f.id2))){
u32 space;
space=99-func_0800DC28(st2);
if(space>=func_0800DC28(ot)){
func_0800DC3C(*held,func_0800DC28(ot));
{void *it=*items;i32 at=INDEX();func_0800FE04(&f.out,it,at);}
func_080CB1EC(PTR(120),func_0800DC28(*held));
func_080CB270(PTR(120),INDEX());
}else{
func_0800DC3C(*held,space);
func_0800DC6C(func_0800FDF8(*items,INDEX()),space);
func_080CB1EC(PTR(120),func_0800DC28(*held));
{void *manager; i32 at;manager=PTR(120);at=INDEX();func_080CB158(manager,at,func_0800DC28(func_0800FDF8(*items,INDEX())));}
}
}else{
func_080CB5E4(PTR(120),f.u.small.selected.b,f.u.small.selected.c,func_080CA524(selected));
{void *manager;i32 at,b,c;manager=PTR(120);at=INDEX();b=f.cur.b;c=f.cur.c;func_080CAE4C(manager,at,b,c,func_080CA524(&f.cur));}
{void *hv=*held;void *it=*items;i32 at=INDEX();u32 *o=&f.out;func_0800FE04(o,it,at);func_080D314C(hv,o,2);}
func_080D314C(func_0800FDF8(*items,INDEX()),&f.stack,2);
}
}else{
void **h;
func_080CB8C4(PTR(120));
{void *manager;i32 at,b,c;manager=PTR(120);at=INDEX();b=f.cur.b;c=f.cur.c;func_080CAE4C(manager,at,b,c,func_080CA524(&f.cur));}
h=held;
func_080D314C(func_0800FDF8(PTR(260),INDEX()),*h,2);
{void *hv=*h;u32 *ot=&f.other;func_0800DBA8(ot);func_080D314C(hv,ot,2);}
}}}
}
}
}else{
void **h256=(void**)(p+256);
if((u32)func_0800F170(*h256)<<24){
f.cur=*func_080CBF1C(PTR(124),INDEX());
if(!transfer_empty(&f.cur)){
func_080CC95C(PTR(124),f.cur.b,f.cur.c,1);
func_080CC5FC(PTR(124),INDEX());
{u32 *o=&f.u.small.out;void *it=PTR(260);func_0800FCC4(o,it,INDEX());}
ApplyHeld(PTR(256),&f.u.small.out,&f.u.small.selected.a);
}
}else switch(func_0800F1E4(*h256)){
case 0:case 1:{
f.cur=*func_080CBF1C(PTR(124),INDEX());
{TransferEntry *sel=&f.u.large.selected;*sel=*func_080CBF30(PTR(124));}
if(!transfer_empty(&f.cur)){
void **hp;void **it2;u32 *st;
func_080CC95C(PTR(124),f.cur.b,f.cur.c,1);
{void *manager;manager=PTR(124);func_080CC250(manager,INDEX(),f.u.large.selected.b,f.u.large.selected.c,1);}
func_0800F274(&f.u.large.saved,*(hp=(void**)(p+256)));
func_0800F370(*hp);
st=&f.stack;it2=(void**)(p+260);
{void *it=*it2;func_0800FCC4(st,it,INDEX());}
*func_0800FCBC(*it2,INDEX())=f.u.large.saved;
ApplyHeld(*hp,&f.stack,&f.copy);
}else{
void **hp;
func_080CCCE4(PTR(124));
{void *manager;manager=PTR(124);func_080CC250(manager,INDEX(),f.u.large.selected.b,f.u.large.selected.c,1);}
func_0800F274(&f.u.large.saved,*(hp=(void**)(p+256)));
func_0800F370(*hp);
*func_0800FCBC(PTR(260),INDEX())=f.u.large.saved;
}
break;}
case 2:case 3:case 4:result.w=0;break;
case 5:break;
}
}
}
return result.b;
}
