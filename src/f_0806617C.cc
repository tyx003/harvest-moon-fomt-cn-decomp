/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#include <new>
#include <vector.h>
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
typedef unsigned char u8;
typedef signed char i8;
typedef unsigned short u16;
typedef signed short i16;
typedef unsigned int u32;
typedef signed int i32;
#define NULL ((void *)0)
#define FIELD(p,o) (*(u32 *)((u8 *)(p)+(o)))

struct Size { Size() {} Size(u32 x, u32 y) : w(x), h(y) {} i16 w, h; };
extern void *func_080CFA7C(u32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(u32);
void *func_080D314C(void *, const void *, unsigned long);
void func_080D33E8(void *,const void *,u32);
u32 func_080D3330(const u8 *);
}
extern "C" void DmaTransfer_BuildCopyDescriptor(void *, const void *, u32, u32);
struct Elem { Elem(const void *src,u32 dst,u32 n){ DmaTransfer_BuildCopyDescriptor(this,src,dst,n); } i32 a, b, c, d; ~Elem() {} };

template<class T> struct Alloc {
 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)func_080CFAE4(p);}
};
static inline void* bytesAllocate(u32 n){void*p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
template<class T> inline T* Alloc<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate(n*sizeof(T)) : 0;}
template<class T> inline Alloc<T>& __stl_alloc_rebind(Alloc<T>&a,const T*){return a;}
template<class T> inline Alloc<T> __stl_alloc_create(const Alloc<T>&a,const T*){return a;}
struct RowMarker {i16 row;i32 column;u32 data8,dataC;RowMarker(){} RowMarker(i32 y,i32 x){column=x;row=y;} ~RowMarker(){}};
template<class T,int N> struct FixedList { u32 n; T items[N];
 void push_back(const T &v){ if(n<N){T*p=items+n;if(p)new(p)T(v);++n;} } };
typedef FixedList<RowMarker,61> List61;
typedef FixedList<RowMarker,60> List60;
template<class T> struct MyVec {
  typedef unsigned long size_type; typedef T* pointer;
  T *_M_start; T *_M_finish; Alloc<T> _M_alloc; T *_M_eos;
  size_type size() const { return size_type(_M_finish - _M_start); }
  void _M_clear() { _Destroy(_M_start, _M_finish); _M_alloc.deallocate(_M_start, _M_eos - _M_start); }
  void _M_set(pointer s, pointer f, pointer e) { _M_start = s; _M_finish = f; _M_eos = e; }
  void _M_insert_overflow(pointer __position, const T& __x, __false_type, size_type __fill_len, bool __atend = false) {
    union { size_type v; } __o; __o.v = size();
    const size_type __len = __o.v + max(__o.v, __fill_len);
    pointer __new_start = _M_alloc.allocate(__len);
    pointer __new_finish = __new_start;
    __new_finish = __uninitialized_copy(_M_start, __position, __new_start, __false_type());
    if (__fill_len == 1) { _Construct(__new_finish, __x); ++__new_finish; }
    else __new_finish = __uninitialized_fill_n(__new_finish, __fill_len, __x, __false_type());
    if (!__atend) __new_finish = __uninitialized_copy(__position, _M_finish, __new_finish, __false_type());
    _M_clear();
    _M_set(__new_start, __new_finish, __new_start + __len);
  }
  void push_back(const T& __x) {
    if (_M_finish != _M_eos) { _Construct(_M_finish, __x); ++_M_finish; }
    else _M_insert_overflow(_M_finish, __x, __false_type(), 1UL, true);
  }
};
typedef MyVec<Elem> Vec;

extern "C" {
#define Field(p,T,o) (*(T*)((u8*)(p)+(o)))
extern void *func_0807685C(void *,void *,void *,i32,const void *);
extern Vec *SceneContext_GetTransferQueue(void *);
extern void func_0804E718(Size,void *,u32,void *,const void *);
extern void func_0804E81C(u16 *,u16,u32,u32,u16,i32);
extern void func_0804EB50(u32,u16 *,u32,i32,i32);
extern void func_0804EBDC(i32,u16 *,u32,i32,i32);
extern i32 func_080D0692(i32,i32),func_080D0706(i32,i32);
extern void func_08075A80(void *,i16);
struct HistoryAmount {i32 first,second;};
extern HistoryAmount *func_0809AA50(void *,u32),*func_0809AA70(void *,u32);
#define AppendMarker(object,offset,cap,R_,C_) { marker.column=(C_); marker.row=(R_); ((List##cap*)((u8*)(object)+(offset)))->push_back(marker); }
static inline u8 *Acc(u8 *base, unsigned int offset) { return base + offset; }
static inline void Draw22(u8 *self, u32 off, const void *text) { func_0804E718(Size(2, 2), self + off, 0, 0, text); }
static inline void Draw42(u8 *self, u32 off, const void *text) { func_0804E718(Size(4, 2), self + off, 0, 0, text); }
static inline void Draw62(u8 *self, u32 off, const void *text) { func_0804E718(Size(6, 2), self + off, 0, 0, text); }
static inline void Draw82(u8 *self, u32 off, const void *text) { func_0804E718(Size(8, 2), self + off, 0, 0, text); }
#define UPLOADT(buf, t, k, bytes) { Vec *v; u32 n; Vec *v0 = SceneContext_GetTransferQueue(Field(object,void*,0)); n = bytes; v = v0; v->push_back(Elem(buf, MEM_VRAM + t * 0x20, n)); }
#define UPLOADK(buf, dst, bytes) { Vec *v; const void *b; v = SceneContext_GetTransferQueue(Field(object,void*,0)); b = buf; v->push_back(Elem(b, dst, bytes)); }
struct Date { u8 season:2; u8 day:5;
 u32 mday(){return day+1;} u32 getS(){return season;} u32 getD(){return day;}
 inline void prev(); } __attribute__((packed));
struct Clock { u8 pad[16]; u8 dow:3; u8 week:5; Date date; u8 hour:5; u32 count(){return week*7+dow;} } __attribute__((packed));
struct Season { u8 v:2; Season(const Date &d){ u8 t=d.season; u32 a=t&3; v=0; v=t; } Season(u32 t){ v=t; v=t; } u32 minus(u32 n){ return (v-n)&3; } } __attribute__((packed));
inline void Date::prev(){ u32 d=day; if(d==0){ u32 t=getS(); Season s(t); season=s.minus(1)+(((u32)(u16)t)>>16); d=29;} else d--; day=d; }
struct History { u32 a; u8 big:1; u32 days; u32 isBig(){return big;} };
#define CLOCK ((Clock*)Field(object,u32,0x58C))
#define HIST ((History*)(Field(object,u8*,0x58C)+0x1AA8))
static inline u8 *Map(void *v){ return Field(v,u8*,0x18); }
static inline u16 *Row(void *v,i32 r){ return (u16*)(Map(v)+(r<<6)); }
static inline u16 *Cell(void *v,i32 r,i32 i){ return Row(v,r)+i; }
static inline History *Hist(u8 *o){ return (History*)(Field(o,u8*,0x58C)+0x1AA8); }
static inline i32 Right(i32 b){ return b+18; }
#define CELL(r,c) Cell(view,r,c)
#define TILES(r,c,id,w,h,pal) func_0804E81C(CELL(r,c),id,w,h,pal,32)
#define DEC(r,c,n) func_0804EBDC(n,CELL(r,c),0x150,0,32)
#define UDEC(r,c,n) func_0804EB50(n,CELL(r,c),0x120,0,32)
void *func_0806617C(u8 *const object,void *owner,void *state) {
 i32 t38,t48,t4C,t50,t54;
 func_0807685C(object,owner,state,150,(void*)0x080FB1C4);
 Field(object,u32,0x5B4)=0x080E6E48;Field(object,u32,0xDE8)=0;Field(object,u32,0x11BC)=0;
 void *view=Field(object,void*,4);
 t38=0x38; Draw22(object,0x748,(void*)0x080FB170); i32 t70; UPLOADT(Acc(object,0x748),t38,0x38,0x80);
 Draw22(object,0x5BC,(void*)0x080FB140); i32 t3C=0x3C; UPLOADT(Acc(object,0x5BC),t3C,0x3C,0x80);
 i32 t40;
 i32 pt40_0; i32 pt40_1; i32 pt40_2; i32 pt40_3; i32 pt40_4; i32 pt40_5; i32 pt40_6; i32 pt40_7; i32 pt40_8; i32 pt40_9; i32 pt40_10; i32 pt40_11; i32 pt40_12; i32 pt40_13; i32 pt40_14; i32 pt40_15; i32 pt40_16; i32 pt40_17; i32 pt40_18; i32 pt40_19; i32 pt40_20; i32 pt40_21; i32 pt40_22; i32 pt40_23; i32 pt40_24; i32 pt40_25; i32 pt40_26; i32 pt40_27; i32 pt40_28; i32 pt40_29; i32 pt40_30; i32 pt40_31; i32 pt40_32; i32 pt40_33; i32 pt40_34; i32 pt40_35; i32 pt40_36; i32 pt40_37; i32 pt40_38; i32 pt40_39; i32 pt40_40; i32 pt40_41; i32 pt40_42; i32 pt40_43; i32 pt40_44; i32 pt40_45; i32 pt40_46; i32 pt40_47; i32 pt40_48; i32 pt40_49; i32 pt40_50; i32 pt40_51; i32 pt40_52; i32 pt40_53; i32 pt40_54; i32 pt40_55; i32 pt40_56; i32 pt40_57; i32 pt40_58; i32 pt40_59; i32 pt40_60; i32 pt40_61; i32 pt40_62; i32 pt40_63; i32 pt40_64; i32 pt40_65; i32 pt40_66; i32 pt40_67; i32 pt40_68; i32 pt40_69; i32 pt40_70; i32 pt40_71; i32 pt40_72; i32 pt40_73; i32 pt40_74; i32 pt40_75; i32 pt40_76; i32 pt40_77; i32 pt40_78; i32 pt40_79; t40=0x40; Draw22(object,0x640,(void*)0x080FB1D0); UPLOADT(Acc(object,0x640),t40,0x40,0x80);
 i32 t44=0x44; Draw22(object,0x6C4,(void*)0x080FB1D4); UPLOADT(Acc(object,0x6C4),t44,0x44,0x80);
 t48=0x48; Draw22(object,0x7CC,(void*)0x080FB15C); UPLOADT(Acc(object,0x7CC),t48,0x48,0x80);
 t4C=0x4C; Draw22(object,0x850,(void*)0x080FB160); UPLOADT(Acc(object,0x850),t4C,0x4C,0x80);
 t50=0x50; Draw22(object,0x8D4,(void*)0x080FB164); UPLOADT(Acc(object,0x8D4),t50,0x50,0x80);
 t54=0x54; Draw22(object,0x958,(void*)0x080FB168); UPLOADT(Acc(object,0x958),t54,0x54,0x80);
 i32 t58=0x58; Draw42(object,0x9DC,(void*)0x080FB1D8); UPLOADT(Acc(object,0x9DC),t58,0x58,0x100);
 i32 t60=0x60; Draw42(object,0xAE0,(void*)0x080FB1E0); UPLOADT(Acc(object,0xAE0),t60,0x60,0x100);
 i32 pt80_0; i32 pt80_1; i32 pt80_2; i32 pt80_3; i32 pt80_4; i32 pt80_5; i32 pt80_6; i32 pt80_7; i32 pt80_8; i32 pt80_9; i32 pt80_10; i32 pt80_11; i32 pt80_12; i32 pt80_13; i32 pt80_14; i32 pt80_15; i32 pt80_16; i32 pt80_17; i32 pt80_18; i32 pt80_19; i32 pt80_20; i32 pt80_21; i32 pt80_22; i32 pt80_23; i32 pt80_24; i32 pt80_25; i32 pt80_26; i32 pt80_27; i32 pt80_28; i32 pt80_29; i32 pt80_30; i32 pt80_31; i32 pt80_32; i32 pt80_33; i32 pt80_34; i32 pt80_35; i32 pt80_36; i32 pt80_37; i32 pt80_38; i32 pt80_39; i32 pt80_40; i32 pt80_41; i32 pt80_42; i32 pt80_43; i32 pt80_44; i32 pt80_45; i32 pt80_46; i32 pt80_47; i32 pt80_48; i32 pt80_49; i32 pt80_50; i32 pt80_51; i32 pt80_52; i32 pt80_53; i32 pt80_54; i32 pt80_55; i32 pt80_56; i32 pt80_57; i32 pt80_58; i32 pt80_59; i32 t68=0x68; Draw42(object,0xBE4,(void*)0x080FB1E8); UPLOADT(Acc(object,0xBE4),t68,0x68,0x100);
 t70=0x70; Draw42(object,0xCE8,(void*)0x080FB1F0); UPLOADT(Acc(object,0xCE8),t70,0x70,0x100);
 UPLOADK((void*)0x084D8F38,(MEM_VRAM + 0x10200),0x80);
 UPLOADK((void*)0x084D8FB8,(MEM_PALETTE + 0x240),0x20);
 UPLOADK((void*)0x084D6C38,(MEM_VRAM + 0x2A00),0x1A0);
 UPLOADK((void*)0x084D7618,(MEM_VRAM + 0x1000),0x120);
 UPLOADK((void*)0x084D7058,(MEM_VRAM + 0x1120),0x120);
 UPLOADK((void*)0x084D7738,(MEM_PALETTE + 0x40),0x20);
 UPLOADK((void*)0x084D6BF8,(MEM_VRAM + 0x100A0),0x20);
 UPLOADK((void*)0x084D6C18,(MEM_PALETTE + 0x220),0x20);
 i32 prow_0; i32 prow_1; i32 prow_2; i32 prow_3; i32 prow_4; i32 prow_5; i32 prow_6; i32 prow_7; i32 prow_8; i32 prow_9; i32 prow_10; i32 prow_11; i32 prow_12; i32 prow_13; i32 prow_14; i32 prow_15; i32 prow_16; i32 prow_17; i32 prow_18; i32 prow_19; i32 prow_20; i32 prow_21; i32 prow_22; i32 prow_23; i32 prow_24; i32 prow_25; i32 prow_26; i32 prow_27; i32 prow_28; i32 prow_29; i32 prow_30; i32 prow_31; i32 prow_32; i32 prow_33; i32 prow_34; i32 prow_35; i32 prow_36; i32 prow_37; i32 prow_38; i32 prow_39; i32 prow_40; i32 prow_41; i32 prow_42; i32 prow_43; i32 prow_44; i32 prow_45; i32 prow_46; i32 prow_47; i32 prow_48; i32 prow_49; i32 prow_50; i32 prow_51; i32 prow_52; i32 prow_53; i32 prow_54; i32 prow_55; i32 prow_56; i32 prow_57; i32 prow_58; i32 prow_59; i32 prow_60; i32 prow_61; i32 prow_62; i32 prow_63; i32 prow_64; i32 prow_65; i32 prow_66; i32 prow_67; i32 prow_68; i32 prow_69; i32 prow_70; i32 prow_71; i32 prow_72; i32 prow_73; i32 prow_74; i32 prow_75; i32 prow_76; i32 prow_77; i32 prow_78; i32 prow_79; i32 prow_80; i32 prow_81; i32 prow_82; i32 prow_83; i32 prow_84; i32 prow_85; i32 prow_86; i32 prow_87; i32 prow_88; i32 prow_89; i32 prow_90; i32 prow_91; i32 prow_92; i32 prow_93; i32 prow_94; i32 prow_95; i32 prow_96; i32 prow_97; i32 prow_98; i32 prow_99; RowMarker marker; i32 row=4;
 Date date=CLOCK->date;
 u32 year; { Clock *c=CLOCK; year=min((u32)200,c->count()); }
 if(CLOCK->hour<=5){ date.prev(); if(date.getS()==3)if(date.getD()==29)--year; }
 UDEC(row,6,year); TILES(row,7,t60,4,2,0); TILES(row,13,t48+date.season*4,2,2,0); TILES(row,15,t58,4,2,0);
 TILES(row+3,5,t40,2,2,0); TILES(row+5,5,t44,2,2,0);
 i32 a=func_0809AA70(HIST,0)->first;
 i32 b=func_0809AA70(HIST,0)->second;
 UDEC(row+3,26,a); UDEC(row+5,26,b);
 TILES(row+3,27,t3C,2,2,0); TILES(row+5,27,t3C,2,2,0);
 row+=8; AppendMarker(object,0xDE8,61,row*8,16);
 TILES(row+1,4,0x15b,1,1,0);
 if(HIST->isBig()) DEC(row+1,10,100000); else DEC(row+1,9,10000);
 TILES(row+1,12,t68,4,2,0); TILES(row+1,20,t70,4,2,0); row+=2;
 u32 divisor=HIST->isBig()?100000:10000;
 for(u32 i=0;i<Field(Field(object,u8*,0x58C),u32,0x1AB0)&&i<date.mday();++i){
  i32 bar=0;
  UDEC(row+1,4,date.mday()-i); TILES(row+1,5,t38,2,2,0);
  AppendMarker(object,0xDE8,61,row*8,64);AppendMarker(object,0xDE8,61,row*8,208);
  AppendMarker(object,0x11BC,60,(row+2)*8,64); marker.column=224; ((List60*)((u8*)(object)+0x11BC))->push_back(marker);
  u32 first; do{ first=func_0809AA50(HIST,i)->first; }while(0);
  i32 whole=func_080D0692(first,divisor);
  if(whole){ TILES(row+1,10,0x15a,1,1,0);
   if(whole>100) DEC(row+1,15,whole); else if(whole>10) DEC(row+1,14,whole); else DEC(row+1,13,whole); }
  i32 fraction=func_080D0692(func_080D0706(first,divisor)*80,divisor);
  for(bar=0;bar<fraction/8;++bar) func_0804E81C(Row(view,row+2)+(17-bar),0x88,1,1,2,32);
  if(bar<=9){ func_0804E81C(Row(view,row+2)+(17-bar),fraction-fraction/8*8+0x80,1,1,2,32); for(++bar;bar<=9;++bar) func_0804E81C(Row(view,row+2)+(17-bar),0x80,1,1,2,32); }
  bar=0;
  u32 second; { u32 t2=func_0809AA50(HIST,i)->second; second=t2; whole=func_080D0692(t2,divisor); }
  if(whole){ TILES(row+1,25,0x15a,1,1,0); DEC(row+1,24,whole); }
  fraction=func_080D0692(func_080D0706(second,divisor)*80,divisor);
  for(;bar<fraction/8;++bar) TILES(row+2,bar+18,0x91,1,1,2);
  if(bar<=9){ func_0804E81C(Row(view,row+2)+Right(bar),fraction-fraction/8*8+0x89,1,1,2,32); for(++bar;bar<=9;++bar) TILES(row+2,bar+18,0x89,1,1,2); }
  row+=3;
 }
 ++row;
 u32 i=1; if(i<Field(Field(object,u8*,0x58C),u32,0x1BA4)) do{
  Season s(date);
  u32 si=s.minus(i);
  TILES(row,2,t48+si*4,2,2,0);
  TILES(row,5,t40,2,2,0); TILES(row+2,5,t44,2,2,0);
  i32 a; a=0; a=1; a=2; a=3; a=4; a=5; a=6; a=7; a=8; a=func_0809AA70(Hist(object),i)->first; i32 b=func_0809AA70(Hist(object),i)->second;
  UDEC(row,26,a); UDEC(row+2,26,b); TILES(row,27,t3C,2,2,0); TILES(row+2,27,t3C,2,2,0); row+=5;
 }while(++i<Field(Field(object,u8*,0x58C),u32,0x1BA4));
 func_08075A80(view,(i16)(row*8)); row=100; row=101; row=102; row=103; row=104; row=105; row=106; row=107; row=108; row=109; row=110; row=111; row=112; row=113; row=114; row=115; row=116; row=117; row=118; row=119; row=120; row=121; row=122; row=123; row=124; row=125; row=126; row=127; row=128; row=129; row=130; row=131; row=132; row=133; row=134; row=135; row=136; row=137; row=138; row=139; row=140; row=141; row=142; row=143; row=144; row=145; row=146; row=147; row=148; row=149; row=150; row=151; row=152; row=153; row=154; row=155; row=156; row=157; row=158; row=159; row=160; row=161; row=162; row=163; row=164; row=165; row=166; row=167; row=168; row=169; row=170; row=171; row=172; row=173; row=174; row=175; row=176; row=177; row=178; row=179; row=180; row=181; row=182; row=183; row=184; row=185; row=186; row=187; row=188; row=189; row=190; row=191; row=192; row=193; row=194; row=195; row=196; row=197; row=198; row=199; row=200; row=201; row=202; row=203; row=204; row=205; row=206; row=207; row=208;return object;
}
}
