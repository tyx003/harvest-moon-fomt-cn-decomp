#ifndef CN_SCHEDULES_H
#define CN_SCHEDULES_H
#include "prelude.h"

// The schedule blocks are shared with the position-source tables.  The first
// 12-byte word is a Thumb selector function; counts are u16 followed by a
// padding u16.  Route point arrays use an 8-byte stride (TimedKey or RouteStep).
struct Schedule;
struct ScheduleEvent;
struct Route;

struct TimedKey
{
    u16 time;
    i16 value;
    u32 vertical : 1;
    u32 reserved : 31;
};

struct RouteStep
{
    i16 value;
    u16 speed;
    u16 duration;
    u8 flags;
    u8 padding;
};

struct Route
{
    void const *points;
    u16 count;
    i16 x;
    i16 y;
    u16 map : 10;
    u16 facing : 2;
    u16 stepMode : 1;
    u16 reserved : 3;
};

struct ScheduleEvent
{
    u16 time;
    u16 padding;
    struct Route const *route;
};

struct Schedule
{
    u16 count;
    u16 padding;
    struct ScheduleEvent const *events;
};

struct ScheduleSet
{
    u32 (*select)(void *);
    u32 count;
    struct Schedule const * const *schedules;
};

#endif // CN_SCHEDULES_H
