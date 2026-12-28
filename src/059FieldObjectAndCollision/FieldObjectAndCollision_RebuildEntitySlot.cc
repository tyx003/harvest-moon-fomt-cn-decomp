/* HMcn semantic names: generated ABI aliases */
#define FieldObjectAndCollision_RebuildEntitySlot func_0801A674
#include "prelude.h"

#ifdef __cplusplus
namespace Link1 {extern "C" {
void *D_080A0510(u8*,u32);void *D_080A052C(u8*,u32);
void *D_080358F8(void*,i32,i32,i32);
void *D_08035890(void*,i32,i32,i32);
void *D_0803595C(void*,i32,i32,i32);
void *D_08035A98(void*,i32,i32,i32);
void *D_08035B04(void*,i32,i32,i32);
void *D_08035C40(void*,i32,i32,i32);
void *D_08035BD4(void*,i32,i32,i32);
void *D_08035CA4(void*,i32,i32,i32);
void *D_08035F80(void*,i32,i32,i32);
void *D_08035FEC(void*,i32,i32,i32);
void *D_08036054(void*,i32,i32,i32);
void *D_080360BC(void*,i32,i32,i32);
void *D_08036124(void*,i32,i32,i32);
void *D_0803618C(void*,i32,i32,i32);
void *D_0802213C(void*,i32,i32);void *D_0802363C(void*,i32,i32);i32 D_0802B680(i32,i32);
}}
#define D_080A0510 Link1::D_080A0510
#define D_080A052C Link1::D_080A052C
#define D_080358F8 Link1::D_080358F8
#define D_08035890 Link1::D_08035890
#define D_0803595C Link1::D_0803595C
#define D_08035A98 Link1::D_08035A98
#define D_08035B04 Link1::D_08035B04
#define D_08035C40 Link1::D_08035C40
#define D_08035BD4 Link1::D_08035BD4
#define D_08035CA4 Link1::D_08035CA4
#define D_08035F80 Link1::D_08035F80
#define D_08035FEC Link1::D_08035FEC
#define D_08036054 Link1::D_08036054
#define D_080360BC Link1::D_080360BC
#define D_08036124 Link1::D_08036124
#define D_0803618C Link1::D_0803618C
#define D_0802213C Link1::D_0802213C
#define D_0802363C Link1::D_0802363C
#define D_0802B680 Link1::D_0802B680
#endif
#ifdef __cplusplus
extern "C" {
#endif
typedef struct {u8 id;} Article1A;
void *__builtin_new(u32);
void *D_08009C44(void *);
i32 D_0800BA24(void *, i32);
void *D_0800C040(void *);
u32 GetCapacity__C4Coop(void *);
void *D_0800C680(void *, u32);
i32 D_0800C6B8(void *);
void *D_0800C874(void *, u32);
u32 D_0800CE54(void *);
i32 D_0800D038(void *);
void *D_0800D3B0(void *, u32);
void *D_0800D3D8(void *, u32);
i32 D_0800DF34(const Article1A *);
i32 D_0800E914(void *);
i32 D_0800E920(void *);
i32 IsRecordEmpty(void *);
i32 D_0800F1E4(void *);
i32 D_0800F238(void *);
i32 D_0800F324(void *);
i32 D_0800F6F4(void *, i32);
void *D_080200A4(void *,void *,void *,void *);
void *D_08021450(void *, void *, void *);
void *D_080229AC(void *, void *, void *);
void *D_080326C8(void *, void *, void *);
void *D_080336BC(void *,void *,i32,void *,void *);
void *D_08035B6C(void *,void *,void *,void *);
void *D_08035D08(void *,void *,void *,void *);
void *D_08035D74(void *,void *,void *,void *);
void *D_08035DDC(void *,void *,void *,void *);
void *D_08035F18(void *,void *,void *,void *);
void *D_080362C4(void *,void *,void *,void *);
void *D_08036324(void *,void *,void *,void *);
void *D_08036460(void *,void *,void *,void *);
void *D_080364C4(void *,void *,void *,void *);
void *D_0803658C(void *,void *,void *,void *);
void *D_080365F4(void *,void *,void *,void *);
void *D_08036658(void *,void *,void *,void *);
void *D_080367A4(void *,void *,void *,void *);
void *D_0803680C(void *,void *,void *,void *);
void *D_080368E0(void *,void *,void *,void *);
void *D_080369DC(void *,void *,void *,void *);
void *D_08036A40(void *,void *,void *,void *);
void *D_08036AA0(void *,void *,void *,void *);
void *D_08036AFC(void *,void *,void *,void *);
void *D_08036B58(void *,void *,void *,void *);
void *D_08036BC0(void *,void *,void *,void *);
void *func_080377F0(void *,void *,u32);
void *func_08037864(void *,void *,u32);
void *func_080378DC(void *,void *);
void *func_08037914(void *,void *);
void *D_08037A58(void *, void *, void *);
void *D_08037BAC(void *, void *, void *);
void *D_08037DBC(void *, void *, void *);
void *D_080384D4(void *, void *, void *);
void *func_08039638(void *, void *, void *);
void *D_0803A52C(void *, void *);
void *D_080A043C(void *);
void *D_080A0548(void *);
void *D_080A054C(void *);
extern u8*D_0300040C;

#define F1(p,T,o) (*(T*)((u8*)(p)+(o)))
#define GAME1 (F1(self,u8*,0x1038))
static inline void **slots1(u8*p,u32 i){void **v=(void**)(p+8);return v+i;}
static inline void destroy1(void*p){void **v=*(void***)((u8*)p+20);((void(*)(void*,int))v[2])(p,3);}
static inline void init1(void*p){void **v=*(void***)((u8*)p+20);((void(*)(void*))v[4])(p);}
void FieldObjectAndCollision_RebuildEntitySlot(u8*self,u32 index){
 if(*slots1(self,index)){destroy1(*slots1(self,index));*slots1(self,index)=0;}
 void*result=0;
 switch(index){
case 0:result=(void*)D_0802B680((i32)self,(i32)GAME1);break;
 case 0x2B:{u8*game=GAME1;if(game[0x219C]&0x10)break;void*held=game+0x1C2C;
 if(!(u8)IsRecordEmpty(held)&&D_0800F1E4(held)==2)break;
 void*memory=__builtin_new(0x44);u8*game2=GAME1;result=D_080200A4(memory,self,game2+0x1C70,game2+0x1CCC);break;}
 case 0x2C:{u8*game=GAME1;if(game[0x219A]&2)break;if(game[0x21A1]&4)break;void*horse=D_08009C44(game+0x14);if(!horse)break;
 void*memory=__builtin_new(0x40);result=D_08021450(memory,self,horse);break;}
 case 0x2E: case 0x2F: case 0x30: case 0x31: case 0x32: case 0x33: case 0x34: case 0x35:{u32 n=index-0x2E;void*held=GAME1+0x1C2C;
 if(!(u8)IsRecordEmpty(held)&&D_0800F1E4(held)==3&&D_0800F324(held)==n)break;
 if(n==D_0800C6B8(GAME1+0x410))break;if(n>=GetCapacity__C4Coop(GAME1+0x410))break;
 void*chicken=D_0800C874(GAME1+0x410,n);if(!chicken)break;void*memory=__builtin_new(0x3C);result=D_0802213C(memory,(i32)self,(i32)chicken);break;}
 case 0x36: case 0x37: case 0x38: case 0x39: case 0x3A: case 0x3B: case 0x3C: case 0x3D: case 0x3E: case 0x3F: case 0x40: case 0x41: case 0x42: case 0x43: case 0x44: case 0x45:{u32 n=index-0x36;u32 saved=n;if(n==D_0800D038(GAME1+0x5F0))break;if(n>=D_0800CE54(GAME1+0x5F0))break;
 void*animal=D_0800D3B0(GAME1+0x5F0,n);if(animal){void*memory=__builtin_new(0x3C);result=D_080229AC(memory,self,animal);break;}
 animal=D_0800D3D8(GAME1+0x5F0,saved);if(!animal)break;void*memory=__builtin_new(0x3C);result=D_0802363C(memory,(i32)self,(i32)animal);break;}
 case 0x4C: case 0x4D: case 0x4E: case 0x4F: case 0x50: case 0x51: case 0x52: case 0x53:{u32 n=index-0x4C;if(n>=GetCapacity__C4Coop(GAME1+0x410))break;void*egg=D_0800C680(GAME1+0x410,n);if(!egg)break;
 void*memory=__builtin_new(0x18);result=D_08037A58(memory,self,egg);break;}
 case 0x4B:{if(!(u8)D_0800E920(GAME1+0x1BD8))break;void*held=GAME1+0x1C2C;
 if(!(u8)IsRecordEmpty(held)&&D_0800F1E4(held)==1){Article1A a;*(volatile u8*)&a.id=D_0800F238(held);if(D_0800DF34(&a)==0x35)break;}
 i32 missing=D_0800F6F4(GAME1+0x1C38,0x35);if(missing!=-1)break;void*storage=D_0800C040(GAME1+0x1F4);if(storage&&D_0800BA24(storage,0x35)!=missing)break;
 void*memory=__builtin_new(0x2C);result=D_08037DBC(memory,self,GAME1+0x1CCC);break;}
 case 0x4A:{if(!(u8)D_0800E914(GAME1+0x1BD8))break;void*held=GAME1+0x1C2C;if(!(u8)IsRecordEmpty(held)&&D_0800F1E4(held)==4)break;
 void*memory=__builtin_new(0x1C);result=D_08037BAC(memory,self,GAME1+0x1CA0);break;}
 case 0x24:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,0,game+0x1CD4,game+0x14);break;}
 case 0x25:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,1,game+0x1CD4,game+0x14);break;}
 case 0x26:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,2,game+0x1CD4,game+0x14);break;}
 case 0x27:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,3,game+0x1CD4,game+0x14);break;}
 case 0x28:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,4,game+0x1CD4,game+0x14);break;}
 case 0x29:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,5,game+0x1CD4,game+0x14);break;}
 case 0x2A:{void*memory=__builtin_new(0x44);u8*game=GAME1;result=D_080336BC(memory,self,6,game+0x1CD4,game+0x14);break;}
 case 0x1:{void*memory=__builtin_new(0x48);result=D_08035890(memory,(i32)self,(i32)(GAME1+0x1D44),(i32)GAME1);break;}
 case 0x2:{void*memory=__builtin_new(0x48);result=D_080358F8(memory,(i32)self,(i32)(GAME1+0x1D58),(i32)GAME1);break;}
 case 0x3:{void*memory=__builtin_new(0x48);result=D_0803595C(memory,(i32)self,(i32)(GAME1+0x1D6C),(i32)GAME1);break;}
 case 0x4:{void*memory=__builtin_new(0x48);result=D_08035A98(memory,(i32)self,(i32)(GAME1+0x1D84),(i32)GAME1);break;}
 case 0x5:{void*memory=__builtin_new(0x48);result=D_08035B04(memory,(i32)self,(i32)(GAME1+0x1D98),(i32)GAME1);break;}
 case 0x6:{void*memory=__builtin_new(0x48);result=D_08035B6C(memory,self,GAME1+0x1DAC,GAME1);break;}
 case 0x7:{void*memory=__builtin_new(0x48);result=D_08035BD4(memory,(i32)self,(i32)(GAME1+0x1DC4),(i32)GAME1);break;}
 case 0x8:{void*memory=__builtin_new(0x48);result=D_08035C40(memory,(i32)self,(i32)(GAME1+0x1DD8),(i32)GAME1);break;}
 case 0x9:{void*memory=__builtin_new(0x48);result=D_08035CA4(memory,(i32)self,(i32)(GAME1+0x1DEC),(i32)GAME1);break;}
 case 0xA:{void*memory=__builtin_new(0x48);result=D_08035D08(memory,self,GAME1+0x1E00,GAME1);break;}
 case 0xB:{void*memory=__builtin_new(0x48);result=D_08035D74(memory,self,GAME1+0x1E14,GAME1);break;}
 case 0xC:{void*memory=__builtin_new(0x48);result=D_08035DDC(memory,self,GAME1+0x1E28,GAME1);break;}
 case 0xD:{void*memory=__builtin_new(0x48);result=D_08035F18(memory,self,GAME1+0x1E40,GAME1);break;}
 case 0xE:{void*memory=__builtin_new(0x48);result=D_08035F80(memory,(i32)self,(i32)(GAME1+0x1E54),(i32)GAME1);break;}
 case 0xF:{void*memory=__builtin_new(0x48);result=D_08035FEC(memory,(i32)self,(i32)(GAME1+0x1E68),(i32)GAME1);break;}
 case 0x10:{void*memory=__builtin_new(0x48);result=D_08036054(memory,(i32)self,(i32)(GAME1+0x1E7C),(i32)GAME1);break;}
 case 0x11:{void*memory=__builtin_new(0x48);result=D_080360BC(memory,(i32)self,(i32)(GAME1+0x1E90),(i32)GAME1);break;}
 case 0x12:{void*memory=__builtin_new(0x48);result=D_08036124(memory,(i32)self,(i32)(GAME1+0x1EA4),(i32)GAME1);break;}
 case 0x13:{void*memory=__builtin_new(0x48);result=D_0803618C(memory,(i32)self,(i32)(GAME1+0x1EB8),(i32)GAME1);break;}
 case 0x14:{void*memory=__builtin_new(0x48);result=D_080362C4(memory,self,GAME1+0x1ED0,GAME1);break;}
 case 0x15:{void*memory=__builtin_new(0x48);result=D_08036324(memory,self,GAME1+0x1EE4,GAME1);break;}
 case 0x16:{void*memory=__builtin_new(0x48);result=D_08036460(memory,self,GAME1+0x1EFC,GAME1);break;}
 case 0x17:{void*memory=__builtin_new(0x48);result=D_080364C4(memory,self,GAME1+0x1F10,GAME1);break;}
 case 0x18:{void*memory=__builtin_new(0x48);result=D_0803658C(memory,self,GAME1+0x1F24,GAME1);break;}
 case 0x19:{void*memory=__builtin_new(0x48);result=D_08036658(memory,self,GAME1+0x1F38,GAME1);break;}
 case 0x1A:{void*memory=__builtin_new(0x48);result=D_080367A4(memory,self,GAME1+0x1F50,GAME1);break;}
 case 0x1B:{void*memory=__builtin_new(0x48);result=D_0803680C(memory,self,GAME1+0x1F64,GAME1);break;}
 case 0x1C:{void*memory=__builtin_new(0x48);result=D_080368E0(memory,self,GAME1+0x1F7C,GAME1);break;}
 case 0x1D:{void*memory=__builtin_new(0x48);result=D_080369DC(memory,self,GAME1+0x1F90,GAME1);break;}
 case 0x1E:{void*memory=__builtin_new(0x48);result=D_08036A40(memory,self,GAME1+0x1FA4,GAME1);break;}
 case 0x1F:{void*memory=__builtin_new(0x48);result=D_08036AA0(memory,self,GAME1+0x1FB8,GAME1);break;}
 case 0x20:{void*memory=__builtin_new(0x48);result=D_08036AFC(memory,self,GAME1+0x1FD0,GAME1);break;}
 case 0x21:{void*memory=__builtin_new(0x48);result=D_08036B58(memory,self,GAME1+0x1FE4,GAME1);break;}
 case 0x22:{void*memory=__builtin_new(0x48);result=D_080365F4(memory,self,GAME1+0x1FFC,GAME1);break;}
 case 0x23:{void*person=D_080A043C(GAME1+0x1CD4);if(!person)break;void*memory=__builtin_new(0x4C);result=D_08036BC0(memory,self,person,GAME1);break;}
 case 0x54:result=D_0803A52C(self,GAME1+0x3494);break;
 case 0x2D:{void*memory=__builtin_new(0x54);result=func_08039638(memory,self,GAME1+0x34DC);break;}
 case 0x46: case 0x47: case 0x48: case 0x49:{u32 n=index-0x46;u8*records=D_0300040C+0x524;void*memory=__builtin_new(0x34);result=D_080326C8(memory,self,records+n*12);break;}
 case 0x55: case 0x56: case 0x57:{u32 n=index-0x55;void*person=D_080A0510(GAME1+0x1CD4,n);result=func_080377F0(self,person,n);break;}
 case 0x58: case 0x59: case 0x5A:{u32 n=index-0x58;void*person=D_080A052C(GAME1+0x1CD4,n);result=func_08037864(self,person,n);break;}
 case 0x5B:{void*person=D_080A0548(GAME1+0x1CD4);result=func_080378DC(self,person);break;}
 case 0x5C:{void*person=D_080A054C(GAME1+0x1CD4);result=func_08037914(self,person);break;}
 case 0x5D:{void*memory=__builtin_new(0x1C);result=D_080384D4(memory,self,GAME1+0x214C);break;}
 }
 if(result){*slots1(self,index)=result;init1(result);}
}

#ifdef __cplusplus
}
#endif
