/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops113_ResetNpcInteraction func_08015524
#include "prelude.h"
/* ABI: D_0800CE54 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 D_0800CE54();
/* ABI: GetCapacity__C4Coop full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 GetCapacity__C4Coop();

void *D_0800C874(u8 *object, u32 index);
void D_0800C8FC(u8 *object, u32 index);
i32 D_0800D400(u8 *object, u32 index);
void D_0800D4B4(u8 *object, u32 index);
i32 D_0800F1E4(u8 *object);
i32 D_0800F324(u8 *object);
void D_0800F370(u8 *object);
u32 D_0809AF4C(void *);
void _call_via_r2(void *object, i32 a, void *b);
i32 IsRecordEmpty();
static inline u8 *At(u8 **f,u32 off){return *f+off;}
static inline void Dispatch(void **slot,u32 index,u32 bias){void *q=*slot;void **v=*(void***)q;_call_via_r2(q,index+bias,v[15]);}
static inline void UpdateCoop(u8 *obj)
{
 u8 **f;
 u32 i,count;
 f=(u8**)(obj+0x8C);
 count=GetCapacity__C4Coop(At(f,0x410));
 for(i=0;i<count;i++){
  void *item;
  item=(void*)D_0800C874(At(f,0x410),i);
  if(item){if(D_0809AF4C(item)==1){Dispatch((void**)(obj+0xA8),i,0x2E);D_0800C8FC(At(f,0x410),i);}}
 }
}
static inline u8 **UpdateRec(u8 **f)
{
 u8 *rec;
 u8 **saved;
 u8 empty;
 rec=At(f,0x1C2C);
 empty=IsRecordEmpty(rec);
 saved=f;
 if((u8)empty==0&&D_0800F1E4(rec)==3){if(D_0800C874(At(f,0x410),D_0800F324(rec))==0)D_0800F370(At(f,0x1C2C));}
 return saved;
}
static inline void UpdateBarn(u8 **f,u8 *obj)
{
 u32 i,count;
 u8 **g;
 void **slot;
 count=D_0800CE54(At(f,0x5F0));
 i=0;
 if(i<count){
  g=f;
  slot=(void**)(obj+0xA8);
  do{
   void *item;
   item=(void*)D_0800D400(At(g,0x5F0),i);
   if(item){if(D_0809AF4C(item)==1){Dispatch(slot,i,0x36);D_0800D4B4(At(g,0x5F0),i);}}
   i++;
  }while(i<count);
 }
}
void NpcWorldScriptCommands_ops113_ResetNpcInteraction(u8 *arg0)
{
 u8 *obj;
 u8 *o;
 o=*(u8**)(arg0+4);
 obj=o;
 UpdateCoop(o);
 UpdateBarn(UpdateRec((u8**)(obj+0x8C)),obj);
}
