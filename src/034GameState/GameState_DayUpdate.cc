/* HMcn semantic names: generated ABI aliases */
#define GameState_DayUpdate func_08010F34
#include "prelude.h"

extern "C" {
extern u8 D_080F05B2[];
i32 D_0809FE54(void *);
u8 *D_080A0EB8(void *);
i32 D_0809DEE4(void *);
i32 D_0809DEEC(void *);
i32 func_080D099C(void);
void D_08009C74(void *,i32,void *);
void D_0800AB04(void *,i32);
void D_0800EE40(void *);
void D_0809B5E0(void *);
void D_08011548(void *);
void D_080A0550(void *,void *,void *,void *,void *);
void D_0803D458(void *,void *);
u8 D_0809E5A8(void *);
i32 D_0809E5A0(void *);
u32 D_0800BEF4(void *);
void D_0800C004(void *);
void D_0800C0DC(void *);
void D_0800C74C(u8 *);
void D_0800D1F4(void *);
void D_08010F10(void *);
void D_0800C078(void *,i32);
void D_0800C09C(void *,i32);
void D_0800C0C0(void *,i32);
void D_0809E60C(void *);
void D_0809E680(void *);
u8 D_0809E718(void *);
i32 D_0809E710(void *);
u8 D_0800C5A4(void *);
u8 D_0800CEE0(void *);
u8 D_0800CEE8(void *);
void D_0800C868(void *);
void D_0800D380(void *);
void D_0800D398(void *);
void D_0809A8A4(void *);
void D_0809A7E0(void *);
void D_080A1484(void *);
void D_0809BB0C(void *);
enum Season {SPRING,SUMMER,AUTUMN,WINTER};
typedef struct {Season season:2;u32 day:5;} DateBits;
typedef struct {u8 season:2;u8 day:5;u8 extra:1;} __attribute__((packed)) DateByte;
typedef struct {u8 a:4;u8 flag:1;u8 rest:3;} FlagsByte;
typedef struct {u8 b0:1;u8 rest:7;} Bit0;
typedef struct {u8 dow:3;u8 week:5;} __attribute__((packed)) WeekByte;
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define SEAS(d) (((u32)(d)<<30)>>30)
struct __attribute__((packed)) GD {Season season:2;u8 day:5;};
typedef GD DateU;
static inline Season sea(const DateU &d){return d.season;}
static inline i32 getday(u8 *p){return ((DateByte *)p)->day+1;}
static inline u32 *minref(u32 *a,u32 *b) {return *a > *b ? b:a;}
static inline void Chk(u8 *p,u8 *const r,const DateU &date,i32 day,i32 *blocked){u32 lim,a,lim2,b,n,cap;cap=200+HZ(r);
 lim=cap;a=((WeekByte*)(p+16))->week*7+((WeekByte*)(p+16))->dow;
 n=*minref(&lim,&a);
 lim2=cap;b=((WeekByte*)r)->week*7+((WeekByte*)r)->dow;
 if(n==*minref(&lim2,&b) && sea(date)==(Season)((DateByte *)(r+1))->season && day==getday(r+1))*blocked=1;}
#define SICK(K) {u8 *q=p+K;if(D_0809DEE4(q)==4 && D_0809DEEC(q)==5)blocked=1;}
void GameState_DayUpdate(u8 *p)
{
 DateU date;
 i32 day,blocked,i;
 u32 today,d1,d2;
 ((FlagsByte *)p)->flag=0;
 *(i32 *)(p+8)=*(i32 *)(p+12);
 date.season=(Season)((DateByte *)(p+17))->season;
 today=getday(p+17);day=today+1;
 if(today==30){date.season=(Season)(date.season+1);day=1;}
 blocked=0;i=0;
 for(;i<=24;i++) {
 if(sea(date)==((DateByte *)&D_080F05B2[i])->season && day==((DateByte *)&D_080F05B2[i])->day) blocked=1;
 d1=i^day;d2=d1^i;d1=d2^day;d2=d1^i;}
 {u8 *q=p+0x1CD4;
 if(!D_0809FE54(q)){
 Chk(p,D_080A0EB8(q),date,day,&blocked);
 }}
 SICK(0x1D6C)
 SICK(0x1E28)
 SICK(0x1EB8)
 SICK(0x1EE4)
 SICK(0x1F38)
 if(blocked==1) *(i32 *)(p+12)=0;
 else {
 {u32 n=(func_080D099C()>>2)&255;{u32 z=HZ(n);if(z){n=(n+1)*(n+2);}}
 switch(date.season){
 case 0:if(n<=179)*(i32 *)(p+12)=0;else *(i32 *)(p+12)=1;break;
 case 1: if(n<=229) *(i32 *)(p+12)=0;else if((n-=230)<=12)*(i32 *)(p+12)=1;else *(i32 *)(p+12)=3;break;
 case 2:if(n<=205)*(i32 *)(p+12)=0;else *(i32 *)(p+12)=1;break;
 case 3: if(n<=127)*(i32 *)(p+12)=0;else if((n-=128)<=101)*(i32 *)(p+12)=2;else *(i32 *)(p+12)=4+HZ(blocked+p[1]);break;
 }}
 }
 D_08009C74(p+20,*(i32 *)(p+8),p+17);
 if(getday(p+17)==1){
 u32 n=((DateByte *)(p+17))->season;u8 *q=p+0x9DC;
 while(q<p+0x1AA8){D_0800AB04(q,n);q+=4;}
 }
 {u8 *r=p+0x1BD8;D_0800EE40(r);
 D_0809B5E0(p+0x1C70);D_08011548(p+0x2C74);
 {u8 *q=p+0x1CD4;
 D_080A0550(q,p+8,p+0x214C,r,p+20);
 D_0803D458(q,p);}}
 {u8 *q=p+0x1F64;
 if(D_0809E5A8(q)){
 switch(D_0809E5A0(q)){
 case 0:break;
 case 1:{u8 *s=p+500;if(D_0800BEF4(s)<=1)D_0800C004(s);else D_0800C0DC(s);}break;
 case 2:D_0800C74C(p+1040);break;
 case 3:D_0800D1F4(p+1520);break;
 case 4:D_08010F10(p);break;
 case 5:D_0800C078(p+500,0);break;
 case 6:D_0800C078(p+500,1);break;
 case 7:D_0800C078(p+500,2);break;
 case 8:D_0800C09C(p+500,0);break;
 case 9:D_0800C09C(p+500,1);break;
 case 10:D_0800C09C(p+500,2);break;
 case 11:D_0800C0C0(p+500,0);break;
 case 12:D_0800C0C0(p+500,1);break;
 case 13:D_0800C0C0(p+500,2);break;
 }
 D_0809E60C(p+0x1F64);
 }else D_0809E680(q);}
 {u8 *q=p+0x1DAC;
 if(D_0809E718(q)){
 switch(D_0809E710(q)){
 case 35:{u8 *s=p+1040;if(!D_0800C5A4(s))D_0800C868(s);}break;
 case 36:{u8 *s=p+1520;if(!D_0800CEE0(s))D_0800D380(s);}break;
 case 37:{u8 *s=p+1520;if(!D_0800CEE8(s))D_0800D398(s);}break;
 }
 }}
 if(getday(p+17)==1)D_0809A8A4(p+0x1AA8);else D_0809A7E0(p+0x1AA8);
 D_080A1484(p+0x34C8+HZ(date.season+p[0]));D_0809BB0C(p+0x34DC);
 p[3]&=127;((Bit0 *)(p+4))->b0=0;
}
}
