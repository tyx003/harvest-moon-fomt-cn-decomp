#include "prelude.h"
#include "gbaio.h"
#undef EC
void func_080CA464(void *u, u16 v){volatile u16 *r=(u16*)&REG_DISPSTAT;
 *r&=0xFF; *r|=(v<<8);}
