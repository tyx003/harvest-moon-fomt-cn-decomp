/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

/* Queue-uploader for an area's graphics: func_080A58D8 pushes the common upload
 * commands for this object (its area id at +4), and when the area is 0x3E this
 * adds two tile-blob copies on top: 0xE60 bytes of D_0845B664 to BG VRAM
 * 0x06005FC0 and 0x11E0 bytes of D_0841EF70 to 0x06006E20, into the upload
 * queue v for the frame renderer to run. */
typedef struct {i16 a;i32 b,c,d;} Elem;
typedef struct {Elem *begin,*end; i32 pad; Elem *cap;} Vec;
extern u8 D_0845B664[],D_0841EF70[];
void func_080A58D8(void*,void*);
void DmaTransfer_BuildCopyDescriptor(Elem*,i32,i32,i32);
void *func_080CFA7C(i32);void *func_080D3378(i32);void func_080CFAE4(void*);
static inline const u32 *Max(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate(u32 bytes){void*p=func_080CFA7C(bytes);if(!p)p=func_080D3378(bytes);return p;}
static inline Elem *AllocElems(u32 n){return n!=0?(Elem*)Allocate(n*16):0;}
static inline Elem *UCopy(Elem *first,Elem *last,Elem *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline Elem *UFillN(u32 n,Elem *first,const Elem*x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void Destroy(Elem *first,Elem *last){for(;first!=last;first++){}}
static inline void Deallocate(Elem *p){if(p!=0)func_080CFAE4(p);}
static inline void FillInsert(Vec*v,Elem*pos,u32 n,const Elem*x){
u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);
Elem*new_start=AllocElems(len);Elem*new_finish;
new_finish=new_start;new_finish=UCopy(v->begin,pos,new_finish);
if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else{new_finish=UFillN(n,new_finish,x);}
{Elem*l=v->end;Destroy(v->begin,l);}
Deallocate(v->begin);
{Elem*ec=new_start+len;v->begin=new_start;v->end=new_finish;v->cap=ec;}
}
static inline void PushBack(Vec*v,const Elem*x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else FillInsert(v,v->end,1,x);}
static inline void MakeCmd(Elem*out,i32 src,i32 dst,i32 size){DmaTransfer_BuildCopyDescriptor(out,src,dst,size);}
void func_080CF500(u8 *object,Vec *v){
Elem cmd;
func_080A58D8(object,v);
if(*(i32*)(object+4)==0x3E){
MakeCmd(&cmd,(i32)D_0845B664,(MEM_VRAM + 0x5FC0),0xE60);PushBack(v,&cmd);
MakeCmd(&cmd,(i32)D_0841EF70,(MEM_VRAM + 0x6E20),0x11E0);PushBack(v,&cmd);
}
}
