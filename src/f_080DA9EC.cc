/* HMcn semantic names: generated ABI aliases */
#define SceneController_Construct func_08011DA4
#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef unsigned int u32;typedef unsigned short u16;typedef unsigned char u8;typedef short i16;
struct __attribute__((packed,aligned(2))) Location {u16 map:10;i16 x:16,y:16;};
struct Input{u32 unused;u8 flag;Location location;int id,kind;};
struct Record{Record(int t):tag(t){}u32 tag;u8 flag;u32 map:16;i16 x,y;};
struct Object{virtual ~Object();};
extern "C" void*func_080005D4(u32);extern "C" Object*SceneController_Construct(void*,int,const Record&);
template<class T>struct Auto;template<class T>struct Ref{Auto<T>&source;T*value;Ref(Auto<T>&s,T*v):source(s),value(v){}};template<class T>struct Auto{T*ptr;Auto(T*p=0):ptr(p){}Auto(const Ref<T>&ref){T*v=ref.value;ref.source.ptr=0;ptr=v;}Auto(const Auto&a):ptr(a.ptr){const_cast<Auto&>(a).ptr=0;}~Auto(){delete ptr;}Ref<T>Move(){return Ref<T>(*this,ptr);}};
extern "C" Auto<Object> func_080DA9EC(const Input*in){Record rec(41);switch(in->kind){case 0:rec=Record(1);break;case 1:rec=Record(4);break;case 2:if((rec.flag=in->flag)){rec.map=in->location.map;rec.x=in->location.x;rec.y=in->location.y;}break;}Auto<Object> result(SceneController_Construct(func_080005D4(8),in->id,rec));return result.Move();}
