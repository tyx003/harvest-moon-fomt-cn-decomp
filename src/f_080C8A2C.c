/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

typedef struct ScrollView {u8 pad[14];i16 height;} ScrollView;
typedef struct {u8 pad[12];i16 y;u16 padE;i32 index;u8 pad14[8];ScrollView *view;u8 pad20[0x628];i32 row;u8 pad64C[0x34];i32 motion;u8 pad684[0x1C];u8 a,b,c,d;} ScrollState;
u16 SceneContext_InputGetHeldKeys(void*);
i32 SceneContext_InputGetNewKeys(void*);
u32 SceneContext_InputGetRepeatKeys(void*);
void SoundManager_PlaySongById(void*,i32);
void func_080758E4(void*,i16);
static inline i32 band(i32 v, i32 m) { i32 out = m; out &= v; return out; }
void func_080C8A2C(ScrollState*p,u32 mode){
i32 limit;
u16 keys;
u8 *var_r1,*var_r1_2;u8 var_r0,var_r0_2;
limit=0x28;
switch(mode){
case 0:
    limit=0x28;
    break;
case 1:
    break;
case 2:
    limit=0x38;
    break;
case 3:
    limit=0x48;
    break;
default:
    limit=0x58;
    break;
}
    var_r1 = (u8 *)p + 0x6A1;
    if ((p->b == 0) || (var_r0 = p->a, (var_r0 != 0))) {
        if (((short)SceneContext_InputGetNewKeys(p)) & 1) {
            var_r1 = (u8 *)p + 0x6A0;
            var_r0 = 1;
            goto block_11;
        }
    } else {
block_11:
        *var_r1 = var_r0;
    }
    var_r1_2 = (u8 *)p + 0x6A3;
    if ((p->d == 0) || (var_r0_2 = p->c, (var_r0_2 != 0))) {
        if (((short)SceneContext_InputGetNewKeys(p)) & 2) {
            var_r1_2 = (u8 *)p + 0x6A2;
            var_r0_2 = 1;
            goto block_16;
        }
    } else {
block_16:
        *var_r1_2 = var_r0_2;
    }
do{do{do{do{keys=SceneContext_InputGetHeldKeys(p);}while(0);}while(0);}while(0);}while(0);
{i32*m=&p->motion;if(*m){i32 v;if(*m>0){p->y+=4;v=*m-1;}else{p->y-=4;v=*m+1;}*m=v;goto update;}}
{i32 hit;hit=0;if((((short)SceneContext_InputGetRepeatKeys(p))&0x40)&&!(keys&959))hit=1;
if(hit){
if(p->a){p->b=1;p->a=0;return;}p->b=0;
if(p->c){p->d=1;p->c=0;return;}p->d=0;
if(p->row>0x28){switch(p->row){case 0x18:case 0x28:break;case 0x38:p->row=0x28;break;case 0x48:p->row=0x38;break;case 0x58:p->row=0x48;break;}p->index--;SoundManager_PlaySongById((u8*)p+24,203);}
else if(p->y>0){p->motion=-4;p->index--;goto ps2;}
else p->y=0;
goto update;
}}
{i32 hit;hit=0;if((((short)SceneContext_InputGetRepeatKeys(p))&0x80)&&!(keys&895))hit=1;
if(hit){
i16 h;u16 bottom;
{u32 a=p->a;if(a){p->b=1;p->a=0;return;}p->b=a;{u32 c=p->c;if(c){p->d=1;p->c=a;return;}p->d=c;}}
h=*(i16 *)((u8 *)p->view+0xE);bottom=h-160;
if(p->row<limit){switch(p->row){case 0x28:p->row=0x38;break;case 0x38:p->row=0x48;break;case 0x48:p->row=0x58;break;}p->index++;SoundManager_PlaySongById((u8*)p+24,203);}
else if(p->y>=(i16)bottom)p->y=bottom;
else{p->motion=4;p->index++;ps2:SoundManager_PlaySongById((u8*)p+24,203);}
update:func_080758E4(p->view,p->y);return;
}}
{i32 hit;hit=0;if((((short)SceneContext_InputGetRepeatKeys(p))&0x10)&&!(keys&1007))hit=1;
if(hit){
i16 h;u16 bottom;i32 row;
{u32 a=p->a;if(a){p->b=1;p->a=0;return;}p->b=a;{u32 c=p->c;if(c){p->d=1;p->c=a;return;}p->d=c;}}
h=*(i16 *)((u8 *)p->view+0xE);bottom=h-160;
row=p->row;
if(row<0x48){
switch(row){case 0x28:p->row=0x38;break;case 0x38:p->row=0x48;break;case 0x48:p->row=0x58;break;}
row=p->row;
if(row>limit){switch(row){case 0x18:case 0x28:break;case 0x38:p->row=0x28;break;case 0x48:p->row=0x38;break;case 0x58:p->row=0x48;break;}return;}
p->index++;
switch(row){case 0x28:p->row=0x38;break;case 0x38:p->row=0x48;break;case 0x48:p->row=0x58;break;}
{i32 r=p->row;if(r>limit){switch(r){case 0x18:case 0x28:break;case 0x38:p->row=0x28;break;case 0x48:p->row=0x38;break;case 0x58:p->row=0x48;break;}}
else{p->index++;goto play_sound;}}
}else if(row==0x48){
p->row=0x58;
if(p->row>limit)p->row=0x48;
else if(p->y>=(i16)bottom){p->y=bottom;p->index++;goto play_sound;}
else{p->motion=4;p->index+=2;goto play_sound;}
}else if(p->y>=(i16)bottom){p->y=bottom;return;}
else if(p->y>=(i16)bottom-16){p->motion=4;p->index++;goto play_sound;}
else{p->motion=8;p->index+=2;goto play_sound;}
SoundManager_PlaySongById((u8*)p+24,203);return;
}}
{i32 hit;hit=0;if((((short)SceneContext_InputGetRepeatKeys(p))&0x20)&&!(keys&991))hit=1;
if(hit){
{u32 a=p->a;if(a){p->b=1;p->a=0;return;}p->b=a;{u32 c=p->c;if(c){p->d=1;p->c=a;return;}p->d=c;}}
if(p->row>0x38){switch(p->row){case 0x48:p->row=0x38;break;case 0x58:p->row=0x48;break;}switch(p->row){case 0x18:case 0x28:break;case 0x38:p->row=0x28;break;case 0x48:p->row=0x38;break;case 0x58:p->row=0x48;break;}p->index-=2;}
else if(p->row==0x38){p->row=0x28;if(p->y<=0)p->index--;else{p->motion=-4;p->index-=2;}}
else if(p->y<=0){p->y=0;return;}
else if(p->y<=16){p->motion=-4;p->index--;}
else{p->motion=-8;p->index-=2;}
play_sound:SoundManager_PlaySongById((u8*)p+24,203);return;
}}
{i32 hit;hit=0;if(band(SceneContext_InputGetRepeatKeys(p)>>8,1)&&!(keys&767))hit=1;
if(hit){
i16 h;u16 bottom;
{u32 a=p->a;if(a){p->b=1;p->a=0;return;}p->b=a;{u32 c=p->c;if(c){p->d=1;p->c=a;return;}p->d=c;}}
h=*(i16 *)((u8 *)p->view+0xE);bottom=h-160;
if(p->y>=(i16)bottom){p->y=bottom;return;}
p->motion=4;SoundManager_PlaySongById((u8*)p+24,203);
if(p->row>0x28){switch(p->row){case 0x18:case 0x28:break;case 0x38:p->row=0x28;break;case 0x48:p->row=0x38;break;case 0x58:p->row=0x48;break;}}
else p->index++;
return;
}}
{i16 hit;hit=0;if(band(SceneContext_InputGetRepeatKeys(p)>>8,2)&&!(keys&511))hit=1;
if(hit){
{u32 a=p->a;if(a){p->b=1;p->a=0;return;}p->b=a;{u32 c=p->c;if(c){p->d=1;p->c=a;return;}p->d=c;}}
if(p->y<=0){p->y=0;return;}
p->motion=-4;SoundManager_PlaySongById((u8*)p+24,203);
if(p->row<0x58){switch(p->row){case 0x28:p->row=0x38;break;case 0x38:p->row=0x48;break;case 0x48:p->row=0x58;break;}}
else p->index--;
return;
}}
if(p->a){p->b=1;p->a=0;return;}
if(p->c){p->d=1;p->c=0;}
}
