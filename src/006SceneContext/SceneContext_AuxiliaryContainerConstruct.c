/* HMcn semantic names: generated ABI aliases */
#define SceneContext_AuxiliaryContainerConstruct func_08008988
#define SoundManager_Unresolved_08008D8C func_08008D8C
#define SoundManager_Unresolved_08008DA4 func_08008DA4
#define TaskListGuard_Append func_080095C8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E5B58[],D_080E5B64[],D_080E5BAC[],D_080E5BBC[],D_080E5BDC[],D_080E5C00[],D_080E5C24[];
void *func_080005D4(u32);
u32 SoundManager_Unresolved_08008DA4(void);
void SoundManager_Unresolved_08008D8C(void);
void TaskListGuard_Append(void*,void*);
void func_080D70B0(void*,void**);
void **SceneContext_AuxiliaryContainerConstruct(void **out) {
    u8 *p,*g1,*n1,*nd,*g2,*n2,*reg;
    u32 zero,flag; u8 *flagp;
    void *vtGroup,*vtNode;
    void *value;
    p=func_080005D4(0x6c);
    zero=0;
    *(u32*)(p+0)=zero;
    *(u32*)(p+4)=zero;
    *(void**)(p+8)=D_080E5BBC;
    g1=p+12;
    *(u32*)(p+12)=zero;
    *(u32*)(g1+4)=zero;
    vtGroup=D_080E5C00;
    *(void**)(g1+8)=vtGroup;
    n1=p+28;
    *(void**)(g1+12)=n1;
    *(u32*)(p+28)=zero;
    *(u32*)(n1+4)=zero;
    vtNode=D_080E5C24;
    *(void**)(n1+8)=vtNode;
    *(void**)(g1+16)=p+24;
    *(void**)(g1+20)=n1;
    *(void**)(g1+8)=D_080E5BDC;
    nd=p+40;
    *(u32*)(p+40)=zero;
    *(u32*)(nd+4)=zero;
    *(void**)(nd+8)=D_080E5BAC;
    g2=p+52;
    *(u32*)(p+52)=zero;
    *(u32*)(g2+4)=zero;
    *(void**)(g2+8)=vtGroup;
    n2=p+68;
    *(void**)(g2+12)=n2;
    *(u32*)(p+68)=zero;
    *(u32*)(n2+4)=zero;
    *(void**)(n2+8)=vtNode;
    *(void**)(g2+16)=p+64;
    *(void**)(g2+20)=n2;
    *(void**)(g2+8)=D_080E5BDC;
    reg=p+80;
    value=g2;
    func_080D70B0(reg,&value);
    *(void**)(g2+48)=(u8*)0x080E4F4C;
    *(void**)(g2+8)=D_080E5B64;
    flagp=p+104;
    flag=SoundManager_Unresolved_08008DA4()^1;
    *flagp=flag;
    if((i8)flag) SoundManager_Unresolved_08008D8C();
    TaskListGuard_Append(g2,p);
    TaskListGuard_Append(g2,g1);
    TaskListGuard_Append(g2,nd);
    *out=p;
    return out;
}
