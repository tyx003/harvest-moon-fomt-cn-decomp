#include "prelude.h"
#undef EC

typedef struct {u32 season:2;u32 day:5;u32 spare:1;} __attribute__((packed)) DateFE;
typedef struct {u32 name;DateFE first,second;u16 pad;} RowFE;
extern RowFE D_08103D9C[];
DateFE func_0809E508(void *);
u32 func_080D0706(u32,u32);
static inline DateFE MakeFE(u32 season,u32 day) {
    DateFE date; u32 value;
    date.season=season;
    value=day-1;if(value>29)value=func_080D0706(value,30);
    date.day=value;
    return date;
}
static inline DateFE *InitFE(DateFE *date,u32 season,u32 day) {
    u32 value;
    date->season=season;
    value=day-1;if(value>29)value=func_080D0706(value,30);
    date->day=value;
    return date;
}
static inline u32 ValidFE(u32 index) {u32 valid=0;if(index<=42)valid=1;return valid;}
static inline RowFE *rowAt(u32 index) {return D_08103D9C+index;}

/* Return a character's birthday, selecting an alternate when it matches date. */
DateFE func_0809F8AC(u8 *game,u32 index,DateFE *date) {
    if(!ValidFE(index)){DateFE invalid;u32 value;value=60;invalid.season=0;invalid.day=(u8)value>>2;return invalid;}
    switch(index){
    case 3:case 12:case 19:case 21:case 25:case 31:{
        RowFE *row;DateFE birthday;
        row=rowAt(index);
        birthday=*InitFE(&birthday,row->first.season,row->first.day);
        if(date->season==birthday.season&&date->day+1==birthday.day+1)
            birthday=MakeFE(row->second.season,row->second.day);
        return birthday;
    }
    case 35:return func_0809E508(game+4);
    case 0:case 1:case 2:default:return MakeFE(rowAt(index)->first.season,rowAt(index)->first.day);
    }
}
