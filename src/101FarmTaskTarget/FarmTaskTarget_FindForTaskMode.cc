#define FarmTaskTarget_FindForTaskMode func_08032E88
#define FarmTaskTarget_FindNearestAnimalCareTarget func_08032948
#include "prelude.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct SearchCopy8 {u8 b[8];};
struct SearchResult {
    u8 kind:4, reserved:4;
    u8 col,row,pad;
    u32 value;
    SearchResult(){kind=0;}
    SearchResult(const SearchResult&r){*(SearchCopy8*)this=*(const SearchCopy8*)&r;}
};
struct __attribute__((packed,aligned(2))) SearchPosition {u32 id:10;i32 x:16;i32 y:16;};
struct SearchRawPoint {i16 x,y;};
struct __attribute__((packed)) SearchFood {u8 id;i8 stamina,fatigue;};
struct SearchItem {u8 flags,id; i8 stamina,fatigue;};
struct SearchCand {u8 kind:4, reserved:4; u8 col,row,pad; u32 value;};
union SearchU {struct {SearchItem item; SearchFood food;} a; SearchCand cand;};
namespace SearchEU {extern "C" {
void func_08009AE4(SearchRawPoint*);void func_08009AF0(SearchRawPoint*);void func_0800CE38(SearchRawPoint*);void func_0800C534(SearchRawPoint*);
void func_0800A4AC(SearchItem*,u32*);
u8 func_0800F04C(SearchItem*);i32 sub_0800F0B0(SearchItem*);void sub_0800F0B8(SearchFood*,SearchItem*);u32 sub_0800F0FC(SearchItem*);
void func_0800E0DC(u8*,u32);void func_0800E128(u8*,u32);u32 sub_0800E1AC(u8*);
u8 func_0809E3A0(void*,SearchCand*);
SearchResult FarmTaskTarget_FindNearestAnimalCareTarget(u8*,void*,i32,i32,i32,void*);
}}
struct SearchVP {u32 plot; u8 e,f;};
static inline u32 SearchDistance(const SearchRawPoint&p,i32 x,i32 y){i32 dx=p.x-x,dy=p.y-y;return dx*dx+dy*dy;}
static inline u32 GridDist(u32 col,u32 row,i32 x,i32 y){i32 dx=(col*2+35)*8-x; i32 dy=(row*2+23)*8-y;return dx*dx+dy*dy;}
struct SearchCase0 {SearchU u;u32 plot0;};
static inline bool CheckCell(SearchCase0*c,u32 cell){u8 e0,f0;SearchItem*it;if(((cell<<20)>>28)!=5)return false;c->plot0=cell;do{SearchEU::func_0800A4AC(&c->u.a.item,&c->plot0);}while(0);it=&c->u.a.item;if(SearchEU::func_0800F04C(it))return false;switch(SearchEU::sub_0800F0B0(it)){default:return false;case 0:{u8*bp,*bp2;u32 low,id;do{SearchEU::sub_0800F0B8(&c->u.a.food,it);}while(0);u8*ep;do{ep=&e0;}while(0);SearchEU::func_0800E0DC(ep,(bp=(u8*)&c->u.a.food,low=*bp++,id=(*bp<<8)|low,bp2=(u8*)&c->u.a.food+2,(*bp2<<16)|id));return SearchEU::sub_0800E1AC(ep)!=0;}case 1:{u8*fp=&f0+(((u32)(u16)(u32)(it))>>16);u32 r=SearchEU::sub_0800F0FC(it);SearchEU::func_0800E128(fp,r);return SearchEU::sub_0800E1AC(fp)!=0;}}}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define KIND(r) ((u32)*(u8*)&(r)<<28)
#define TRY(id,px,py) (result=SearchEU::FarmTaskTarget_FindNearestAnimalCareTarget(base,state,id,px,py,entry))
extern "C" SearchResult FarmTaskTarget_FindForTaskMode(u8*base,void*state,const SearchPosition&pos,i32 mode,void*entry){
    SearchResult result;
    i32 x=pos.x,y=pos.y;
    switch(mode){
    case 0:{i32 m16=-16;
        SearchCase0 c0;u32 best=0;u32 row=0;u32*grid;do{grid=(u32*)(base+0x9c8);}while(0);
        do{
            u32 col=0;
            do{
                i32 dx=(col*2+35)*8-x; i32 dy=(row*2+23)*8-y;u32 distance=dx*dx+dy*dy;
                if(KIND(result)==0||distance<best){
                    u32 cell=*(u32*)((u8*)grid+((col+row*43)<<2));
                    if(CheckCell(&c0,cell)){{u8*p=(u8*)&c0.u.cand;*p=(*p&m16)|2;}c0.u.cand.col=col;c0.u.cand.row=row;if(SearchEU::func_0809E3A0(entry,&c0.u.cand)==0){result=*(SearchResult*)&c0.u.cand;best=distance;}}
                }
                col++;
            }while(col<=42);
            row++;
        }while(row<=24);
        break;
    }
    case 1:{
        SearchU u;u32 best=0;u32 row=0;u32*grid=(u32*)(base+0x9c8);i32 m16=-16;
        do{u32 col=0;do{
            u32 plot=*(u32*)((u8*)grid+((col+row*43)<<2));u32 type=plot<<20>>28;u32 allowed=0;
            if((plot<<30>>30)==1 && type-1<=3) allowed=((u32)-(i32)((plot<<24>>26)^20))>>31;
            if(allowed){u32 distance=GridDist(col,row,x,y);
                if(KIND(result)==0||distance<best){{u8*p=(u8*)&u.cand;*p=(*p&m16)|1;}u.cand.col=col;u.cand.row=row;if(SearchEU::func_0809E3A0(entry,&u.cand)==0){result=*(SearchResult*)&u.cand;best=distance;}}
            }
            col++;
        }while(col<=42);row++;}while(row<=24);
        break;
    }
    case 2:{
        SearchRawPoint t0,q0,t1,q1,t2,q2,t3,q3;
        SearchRawPoint *p0,*p1,*p2,*p3;
        SearchEU::func_08009AE4(&t0);q0=t0;p0=&q0;
        SearchEU::func_08009AF0(&t1);q1=t1;do{p1=&q1;}while(0);
        SearchEU::func_0800CE38(&t2);q2=t2;p2=&q2;
        SearchEU::func_0800C534(&t3);q3=t3;p3=&q3;
        switch((i32)pos.id){
        case 2:
            TRY(2,x,y);if(KIND(result))break;
            {i32 dx,dy;u32 d0,d1;dx=p0->x-x;dy=p0->y-y;d0=dx*dx+dy*dy;dx=p1->x-x;dy=p1->y-y;d1=dx*dx+dy*dy;if(d0<=d1){
                TRY(37,p2->x,p2->y);if(KIND(result))break;
                TRY(17,p3->x,p3->y);
            }else{
                TRY(17,p3->x,p3->y);if(KIND(result))break;
                TRY(37,p2->x,p2->y);
            }}break;
        case 37:
            TRY(37,x,y);if(KIND(result))break;
            TRY(2,p0->x,p0->y);if(KIND(result))break;
            TRY(17,p3->x,p3->y);break;
        case 17:
            TRY(17,x,y);if(KIND(result))break;
            TRY(2,p1->x,p1->y);if(KIND(result))break;
            TRY(37,p2->x,p2->y);break;
        }
        break;
    }
    }
    return result;
}
