#include "prelude.h"
#undef EC

typedef struct {u8 pad[20];u8 low:4,count:3,flag:1;u8 active:1,b:1,c:1,d:1,e:1,f:1,g:1,h:1;} EC;
typedef struct {u8 pad[20];u8 a:6;u16 b:3;u8 c:1,d:1,e:1,f:1,g:1,h:1,rest:1;} __attribute__((packed,aligned(2))) ECC;
typedef struct {u16 id:10,rest:6;u16 data[3];} RecEC;
i32 rand(void);
i32 func_080D0688(i32,i32);
void func_0809DE20(void*,i32);
void func_0809DD64(void*,void*);
void func_0809DD0C(void*);
void func_0809E60C(EC*p);
void func_0809E624(EC*p);
void func_0809E680(EC*p);
void *func_0809E6C8(ECC*p){func_0809DD0C(p);p->a=0;p->b=0;p->c=0;p->d=0;p->e=0;p->f=0;p->g=0;p->h=0;return p;}
