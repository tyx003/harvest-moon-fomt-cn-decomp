#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0800E904(void*,void*);
i32 func_0800F888(void*);
i32 func_0800C040(void*);
u8 func_0809E73C(void*);
u8 func_0809D964(void*,i32,void*);
u8 func_0809BDC4(void*);
void func_0809BDF4(void*,i32);
u8 func_0809D9E4(void*);
u8 func_0809DA64(void*);
typedef struct __attribute__((packed)) {u8 lo:3,hi:5;} PackedDay;
static inline u32 *minptr(u32 *a,u32 *b){u32 *r=a;if(*a>*b)r=b;return r;}
i32 func_0809D438(u8 *p,i32 kind,u8 *base)
{
struct __attribute__((packed,aligned(2))) {u32 id:10;u32 rest:22;u32 other;} tmp;
i32 bad,i,item;
u32 a,b;
switch(kind){
case 3:
func_0800E904(&tmp,base+0x1bd8);
if((i32)(tmp.id<<22)<=0x4cc00000){if(p[0x625]&4)kind=0;else p[0x625]|=4;}
else {if(!(p[0x624]&1))p[0x624]|=1;else kind=0;}
break;
case 4:case 5:case 6:case 7:case 8:case 9:{i32 bad;bad=0;
if(func_0800F888(base+0x1c38)==-1)bad=1;
if(!func_0809E73C(base+0x1dac))bad=1;
if(func_0809D964(p,kind,base))bad=1;
if(bad==1)kind=0;
else{
item=0x51;
switch(kind){case 4:item=5;break;case 5:item=13;break;case 6:item=21;break;case 7:item=29;break;case 8:item=37;break;case 9:item=45;break;}
if(item!=0x51)func_0809BDF4(base+0x3480,item);
}
break;
}case 10:{i32 bad;bad=0;a=200;b=((PackedDay*)(base+16))->hi*7+((PackedDay*)(base+16))->lo;
if(*minptr(&a,&b)<=2)bad=1;
if(p[0x625]&16)bad=1;
if(func_0800F888(base+0x1c38)==-1)bad=1;
if(bad)kind=0;else p[0x625]|=16;
break;
}case 23:{i32 bad;bad=0;
if(!func_0809BDC4(base+0x3480))bad=1;
for(i=4;i<=9;i++){if(func_0809D964(p,i,base))bad=1;}
if(bad==1)kind=0;
break;
}case 32:{i32 bad;bad=0;if(!func_0800C040(base+500))bad=1;if(func_0809D9E4(p)==8&&func_0800F888(base+0x1c38)==-1)bad=1;
if(!bad){func_0800E904(&tmp,base+0x1bd8);switch((i32)tmp.id-52){case 60:if(!(p[1573]&32))p[1573]|=32;else bad=1;break;case 102:if(!(p[1573]&64))p[1573]|=64;else bad=1;break;case 123:if(!(p[1573]&128))p[1573]|=128;else bad=1;break;case 152:if(!(p[1574]&1))p[1574]|=1;else bad=1;break;case 155:if(!(p[1574]&2))p[1574]|=2;else bad=1;break;case 171:if(!(p[1574]&4))p[1574]|=4;else bad=1;break;case 190:if(!(p[1574]&8))p[1574]|=8;else bad=1;break;case 202:if(!(p[1574]&16))p[1574]|=16;else bad=1;break;case 222:if(!(p[1574]&32))p[1574]|=32;else bad=1;break;default:bad=1;break;}}if(bad==1)kind=0;break;}case 33:{i32 bad;bad=0;if(!func_0800C040(base+500))bad=1;if(func_0809DA64(p)==8&&func_0800F888(base+0x1c38)==-1)bad=1;
if(bad==0){func_0800E904(&tmp,base+0x1bd8);switch((i32)(tmp.id)-308){case 0:if(!(p[1572]&2))p[1572]|=2;else bad=1;break;case 40:if(!(p[1572]&4))p[1572]|=4;else bad=1;break;case 60:if(!(p[1572]&8))p[1572]|=8;else bad=1;break;case 80:if(!(p[1572]&16))p[1572]|=16;else bad=1;break;case 120:if(!(p[1572]&32))p[1572]|=32;else bad=1;break;case 140:if(!(p[1572]&64))p[1572]|=64;else bad=1;break;case 160:if(!(p[1572]&128))p[1572]|=128;else bad=1;break;case 180:if(!(p[1573]&1))p[1573]|=1;else bad=1;break;case 255:if(!(p[1573]&2))p[1573]|=2;else bad=1;break;default:bad=1;break;}}if(bad==1)kind=0;break;}case 34:if(!(p[0x625]&8))p[0x625]|=8;else kind=0;break;}return kind;}
