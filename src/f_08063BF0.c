#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct{u16 y;u32 a,b,c;} Elem;
typedef struct{Elem*begin,*end,*unused,*cap;} Vec;
void*func_080CFA7C(u32);void*func_080D3378(u32);void func_080CFAE4(void*);
i32 func_0809AC50(i32);u32 func_08063B9C(i32);i32 func_0809AC2C(i32);
i32 func_08063B3C(void*,i32,i32);u16 func_08063BC4(i32);u32 func_0809AC58(i32);
u32 func_080D0692(u32,u32);u32 func_080D0706(u32,u32);
void func_0804E81C(void*,u16,i32,i32,i32,i32);
void func_0804EB50(u32,void*,i32,i32,i32);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(Elem *first, Elem *last) { for (; first != last; first++) { } }
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); Elem *new_start = AllocElems(len); Elem *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { Elem *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Vec *v, const Elem *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
typedef struct{u8 season:2;u8 day:5;u8 hi:1;} __attribute__((packed)) Date;
static inline u8 back63(Date*d,u32 total){u32 rem,quot,day;if(total<=29){rem=total;quot=0;}else{rem=func_080D0706(total,30);quot=func_080D0692(total,30);}{u32 raw=*(u8*)d;{u32 f=(raw<<25)>>27;u32 t;t=rem-30;day=f-t;}if(day<=29)quot++;else day-=30;{u32 s=((u32)*(u8*)d<<30)>>30;u32 keep=-4;s-=quot;s&=3;*(u8*)d=(keep&*(volatile u8*)d)|s;}d->day=day;}return *(u8*)d;}
void func_08063BF0(u8*object,i32 index,i32 item,i32 a,i32 b){
Elem first,second;u8*state;u32 row,count,i,tile,total,rem,quot,day,season,extra,offset;u8 bits;
row=index*5+5;first.y=row*8;first.a=8;first.b=a;first.c=b;
PushBack((Vec*)(object+0x594),&first);
{u8*manager=*(u8**)(object+4);u32 g;
if((u8)func_0809AC50(item)){u32 r2=row-2;u8*m=*(u8**)(manager+24);func_0804E81C(m+(r2<<6)+2,116,2,2,1,32);}
count=func_08063B9C(item);
{u32 x;i=0;if(i<count){x=10;top:do{u8*m=*(u8**)(manager+24);func_0804E81C(m+((row+2)<<6)+x,120,1,1,2,32);x+=2;do{i++;}while(0);}while(0);if(i<count)goto top;}}
second.y=row*8;second.a=func_08063B3C(object,index,func_0809AC2C(item));
{u32 q=index&3;tile=q<<1;tile+=q;tile<<=3;tile+=384;}
func_0804E81C(*(u8**)(manager+24)+(row<<6)+6,tile,12,2,0,32);
second.b=MEM_VRAM+(tile<<5);second.c=768;
PushBack((Vec*)(object+0x5A4),&second);
{u16*map=(u16*)(*(u8**)(manager+24)+(row<<6)+32);tile=func_08063BC4(item);func_0804E81C(map,tile,6,2,0,32);}
func_0804EB50(func_080D0692(func_0809AC58(item),120),*(u8**)(manager+24)+(row<<6)+52,288,0,32);
func_0804E81C(*(u8**)(manager+24)+(row<<6)+54,108,2,2,0,32);
extra=0;if((((u32)(*(u8**)(object+0x58C))[18]<<27)>>27)<=5)extra=1;
{u8 date[1];{u32 c=func_0809AC58(item);u8*pp=*(u8**)(object+0x58C);total=c+extra;date[0]=pp[17];}
{u8 dv=back63((Date*)date,total);

{u8*mm=*(u8**)(manager+24);offset=(row+2)<<6;func_0804E81C(mm+offset+42,(u16)(((((u32)dv<<30)>>12)+0x5C0000)>>16),2,2,0,32);}
func_0804EB50((((u32)dv<<25)>>27)+1+(((u32)(u16)(g+dv))>>16),*(u8**)(manager+24)+offset+52,288,0,32);
func_0804E81C(*(u8**)(manager+24)+offset+54,112,2,2,0,32);
}
}
}
}
