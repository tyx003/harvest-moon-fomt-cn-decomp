#include "prelude.h"

#define MapResourceIndex_ResolveLocation func_0803A638
/* ABI: __umodsi3 is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
//建议名:MapIdFromLocation,loc→map，层对 5、层9(湖)→61 等
extern i32 __umodsi3();
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Maps an item code and the relevant upgrade levels to itemCode display icon index. */
i32 MapResourceIndex_ResolveLocation(i32 itemCode,i32 variant,u32 levelC,u32 levelD,u32 levelE){i32 secondGroup;if((u32)(itemCode-52)<=511){if(itemCode>307){variant=itemCode-308;secondGroup=1;}else{variant=itemCode-52;secondGroup=0;}if(variant==0)return 56;if(variant==9&&secondGroup==1)return 61;if(__umodsi3(variant,5)==0)return 57;if(__umodsi3(variant,3)==0)return 58;return 59;}switch(itemCode){case 2:return variant==3?1:0;case 6:return variant!=3?2:3;case 5:return variant!=3?4:5;case 7:return variant!=3?6:7;case 1:return variant!=3?8:9;case 3:return variant!=3?12:13;case 4:return variant!=3?10:11;case 0:return variant!=3?14:15;case 8:return variant!=3?16:17;case 17:switch(levelD){case 0:return 36;case 1:return 37;}break;case 37:switch(levelE){case 0:return 38;case 1:return 39;}break;case 29:switch(levelC){case 0:return 41;case 1:return 42;case 2:return 43;}break;case 31:return 18;case 32:return 19;case 33:return 20;case 34:return 21;case 21:return 22;case 22:return 23;case 23:return 24;case 15:return 25;case 16:return 26;case 36:return 27;case 13:return 28;case 19:return 29;case 20:return 30;case 12:return 31;case 24:return 32;case 25:return 33;case 26:return 34;case 27:return 35;case 9:return 40;case 10:return 44;case 11:return 45;case 41:return 46;case 42:return 47;case 38:return 48;case 40:return 49;case 30:return 50;case 14:return 51;case 28:return 52;case 18:return 53;case 35:return 54;case 39:return 55;case 43:return 60;case 48:return 62;case 49:return 63;case 50:return 64;case 51:return 65;case 44:case 45:case 46:return 16;case 47:return 17;}return 0;}
