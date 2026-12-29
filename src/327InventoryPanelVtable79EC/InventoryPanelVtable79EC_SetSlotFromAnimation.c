/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct { i16 a; i32 b,c,d; } Elem;
typedef struct { Elem *begin,*end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32); extern void func_080CFAE4(void*); extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void*,i32,i32,i32);
extern void func_080CA528(void*,i32,u16,i32);
extern void func_080CA670(void*,i32,u16,i32,i32,i32,i32);
extern void func_080CA6FC(void*,u32,i32,i32,i32,i32);
extern u32 D_08118A48[];
static inline const u32 *Max(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0)p=func_080D3378(bytes);return p;}
static inline Elem *AllocElems(u32 n){return n!=0?(Elem*)Allocate(n*16):0;}
static inline Elem *UCopy(Elem *first,Elem *last,Elem *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline Elem *UFillN(u32 n,Elem *first,const Elem *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void Destroy(Elem *first,Elem *last){for(;first!=last;first++){}}
static inline void Deallocate(Elem *p){if(p!=0)func_080CFAE4(p);}
static inline void FillInsert(Vec *v,Elem *pos,u32 n,const Elem *x){
u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);
Elem *new_start=AllocElems(len);Elem *new_finish;
new_finish=new_start;new_finish=UCopy(v->begin,pos,new_finish);
if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);
{Elem *l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);
{u32 bytes=len*16; Elem *ec=(Elem*)(bytes+(u32)new_start);v->begin=new_start;v->end=new_finish;v->cap=ec;}
}
static inline void PushBack(Vec *v,const Elem *x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else FillInsert(v,v->end,1,x);}
static inline i32 GetSrc(u8 *q){return *(i32*)(q+8);}
static inline i32 TileDest(u8 *pairp,i32 base){i32 row,col;row=pairp[1]*64;col=pairp[0]*2;col+=base;return row+col;}
static inline void Build(Elem *e,i32 src,i32 dest,i32 n){DmaTransfer_BuildCopyDescriptor(e,src,dest,n);}
void func_080CAB14(u8 *p,i32 index,i32 tiles,u16 pal,u32 count){
Elem e;Vec *v;u8 *state;u32 pair;u8 *pairp;i32 dest,src;
state=(u8*)(index*12+(u32)p);state+=0x218;func_080CA528(state,tiles,pal,count);
src=*(i32*)(state+4);v=*(Vec**)(p+0x278);
Build(&e,src,(index<<7)+(MEM_VRAM + 0x680),128);PushBack(v,&e);
src=GetSrc((u8*)(index*12+(u32)p+0x218));v=*(Vec**)(p+0x278);
Build(&e,src,(index<<5)+(MEM_PALETTE + 0x60),32);PushBack(v,&e);
pair=D_08118A48[index];pairp=(u8*)&pair;
{i32 row,col;row=pairp[1]*64;col=pairp[0]*2;{i32 b0=(MEM_VRAM + 0xF000);col+=b0;}dest=row+col;}
func_080CA670(p,dest,(u16)(index*4+0x34),2,2,(u16)(index+3),32);
dest=TileDest(pairp,(MEM_VRAM + 0xF080));
func_080CA670(p,dest,0x54,2,1,0,32);
if(count>1){dest=TileDest(pairp,(MEM_VRAM + 0xF082));func_080CA6FC(p,count,dest,32,0,32);}
}
