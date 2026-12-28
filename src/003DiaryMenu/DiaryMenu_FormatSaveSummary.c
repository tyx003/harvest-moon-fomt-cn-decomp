/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_FormatSaveSummary func_080037A8
/*用来绘制读档时候的文字信息
具体格式为x年目x之月x日(x)
x牧场
x*/
#include "prelude.h"
typedef struct {u8 buf[24];u32 cap,value;u8 c0,c1,c2,c3;} F37;

u32 func_080D3330(u8 *); void func_080D314C(void *,void *,u32); void func_0804E98C(u32,u8*,i32); u8 *func_08009AFC(void*); u8 *func_0800E4C0(void*); u32 func_080D0706(u32,u32); u8 *GameDate_GetSeasonName(u32); u8 *GameDate_GetWeekdayName(u8);
extern u8 gUnk_080E7B7C[],gUnk_080E7B84[],gUnk_080E7B8C[],gUnk_080E7B90[],gUnk_080E7B94[],gUnk_080E7B98[];
static inline void append2(u8 *d,u8*s1,u8*s2) {u32 n,left,len;u8 *end;n=func_080D3330(d);end=d+n;left=127-n;if(left){len=func_080D3330(s1);if(len>left)len=left;func_080D314C(end,s2,len);end[len]=0;}}static inline void append(u8 *d,u8*s) {u32 n,left,len;u8 *end;n=func_080D3330(d);end=d+n;left=127-n;if(left){len=func_080D3330(s);if(len>left)len=left;func_080D314C(end,s,len);end[len]=0;}}

static inline void appendC(u8 *d,u8*s,u32 z) {u32 n,left,len;u8 *end;n=func_080D3330(d);end=d+n;left=127-n;if(left){len=func_080D3330(s);if(len>left)len=left;func_080D314C(end,s,len);do{end[len]=z;}while(0);}}
static inline void append2C(u8 *d,u8*s1,u8*s2,u32 z) {u32 n,left,len;u8 *end;n=func_080D3330(d);end=d+n;left=127-n;if(left){len=func_080D3330(s1);if(len>left)len=left;func_080D314C(end,s2,len);do{end[len]=z;}while(0);}}

static inline void character(u8*d,u8 c,u8*cp){u32 n,next;*cp=c;n=func_080D3330(d);next=n+1;if(next<=127){u8*q=d+n;u32 z=(u32)(u16)next>>16;*q=c+((u32)(u16)n>>16);d[next]=z;}}
void DiaryMenu_FormatSaveSummary(void *unused,u8*d,u8*p){
 F37 f;
 u8*t;
 u8 b;
 u32 day;
 u32 a,b0,c;
 u32 *v,*w;
 u8 *save,*name;
 u32 g;
{i16 zero[1];zero[0]=0;d[0]=(u8)zero[0];}t=p+16;f.cap=200;b=p[16];f.value=(b>>3)*7+((u32)(b<<29)>>29);w=&f.value;v=&f.cap;if(f.cap>f.value)v=w;func_0804E98C(*v,f.buf,0);appendC(d,f.buf,0);do{append(d,gUnk_080E7B7C);}while(0);{u8*nm=GameDate_GetSeasonName(((u32)(t[1]<<30)>>30));do{append2(d,(u8*)((u32)nm+((u32)(u16)(u32)nm>>16)),nm);}while(0);}append(d,gUnk_080E7B84);func_0804E98C(((u32)(t[1]<<25)>>27)+1,f.buf,0);do{append(d,f.buf);}while(0);do{append(d,gUnk_080E7B8C);}while(0);do{append(d,gUnk_080E7B90);}while(0);a=(u32)(t[0]<<29)>>29;b0=(u32)(t[1]<<30)>>30;c=(u32)(t[1]<<25)>>27;a+=6;{u32 s,y;do{do{s=b0*30+a*120;}while(0);}while(0);day=c+s;y=c+(((u32)(u16)(u32)day)>>16);day+=(((u32)(u16)(g+day))>>16);if(day>6)day=func_080D0706(day+(((u32)(u16)s)>>16)+(((u32)(u16)y)>>16),7);}{u8*nm=GameDate_GetWeekdayName((u8)day&7);
u8*sv=d;do{append2(d,(u8*)((u32)nm+((u32)(u16)(u32)nm>>16)),nm);}while(0);append(sv,gUnk_080E7B94);}do{character(d,13,&f.c0);}while(0);do{character(d,10,&f.c1);}while(0);{u8*nm=func_08009AFC(p+20);do{append2(d,(u8*)((u32)nm+((u32)(u16)(u32)nm>>16)),nm);}while(0);}do{append(d,gUnk_080E7B98);}while(0);do{character(d,13,&f.c2);}while(0);do{character(d,10,&f.c3);}while(0);{u8*nm=func_0800E4C0(p+0x1BD8);do{append2(d,(u8*)((u32)nm+((u32)(u16)(u32)nm>>16)),nm);}while(0);}}

/* ---- 字面量池（literal pool） ----
 * 函数 0x080037A8，长度 0x3B0；代码结束于 +0x390 `bx r0`，+0x392 为对齐填充 0x0000。
 * 池从 +0x394 开始，共 7 个字（0x394-0x3AF）：
 *   +0x394  0x080E7B7C  gUnk_080E7B7C   (gUnk_080E7B7C)
 *   +0x398  0x080E7B84  gUnk_080E7B84   (gUnk_080E7B84)
 *   +0x39C  0x080E7B8C  gUnk_080E7B8C   (gUnk_080E7B8C)
 *   +0x3A0  0x080E7B90  gUnk_080E7B90   (gUnk_080E7B90)
 *   +0x3A4  0x080E7B94  gUnk_080E7B94   (gUnk_080E7B94)
 *   +0x3A8  0x080E7B98  gUnk_080E7B98   (gUnk_080E7B98)
 *   +0x3AC  0x00001BD8               (p + 0x1BD8 的偏移常量)
 * 对应 ROM 地址：0x08003B3C - 0x08003B58。
 * 注：verify.py 需要 vfx.py 的 SYMS 里有 D_* 名字，否则池字显示为 0。
 */

