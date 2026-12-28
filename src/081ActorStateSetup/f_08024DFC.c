#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define UDIV_(a,b) ((u32)(a)/(u32)(b))
 /* unsigned divide */
u32 func_0800E4D0(void*);     /* gauge value (bits 7-14 of +0x44), 0..capacity */
u32 func_0800E4DC(void*);      /* second gauge (bits 16-22 of +0x44), 0..100+ */
u32 func_0800E4FC(void*);      /* capacity: (level nibble of +0x44)*10 + 150 */
void func_0800E9C4(void*,i32); /* add delta to gauge value, clamped 0..capacity */
void func_0800EA48(void*,i32); /* add delta to second gauge */

/* Apply deltas to an entity's two stats gauges (stats object at entity+0x38)
 * and update its status byte at +0xC3 when a threshold is crossed. The first
 * gauge drains: falling from above to at-or-below half / a fifth / a
 * twentieth of capacity, or to empty, sets status 36 / 37 / 38 / 39; the
 * second gauge fills: rising past 49 / 79 / 100 sets status 40 / 41 / 42.
 * While a value delta is positive (or the second delta negative) the current
 * status is re-checked and cleared back to 0 once the gauge has recovered
 * past its threshold. Returns 1 only when the second gauge first reaches
 * 100 (status 42), otherwise 0. Skipped entirely while the entity's state
 * block (word at +0x34) has its +0x34C4 latch byte set; the display object
 * at +0x10 (if any) gets its redraw byte +0x281 set before updating. */
i32 func_08024DFC(u8 *entity,i32 valueDelta,i32 secondDelta){
u32 valueBefore,capacity,valueAfter,secondBefore,secondAfter;void *displayObj;
if(*((u8*)*(void**)(entity+0x34)+0x34c4))return 0;
displayObj=*(void**)(entity+0x10);if(displayObj)*((u8*)displayObj+0x281)=1;
valueBefore=func_0800E4D0(*(void**)(entity+0x38));
capacity=func_0800E4FC(*(void**)(entity+0x38));
func_0800E9C4(*(void**)(entity+0x38),valueDelta);
valueAfter=func_0800E4D0(*(void**)(entity+0x38));
secondBefore=func_0800E4DC(*(void**)(entity+0x38));
func_0800EA48(*(void**)(entity+0x38),secondDelta);
secondAfter=func_0800E4DC(*(void**)(entity+0x38));
if(valueDelta>0 || secondDelta<0){
switch(entity[0xc3]){
case 36:if(valueAfter>capacity/2)entity[0xc3]=0;break;
case 37:if(valueAfter>UDIV_(capacity,5))entity[0xc3]=0;break;
case 38:if(valueAfter>UDIV_(capacity,20))entity[0xc3]=0;break;
case 39:if(valueAfter!=0)entity[0xc3]=0;break;
case 40:if(secondAfter<=49)entity[0xc3]=0;break;
case 41:if(secondAfter<=79)entity[0xc3]=0;break;
case 42:if(secondAfter!=100)entity[0xc3]=0;break;
}
}
if(secondBefore!=100 && secondAfter==100){entity[0xc3]=42;return 1;}
if(secondBefore<=79 && secondAfter>79)entity[0xc3]=41;
else if(secondBefore<=49 && secondAfter>49)entity[0xc3]=40;
else if(valueBefore!=0 && valueAfter==0)entity[0xc3]=39;
else if(valueBefore>UDIV_(capacity,20) && valueAfter<=UDIV_(capacity,20))entity[0xc3]=38;
else if(valueBefore>UDIV_(capacity,5) && valueAfter<=UDIV_(capacity,5))entity[0xc3]=37;
else if(valueBefore>capacity/2 && valueAfter<=capacity/2)entity[0xc3]=36;
return 0;
}
