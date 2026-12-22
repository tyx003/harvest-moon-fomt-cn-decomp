#include "cn_schedules.h"

// Selector functions (Thumb, defined in the state-function objects).
extern u32 func_0803D698(void *);
extern u32 func_0803D6F0(void *);
extern u32 func_0803D8D8(void *);
extern u32 func_0803D928(void *);
extern u32 func_0803DA5C(void *);
extern u32 func_0803DB40(void *);
extern u32 func_0803DB6C(void *);
extern u32 func_0803DBC4(void *);
extern u32 func_0803DC08(void *);
extern u32 func_0803DC5C(void *);

// Forward declarations for the typed data objects.
extern const struct ScheduleSet D_080F12DC;
extern const struct Schedule * const gCnSchedArray_080F12E8[];
extern const struct Schedule gCnSched_080F12FC;
extern const struct Schedule gCnSched_080F1304;
extern const struct Schedule gCnSched_080F130C;
extern const struct Schedule gCnSched_080F1314;
extern const struct ScheduleEvent gCnSchedEvents_080F131C[];
extern const struct ScheduleEvent gCnSchedEvents_080F13A4[];
extern const struct ScheduleEvent gCnSchedEvents_080F13EC[];
extern const struct ScheduleEvent gCnSchedEvents_080F1474[];
extern const struct Route gCnSchedRoute_080F147C;
extern const struct Route gCnSchedRoute_080F1488;
extern const struct Route gCnSchedRoute_080F1494;
extern const struct Route gCnSchedRoute_080F14A0;
extern const struct Route gCnSchedRoute_080F14AC;
extern const struct Route gCnSchedRoute_080F14B8;
extern const struct Route gCnSchedRoute_080F14C4;
extern const struct Route gCnSchedRoute_080F14D0;
extern const struct Route gCnSchedRoute_080F14DC;
extern const struct Route gCnSchedRoute_080F14E8;
extern const struct Route gCnSchedRoute_080F14F4;
extern const struct Route gCnSchedRoute_080F1500;
extern const struct Route gCnSchedRoute_080F150C;
extern const struct Route gCnSchedRoute_080F1518;
extern const struct Route gCnSchedRoute_080F1524;
extern const struct Route gCnSchedRoute_080F1530;
extern const struct Route gCnSchedRoute_080F153C;
extern const struct Route gCnSchedRoute_080F1548;
extern const struct Route gCnSchedRoute_080F1554;
extern const struct Route gCnSchedRoute_080F1560;
extern const struct Route gCnSchedRoute_080F156C;
extern const struct Route gCnSchedRoute_080F1578;
extern const struct Route gCnSchedRoute_080F1584;
extern const struct TimedKey gCnSchedKeys_080F1590[];
extern const struct TimedKey gCnSchedKeys_080F15B8[];
extern const struct TimedKey gCnSchedKeys_080F15E0[];
extern const struct TimedKey gCnSchedKeys_080F1608[];
extern const struct TimedKey gCnSchedKeys_080F1640[];
extern const struct TimedKey gCnSchedKeys_080F1658[];
extern const struct TimedKey gCnSchedKeys_080F1670[];
extern const struct TimedKey gCnSchedKeys_080F16A8[];
extern const struct RouteStep gCnSchedSteps_080F16B8[];
extern const struct TimedKey gCnSchedKeys_080F16C8[];
extern const struct TimedKey gCnSchedKeys_080F16D8[];
extern const struct TimedKey gCnSchedKeys_080F1710[];
extern const struct TimedKey gCnSchedKeys_080F1738[];
extern const struct TimedKey gCnSchedKeys_080F1760[];
extern const struct RouteStep gCnSchedSteps_080F1778[];
extern const struct TimedKey gCnSchedKeys_080F1798[];
extern const struct TimedKey gCnSchedKeys_080F17B0[];
extern const struct TimedKey gCnSchedKeys_080F17D8[];
extern const struct ScheduleSet D_080F181C;
extern const struct Schedule * const gCnSchedArray_080F1828[];
extern const struct Schedule gCnSched_080F1888;
extern const struct Schedule gCnSched_080F1890;
extern const struct Schedule gCnSched_080F1898;
extern const struct Schedule gCnSched_080F18A0;
extern const struct Schedule gCnSched_080F18A8;
extern const struct Schedule gCnSched_080F18B0;
extern const struct Schedule gCnSched_080F18B8;
extern const struct Schedule gCnSched_080F18C0;
extern const struct Schedule gCnSched_080F18C8;
extern const struct Schedule gCnSched_080F18D0;
extern const struct Schedule gCnSched_080F18D8;
extern const struct Schedule gCnSched_080F18E0;
extern const struct Schedule gCnSched_080F18E8;
extern const struct Schedule gCnSched_080F18F0;
extern const struct Schedule gCnSched_080F18F8;
extern const struct Schedule gCnSched_080F1900;
extern const struct Schedule gCnSched_080F1908;
extern const struct Schedule gCnSched_080F1910;
extern const struct Schedule gCnSched_080F1918;
extern const struct Schedule gCnSched_080F1920;
extern const struct Schedule gCnSched_080F1928;
extern const struct Schedule gCnSched_080F1930;
extern const struct Schedule gCnSched_080F1938;
extern const struct ScheduleEvent gCnSchedEvents_080F1940[];
extern const struct ScheduleEvent gCnSchedEvents_080F1980[];
extern const struct ScheduleEvent gCnSchedEvents_080F1990[];
extern const struct ScheduleEvent gCnSchedEvents_080F19E8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1A28[];
extern const struct ScheduleEvent gCnSchedEvents_080F1A68[];
extern const struct ScheduleEvent gCnSchedEvents_080F1A88[];
extern const struct ScheduleEvent gCnSchedEvents_080F1AA8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1AC8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1AE8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1B08[];
extern const struct ScheduleEvent gCnSchedEvents_080F1B28[];
extern const struct ScheduleEvent gCnSchedEvents_080F1B48[];
extern const struct ScheduleEvent gCnSchedEvents_080F1B68[];
extern const struct ScheduleEvent gCnSchedEvents_080F1B88[];
extern const struct ScheduleEvent gCnSchedEvents_080F1BA8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1BB0[];
extern const struct ScheduleEvent gCnSchedEvents_080F1BD8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1BF8[];
extern const struct ScheduleEvent gCnSchedEvents_080F1C00[];
extern const struct ScheduleEvent gCnSchedEvents_080F1C40[];
extern const struct ScheduleEvent gCnSchedEvents_080F1C50[];
extern const struct ScheduleEvent gCnSchedEvents_080F1C68[];
extern const struct Route gCnSchedRoute_080F1C70;
extern const struct Route gCnSchedRoute_080F1C7C;
extern const struct Route gCnSchedRoute_080F1C88;
extern const struct Route gCnSchedRoute_080F1C94;
extern const struct Route gCnSchedRoute_080F1CA0;
extern const struct Route gCnSchedRoute_080F1CAC;
extern const struct Route gCnSchedRoute_080F1CB8;
extern const struct Route gCnSchedRoute_080F1CC4;
extern const struct Route gCnSchedRoute_080F1CD0;
extern const struct Route gCnSchedRoute_080F1CDC;
extern const struct Route gCnSchedRoute_080F1CE8;
extern const struct Route gCnSchedRoute_080F1CF4;
extern const struct Route gCnSchedRoute_080F1D00;
extern const struct Route gCnSchedRoute_080F1D0C;
extern const struct Route gCnSchedRoute_080F1D18;
extern const struct Route gCnSchedRoute_080F1D24;
extern const struct Route gCnSchedRoute_080F1D30;
extern const struct Route gCnSchedRoute_080F1D3C;
extern const struct Route gCnSchedRoute_080F1D48;
extern const struct Route gCnSchedRoute_080F1D54;
extern const struct Route gCnSchedRoute_080F1D60;
extern const struct Route gCnSchedRoute_080F1D6C;
extern const struct Route gCnSchedRoute_080F1D78;
extern const struct Route gCnSchedRoute_080F1D84;
extern const struct Route gCnSchedRoute_080F1D90;
extern const struct RouteStep gCnSchedSteps_080F1D9C[];
extern const struct TimedKey gCnSchedKeys_080F1DAC[];
extern const struct TimedKey gCnSchedKeys_080F1DD4[];
extern const struct RouteStep gCnSchedSteps_080F1E14[];
extern const struct TimedKey gCnSchedKeys_080F1E34[];
extern const struct TimedKey gCnSchedKeys_080F1E74[];
extern const struct RouteStep gCnSchedSteps_080F1E9C[];
extern const struct TimedKey gCnSchedKeys_080F1EAC[];
extern const struct TimedKey gCnSchedKeys_080F1EE4[];
extern const struct RouteStep gCnSchedSteps_080F1F0C[];
extern const struct TimedKey gCnSchedKeys_080F1F1C[];
extern const struct TimedKey gCnSchedKeys_080F1F44[];
extern const struct RouteStep gCnSchedSteps_080F1F54[];
extern const struct TimedKey gCnSchedKeys_080F1F64[];
extern const struct TimedKey gCnSchedKeys_080F1F74[];
extern const struct TimedKey gCnSchedKeys_080F1FAC[];
extern const struct TimedKey gCnSchedKeys_080F1FD4[];
extern const struct RouteStep gCnSchedSteps_080F1FFC[];
extern const struct RouteStep gCnSchedSteps_080F201C[];
extern const struct TimedKey gCnSchedKeys_080F203C[];
extern const struct TimedKey gCnSchedKeys_080F204C[];
extern const struct ScheduleSet D_080F2068;
extern const struct Schedule * const gCnSchedArray_080F2074[];
extern const struct Schedule gCnSched_080F2084;
extern const struct Schedule gCnSched_080F208C;
extern const struct Schedule gCnSched_080F2094;
extern const struct ScheduleEvent gCnSchedEvents_080F209C[];
extern const struct ScheduleEvent gCnSchedEvents_080F20B4[];
extern const struct ScheduleEvent gCnSchedEvents_080F20F4[];
extern const struct Route gCnSchedRoute_080F20FC;
extern const struct Route gCnSchedRoute_080F2108;
extern const struct Route gCnSchedRoute_080F2114;
extern const struct Route gCnSchedRoute_080F2120;
extern const struct Route gCnSchedRoute_080F212C;
extern const struct Route gCnSchedRoute_080F2138;
extern const struct Route gCnSchedRoute_080F2144;
extern const struct TimedKey gCnSchedKeys_080F2150[];
extern const struct TimedKey gCnSchedKeys_080F2188[];
extern const struct TimedKey gCnSchedKeys_080F21B0[];
extern const struct TimedKey gCnSchedKeys_080F21D8[];
extern const struct ScheduleSet D_080F221C;
extern const struct Schedule * const gCnSchedArray_080F2228[];
extern const struct Schedule gCnSched_080F2240;
extern const struct Schedule gCnSched_080F2248;
extern const struct Schedule gCnSched_080F2250;
extern const struct Schedule gCnSched_080F2258;
extern const struct Schedule gCnSched_080F2260;
extern const struct ScheduleEvent gCnSchedEvents_080F2268[];
extern const struct ScheduleEvent gCnSchedEvents_080F2288[];
extern const struct ScheduleEvent gCnSchedEvents_080F22A8[];
extern const struct ScheduleEvent gCnSchedEvents_080F22B0[];
extern const struct ScheduleEvent gCnSchedEvents_080F22C8[];
extern const struct Route gCnSchedRoute_080F22D8;
extern const struct Route gCnSchedRoute_080F22E4;
extern const struct Route gCnSchedRoute_080F22F0;
extern const struct Route gCnSchedRoute_080F22FC;
extern const struct RouteStep gCnSchedSteps_080F2308[];
extern const struct RouteStep gCnSchedSteps_080F2328[];
extern const struct ScheduleSet D_080F2354;
extern const struct Schedule * const gCnSchedArray_080F2360[];
extern const struct Schedule gCnSched_080F2378;
extern const struct Schedule gCnSched_080F2380;
extern const struct Schedule gCnSched_080F2388;
extern const struct Schedule gCnSched_080F2390;
extern const struct Schedule gCnSched_080F2398;
extern const struct ScheduleEvent gCnSchedEvents_080F23A0[];
extern const struct ScheduleEvent gCnSchedEvents_080F23C8[];
extern const struct ScheduleEvent gCnSchedEvents_080F2410[];
extern const struct ScheduleEvent gCnSchedEvents_080F2440[];
extern const struct ScheduleEvent gCnSchedEvents_080F2448[];
extern const struct Route gCnSchedRoute_080F2450;
extern const struct Route gCnSchedRoute_080F245C;
extern const struct Route gCnSchedRoute_080F2468;
extern const struct Route gCnSchedRoute_080F2474;
extern const struct Route gCnSchedRoute_080F2480;
extern const struct Route gCnSchedRoute_080F248C;
extern const struct Route gCnSchedRoute_080F2498;
extern const struct Route gCnSchedRoute_080F24A4;
extern const struct Route gCnSchedRoute_080F24B0;
extern const struct Route gCnSchedRoute_080F24BC;
extern const struct Route gCnSchedRoute_080F24C8;
extern const struct Route gCnSchedRoute_080F24D4;
extern const struct TimedKey gCnSchedKeys_080F24E0[];
extern const struct TimedKey gCnSchedKeys_080F2518[];
extern const struct TimedKey gCnSchedKeys_080F2540[];
extern const struct RouteStep gCnSchedSteps_080F2578[];
extern const struct TimedKey gCnSchedKeys_080F2588[];
extern const struct TimedKey gCnSchedKeys_080F2598[];
extern const struct TimedKey gCnSchedKeys_080F25D8[];
extern const struct ScheduleSet D_080F261C;
extern const struct Schedule * const gCnSchedArray_080F2628[];
extern const struct Schedule gCnSched_080F2634;
extern const struct Schedule gCnSched_080F263C;
extern const struct ScheduleEvent gCnSchedEvents_080F2644[];
extern const struct ScheduleEvent gCnSchedEvents_080F26BC[];
extern const struct Route gCnSchedRoute_080F26C4;
extern const struct Route gCnSchedRoute_080F26D0;
extern const struct Route gCnSchedRoute_080F26DC;
extern const struct Route gCnSchedRoute_080F26E8;
extern const struct Route gCnSchedRoute_080F26F4;
extern const struct Route gCnSchedRoute_080F2700;
extern const struct Route gCnSchedRoute_080F270C;
extern const struct Route gCnSchedRoute_080F2718;
extern const struct Route gCnSchedRoute_080F2724;
extern const struct Route gCnSchedRoute_080F2730;
extern const struct Route gCnSchedRoute_080F273C;
extern const struct RouteStep gCnSchedSteps_080F2748[];
extern const struct TimedKey gCnSchedKeys_080F2758[];
extern const struct TimedKey gCnSchedKeys_080F2788[];
extern const struct TimedKey gCnSchedKeys_080F27B0[];
extern const struct TimedKey gCnSchedKeys_080F27D8[];
extern const struct TimedKey gCnSchedKeys_080F2808[];
extern const struct TimedKey gCnSchedKeys_080F2820[];
extern const struct TimedKey gCnSchedKeys_080F2838[];
extern const struct ScheduleSet D_080F286C;
extern const struct Schedule * const gCnSchedArray_080F2878[];
extern const struct Schedule gCnSched_080F288C;
extern const struct Schedule gCnSched_080F2894;
extern const struct Schedule gCnSched_080F289C;
extern const struct Schedule gCnSched_080F28A4;
extern const struct ScheduleEvent gCnSchedEvents_080F28AC[];
extern const struct ScheduleEvent gCnSchedEvents_080F28C4[];
extern const struct ScheduleEvent gCnSchedEvents_080F2924[];
extern const struct ScheduleEvent gCnSchedEvents_080F2974[];
extern const struct Route gCnSchedRoute_080F297C;
extern const struct Route gCnSchedRoute_080F2988;
extern const struct Route gCnSchedRoute_080F2994;
extern const struct Route gCnSchedRoute_080F29A0;
extern const struct Route gCnSchedRoute_080F29AC;
extern const struct Route gCnSchedRoute_080F29B8;
extern const struct Route gCnSchedRoute_080F29C4;
extern const struct Route gCnSchedRoute_080F29D0;
extern const struct Route gCnSchedRoute_080F29DC;
extern const struct Route gCnSchedRoute_080F29E8;
extern const struct Route gCnSchedRoute_080F29F4;
extern const struct Route gCnSchedRoute_080F2A00;
extern const struct Route gCnSchedRoute_080F2A0C;
extern const struct RouteStep gCnSchedSteps_080F2A18[];
extern const struct TimedKey gCnSchedKeys_080F2A38[];
extern const struct TimedKey gCnSchedKeys_080F2A60[];
extern const struct RouteStep gCnSchedSteps_080F2AE0[];
extern const struct TimedKey gCnSchedKeys_080F2B00[];
extern const struct TimedKey gCnSchedKeys_080F2B80[];
extern const struct TimedKey gCnSchedKeys_080F2BA8[];
extern const struct TimedKey gCnSchedKeys_080F2BC0[];
extern const struct TimedKey gCnSchedKeys_080F2BD8[];
extern const struct TimedKey gCnSchedKeys_080F2BF0[];
extern const struct ScheduleSet D_080F2C14;
extern const struct Schedule * const gCnSchedArray_080F2C20[];
extern const struct Schedule gCnSched_080F2C2C;
extern const struct Schedule gCnSched_080F2C34;
extern const struct ScheduleEvent gCnSchedEvents_080F2C3C[];
extern const struct ScheduleEvent gCnSchedEvents_080F2C44[];
extern const struct Route gCnSchedRoute_080F2C4C;
extern const struct ScheduleSet D_080F2C64;
extern const struct Schedule * const gCnSchedArray_080F2C70[];
extern const struct Schedule gCnSched_080F2C84;
extern const struct Schedule gCnSched_080F2C8C;
extern const struct Schedule gCnSched_080F2C94;
extern const struct Schedule gCnSched_080F2C9C;
extern const struct ScheduleEvent gCnSchedEvents_080F2CA4[];
extern const struct ScheduleEvent gCnSchedEvents_080F2CBC[];
extern const struct ScheduleEvent gCnSchedEvents_080F2CF4[];
extern const struct ScheduleEvent gCnSchedEvents_080F2D1C[];
extern const struct Route gCnSchedRoute_080F2D24;
extern const struct Route gCnSchedRoute_080F2D30;
extern const struct Route gCnSchedRoute_080F2D3C;
extern const struct Route gCnSchedRoute_080F2D48;
extern const struct Route gCnSchedRoute_080F2D54;
extern const struct Route gCnSchedRoute_080F2D60;
extern const struct Route gCnSchedRoute_080F2D6C;
extern const struct Route gCnSchedRoute_080F2D78;
extern const struct Route gCnSchedRoute_080F2D84;
extern const struct Route gCnSchedRoute_080F2D90;
extern const struct TimedKey gCnSchedKeys_080F2D9C[];
extern const struct TimedKey gCnSchedKeys_080F2DB4[];
extern const struct TimedKey gCnSchedKeys_080F2DCC[];
extern const struct TimedKey gCnSchedKeys_080F2DE4[];
extern const struct TimedKey gCnSchedKeys_080F2E0C[];
extern const struct ScheduleSet D_080F2E40;
extern const struct Schedule * const gCnSchedArray_080F2E4C[];
extern const struct Schedule gCnSched_080F2EAC;
extern const struct Schedule gCnSched_080F2EB4;
extern const struct Schedule gCnSched_080F2EBC;
extern const struct Schedule gCnSched_080F2EC4;
extern const struct Schedule gCnSched_080F2ECC;
extern const struct Schedule gCnSched_080F2ED4;
extern const struct Schedule gCnSched_080F2EDC;
extern const struct Schedule gCnSched_080F2EE4;
extern const struct Schedule gCnSched_080F2EEC;
extern const struct Schedule gCnSched_080F2EF4;
extern const struct Schedule gCnSched_080F2EFC;
extern const struct Schedule gCnSched_080F2F04;
extern const struct Schedule gCnSched_080F2F0C;
extern const struct Schedule gCnSched_080F2F14;
extern const struct Schedule gCnSched_080F2F1C;
extern const struct Schedule gCnSched_080F2F24;
extern const struct Schedule gCnSched_080F2F2C;
extern const struct Schedule gCnSched_080F2F34;
extern const struct Schedule gCnSched_080F2F3C;
extern const struct Schedule gCnSched_080F2F44;
extern const struct Schedule gCnSched_080F2F4C;
extern const struct Schedule gCnSched_080F2F54;
extern const struct Schedule gCnSched_080F2F5C;
extern const struct ScheduleEvent gCnSchedEvents_080F2F64[];
extern const struct ScheduleEvent gCnSchedEvents_080F2FCC[];
extern const struct ScheduleEvent gCnSchedEvents_080F2FF4[];
extern const struct ScheduleEvent gCnSchedEvents_080F3024[];
extern const struct ScheduleEvent gCnSchedEvents_080F309C[];
extern const struct ScheduleEvent gCnSchedEvents_080F3104[];
extern const struct ScheduleEvent gCnSchedEvents_080F3134[];
extern const struct ScheduleEvent gCnSchedEvents_080F316C[];
extern const struct ScheduleEvent gCnSchedEvents_080F3174[];
extern const struct ScheduleEvent gCnSchedEvents_080F319C[];
extern const struct ScheduleEvent gCnSchedEvents_080F31A4[];
extern const struct ScheduleEvent gCnSchedEvents_080F31C4[];
extern const struct ScheduleEvent gCnSchedEvents_080F31E4[];
extern const struct ScheduleEvent gCnSchedEvents_080F3204[];
extern const struct ScheduleEvent gCnSchedEvents_080F3224[];
extern const struct ScheduleEvent gCnSchedEvents_080F3244[];
extern const struct ScheduleEvent gCnSchedEvents_080F3264[];
extern const struct ScheduleEvent gCnSchedEvents_080F3284[];
extern const struct ScheduleEvent gCnSchedEvents_080F32A4[];
extern const struct ScheduleEvent gCnSchedEvents_080F32C4[];
extern const struct ScheduleEvent gCnSchedEvents_080F32E4[];
extern const struct ScheduleEvent gCnSchedEvents_080F3304[];
extern const struct ScheduleEvent gCnSchedEvents_080F331C[];
extern const struct Route gCnSchedRoute_080F3324;
extern const struct Route gCnSchedRoute_080F3330;
extern const struct Route gCnSchedRoute_080F333C;
extern const struct Route gCnSchedRoute_080F3348;
extern const struct Route gCnSchedRoute_080F3354;
extern const struct Route gCnSchedRoute_080F3360;
extern const struct Route gCnSchedRoute_080F336C;
extern const struct Route gCnSchedRoute_080F3378;
extern const struct Route gCnSchedRoute_080F3384;
extern const struct Route gCnSchedRoute_080F3390;
extern const struct Route gCnSchedRoute_080F339C;
extern const struct Route gCnSchedRoute_080F33A8;
extern const struct Route gCnSchedRoute_080F33B4;
extern const struct Route gCnSchedRoute_080F33C0;
extern const struct Route gCnSchedRoute_080F33CC;
extern const struct Route gCnSchedRoute_080F33D8;
extern const struct Route gCnSchedRoute_080F33E4;
extern const struct Route gCnSchedRoute_080F33F0;
extern const struct Route gCnSchedRoute_080F33FC;
extern const struct Route gCnSchedRoute_080F3408;
extern const struct Route gCnSchedRoute_080F3414;
extern const struct Route gCnSchedRoute_080F3420;
extern const struct Route gCnSchedRoute_080F342C;
extern const struct Route gCnSchedRoute_080F3438;
extern const struct Route gCnSchedRoute_080F3444;
extern const struct Route gCnSchedRoute_080F3450;
extern const struct Route gCnSchedRoute_080F345C;
extern const struct Route gCnSchedRoute_080F3468;
extern const struct Route gCnSchedRoute_080F3474;
extern const struct Route gCnSchedRoute_080F3480;
extern const struct Route gCnSchedRoute_080F348C;
extern const struct Route gCnSchedRoute_080F3498;
extern const struct Route gCnSchedRoute_080F34A4;
extern const struct Route gCnSchedRoute_080F34B0;
extern const struct Route gCnSchedRoute_080F34BC;
extern const struct RouteStep gCnSchedSteps_080F34C8[];
extern const struct TimedKey gCnSchedKeys_080F34E8[];
extern const struct TimedKey gCnSchedKeys_080F3500[];
extern const struct RouteStep gCnSchedSteps_080F3518[];
extern const struct TimedKey gCnSchedKeys_080F3528[];
extern const struct TimedKey gCnSchedKeys_080F3550[];
extern const struct RouteStep gCnSchedSteps_080F3578[];
extern const struct TimedKey gCnSchedKeys_080F3588[];
extern const struct TimedKey gCnSchedKeys_080F35B0[];
extern const struct TimedKey gCnSchedKeys_080F35D8[];
extern const struct TimedKey gCnSchedKeys_080F3600[];
extern const struct TimedKey gCnSchedKeys_080F3628[];
extern const struct TimedKey gCnSchedKeys_080F3668[];
extern const struct TimedKey gCnSchedKeys_080F36A8[];
extern const struct RouteStep gCnSchedSteps_080F36C0[];
extern const struct TimedKey gCnSchedKeys_080F36D0[];
extern const struct TimedKey gCnSchedKeys_080F36E8[];
extern const struct RouteStep gCnSchedSteps_080F3700[];
extern const struct TimedKey gCnSchedKeys_080F3710[];
extern const struct TimedKey gCnSchedKeys_080F3728[];
extern const struct TimedKey gCnSchedKeys_080F3750[];
extern const struct TimedKey gCnSchedKeys_080F3778[];
extern const struct RouteStep gCnSchedSteps_080F3788[];
extern const struct RouteStep gCnSchedSteps_080F37A8[];
extern const struct TimedKey gCnSchedKeys_080F37C8[];
extern const struct TimedKey gCnSchedKeys_080F37D8[];
extern const struct TimedKey gCnSchedKeys_080F3800[];

// Definitions are emitted in ROM address order; each block is one section.
const struct ScheduleSet D_080F12DC SECTION(".cn_sched_0") = {
    func_0803D698,
    5,
    gCnSchedArray_080F12E8,
};
const struct Schedule * const gCnSchedArray_080F12E8[5] SECTION(".cn_sched_0") = {
    0,
    &gCnSched_080F12FC,
    &gCnSched_080F1304,
    &gCnSched_080F130C,
    &gCnSched_080F1314,
};
const struct Schedule gCnSched_080F12FC SECTION(".cn_sched_0") = {
    17,
    0,
    gCnSchedEvents_080F131C,
};
const struct Schedule gCnSched_080F1304 SECTION(".cn_sched_0") = {
    9,
    0,
    gCnSchedEvents_080F13A4,
};
const struct Schedule gCnSched_080F130C SECTION(".cn_sched_0") = {
    17,
    0,
    gCnSchedEvents_080F13EC,
};
const struct Schedule gCnSched_080F1314 SECTION(".cn_sched_0") = {
    1,
    0,
    gCnSchedEvents_080F1474,
};
const struct ScheduleEvent gCnSchedEvents_080F131C[17] SECTION(".cn_sched_0") = {
    {0, 0, &gCnSchedRoute_080F1560},
    {60, 0, &gCnSchedRoute_080F1578},
    {91, 0, &gCnSchedRoute_080F1494},
    {139, 0, &gCnSchedRoute_080F14A0},
    {242, 0, &gCnSchedRoute_080F14AC},
    {291, 0, &gCnSchedRoute_080F14B8},
    {321, 0, &gCnSchedRoute_080F1488},
    {423, 0, &gCnSchedRoute_080F1554},
    {430, 0, &gCnSchedRoute_080F1560},
    {600, 0, &gCnSchedRoute_080F156C},
    {607, 0, &gCnSchedRoute_080F1488},
    {780, 0, &gCnSchedRoute_080F14C4},
    {827, 0, &gCnSchedRoute_080F14D0},
    {861, 0, &gCnSchedRoute_080F14DC},
    {972, 0, &gCnSchedRoute_080F14E8},
    {1007, 0, &gCnSchedRoute_080F14F4},
    {1054, 0, &gCnSchedRoute_080F147C},
};
const struct ScheduleEvent gCnSchedEvents_080F13A4[9] SECTION(".cn_sched_0") = {
    {0, 0, &gCnSchedRoute_080F1560},
    {60, 0, &gCnSchedRoute_080F156C},
    {67, 0, &gCnSchedRoute_080F147C},
    {780, 0, &gCnSchedRoute_080F14C4},
    {827, 0, &gCnSchedRoute_080F14D0},
    {861, 0, &gCnSchedRoute_080F14DC},
    {972, 0, &gCnSchedRoute_080F14E8},
    {1007, 0, &gCnSchedRoute_080F14F4},
    {1054, 0, &gCnSchedRoute_080F147C},
};
const struct ScheduleEvent gCnSchedEvents_080F13EC[17] SECTION(".cn_sched_0") = {
    {0, 0, &gCnSchedRoute_080F1560},
    {60, 0, &gCnSchedRoute_080F1584},
    {108, 0, &gCnSchedRoute_080F1500},
    {117, 0, &gCnSchedRoute_080F150C},
    {240, 0, &gCnSchedRoute_080F1518},
    {250, 0, &gCnSchedRoute_080F1524},
    {297, 0, &gCnSchedRoute_080F1488},
    {420, 0, &gCnSchedRoute_080F1530},
    {438, 0, &gCnSchedRoute_080F153C},
    {600, 0, &gCnSchedRoute_080F1548},
    {618, 0, &gCnSchedRoute_080F1488},
    {780, 0, &gCnSchedRoute_080F14C4},
    {827, 0, &gCnSchedRoute_080F14D0},
    {861, 0, &gCnSchedRoute_080F14DC},
    {972, 0, &gCnSchedRoute_080F14E8},
    {1007, 0, &gCnSchedRoute_080F14F4},
    {1054, 0, &gCnSchedRoute_080F147C},
};
const struct ScheduleEvent gCnSchedEvents_080F1474[1] SECTION(".cn_sched_0") = {
    {0, 0, &gCnSchedRoute_080F147C},
};
const struct Route gCnSchedRoute_080F147C SECTION(".cn_sched_0") = {
    0,
    0,
    72,
    80,
    11,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1488 SECTION(".cn_sched_0") = {
    0,
    0,
    64,
    83,
    10,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1494 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1590,
    5,
    104,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14A0 SECTION(".cn_sched_0") = {
    0,
    0,
    776,
    184,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14AC SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F15B8,
    5,
    776,
    184,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14B8 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F15E0,
    5,
    104,
    0,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14C4 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1608,
    7,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14D0 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1640,
    3,
    1260,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14DC SECTION(".cn_sched_0") = {
    0,
    0,
    232,
    120,
    21,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14E8 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1658,
    3,
    632,
    488,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F14F4 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1670,
    7,
    1272,
    0,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1500 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F16A8,
    2,
    220,
    448,
    6,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F150C SECTION(".cn_sched_0") = {
    gCnSchedSteps_080F16B8,
    2,
    376,
    384,
    6,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1518 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F16C8,
    2,
    376,
    384,
    6,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1524 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F16D8,
    7,
    1272,
    0,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1530 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1710,
    5,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F153C SECTION(".cn_sched_0") = {
    0,
    0,
    88,
    88,
    38,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1548 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1738,
    5,
    296,
    116,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1554 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1760,
    3,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1560 SECTION(".cn_sched_0") = {
    gCnSchedSteps_080F1778,
    4,
    520,
    352,
    7,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F156C SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F1798,
    3,
    520,
    352,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1578 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F17B0,
    5,
    520,
    352,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1584 SECTION(".cn_sched_0") = {
    gCnSchedKeys_080F17D8,
    7,
    520,
    352,
    7,
    0,
    0,
    0,
};
const struct TimedKey gCnSchedKeys_080F1590[5] SECTION(".cn_sched_0") = {
    {19, 240, 1, 0},
    {21, 144, 0, 0},
    {22, 216, 1, 0},
    {47, 776, 0, 0},
    {48, 184, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F15B8[5] SECTION(".cn_sched_0") = {
    {1, 216, 1, 0},
    {26, 144, 0, 0},
    {27, 240, 1, 0},
    {29, 104, 0, 0},
    {49, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F15E0[5] SECTION(".cn_sched_0") = {
    {6, 152, 1, 0},
    {21, 472, 0, 0},
    {25, 248, 1, 0},
    {29, 572, 0, 0},
    {30, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1608[7] SECTION(".cn_sched_0") = {
    {1, 248, 1, 0},
    {5, 472, 0, 0},
    {9, 152, 1, 0},
    {40, 1248, 0, 0},
    {41, 128, 1, 0},
    {42, 1272, 0, 0},
    {47, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1640[3] SECTION(".cn_sched_0") = {
    {7, 536, 1, 0},
    {32, 632, 0, 0},
    {34, 488, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1658[3] SECTION(".cn_sched_0") = {
    {2, 536, 1, 0},
    {27, 1260, 0, 0},
    {35, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1670[7] SECTION(".cn_sched_0") = {
    {5, 128, 1, 0},
    {6, 1248, 0, 0},
    {7, 152, 1, 0},
    {38, 472, 0, 0},
    {42, 248, 1, 0},
    {46, 572, 0, 0},
    {47, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F16A8[2] SECTION(".cn_sched_0") = {
    {3, 384, 1, 0},
    {9, 376, 0, 0},
};
const struct RouteStep gCnSchedSteps_080F16B8[2] SECTION(".cn_sched_0") = {
    {304, 2, 120, 4, 0},
    {384, 2, 120, 5, 0},
};
const struct TimedKey gCnSchedKeys_080F16C8[2] SECTION(".cn_sched_0") = {
    {6, 220, 0, 0},
    {10, 480, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F16D8[7] SECTION(".cn_sched_0") = {
    {5, 128, 1, 0},
    {6, 1248, 0, 0},
    {7, 152, 1, 0},
    {38, 472, 0, 0},
    {42, 248, 1, 0},
    {46, 572, 0, 0},
    {47, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1710[5] SECTION(".cn_sched_0") = {
    {1, 248, 1, 0},
    {5, 472, 0, 0},
    {9, 152, 1, 0},
    {16, 296, 0, 0},
    {18, 116, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1738[5] SECTION(".cn_sched_0") = {
    {2, 152, 1, 0},
    {9, 472, 0, 0},
    {13, 248, 1, 0},
    {17, 572, 0, 0},
    {18, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1760[3] SECTION(".cn_sched_0") = {
    {1, 248, 1, 0},
    {3, 520, 0, 0},
    {7, 352, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F1778[4] SECTION(".cn_sched_0") = {
    {440, 2, 0, 0, 0},
    {256, 2, 120, 6, 0},
    {352, 2, 0, 4, 0},
    {520, 2, 120, 3, 0},
};
const struct TimedKey gCnSchedKeys_080F1798[3] SECTION(".cn_sched_0") = {
    {4, 248, 1, 0},
    {6, 572, 0, 0},
    {7, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F17B0[5] SECTION(".cn_sched_0") = {
    {4, 248, 1, 0},
    {6, 472, 0, 0},
    {10, 152, 1, 0},
    {25, 104, 0, 0},
    {31, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F17D8[7] SECTION(".cn_sched_0") = {
    {4, 248, 1, 0},
    {6, 472, 0, 0},
    {10, 152, 1, 0},
    {41, 1248, 0, 0},
    {42, 128, 1, 0},
    {43, 1272, 0, 0},
    {48, 0, 1, 0},
};
const char gCnSchedBadAlloc_080F1810[12] SECTION(".cn_sched_0") = "bad_alloc";
const struct ScheduleSet D_080F181C SECTION(".cn_sched_1") = {
    func_0803D6F0,
    24,
    gCnSchedArray_080F1828,
};
const struct Schedule * const gCnSchedArray_080F1828[24] SECTION(".cn_sched_1") = {
    0,
    &gCnSched_080F1888,
    &gCnSched_080F1890,
    &gCnSched_080F1898,
    &gCnSched_080F18A0,
    &gCnSched_080F18A8,
    &gCnSched_080F18B0,
    &gCnSched_080F18B8,
    &gCnSched_080F18C0,
    &gCnSched_080F18C8,
    &gCnSched_080F18D0,
    &gCnSched_080F18D8,
    &gCnSched_080F18E0,
    &gCnSched_080F18E8,
    &gCnSched_080F18F0,
    &gCnSched_080F18F8,
    &gCnSched_080F1900,
    &gCnSched_080F1908,
    &gCnSched_080F1910,
    &gCnSched_080F1918,
    &gCnSched_080F1920,
    &gCnSched_080F1928,
    &gCnSched_080F1930,
    &gCnSched_080F1938,
};
const struct Schedule gCnSched_080F1888 SECTION(".cn_sched_1") = {
    8,
    0,
    gCnSchedEvents_080F1940,
};
const struct Schedule gCnSched_080F1890 SECTION(".cn_sched_1") = {
    2,
    0,
    gCnSchedEvents_080F1980,
};
const struct Schedule gCnSched_080F1898 SECTION(".cn_sched_1") = {
    11,
    0,
    gCnSchedEvents_080F1990,
};
const struct Schedule gCnSched_080F18A0 SECTION(".cn_sched_1") = {
    8,
    0,
    gCnSchedEvents_080F19E8,
};
const struct Schedule gCnSched_080F18A8 SECTION(".cn_sched_1") = {
    8,
    0,
    gCnSchedEvents_080F1A28,
};
const struct Schedule gCnSched_080F18B0 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1A68,
};
const struct Schedule gCnSched_080F18B8 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1A88,
};
const struct Schedule gCnSched_080F18C0 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1AA8,
};
const struct Schedule gCnSched_080F18C8 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1AC8,
};
const struct Schedule gCnSched_080F18D0 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1AE8,
};
const struct Schedule gCnSched_080F18D8 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1B08,
};
const struct Schedule gCnSched_080F18E0 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1B28,
};
const struct Schedule gCnSched_080F18E8 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1B48,
};
const struct Schedule gCnSched_080F18F0 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1B68,
};
const struct Schedule gCnSched_080F18F8 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1B88,
};
const struct Schedule gCnSched_080F1900 SECTION(".cn_sched_1") = {
    1,
    0,
    gCnSchedEvents_080F1BA8,
};
const struct Schedule gCnSched_080F1908 SECTION(".cn_sched_1") = {
    5,
    0,
    gCnSchedEvents_080F1BB0,
};
const struct Schedule gCnSched_080F1910 SECTION(".cn_sched_1") = {
    4,
    0,
    gCnSchedEvents_080F1BD8,
};
const struct Schedule gCnSched_080F1918 SECTION(".cn_sched_1") = {
    1,
    0,
    gCnSchedEvents_080F1BF8,
};
const struct Schedule gCnSched_080F1920 SECTION(".cn_sched_1") = {
    8,
    0,
    gCnSchedEvents_080F1C00,
};
const struct Schedule gCnSched_080F1928 SECTION(".cn_sched_1") = {
    2,
    0,
    gCnSchedEvents_080F1C40,
};
const struct Schedule gCnSched_080F1930 SECTION(".cn_sched_1") = {
    3,
    0,
    gCnSchedEvents_080F1C50,
};
const struct Schedule gCnSched_080F1938 SECTION(".cn_sched_1") = {
    1,
    0,
    gCnSchedEvents_080F1C68,
};
const struct ScheduleEvent gCnSchedEvents_080F1940[8] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {60, 0, &gCnSchedRoute_080F1C7C},
    {98, 0, &gCnSchedRoute_080F1C88},
    {113, 0, &gCnSchedRoute_080F1C94},
    {240, 0, &gCnSchedRoute_080F1CA0},
    {256, 0, &gCnSchedRoute_080F1CAC},
    {293, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F1980[2] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F1990[11] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {180, 0, &gCnSchedRoute_080F1CC4},
    {227, 0, &gCnSchedRoute_080F1CD0},
    {251, 0, &gCnSchedRoute_080F1CDC},
    {421, 0, &gCnSchedRoute_080F1CE8},
    {446, 0, &gCnSchedRoute_080F1CF4},
    {462, 0, &gCnSchedRoute_080F1D00},
    {600, 0, &gCnSchedRoute_080F1D0C},
    {608, 0, &gCnSchedRoute_080F1D18},
    {655, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F19E8[8] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {180, 0, &gCnSchedRoute_080F1CC4},
    {227, 0, &gCnSchedRoute_080F1CD0},
    {251, 0, &gCnSchedRoute_080F1CDC},
    {600, 0, &gCnSchedRoute_080F1CE8},
    {625, 0, &gCnSchedRoute_080F1D18},
    {672, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F1A28[8] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {420, 0, &gCnSchedRoute_080F1CC4},
    {467, 0, &gCnSchedRoute_080F1D24},
    {486, 0, &gCnSchedRoute_080F1D30},
    {600, 0, &gCnSchedRoute_080F1D3C},
    {620, 0, &gCnSchedRoute_080F1D18},
    {667, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F1A68[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1A88[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {180, 0, &gCnSchedRoute_080F1C70},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1AA8[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1AC8[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1AE8[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {180, 0, &gCnSchedRoute_080F1C70},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1B08[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1B28[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1B48[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1B68[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1B88[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D48},
    {840, 0, &gCnSchedRoute_080F1D60},
};
const struct ScheduleEvent gCnSchedEvents_080F1BA8[1] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
};
const struct ScheduleEvent gCnSchedEvents_080F1BB0[5] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {240, 0, &gCnSchedRoute_080F1D84},
    {250, 0, &gCnSchedRoute_080F1D6C},
    {300, 0, &gCnSchedRoute_080F1D78},
    {310, 0, &gCnSchedRoute_080F1C70},
};
const struct ScheduleEvent gCnSchedEvents_080F1BD8[4] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D84},
    {10, 0, &gCnSchedRoute_080F1D6C},
    {60, 0, &gCnSchedRoute_080F1D78},
    {70, 0, &gCnSchedRoute_080F1C70},
};
const struct ScheduleEvent gCnSchedEvents_080F1BF8[1] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
};
const struct ScheduleEvent gCnSchedEvents_080F1C00[8] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {120, 0, &gCnSchedRoute_080F1CC4},
    {167, 0, &gCnSchedRoute_080F1D24},
    {186, 0, &gCnSchedRoute_080F1D30},
    {240, 0, &gCnSchedRoute_080F1D3C},
    {260, 0, &gCnSchedRoute_080F1D18},
    {307, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F1C40[2] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1C70},
    {780, 0, &gCnSchedRoute_080F1CB8},
};
const struct ScheduleEvent gCnSchedEvents_080F1C50[3] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D48},
    {300, 0, &gCnSchedRoute_080F1D54},
    {720, 0, &gCnSchedRoute_080F1D90},
};
const struct ScheduleEvent gCnSchedEvents_080F1C68[1] SECTION(".cn_sched_1") = {
    {0, 0, &gCnSchedRoute_080F1D60},
};
const struct Route gCnSchedRoute_080F1C70 SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F1D9C,
    2,
    168,
    104,
    10,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1C7C SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1DAC,
    5,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1C88 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1DD4,
    8,
    1200,
    528,
    0,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1C94 SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F1E14,
    4,
    984,
    416,
    0,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1CA0 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1E34,
    8,
    984,
    416,
    0,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1CAC SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1E74,
    5,
    812,
    512,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1CB8 SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F1E9C,
    2,
    168,
    72,
    11,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1CC4 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1EAC,
    7,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1CD0 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1EE4,
    5,
    1260,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1CDC SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F1F0C,
    2,
    248,
    88,
    12,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1CE8 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1F1C,
    5,
    1232,
    156,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1CF4 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1F44,
    2,
    220,
    0,
    6,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D00 SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F1F54,
    2,
    280,
    352,
    6,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1D0C SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1F64,
    2,
    280,
    352,
    6,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D18 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1F74,
    7,
    1272,
    0,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D24 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1FAC,
    5,
    0,
    280,
    1,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D30 SECTION(".cn_sched_1") = {
    0,
    0,
    256,
    232,
    1,
    3,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D3C SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F1FD4,
    5,
    256,
    232,
    1,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D48 SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F1FFC,
    4,
    256,
    152,
    29,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1D54 SECTION(".cn_sched_1") = {
    gCnSchedSteps_080F201C,
    4,
    112,
    76,
    29,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F1D60 SECTION(".cn_sched_1") = {
    0,
    0,
    440,
    -48,
    29,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D6C SECTION(".cn_sched_1") = {
    0,
    0,
    228,
    145,
    2,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D78 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F203C,
    2,
    228,
    145,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D84 SECTION(".cn_sched_1") = {
    gCnSchedKeys_080F204C,
    2,
    340,
    0,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F1D90 SECTION(".cn_sched_1") = {
    0,
    0,
    0,
    0,
    564,
    1,
    0,
    0,
};
const struct RouteStep gCnSchedSteps_080F1D9C[2] SECTION(".cn_sched_1") = {
    {224, 2, 120, 3, 0},
    {168, 2, 120, 2, 0},
};
const struct TimedKey gCnSchedKeys_080F1DAC[5] SECTION(".cn_sched_1") = {
    {1, 248, 1, 0},
    {5, 472, 0, 0},
    {9, 152, 1, 0},
    {23, 812, 0, 0},
    {38, 544, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1DD4[8] SECTION(".cn_sched_1") = {
    {1, 1176, 0, 0},
    {2, 512, 1, 0},
    {3, 1160, 0, 0},
    {4, 496, 1, 0},
    {5, 1144, 0, 0},
    {6, 480, 1, 0},
    {12, 984, 0, 0},
    {15, 416, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F1E14[4] SECTION(".cn_sched_1") = {
    {944, 2, 0, 0, 0},
    {374, 2, 120, 7, 0},
    {416, 2, 0, 4, 0},
    {984, 2, 120, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1E34[8] SECTION(".cn_sched_1") = {
    {3, 480, 1, 0},
    {9, 1144, 0, 0},
    {10, 496, 1, 0},
    {11, 1160, 0, 0},
    {12, 512, 1, 0},
    {13, 1176, 0, 0},
    {14, 528, 1, 0},
    {16, 1216, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F1E74[5] SECTION(".cn_sched_1") = {
    {14, 152, 1, 0},
    {28, 472, 0, 0},
    {32, 248, 1, 0},
    {36, 572, 0, 0},
    {37, 227, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F1E9C[2] SECTION(".cn_sched_1") = {
    {138, 2, 120, 5, 0},
    {72, 2, 120, 4, 0},
};
const struct TimedKey gCnSchedKeys_080F1EAC[7] SECTION(".cn_sched_1") = {
    {1, 248, 1, 0},
    {5, 472, 0, 0},
    {9, 152, 1, 0},
    {40, 1248, 0, 0},
    {41, 128, 1, 0},
    {42, 1272, 0, 0},
    {47, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1EE4[5] SECTION(".cn_sched_1") = {
    {19, 240, 1, 0},
    {20, 1248, 0, 0},
    {21, 216, 1, 0},
    {22, 1232, 0, 0},
    {24, 156, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F1F0C[2] SECTION(".cn_sched_1") = {
    {280, 2, 120, 3, 0},
    {248, 2, 120, 2, 0},
};
const struct TimedKey gCnSchedKeys_080F1F1C[5] SECTION(".cn_sched_1") = {
    {2, 216, 1, 0},
    {3, 1248, 0, 0},
    {4, 240, 1, 0},
    {5, 1260, 0, 0},
    {25, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1F44[2] SECTION(".cn_sched_1") = {
    {14, 352, 1, 0},
    {16, 280, 0, 0},
};
const struct RouteStep gCnSchedSteps_080F1F54[2] SECTION(".cn_sched_1") = {
    {344, 2, 120, 3, 0},
    {280, 2, 120, 2, 0},
};
const struct TimedKey gCnSchedKeys_080F1F64[2] SECTION(".cn_sched_1") = {
    {3, 220, 0, 0},
    {8, 480, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1F74[7] SECTION(".cn_sched_1") = {
    {5, 128, 1, 0},
    {6, 1248, 0, 0},
    {7, 152, 1, 0},
    {38, 472, 0, 0},
    {42, 248, 1, 0},
    {46, 572, 0, 0},
    {47, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F1FAC[5] SECTION(".cn_sched_1") = {
    {3, 64, 0, 0},
    {6, 360, 1, 0},
    {8, 104, 0, 0},
    {13, 232, 1, 0},
    {19, 256, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F1FD4[5] SECTION(".cn_sched_1") = {
    {6, 104, 0, 0},
    {11, 360, 1, 0},
    {13, 64, 0, 0},
    {16, 280, 1, 0},
    {20, -16, 0, 0},
};
const struct RouteStep gCnSchedSteps_080F1FFC[4] SECTION(".cn_sched_1") = {
    {96, 2, 0, 4, 0},
    {328, 2, 120, 3, 0},
    {256, 2, 0, 0, 0},
    {152, 2, 120, 4, 0},
};
const struct RouteStep gCnSchedSteps_080F201C[4] SECTION(".cn_sched_1") = {
    {108, 2, 120, 6, 0},
    {128, 2, 120, 3, 0},
    {76, 2, 120, 7, 0},
    {112, 2, 120, 2, 0},
};
const struct TimedKey gCnSchedKeys_080F203C[2] SECTION(".cn_sched_1") = {
    {4, 340, 0, 0},
    {10, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F204C[2] SECTION(".cn_sched_1") = {
    {6, 145, 1, 0},
    {10, 228, 0, 0},
};
const char gCnSchedBadAlloc_080F205C[12] SECTION(".cn_sched_1") = "bad_alloc";
const struct ScheduleSet D_080F2068 SECTION(".cn_sched_2") = {
    func_0803D8D8,
    4,
    gCnSchedArray_080F2074,
};
const struct Schedule * const gCnSchedArray_080F2074[4] SECTION(".cn_sched_2") = {
    0,
    &gCnSched_080F2084,
    &gCnSched_080F208C,
    &gCnSched_080F2094,
};
const struct Schedule gCnSched_080F2084 SECTION(".cn_sched_2") = {
    3,
    0,
    gCnSchedEvents_080F209C,
};
const struct Schedule gCnSched_080F208C SECTION(".cn_sched_2") = {
    8,
    0,
    gCnSchedEvents_080F20B4,
};
const struct Schedule gCnSched_080F2094 SECTION(".cn_sched_2") = {
    1,
    0,
    gCnSchedEvents_080F20F4,
};
const struct ScheduleEvent gCnSchedEvents_080F209C[3] SECTION(".cn_sched_2") = {
    {0, 0, &gCnSchedRoute_080F20FC},
    {300, 0, &gCnSchedRoute_080F2108},
    {780, 0, &gCnSchedRoute_080F20FC},
};
const struct ScheduleEvent gCnSchedEvents_080F20B4[8] SECTION(".cn_sched_2") = {
    {0, 0, &gCnSchedRoute_080F20FC},
    {300, 0, &gCnSchedRoute_080F2108},
    {421, 0, &gCnSchedRoute_080F2114},
    {468, 0, &gCnSchedRoute_080F2120},
    {507, 0, &gCnSchedRoute_080F212C},
    {600, 0, &gCnSchedRoute_080F2138},
    {640, 0, &gCnSchedRoute_080F2144},
    {687, 0, &gCnSchedRoute_080F20FC},
};
const struct ScheduleEvent gCnSchedEvents_080F20F4[1] SECTION(".cn_sched_2") = {
    {0, 0, &gCnSchedRoute_080F20FC},
};
const struct Route gCnSchedRoute_080F20FC SECTION(".cn_sched_2") = {
    0,
    0,
    112,
    130,
    11,
    3,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2108 SECTION(".cn_sched_2") = {
    0,
    0,
    215,
    160,
    10,
    2,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2114 SECTION(".cn_sched_2") = {
    gCnSchedKeys_080F2150,
    7,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2120 SECTION(".cn_sched_2") = {
    gCnSchedKeys_080F2188,
    5,
    1260,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F212C SECTION(".cn_sched_2") = {
    0,
    0,
    40,
    246,
    19,
    3,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2138 SECTION(".cn_sched_2") = {
    gCnSchedKeys_080F21B0,
    5,
    856,
    164,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2144 SECTION(".cn_sched_2") = {
    gCnSchedKeys_080F21D8,
    7,
    1272,
    0,
    7,
    0,
    0,
    0,
};
const struct TimedKey gCnSchedKeys_080F2150[7] SECTION(".cn_sched_2") = {
    {1, 248, 1, 0},
    {5, 472, 0, 0},
    {9, 152, 1, 0},
    {40, 1248, 0, 0},
    {41, 128, 1, 0},
    {42, 1272, 0, 0},
    {47, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2188[5] SECTION(".cn_sched_2") = {
    {19, 240, 1, 0},
    {20, 1248, 0, 0},
    {21, 216, 1, 0},
    {37, 856, 0, 0},
    {39, 164, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F21B0[5] SECTION(".cn_sched_2") = {
    {2, 216, 1, 0},
    {18, 1248, 0, 0},
    {19, 240, 1, 0},
    {20, 1260, 0, 0},
    {40, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F21D8[7] SECTION(".cn_sched_2") = {
    {5, 128, 1, 0},
    {6, 1248, 0, 0},
    {7, 152, 1, 0},
    {38, 472, 0, 0},
    {42, 248, 1, 0},
    {46, 572, 0, 0},
    {47, 227, 1, 0},
};
const char gCnSchedBadAlloc_080F2210[12] SECTION(".cn_sched_2") = "bad_alloc";
const struct ScheduleSet D_080F221C SECTION(".cn_sched_3") = {
    func_0803D928,
    6,
    gCnSchedArray_080F2228,
};
const struct Schedule * const gCnSchedArray_080F2228[6] SECTION(".cn_sched_3") = {
    0,
    &gCnSched_080F2240,
    &gCnSched_080F2248,
    &gCnSched_080F2250,
    &gCnSched_080F2258,
    &gCnSched_080F2260,
};
const struct Schedule gCnSched_080F2240 SECTION(".cn_sched_3") = {
    4,
    0,
    gCnSchedEvents_080F2268,
};
const struct Schedule gCnSched_080F2248 SECTION(".cn_sched_3") = {
    4,
    0,
    gCnSchedEvents_080F2288,
};
const struct Schedule gCnSched_080F2250 SECTION(".cn_sched_3") = {
    1,
    0,
    gCnSchedEvents_080F22A8,
};
const struct Schedule gCnSched_080F2258 SECTION(".cn_sched_3") = {
    3,
    0,
    gCnSchedEvents_080F22B0,
};
const struct Schedule gCnSched_080F2260 SECTION(".cn_sched_3") = {
    2,
    0,
    gCnSchedEvents_080F22C8,
};
const struct ScheduleEvent gCnSchedEvents_080F2268[4] SECTION(".cn_sched_3") = {
    {0, 0, &gCnSchedRoute_080F22D8},
    {180, 0, &gCnSchedRoute_080F22E4},
    {720, 0, &gCnSchedRoute_080F22D8},
    {840, 0, &gCnSchedRoute_080F22E4},
};
const struct ScheduleEvent gCnSchedEvents_080F2288[4] SECTION(".cn_sched_3") = {
    {0, 0, &gCnSchedRoute_080F22D8},
    {300, 0, &gCnSchedRoute_080F22E4},
    {720, 0, &gCnSchedRoute_080F22D8},
    {840, 0, &gCnSchedRoute_080F22E4},
};
const struct ScheduleEvent gCnSchedEvents_080F22A8[1] SECTION(".cn_sched_3") = {
    {0, 0, &gCnSchedRoute_080F22E4},
};
const struct ScheduleEvent gCnSchedEvents_080F22B0[3] SECTION(".cn_sched_3") = {
    {0, 0, &gCnSchedRoute_080F22F0},
    {300, 0, &gCnSchedRoute_080F22FC},
    {720, 0, &gCnSchedRoute_080F22E4},
};
const struct ScheduleEvent gCnSchedEvents_080F22C8[2] SECTION(".cn_sched_3") = {
    {0, 0, &gCnSchedRoute_080F22D8},
    {180, 0, &gCnSchedRoute_080F22E4},
};
const struct Route gCnSchedRoute_080F22D8 SECTION(".cn_sched_3") = {
    0,
    0,
    0,
    0,
    564,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F22E4 SECTION(".cn_sched_3") = {
    0,
    0,
    416,
    -48,
    29,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F22F0 SECTION(".cn_sched_3") = {
    gCnSchedSteps_080F2308,
    4,
    352,
    128,
    29,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F22FC SECTION(".cn_sched_3") = {
    gCnSchedSteps_080F2328,
    4,
    56,
    128,
    29,
    0,
    1,
    0,
};
const struct RouteStep gCnSchedSteps_080F2308[4] SECTION(".cn_sched_3") = {
    {408, 2, 120, 3, 0},
    {160, 2, 120, 4, 0},
    {352, 2, 120, 2, 0},
    {128, 2, 120, 5, 0},
};
const struct RouteStep gCnSchedSteps_080F2328[4] SECTION(".cn_sched_3") = {
    {160, 2, 120, 4, 0},
    {104, 2, 120, 3, 0},
    {128, 2, 120, 5, 0},
    {56, 2, 120, 2, 0},
};
const char gCnSchedBadAlloc_080F2348[12] SECTION(".cn_sched_3") = "bad_alloc";
const struct ScheduleSet D_080F2354 SECTION(".cn_sched_4") = {
    func_0803DA5C,
    6,
    gCnSchedArray_080F2360,
};
const struct Schedule * const gCnSchedArray_080F2360[6] SECTION(".cn_sched_4") = {
    0,
    &gCnSched_080F2378,
    &gCnSched_080F2380,
    &gCnSched_080F2388,
    &gCnSched_080F2390,
    &gCnSched_080F2398,
};
const struct Schedule gCnSched_080F2378 SECTION(".cn_sched_4") = {
    5,
    0,
    gCnSchedEvents_080F23A0,
};
const struct Schedule gCnSched_080F2380 SECTION(".cn_sched_4") = {
    9,
    0,
    gCnSchedEvents_080F23C8,
};
const struct Schedule gCnSched_080F2388 SECTION(".cn_sched_4") = {
    6,
    0,
    gCnSchedEvents_080F2410,
};
const struct Schedule gCnSched_080F2390 SECTION(".cn_sched_4") = {
    1,
    0,
    gCnSchedEvents_080F2440,
};
const struct Schedule gCnSched_080F2398 SECTION(".cn_sched_4") = {
    1,
    0,
    gCnSchedEvents_080F2448,
};
const struct ScheduleEvent gCnSchedEvents_080F23A0[5] SECTION(".cn_sched_4") = {
    {0, 0, &gCnSchedRoute_080F2450},
    {180, 0, &gCnSchedRoute_080F245C},
    {224, 0, &gCnSchedRoute_080F2468},
    {605, 0, &gCnSchedRoute_080F2474},
    {646, 0, &gCnSchedRoute_080F2450},
};
const struct ScheduleEvent gCnSchedEvents_080F23C8[9] SECTION(".cn_sched_4") = {
    {0, 0, &gCnSchedRoute_080F2450},
    {240, 0, &gCnSchedRoute_080F2480},
    {265, 0, &gCnSchedRoute_080F248C},
    {420, 0, &gCnSchedRoute_080F2498},
    {427, 0, &gCnSchedRoute_080F24A4},
    {600, 0, &gCnSchedRoute_080F24B0},
    {667, 0, &gCnSchedRoute_080F2468},
    {783, 0, &gCnSchedRoute_080F2474},
    {824, 0, &gCnSchedRoute_080F2450},
};
const struct ScheduleEvent gCnSchedEvents_080F2410[6] SECTION(".cn_sched_4") = {
    {0, 0, &gCnSchedRoute_080F2450},
    {420, 0, &gCnSchedRoute_080F24BC},
    {611, 0, &gCnSchedRoute_080F245C},
    {655, 0, &gCnSchedRoute_080F2468},
    {780, 0, &gCnSchedRoute_080F24C8},
    {824, 0, &gCnSchedRoute_080F2450},
};
const struct ScheduleEvent gCnSchedEvents_080F2440[1] SECTION(".cn_sched_4") = {
    {0, 0, &gCnSchedRoute_080F2450},
};
const struct ScheduleEvent gCnSchedEvents_080F2448[1] SECTION(".cn_sched_4") = {
    {0, 0, &gCnSchedRoute_080F24D4},
};
const struct Route gCnSchedRoute_080F2450 SECTION(".cn_sched_4") = {
    0,
    0,
    272,
    72,
    23,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F245C SECTION(".cn_sched_4") = {
    gCnSchedKeys_080F24E0,
    7,
    632,
    488,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2468 SECTION(".cn_sched_4") = {
    0,
    0,
    104,
    155,
    12,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2474 SECTION(".cn_sched_4") = {
    gCnSchedKeys_080F2518,
    5,
    1232,
    156,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2480 SECTION(".cn_sched_4") = {
    gCnSchedKeys_080F2540,
    7,
    632,
    488,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F248C SECTION(".cn_sched_4") = {
    gCnSchedSteps_080F2578,
    2,
    176,
    88,
    34,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F2498 SECTION(".cn_sched_4") = {
    gCnSchedKeys_080F2588,
    2,
    314,
    456,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F24A4 SECTION(".cn_sched_4") = {
    0,
    0,
    456,
    476,
    5,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F24B0 SECTION(".cn_sched_4") = {
    gCnSchedKeys_080F2598,
    8,
    456,
    476,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F24BC SECTION(".cn_sched_4") = {
    0,
    0,
    64,
    136,
    21,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F24C8 SECTION(".cn_sched_4") = {
    gCnSchedKeys_080F25D8,
    7,
    1232,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F24D4 SECTION(".cn_sched_4") = {
    0,
    0,
    432,
    232,
    19,
    0,
    0,
    0,
};
const struct TimedKey gCnSchedKeys_080F24E0[7] SECTION(".cn_sched_4") = {
    {2, 536, 1, 0},
    {27, 1260, 0, 0},
    {39, 240, 1, 0},
    {40, 1248, 0, 0},
    {41, 216, 1, 0},
    {42, 1232, 0, 0},
    {44, 156, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2518[5] SECTION(".cn_sched_4") = {
    {2, 216, 1, 0},
    {19, 808, 0, 0},
    {32, 536, 1, 0},
    {39, 632, 0, 0},
    {41, 488, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2540[7] SECTION(".cn_sched_4") = {
    {2, 536, 1, 0},
    {18, 232, 0, 0},
    {20, 480, 1, 0},
    {21, 265, 0, 0},
    {22, 476, 1, 0},
    {24, 316, 0, 0},
    {25, 460, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F2578[2] SECTION(".cn_sched_4") = {
    {208, 2, 120, 1, 0},
    {176, 2, 120, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2588[2] SECTION(".cn_sched_4") = {
    {1, 476, 1, 0},
    {7, 456, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F2598[8] SECTION(".cn_sched_4") = {
    {8, 265, 0, 0},
    {9, 496, 1, 0},
    {10, 232, 0, 0},
    {12, 536, 1, 0},
    {35, 808, 0, 0},
    {48, 216, 1, 0},
    {65, 1232, 0, 0},
    {67, 156, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F25D8[7] SECTION(".cn_sched_4") = {
    {2, 216, 1, 0},
    {3, 1248, 0, 0},
    {4, 240, 1, 0},
    {5, 1260, 0, 0},
    {17, 536, 1, 0},
    {42, 632, 0, 0},
    {44, 488, 1, 0},
};
const char gCnSchedBadAlloc_080F2610[12] SECTION(".cn_sched_4") = "bad_alloc";
const struct ScheduleSet D_080F261C SECTION(".cn_sched_5") = {
    func_0803DB40,
    3,
    gCnSchedArray_080F2628,
};
const struct Schedule * const gCnSchedArray_080F2628[3] SECTION(".cn_sched_5") = {
    0,
    &gCnSched_080F2634,
    &gCnSched_080F263C,
};
const struct Schedule gCnSched_080F2634 SECTION(".cn_sched_5") = {
    15,
    0,
    gCnSchedEvents_080F2644,
};
const struct Schedule gCnSched_080F263C SECTION(".cn_sched_5") = {
    1,
    0,
    gCnSchedEvents_080F26BC,
};
const struct ScheduleEvent gCnSchedEvents_080F2644[15] SECTION(".cn_sched_5") = {
    {0, 0, &gCnSchedRoute_080F26C4},
    {60, 0, &gCnSchedRoute_080F26D0},
    {82, 0, &gCnSchedRoute_080F26DC},
    {127, 0, &gCnSchedRoute_080F26E8},
    {240, 0, &gCnSchedRoute_080F26F4},
    {286, 0, &gCnSchedRoute_080F2700},
    {308, 0, &gCnSchedRoute_080F26C4},
    {630, 0, &gCnSchedRoute_080F26D0},
    {652, 0, &gCnSchedRoute_080F270C},
    {663, 0, &gCnSchedRoute_080F2718},
    {720, 0, &gCnSchedRoute_080F2724},
    {731, 0, &gCnSchedRoute_080F2730},
    {786, 0, &gCnSchedRoute_080F273C},
    {833, 0, &gCnSchedRoute_080F2700},
    {855, 0, &gCnSchedRoute_080F26C4},
};
const struct ScheduleEvent gCnSchedEvents_080F26BC[1] SECTION(".cn_sched_5") = {
    {0, 0, &gCnSchedRoute_080F26C4},
};
const struct Route gCnSchedRoute_080F26C4 SECTION(".cn_sched_5") = {
    gCnSchedSteps_080F2748,
    2,
    176,
    88,
    13,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F26D0 SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F2758,
    6,
    212,
    108,
    1,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F26DC SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F2788,
    5,
    1260,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F26E8 SECTION(".cn_sched_5") = {
    0,
    0,
    232,
    264,
    15,
    2,
    0,
    0,
};
const struct Route gCnSchedRoute_080F26F4 SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F27B0,
    5,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2700 SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F27D8,
    6,
    0,
    280,
    1,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F270C SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F2808,
    3,
    340,
    0,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2718 SECTION(".cn_sched_5") = {
    0,
    0,
    244,
    171,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2724 SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F2820,
    3,
    244,
    171,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2730 SECTION(".cn_sched_5") = {
    0,
    0,
    88,
    88,
    38,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F273C SECTION(".cn_sched_5") = {
    gCnSchedKeys_080F2838,
    5,
    296,
    116,
    7,
    0,
    0,
    0,
};
const struct RouteStep gCnSchedSteps_080F2748[2] SECTION(".cn_sched_5") = {
    {128, 2, 120, 0, 0},
    {176, 2, 120, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F2758[6] SECTION(".cn_sched_5") = {
    {1, 136, 1, 0},
    {5, 104, 0, 0},
    {14, 360, 1, 0},
    {16, 64, 0, 0},
    {19, 280, 1, 0},
    {22, 0, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F2788[5] SECTION(".cn_sched_5") = {
    {19, 240, 1, 0},
    {20, 1248, 0, 0},
    {21, 216, 1, 0},
    {43, 688, 0, 0},
    {45, 160, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F27B0[5] SECTION(".cn_sched_5") = {
    {2, 216, 1, 0},
    {24, 1248, 0, 0},
    {25, 240, 1, 0},
    {26, 1260, 0, 0},
    {46, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F27D8[6] SECTION(".cn_sched_5") = {
    {3, 64, 0, 0},
    {6, 360, 1, 0},
    {8, 104, 0, 0},
    {17, 136, 1, 0},
    {21, 212, 0, 0},
    {22, 108, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2808[3] SECTION(".cn_sched_5") = {
    {6, 145, 1, 0},
    {10, 244, 0, 0},
    {11, 171, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2820[3] SECTION(".cn_sched_5") = {
    {1, 145, 1, 0},
    {5, 340, 0, 0},
    {11, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2838[5] SECTION(".cn_sched_5") = {
    {2, 152, 1, 0},
    {40, 1248, 0, 0},
    {41, 128, 1, 0},
    {42, 1272, 0, 0},
    {47, 0, 1, 0},
};
const char gCnSchedBadAlloc_080F2860[12] SECTION(".cn_sched_5") = "bad_alloc";
const struct ScheduleSet D_080F286C SECTION(".cn_sched_6") = {
    func_0803DB6C,
    5,
    gCnSchedArray_080F2878,
};
const struct Schedule * const gCnSchedArray_080F2878[5] SECTION(".cn_sched_6") = {
    0,
    &gCnSched_080F288C,
    &gCnSched_080F2894,
    &gCnSched_080F289C,
    &gCnSched_080F28A4,
};
const struct Schedule gCnSched_080F288C SECTION(".cn_sched_6") = {
    3,
    0,
    gCnSchedEvents_080F28AC,
};
const struct Schedule gCnSched_080F2894 SECTION(".cn_sched_6") = {
    12,
    0,
    gCnSchedEvents_080F28C4,
};
const struct Schedule gCnSched_080F289C SECTION(".cn_sched_6") = {
    10,
    0,
    gCnSchedEvents_080F2924,
};
const struct Schedule gCnSched_080F28A4 SECTION(".cn_sched_6") = {
    1,
    0,
    gCnSchedEvents_080F2974,
};
const struct ScheduleEvent gCnSchedEvents_080F28AC[3] SECTION(".cn_sched_6") = {
    {0, 0, &gCnSchedRoute_080F297C},
    {180, 0, &gCnSchedRoute_080F2988},
    {780, 0, &gCnSchedRoute_080F297C},
};
const struct ScheduleEvent gCnSchedEvents_080F28C4[12] SECTION(".cn_sched_6") = {
    {0, 0, &gCnSchedRoute_080F297C},
    {60, 0, &gCnSchedRoute_080F2994},
    {100, 0, &gCnSchedRoute_080F29A0},
    {147, 0, &gCnSchedRoute_080F29AC},
    {240, 0, &gCnSchedRoute_080F29B8},
    {288, 0, &gCnSchedRoute_080F29C4},
    {327, 0, &gCnSchedRoute_080F2988},
    {420, 0, &gCnSchedRoute_080F29D0},
    {447, 0, &gCnSchedRoute_080F29DC},
    {600, 0, &gCnSchedRoute_080F29E8},
    {627, 0, &gCnSchedRoute_080F2988},
    {960, 0, &gCnSchedRoute_080F297C},
};
const struct ScheduleEvent gCnSchedEvents_080F2924[10] SECTION(".cn_sched_6") = {
    {0, 0, &gCnSchedRoute_080F297C},
    {60, 0, &gCnSchedRoute_080F29F4},
    {79, 0, &gCnSchedRoute_080F2A00},
    {240, 0, &gCnSchedRoute_080F2A0C},
    {259, 0, &gCnSchedRoute_080F2988},
    {420, 0, &gCnSchedRoute_080F29D0},
    {447, 0, &gCnSchedRoute_080F29DC},
    {600, 0, &gCnSchedRoute_080F29E8},
    {627, 0, &gCnSchedRoute_080F2988},
    {960, 0, &gCnSchedRoute_080F297C},
};
const struct ScheduleEvent gCnSchedEvents_080F2974[1] SECTION(".cn_sched_6") = {
    {0, 0, &gCnSchedRoute_080F297C},
};
const struct Route gCnSchedRoute_080F297C SECTION(".cn_sched_6") = {
    gCnSchedSteps_080F2A18,
    4,
    192,
    208,
    20,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F2988 SECTION(".cn_sched_6") = {
    0,
    0,
    248,
    91,
    19,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2994 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2A38,
    5,
    856,
    164,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29A0 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2A60,
    16,
    1200,
    752,
    0,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29AC SECTION(".cn_sched_6") = {
    gCnSchedSteps_080F2AE0,
    4,
    256,
    488,
    0,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F29B8 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2B00,
    16,
    256,
    488,
    0,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29C4 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2B80,
    5,
    1260,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29D0 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2BA8,
    3,
    856,
    164,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29DC SECTION(".cn_sched_6") = {
    0,
    0,
    144,
    144,
    25,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29E8 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2BC0,
    3,
    276,
    168,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F29F4 SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2BD8,
    3,
    856,
    164,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2A00 SECTION(".cn_sched_6") = {
    0,
    0,
    296,
    155,
    12,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2A0C SECTION(".cn_sched_6") = {
    gCnSchedKeys_080F2BF0,
    3,
    1232,
    156,
    5,
    0,
    0,
    0,
};
const struct RouteStep gCnSchedSteps_080F2A18[4] SECTION(".cn_sched_6") = {
    {72, 2, 120, 2, 0},
    {227, 2, 120, 4, 0},
    {192, 2, 120, 3, 0},
    {208, 2, 120, 6, 0},
};
const struct TimedKey gCnSchedKeys_080F2A38[5] SECTION(".cn_sched_6") = {
    {2, 216, 1, 0},
    {18, 1248, 0, 0},
    {19, 240, 1, 0},
    {20, 1260, 0, 0},
    {40, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2A60[16] SECTION(".cn_sched_6") = {
    {12, 912, 0, 0},
    {13, 728, 1, 0},
    {15, 856, 0, 0},
    {16, 704, 1, 0},
    {17, 832, 0, 0},
    {18, 680, 1, 0},
    {19, 808, 0, 0},
    {20, 656, 1, 0},
    {21, 776, 0, 0},
    {22, 624, 1, 0},
    {23, 752, 0, 0},
    {24, 592, 1, 0},
    {25, 720, 0, 0},
    {26, 568, 1, 0},
    {44, 256, 0, 0},
    {47, 488, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F2AE0[4] SECTION(".cn_sched_6") = {
    {216, 2, 0, 0, 0},
    {552, 2, 120, 4, 0},
    {488, 2, 0, 4, 0},
    {256, 2, 120, 3, 0},
};
const struct TimedKey gCnSchedKeys_080F2B00[16] SECTION(".cn_sched_6") = {
    {3, 568, 1, 0},
    {21, 720, 0, 0},
    {22, 592, 1, 0},
    {23, 752, 0, 0},
    {24, 624, 1, 0},
    {25, 775, 0, 0},
    {26, 656, 1, 0},
    {27, 808, 0, 0},
    {28, 680, 1, 0},
    {29, 832, 0, 0},
    {30, 704, 1, 0},
    {31, 856, 0, 0},
    {32, 728, 1, 0},
    {34, 912, 0, 0},
    {35, 752, 1, 0},
    {48, 1216, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F2B80[5] SECTION(".cn_sched_6") = {
    {19, 240, 1, 0},
    {20, 1248, 0, 0},
    {21, 216, 1, 0},
    {37, 856, 0, 0},
    {39, 164, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2BA8[3] SECTION(".cn_sched_6") = {
    {2, 216, 1, 0},
    {25, 276, 0, 0},
    {27, 168, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2BC0[3] SECTION(".cn_sched_6") = {
    {2, 216, 1, 0},
    {25, 856, 0, 0},
    {27, 164, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2BD8[3] SECTION(".cn_sched_6") = {
    {2, 216, 1, 0},
    {17, 1232, 0, 0},
    {19, 156, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2BF0[3] SECTION(".cn_sched_6") = {
    {2, 216, 1, 0},
    {17, 856, 0, 0},
    {19, 164, 1, 0},
};
const char gCnSchedBadAlloc_080F2C08[12] SECTION(".cn_sched_6") = "bad_alloc";
const struct ScheduleSet D_080F2C14 SECTION(".cn_sched_7") = {
    func_0803DBC4,
    3,
    gCnSchedArray_080F2C20,
};
const struct Schedule * const gCnSchedArray_080F2C20[3] SECTION(".cn_sched_7") = {
    0,
    &gCnSched_080F2C2C,
    &gCnSched_080F2C34,
};
const struct Schedule gCnSched_080F2C2C SECTION(".cn_sched_7") = {
    1,
    0,
    gCnSchedEvents_080F2C3C,
};
const struct Schedule gCnSched_080F2C34 SECTION(".cn_sched_7") = {
    1,
    0,
    gCnSchedEvents_080F2C44,
};
const struct ScheduleEvent gCnSchedEvents_080F2C3C[1] SECTION(".cn_sched_7") = {
    {0, 0, &gCnSchedRoute_080F2C4C},
};
const struct ScheduleEvent gCnSchedEvents_080F2C44[1] SECTION(".cn_sched_7") = {
    {0, 0, &gCnSchedRoute_080F2C4C},
};
const struct Route gCnSchedRoute_080F2C4C SECTION(".cn_sched_7") = {
    0,
    0,
    128,
    96,
    14,
    0,
    0,
    0,
};
const char gCnSchedBadAlloc_080F2C58[12] SECTION(".cn_sched_7") = "bad_alloc";
const struct ScheduleSet D_080F2C64 SECTION(".cn_sched_8") = {
    func_0803DC08,
    5,
    gCnSchedArray_080F2C70,
};
const struct Schedule * const gCnSchedArray_080F2C70[5] SECTION(".cn_sched_8") = {
    0,
    &gCnSched_080F2C84,
    &gCnSched_080F2C8C,
    &gCnSched_080F2C94,
    &gCnSched_080F2C9C,
};
const struct Schedule gCnSched_080F2C84 SECTION(".cn_sched_8") = {
    3,
    0,
    gCnSchedEvents_080F2CA4,
};
const struct Schedule gCnSched_080F2C8C SECTION(".cn_sched_8") = {
    7,
    0,
    gCnSchedEvents_080F2CBC,
};
const struct Schedule gCnSched_080F2C94 SECTION(".cn_sched_8") = {
    5,
    0,
    gCnSchedEvents_080F2CF4,
};
const struct Schedule gCnSched_080F2C9C SECTION(".cn_sched_8") = {
    1,
    0,
    gCnSchedEvents_080F2D1C,
};
const struct ScheduleEvent gCnSchedEvents_080F2CA4[3] SECTION(".cn_sched_8") = {
    {0, 0, &gCnSchedRoute_080F2D24},
    {120, 0, &gCnSchedRoute_080F2D30},
    {720, 0, &gCnSchedRoute_080F2D24},
};
const struct ScheduleEvent gCnSchedEvents_080F2CBC[7] SECTION(".cn_sched_8") = {
    {0, 0, &gCnSchedRoute_080F2D24},
    {243, 0, &gCnSchedRoute_080F2D3C},
    {270, 0, &gCnSchedRoute_080F2D48},
    {423, 0, &gCnSchedRoute_080F2D54},
    {443, 0, &gCnSchedRoute_080F2D60},
    {600, 0, &gCnSchedRoute_080F2D6C},
    {611, 0, &gCnSchedRoute_080F2D24},
};
const struct ScheduleEvent gCnSchedEvents_080F2CF4[5] SECTION(".cn_sched_8") = {
    {0, 0, &gCnSchedRoute_080F2D24},
    {423, 0, &gCnSchedRoute_080F2D78},
    {452, 0, &gCnSchedRoute_080F2D84},
    {603, 0, &gCnSchedRoute_080F2D90},
    {632, 0, &gCnSchedRoute_080F2D24},
};
const struct ScheduleEvent gCnSchedEvents_080F2D1C[1] SECTION(".cn_sched_8") = {
    {0, 0, &gCnSchedRoute_080F2D24},
};
const struct Route gCnSchedRoute_080F2D24 SECTION(".cn_sched_8") = {
    0,
    0,
    40,
    88,
    16,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D30 SECTION(".cn_sched_8") = {
    0,
    0,
    227,
    115,
    15,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D3C SECTION(".cn_sched_8") = {
    gCnSchedKeys_080F2D9C,
    3,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D48 SECTION(".cn_sched_8") = {
    0,
    0,
    264,
    155,
    12,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D54 SECTION(".cn_sched_8") = {
    gCnSchedKeys_080F2DB4,
    3,
    1232,
    156,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D60 SECTION(".cn_sched_8") = {
    0,
    0,
    40,
    192,
    19,
    3,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D6C SECTION(".cn_sched_8") = {
    gCnSchedKeys_080F2DCC,
    3,
    856,
    164,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D78 SECTION(".cn_sched_8") = {
    gCnSchedKeys_080F2DE4,
    5,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D84 SECTION(".cn_sched_8") = {
    0,
    0,
    224,
    235,
    21,
    3,
    0,
    0,
};
const struct Route gCnSchedRoute_080F2D90 SECTION(".cn_sched_8") = {
    gCnSchedKeys_080F2E0C,
    5,
    632,
    488,
    5,
    0,
    0,
    0,
};
const struct TimedKey gCnSchedKeys_080F2D9C[3] SECTION(".cn_sched_8") = {
    {2, 216, 1, 0},
    {24, 1232, 0, 0},
    {27, 156, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2DB4[3] SECTION(".cn_sched_8") = {
    {3, 216, 1, 0},
    {18, 856, 0, 0},
    {20, 164, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2DCC[3] SECTION(".cn_sched_8") = {
    {2, 216, 1, 0},
    {9, 688, 0, 0},
    {11, 160, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2DE4[5] SECTION(".cn_sched_8") = {
    {2, 216, 1, 0},
    {7, 808, 0, 0},
    {20, 536, 1, 0},
    {27, 632, 0, 0},
    {29, 488, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F2E0C[5] SECTION(".cn_sched_8") = {
    {2, 536, 1, 0},
    {9, 808, 0, 0},
    {22, 216, 1, 0},
    {27, 688, 0, 0},
    {29, 160, 1, 0},
};
const char gCnSchedBadAlloc_080F2E34[12] SECTION(".cn_sched_8") = "bad_alloc";
const struct ScheduleSet D_080F2E40 SECTION(".cn_sched_9") = {
    func_0803DC5C,
    24,
    gCnSchedArray_080F2E4C,
};
const struct Schedule * const gCnSchedArray_080F2E4C[24] SECTION(".cn_sched_9") = {
    0,
    &gCnSched_080F2EAC,
    &gCnSched_080F2EB4,
    &gCnSched_080F2EBC,
    &gCnSched_080F2EC4,
    &gCnSched_080F2ECC,
    &gCnSched_080F2ED4,
    &gCnSched_080F2EDC,
    &gCnSched_080F2EE4,
    &gCnSched_080F2EEC,
    &gCnSched_080F2EF4,
    &gCnSched_080F2EFC,
    &gCnSched_080F2F04,
    &gCnSched_080F2F0C,
    &gCnSched_080F2F14,
    &gCnSched_080F2F1C,
    &gCnSched_080F2F24,
    &gCnSched_080F2F2C,
    &gCnSched_080F2F34,
    &gCnSched_080F2F3C,
    &gCnSched_080F2F44,
    &gCnSched_080F2F4C,
    &gCnSched_080F2F54,
    &gCnSched_080F2F5C,
};
const struct Schedule gCnSched_080F2EAC SECTION(".cn_sched_9") = {
    13,
    0,
    gCnSchedEvents_080F2F64,
};
const struct Schedule gCnSched_080F2EB4 SECTION(".cn_sched_9") = {
    5,
    0,
    gCnSchedEvents_080F2FCC,
};
const struct Schedule gCnSched_080F2EBC SECTION(".cn_sched_9") = {
    6,
    0,
    gCnSchedEvents_080F2FF4,
};
const struct Schedule gCnSched_080F2EC4 SECTION(".cn_sched_9") = {
    15,
    0,
    gCnSchedEvents_080F3024,
};
const struct Schedule gCnSched_080F2ECC SECTION(".cn_sched_9") = {
    13,
    0,
    gCnSchedEvents_080F309C,
};
const struct Schedule gCnSched_080F2ED4 SECTION(".cn_sched_9") = {
    6,
    0,
    gCnSchedEvents_080F3104,
};
const struct Schedule gCnSched_080F2EDC SECTION(".cn_sched_9") = {
    7,
    0,
    gCnSchedEvents_080F3134,
};
const struct Schedule gCnSched_080F2EE4 SECTION(".cn_sched_9") = {
    1,
    0,
    gCnSchedEvents_080F316C,
};
const struct Schedule gCnSched_080F2EEC SECTION(".cn_sched_9") = {
    5,
    0,
    gCnSchedEvents_080F3174,
};
const struct Schedule gCnSched_080F2EF4 SECTION(".cn_sched_9") = {
    1,
    0,
    gCnSchedEvents_080F319C,
};
const struct Schedule gCnSched_080F2EFC SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F31A4,
};
const struct Schedule gCnSched_080F2F04 SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F31C4,
};
const struct Schedule gCnSched_080F2F0C SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F31E4,
};
const struct Schedule gCnSched_080F2F14 SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F3204,
};
const struct Schedule gCnSched_080F2F1C SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F3224,
};
const struct Schedule gCnSched_080F2F24 SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F3244,
};
const struct Schedule gCnSched_080F2F2C SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F3264,
};
const struct Schedule gCnSched_080F2F34 SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F3284,
};
const struct Schedule gCnSched_080F2F3C SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F32A4,
};
const struct Schedule gCnSched_080F2F44 SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F32C4,
};
const struct Schedule gCnSched_080F2F4C SECTION(".cn_sched_9") = {
    4,
    0,
    gCnSchedEvents_080F32E4,
};
const struct Schedule gCnSched_080F2F54 SECTION(".cn_sched_9") = {
    3,
    0,
    gCnSchedEvents_080F3304,
};
const struct Schedule gCnSched_080F2F5C SECTION(".cn_sched_9") = {
    1,
    0,
    gCnSchedEvents_080F331C,
};
const struct ScheduleEvent gCnSchedEvents_080F2F64[13] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
    {120, 0, &gCnSchedRoute_080F3330},
    {126, 0, &gCnSchedRoute_080F333C},
    {240, 0, &gCnSchedRoute_080F3348},
    {246, 0, &gCnSchedRoute_080F3324},
    {420, 0, &gCnSchedRoute_080F3354},
    {600, 0, &gCnSchedRoute_080F3324},
    {780, 0, &gCnSchedRoute_080F3360},
    {826, 0, &gCnSchedRoute_080F336C},
    {843, 0, &gCnSchedRoute_080F3378},
    {960, 0, &gCnSchedRoute_080F3384},
    {978, 0, &gCnSchedRoute_080F3390},
    {1023, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F2FCC[5] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
    {120, 0, &gCnSchedRoute_080F3354},
    {240, 0, &gCnSchedRoute_080F3324},
    {420, 0, &gCnSchedRoute_080F3354},
    {600, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F2FF4[6] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
    {120, 0, &gCnSchedRoute_080F3354},
    {780, 0, &gCnSchedRoute_080F33A8},
    {809, 0, &gCnSchedRoute_080F339C},
    {969, 0, &gCnSchedRoute_080F33B4},
    {998, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F3024[15] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
    {120, 0, &gCnSchedRoute_080F3330},
    {126, 0, &gCnSchedRoute_080F333C},
    {240, 0, &gCnSchedRoute_080F3348},
    {246, 0, &gCnSchedRoute_080F3324},
    {420, 0, &gCnSchedRoute_080F3360},
    {466, 0, &gCnSchedRoute_080F33C0},
    {480, 0, &gCnSchedRoute_080F33CC},
    {600, 0, &gCnSchedRoute_080F33D8},
    {615, 0, &gCnSchedRoute_080F3390},
    {660, 0, &gCnSchedRoute_080F3324},
    {780, 0, &gCnSchedRoute_080F33A8},
    {809, 0, &gCnSchedRoute_080F339C},
    {969, 0, &gCnSchedRoute_080F33B4},
    {998, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F309C[13] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
    {120, 0, &gCnSchedRoute_080F3354},
    {240, 0, &gCnSchedRoute_080F3324},
    {420, 0, &gCnSchedRoute_080F3360},
    {466, 0, &gCnSchedRoute_080F33E4},
    {489, 0, &gCnSchedRoute_080F33F0},
    {600, 0, &gCnSchedRoute_080F33FC},
    {623, 0, &gCnSchedRoute_080F3390},
    {668, 0, &gCnSchedRoute_080F3324},
    {780, 0, &gCnSchedRoute_080F33A8},
    {809, 0, &gCnSchedRoute_080F339C},
    {969, 0, &gCnSchedRoute_080F33B4},
    {998, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F3104[6] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3414},
    {120, 0, &gCnSchedRoute_080F3420},
    {125, 0, &gCnSchedRoute_080F342C},
    {240, 0, &gCnSchedRoute_080F3438},
    {245, 0, &gCnSchedRoute_080F3408},
    {780, 0, &gCnSchedRoute_080F3414},
};
const struct ScheduleEvent gCnSchedEvents_080F3134[7] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3414},
    {65, 0, &gCnSchedRoute_080F3444},
    {95, 0, &gCnSchedRoute_080F3450},
    {140, 0, &gCnSchedRoute_080F3354},
    {780, 0, &gCnSchedRoute_080F34A4},
    {826, 0, &gCnSchedRoute_080F34B0},
    {856, 0, &gCnSchedRoute_080F3414},
};
const struct ScheduleEvent gCnSchedEvents_080F316C[1] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F3174[5] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3324},
    {360, 0, &gCnSchedRoute_080F345C},
    {370, 0, &gCnSchedRoute_080F3468},
    {420, 0, &gCnSchedRoute_080F3498},
    {430, 0, &gCnSchedRoute_080F3324},
};
const struct ScheduleEvent gCnSchedEvents_080F319C[1] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3408},
};
const struct ScheduleEvent gCnSchedEvents_080F31A4[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F31C4[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {180, 0, &gCnSchedRoute_080F3354},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F31E4[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F3204[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F3224[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {180, 0, &gCnSchedRoute_080F3354},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F3244[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F3264[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F3284[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F32A4[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F32C4[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F32E4[4] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {240, 0, &gCnSchedRoute_080F34BC},
    {720, 0, &gCnSchedRoute_080F348C},
    {840, 0, &gCnSchedRoute_080F3480},
};
const struct ScheduleEvent gCnSchedEvents_080F3304[3] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F348C},
    {300, 0, &gCnSchedRoute_080F3474},
    {720, 0, &gCnSchedRoute_080F34BC},
};
const struct ScheduleEvent gCnSchedEvents_080F331C[1] SECTION(".cn_sched_9") = {
    {0, 0, &gCnSchedRoute_080F3480},
};
const struct Route gCnSchedRoute_080F3324 SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F34C8,
    4,
    104,
    104,
    16,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F3330 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F34E8,
    3,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F333C SECTION(".cn_sched_9") = {
    0,
    0,
    752,
    184,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3348 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3500,
    3,
    752,
    184,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3354 SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F3518,
    2,
    128,
    80,
    15,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F3360 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3528,
    5,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F336C SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3550,
    5,
    0,
    280,
    1,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3378 SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F3578,
    2,
    256,
    296,
    1,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F3384 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3588,
    5,
    256,
    296,
    1,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3390 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F35B0,
    5,
    1260,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F339C SECTION(".cn_sched_9") = {
    0,
    0,
    208,
    120,
    21,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33A8 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F35D8,
    5,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33B4 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3600,
    5,
    632,
    488,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33C0 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3628,
    8,
    1200,
    528,
    0,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33CC SECTION(".cn_sched_9") = {
    0,
    0,
    1008,
    424,
    0,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33D8 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3668,
    8,
    1008,
    424,
    0,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33E4 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F36A8,
    3,
    832,
    0,
    3,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F33F0 SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F36C0,
    2,
    160,
    160,
    40,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F33FC SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F36D0,
    3,
    612,
    244,
    3,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3408 SECTION(".cn_sched_9") = {
    0,
    0,
    88,
    104,
    10,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3414 SECTION(".cn_sched_9") = {
    0,
    0,
    90,
    80,
    11,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3420 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F36E8,
    3,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F342C SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F3700,
    2,
    544,
    312,
    7,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F3438 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3710,
    3,
    544,
    312,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3444 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3728,
    5,
    572,
    227,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3450 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3750,
    5,
    104,
    704,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F345C SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3778,
    2,
    340,
    0,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3468 SECTION(".cn_sched_9") = {
    0,
    0,
    228,
    145,
    2,
    1,
    0,
    0,
};
const struct Route gCnSchedRoute_080F3474 SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F3788,
    4,
    112,
    76,
    29,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F3480 SECTION(".cn_sched_9") = {
    0,
    0,
    440,
    -48,
    29,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F348C SECTION(".cn_sched_9") = {
    gCnSchedSteps_080F37A8,
    4,
    256,
    152,
    29,
    0,
    1,
    0,
};
const struct Route gCnSchedRoute_080F3498 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F37C8,
    2,
    228,
    145,
    2,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F34A4 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F37D8,
    5,
    688,
    160,
    5,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F34B0 SECTION(".cn_sched_9") = {
    gCnSchedKeys_080F3800,
    5,
    104,
    0,
    7,
    0,
    0,
    0,
};
const struct Route gCnSchedRoute_080F34BC SECTION(".cn_sched_9") = {
    0,
    0,
    0,
    0,
    564,
    1,
    0,
    0,
};
const struct RouteStep gCnSchedSteps_080F34C8[4] SECTION(".cn_sched_9") = {
    {64, 2, 0, 0, 0},
    {224, 2, 120, 4, 0},
    {104, 2, 0, 4, 0},
    {104, 2, 120, 3, 0},
};
const struct TimedKey gCnSchedKeys_080F34E8[3] SECTION(".cn_sched_9") = {
    {2, 216, 1, 0},
    {5, 752, 0, 0},
    {6, 184, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3500[3] SECTION(".cn_sched_9") = {
    {1, 216, 1, 0},
    {4, 688, 0, 0},
    {6, 160, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F3518[2] SECTION(".cn_sched_9") = {
    {56, 2, 120, 2, 0},
    {128, 2, 120, 3, 0},
};
const struct TimedKey gCnSchedKeys_080F3528[5] SECTION(".cn_sched_9") = {
    {2, 216, 1, 0},
    {24, 1248, 0, 0},
    {25, 240, 1, 0},
    {26, 1260, 0, 0},
    {46, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3550[5] SECTION(".cn_sched_9") = {
    {3, 64, 0, 0},
    {6, 360, 1, 0},
    {8, 104, 0, 0},
    {11, 296, 1, 0},
    {17, 256, 0, 0},
};
const struct RouteStep gCnSchedSteps_080F3578[2] SECTION(".cn_sched_9") = {
    {336, 2, 120, 7, 0},
    {296, 2, 120, 7, 0},
};
const struct TimedKey gCnSchedKeys_080F3588[5] SECTION(".cn_sched_9") = {
    {6, 104, 0, 0},
    {9, 360, 1, 0},
    {11, 64, 0, 0},
    {14, 280, 1, 0},
    {18, -16, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F35B0[5] SECTION(".cn_sched_9") = {
    {19, 240, 1, 0},
    {20, 1248, 0, 0},
    {21, 216, 1, 0},
    {43, 688, 0, 0},
    {45, 160, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F35D8[5] SECTION(".cn_sched_9") = {
    {2, 216, 1, 0},
    {7, 808, 0, 0},
    {20, 536, 1, 0},
    {27, 632, 0, 0},
    {29, 488, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3600[5] SECTION(".cn_sched_9") = {
    {2, 536, 1, 0},
    {9, 808, 0, 0},
    {22, 216, 1, 0},
    {27, 688, 0, 0},
    {29, 160, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3628[8] SECTION(".cn_sched_9") = {
    {1, 1176, 0, 0},
    {2, 512, 1, 0},
    {3, 1160, 0, 0},
    {4, 496, 1, 0},
    {5, 1144, 0, 0},
    {6, 480, 1, 0},
    {11, 1008, 0, 0},
    {14, 424, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3668[8] SECTION(".cn_sched_9") = {
    {3, 480, 1, 0},
    {8, 1144, 0, 0},
    {9, 496, 1, 0},
    {10, 1160, 0, 0},
    {11, 512, 1, 0},
    {12, 1176, 0, 0},
    {13, 528, 1, 0},
    {15, 1216, 0, 0},
};
const struct TimedKey gCnSchedKeys_080F36A8[3] SECTION(".cn_sched_9") = {
    {12, 296, 1, 0},
    {21, 614, 0, 0},
    {23, 244, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F36C0[2] SECTION(".cn_sched_9") = {
    {216, 2, 120, 3, 0},
    {160, 2, 120, 2, 0},
};
const struct TimedKey gCnSchedKeys_080F36D0[3] SECTION(".cn_sched_9") = {
    {2, 296, 1, 0},
    {11, 832, 0, 0},
    {23, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F36E8[3] SECTION(".cn_sched_9") = {
    {1, 248, 1, 0},
    {2, 544, 0, 0},
    {5, 312, 1, 0},
};
const struct RouteStep gCnSchedSteps_080F3700[2] SECTION(".cn_sched_9") = {
    {600, 2, 120, 3, 0},
    {544, 2, 120, 2, 0},
};
const struct TimedKey gCnSchedKeys_080F3710[3] SECTION(".cn_sched_9") = {
    {3, 248, 1, 0},
    {4, 572, 0, 0},
    {5, 227, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3728[5] SECTION(".cn_sched_9") = {
    {1, 248, 1, 0},
    {5, 472, 0, 0},
    {9, 152, 1, 0},
    {24, 104, 0, 0},
    {30, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3750[5] SECTION(".cn_sched_9") = {
    {19, 240, 1, 0},
    {20, 144, 0, 0},
    {21, 216, 1, 0},
    {43, 688, 0, 0},
    {45, 160, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3778[2] SECTION(".cn_sched_9") = {
    {6, 145, 1, 0},
    {10, 228, 0, 0},
};
const struct RouteStep gCnSchedSteps_080F3788[4] SECTION(".cn_sched_9") = {
    {108, 2, 120, 6, 0},
    {128, 2, 120, 3, 0},
    {76, 2, 120, 7, 0},
    {112, 2, 120, 2, 0},
};
const struct RouteStep gCnSchedSteps_080F37A8[4] SECTION(".cn_sched_9") = {
    {96, 2, 0, 4, 0},
    {328, 2, 120, 3, 0},
    {256, 2, 0, 0, 0},
    {152, 2, 120, 4, 0},
};
const struct TimedKey gCnSchedKeys_080F37C8[2] SECTION(".cn_sched_9") = {
    {4, 340, 0, 0},
    {10, 0, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F37D8[5] SECTION(".cn_sched_9") = {
    {2, 216, 1, 0},
    {24, 144, 0, 0},
    {25, 240, 1, 0},
    {26, 104, 0, 0},
    {46, 736, 1, 0},
};
const struct TimedKey gCnSchedKeys_080F3800[5] SECTION(".cn_sched_9") = {
    {6, 152, 1, 0},
    {21, 472, 0, 0},
    {25, 248, 1, 0},
    {29, 572, 0, 0},
    {30, 227, 1, 0},
};
const char gCnSchedBadAlloc_080F3828[12] SECTION(".cn_sched_9") = "bad_alloc";

