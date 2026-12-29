/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetHeldKeys func_080088CC
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008C30 func_08008C30
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

static inline u8 Mask(u32 keys,u32 mask){return keys&mask;}
i32 SceneContext_InputGetHeldKeys(void*);
void SoundManager_PlaySongById(void*,i32);
void SoundManager_Unresolved_08008C30(void*,i32);
void func_0805E5A4(void*,i32);
extern u8 D_08108038[];
extern u8 D_08107ADC[];
struct S728 {u8 pad[16]; u16 f;};
#define W(o) (*(u32 *)(p+(o)))
void func_080C70F8(u8 *p){
u32 keys; i32 index; i8 delta;u8 zero;u32 c;
keys=SceneContext_InputGetHeldKeys(p);
switch(W(0x8bc)){
case 4:
if(p[2228] > 88){
p[2228] -=2;
delta=(*(i8 *)(p+2232) -=2);
if(delta==-16){p[2232]=0;p[2230]--;
if(Mask(keys,32)==0){W(0x8bc)=0;p[0x8c4]=1;}
}else if(delta==0){if(Mask(keys,32)==0){W(0x8bc)=0;p[0x8c4]=1;}}
}else if(p[2228]==88){W(0x8bc)=0;p[0x8c4]=1;}
break;
case 5:
if(p[2228] < 152){
p[2228] +=2;
delta=(*(i8 *)(p+2232) +=2);
if(delta==16){p[2232]=0;p[2230]++;
if((Mask(keys,16))==0){W(0x8bc)=1;p[0x8c4]=1;}
}else if(delta==0){if((Mask(keys,16))==0){W(0x8bc)=1;p[0x8c4]=1;}}
}else if(p[2228]==152){W(0x8bc)=1;p[0x8c4]=1;}
break;
case 6:
if(p[2229] > 49){
p[2229] -=2;
delta=(*(i8 *)(p+2233) -=2);
if(delta==-16){p[2233]=0;p[2231]--;
if((Mask(keys,64))==0){W(0x8bc)=2;p[0x8c4]=1;}
}else if(delta==0){if((Mask(keys,64))==0){W(0x8bc)=2;p[0x8c4]=1;}}
}else if(p[2229]==49){W(0x8bc)=2;p[0x8c4]=1;}
break;
case 7:
if(p[2229] < 113){
p[2229] +=2;
delta=(*(i8 *)(p+2233) +=2);
if(delta==16){p[2233]=0;p[2231]++;
if((Mask(keys,128))==0){W(0x8bc)=3;p[0x8c4]=1;}
}else if(delta==0){if((Mask(keys,128))==0){W(0x8bc)=3;p[0x8c4]=1;}}
}else if(p[2229]==113){W(0x8bc)=3;p[0x8c4]=1;}
break;
case 8:
index=p[0x8b6]+p[0x8b7]*5;
if(p[0x979]==0){p[0x8c5]=1;p[0x8b5]-=10;}
else if(p[0x979]==20){{u8 *q=p+index*4;q[0x904]=1;}}
else if(p[0x979]==50 && p[0x969]==0){{u8 *q=p+index*4;q[0x905]=1;}SoundManager_PlaySongById(p+0x820,108);}
c=p[0x979]+1;zero=0;p[0x979]=c;if((u8)c==60){
p[0x8b5]+=10;p[0x8c5]=zero;p[0x979]=zero;
W(0x8bc)=W(0x8c0);{u8 *q=p+0x8c4;u32 one=1;*q=one;
if(keys&one)p[0x968]=zero;}
{u8 *c=p+0x97f;u8 *tbl=D_08107ADC;if(*c==tbl[W(0x8b0)*4+1]){
p[0x97f]=0;W(0x89c)=5;SoundManager_Unresolved_08008C30(p+0x810,256);SoundManager_PlaySongById(p+0x818,187);
}}}
break;
case 9:
if(++p[0x97a]==60){
p[0x97a]=0;W(0x8bc)=W(0x8c0);{u32 one;p[0x8c4]=(one=1);
((struct S728 *)*(void **)(p+0x728))->f=256;
func_0805E5A4(*(void **)(p+0x728),6);
if(keys&one)p[0x968]=0;}
}break;
}
if(p[0x968]==0 && !(keys&1))p[0x968]=1;
}
