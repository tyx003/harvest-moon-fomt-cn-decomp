#include "prelude.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

struct CommandLink {
 CommandLink *previous,*next;
 CommandLink():previous(0),next(0){}
 virtual i32 Execute()=0;
 virtual ~CommandLink();
};
struct TilemapClearCommand : CommandLink {
 i32 x,y,width,height;
 u32 bank:5,tile:10,palette:4;
 virtual i32 Execute();
 virtual ~TilemapClearCommand();
 TilemapClearCommand(i32 a,i32 b,i32 c,i32 d,i32 e,i32 f,i32 g);
};
TilemapClearCommand::TilemapClearCommand(i32 a,i32 b,i32 c,i32 d,i32 e,i32 f,i32 g):
 x(a),y(b),width(c),height(d),bank(e),tile(f),palette(g){}
