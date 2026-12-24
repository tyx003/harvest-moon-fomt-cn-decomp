/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef union { u32 word; u8 bytes[4]; } TilemapPos;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct { u32 w[4]; } Rec96;
typedef struct { Rec96 *begin,*end,*unused,*cap; } Vec96;
void *SceneContext_GetTransferQueue(void*);
void DmaTransfer_BuildCopyDescriptor(void*,void*,void*,i32);
void func_0800EFCC(void*);
i32 func_0800F04C(void*); i32 func_0800F0FC(void*); i32 func_0800F07C(void*);
void func_0800F084(void*,void*); i8 func_0800F0C8(void*);
u16 func_0800DCC0(void*); u16 func_0800DF64(void*);
u8 func_080969A4(void*,void*,u8,i32);
void func_080CBF38(i32,i32,void*,u16,i32); void func_080CC5FC(i32,i32);
void *func_080CFA7C(i32); void *func_080D3378(i32); void func_080CFAE4(void*);
extern u8 D_08118A44[],D_083ED9FC[],D_0600F800[];
static inline const u32 *Max96(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate96(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0)p=func_080D3378(bytes);return p;}
static inline Rec96 *AllocElems96(u32 n){return n!=0?(Rec96*)Allocate96(n*16):0;}
static inline Rec96 *UCopy96(Rec96 *first,Rec96 *last,Rec96 *result){goto test;do{if(result!=0){*result=*first;}do{first++;}while(0);result++;test:;}while(first!=last);return result;}
static inline Rec96 *UFillN96(u32 n,Rec96 *first,const Rec96 *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void Destroy96(Rec96 *first,Rec96 *last){for(;first!=last;first++){}}
static inline void Deallocate96(Rec96 *p){if(p!=0)func_080CFAE4(p);}
static inline void FillInsert96(Vec96 *v,Rec96 *pos,u32 n,const Rec96 *x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max96(&old_size,&n);Rec96 *new_start=AllocElems96(len);Rec96 *new_finish;new_finish=new_start;new_finish=UCopy96(v->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else{new_finish=UFillN96(n,new_finish,x);}{Rec96 *l=v->end;Destroy96(v->begin,l);}Deallocate96(v->begin);{Rec96 *ec=(Rec96*)((len<<4)+(u32)new_start);v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline void Insert96(Vec96 *v,const Rec96 *x0){const Rec96 *x=(const Rec96*)((u8*)x0+(((u32)(u16)(u32)v)>>16));if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else{FillInsert96(v,v->end,1,x);}}
#define SLOT96(val) { u8 *e,*tb; u32 vv; u32 k; u16 *sa,*sb; u8 x; u32 y; si++;tb=D_08118A44;e=tb+si*4; x=(u8)(e[0]+15); y=e[1]; vv=val; do{k=0x2bd0;}while(0); {u32 t=(x+1)*2; sa=(u16*)(((y<<6)+(t+k))+(u32)o);} sb=(u16*)(((y<<6)+(x*2+k))+(u32)o); { for(j=1;j>=0;j--){*sb=vv;*sa=vv;sa+=32;sb+=32;}} si+=HZ((u32)tb+si); }
void func_08096644(u8 *o) {
 struct {u8 data[4];} item,stack; Rec96 rec; i8 id; i32 count,i,j,si,ri; i32 limit; u16 tile,fill; u8 flag,x; u32 y; u16 *a,*b; Vec96 *v;
 count=8;func_0800EFCC(&item);if(!o[0x2b90])count=*(i32*)(o+0x2ba0);
 for(i=0;i<count;i++){
 flag=func_080969A4(o,&item,o[0x2b90],i);
 if(!(u8)func_0800F04C(&item)){
 if((u8)func_0800F0FC(&item))tile=0x160;
 else {if(func_0800F07C(&item)==0){func_0800F084(&stack,&item);tile=func_0800DCC0(&stack);}
 else {id=func_0800F0C8(&item);tile=func_0800DF64(&id);}}
 func_080CBF38(*(i32*)(o+0x7c),i,D_083ED9FC,tile,flag);
 }else func_080CC5FC(*(i32*)(o+0x7c),i);
 }
 if(count<=7){i32 k=count;do{func_080CC5FC(*(i32*)(o+0x7c),k);k++;}while(k<=7);}
 {u32 lm=!o[0x2b90]?*(u16*)(o+0x2ba0):8; limit=lm;}
 fill=!o[0x2b90]?0x101c:3;
 for(si=0;si<limit;)SLOT96(0x101c)
 if((u32)limit<=7)for(si=limit;si<=7;)SLOT96(3)
 ri=0;a=(u16*)(o+0x2c32);rtop:do{a[0]=fill;a[1]=fill;a+=32;ri++;}while(0);if(ri<=1)goto rtop;
 v=SceneContext_GetTransferQueue(o);{u8 *src=o+0x2bd0;u32 zr=(((u32)(u16)(u32)v)>>16)+8;DmaTransfer_BuildCopyDescriptor((u8*)&item+zr,src,D_0600F800,0x300);}Insert96(v,&rec);
 {u8 *fp=o+0x2b90;u8 f0=*fp;u32 zz;o[0x369]=(zz=0,f0);o[0x36a]=13;o[0x36b]=8;o[0x2ba4]=zz;o[0x2ba5]=255;{i32 m1;o[0x2ba6]=(m1=-1+HZ(fp));}}
 if(!o[0x2b90]){o[0x2ba4]=8;switch(*(i32*)(o+0x2ba0)){case 2:o[0x2ba5]=252;case 4:o[0x2ba6]=240;}}
}
