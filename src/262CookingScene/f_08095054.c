/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct R955 {u32 w[4];} R955;
typedef struct V955 {R955 *begin,*end,*unused,*cap;} V955;
typedef struct I955 {u16 id;u16 data[8];u16 flags:12;u16 visible:1;u16 rest:3;} I955;
V955 *SceneContext_GetTransferQueue(void *);
void DmaTransfer_BuildCopyDescriptor(R955 *,void *,u32,u32);
void func_0800DC88(void *,i32);
u8 *func_0800DC98(void *);
void func_0800DF30(void *,i32);
u8 *func_0800DF38(void *);
void func_0804E780(u32,void *,i32,i32,u8 *,i32,i32);
void func_0809A3A8(void *,I955 *,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
i32 func_080D0680(i32,i32);
i32 func_080D0688(i32,i32);
static inline u32 Size955(u16 w,u16 h,u16 *p){p[0]=w;p[1]=h;return *(u32 *)p;}
static inline const u32 *Max955(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate955(u32 bytes){void *p=func_080CFA7C(bytes);if(!p)p=func_080D3378(bytes);return p;}
static inline R955 *AllocElems955(u32 n){return n?(R955*)Allocate955(n*16):0;}
static inline R955 *Copy955(R955 *first,R955 *last,R955 *result){for(;first!=last;first++,result++){if(result)*result=*first;}return result;}
static inline R955 *FillN955(u32 n,R955 *first,const R955 *x){for(;n;n--,first++){if(first)*first=*x;}return first;}
static inline void Destroy955(R955 *first,R955 *last){for(;first!=last;first++){}}
static inline void Deallocate955(R955 *p){if(p)func_080CFAE4(p);}
static inline void FillInsert955(V955 *v,R955 *pos,u32 n,const R955 *x){
u32 old_size=v->end-v->begin;u32 len=old_size+*Max955(&old_size,&n);
R955 *new_start=AllocElems955(len);R955 *new_finish;
new_finish=new_start;new_finish=Copy955(((volatile V955*)v)->begin,pos,new_finish);
if(n==1){if(new_finish)*new_finish=*x;new_finish++;}else new_finish=FillN955(n,new_finish,x);
{R955 *l=v->end;Destroy955(v->begin,l);}
Deallocate955(v->begin);
{u32 ec=len*16;ec+=(u32)new_start;v->begin=new_start;v->end=new_finish;v->cap=(R955*)ec;}
}
static inline void Append955(V955 *v,R955 *x,u32 one){if(v->end!=v->cap){if(v->end)*v->end=*x;v->end++;}else FillInsert955(v,v->end,one,x);}
void func_08095054(u8 *obj){
I955 item;union {R955 record;struct {u32 lookup;u8 text[24];} names;} temp;u16 sizes[8];i32 start,i,j;u8 *name;V955 *v;u32 last;u8 *row;R955 *record;R955 *food;u16 *sizesPtr; i32 c20=20,c2=2,c1=1;
{I955 *p=&item;p->id=0;p->flags=0;p->visible=0;}
sizesPtr=sizes;food=&temp.record;
{u16 z;i32 k;z=0;k=7;do{item.data[k]=z;k--;}while(k>=0);}
start=obj[0x366]*8;obj[0x365]=0;
for(i=0;i<8;i++){
do{row=obj+i*0x504;}while(0);{u16 *ip=(u16*)((u8*)&item+(HZ(row)+48)); *ip=c20;}sizesPtr[1]=c2;func_0804E5C8(*(u32*)sizes,row+0x374,0);
if(start+i<obj[0x368]){
func_0809A3A8(*(u8 **)(obj+0x8c)+0x2214,&item,start+i);
if(item.id<=0xab){func_0800DC88(food,item.id-1);name=func_0800DC98(food);}
else{func_0800DF30((sizes+2),item.id-0xac);name=func_0800DF38((sizes+2));}
if(item.visible){u8 *destBase=obj+i*0x504;u32 size; u16 *sz=sizes+4; sz[0]=c20; sz[1]=c2; size=*(u32*)sz;func_0804E780(size,destBase+0x374,0,0,name,0,c1);}
else{j=0;while(*name){temp.names.text[j]=0x81;temp.names.text[j+1]=0x48;name+=2;j+=2;}temp.names.text[j]=0;{u8 *destBase=obj+i*0x504;u32 size;u16 *sz=sizes+6;*(u16*)((u8*)&item+(60|HZ(j)))=c20;sz[1]=c2;size=*(u32*)sz;func_0804E780(size,destBase+0x374,0,0,temp.names.text,0,c1);}}
obj[0x365]++;
}
{V955 *t=SceneContext_GetTransferQueue(obj); DmaTransfer_BuildCopyDescriptor(&temp.record,obj+i*0x504+0x374,(v=t,(MEM_VRAM + 0x2000)+i*0x500),0x500);}
record=food;Append955(v,record,c1);
}
last=obj[0x365]-1;obj[0x365]=last;if(obj[0x364]>obj[0x365])obj[0x364]=last;
obj[0x369]=func_080D0680(obj[0x366]+1,10);
obj[0x36a]=func_080D0688(obj[0x366]+1,10);obj[0x36b]=13;
obj[0x36c]=func_080D0680(obj[0x367]+1,10);
obj[0x36d]=func_080D0688(obj[0x367]+1,10);
}
