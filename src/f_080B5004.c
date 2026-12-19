#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_0800872C(void *);
void *func_080088E4(void *);u16 *func_08008920(void *);void *func_08008928(void *);void *func_08008948(void *);void *func_08008954(void *);
void func_08008E6C(const void *,void *,u32);void func_08008EC0(u32,void *,u32);
void func_08050AC8(void *,void *,void *,void *,void *,void *,void *);
void func_080B51BC(void *);void func_080D07E4(const void *,void *);
static inline u16 *setreg(u16 *scene,u32 v){*scene=v;return scene;}
/* Load scene graphics, configure display registers, and initialize its UI. */
void func_080B5004(u8 *scene){
u8 tileBuffer[8192];u16 registerValue;volatile u16 *valuePtr;u8 *source,*dest;i32 row;u16 *registers;void *widget,*system,*graphics,*display,*manager,*queue,*widgetState;
func_0800872C(scene);func_080D07E4((void *)0x0848339C,tileBuffer);
valuePtr=&registerValue;dest=(u8 *)(MEM_VRAM + 0xF000);source=tileBuffer+0x88A;row=31;
do {func_08008E6C(source,dest,64);dest+=64;source+=120;row--;}while(row>=0);
func_080D07E4((void *)0x08481160,(void *)MEM_VRAM);
func_080D07E4((void *)0x084832F8,(void *)MEM_PALETTE);
func_080D07E4((void *)0x084B2738,(void *)(MEM_VRAM + 0xE800));
func_080D07E4((void *)0x084B28A4,(void *)(MEM_VRAM + 0xF800));
func_080D07E4((void *)0x084B29B4,(void *)(MEM_VRAM + 0x4000));
func_08008E6C((void *)0x084B3714,(void *)(MEM_PALETTE + 0xE0),512);
registers=func_08008920(scene)+0;registerValue=0x1F40;*registers=*valuePtr;
registers=func_08008920(scene)+5;registerValue=0x1F45;*registers=*valuePtr;
registers=func_08008920(scene)+6;registerValue=0x1E43;*registers=*valuePtr;
registers=func_08008920(scene)+7;registerValue=0x1D46;*registers=*valuePtr;
func_08008EC0(0,(void *)(MEM_VRAM + 0xBFE0),32);
registers=func_08008920(scene)+10;registerValue=184;*registers=*valuePtr;
registers=func_08008920(scene)+11;registerValue=224;*registers=*valuePtr;
registers=func_08008920(scene)+14;registerValue=184;*registers=*valuePtr;
registers=func_08008920(scene)+15;registerValue=224;*registers=*valuePtr;
func_080B51BC(scene);
widget=*(void **)(scene+0x718);system=func_080088E4(scene);graphics=func_08008928(scene);display=func_08008920(scene);manager=func_08008948(scene);queue=func_08008954(scene);
widgetState=scene+0x708;func_08050AC8(widget,system,graphics,display,manager,queue,widgetState);
}
