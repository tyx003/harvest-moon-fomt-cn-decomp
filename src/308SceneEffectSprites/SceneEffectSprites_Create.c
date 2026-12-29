/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC

typedef struct {u32 value,handle;} EntryHandle;
typedef struct { void *p; u16 n; } EntryPart;
typedef struct { EntryPart p[4]; } EntryRow;
typedef struct { u8 a,b; EntryRow rows[2]; EntryHandle own[2]; } ObjEntry;
typedef struct { void *base; u8 flag,a,b; ObjEntry entries[10]; u32 count; u8 bytes[20]; struct {u32 a;u8 b;u8 pad[3];} tail[16]; } Object;
struct EntryScratch { ObjEntry temp; EntryRow row; struct { u16 *p; u32 a; } ids; };
void *func_080005D4(u32);
void TilePaletteManager_TilePool_Construct(void*);
void TilePaletteManager_Unresolved_080079F0(void*,i32);
void TilePaletteManager_TilePool_ReleaseHandle(void*,u32);
void *sub_080D395C(void*,void*);
void func_080D30D0(void*,void*,u32,void*);
u32 func_080D30CC(void*,i32,void*);
void func_080D314C(void*,void*,u32);
void func_080E3BD0(void*,void*);

/* Clears an entry: its two rows and its two owned handles (each handle is set up through func_0800787C). */
static inline ObjEntry *InitEntry(ObjEntry *entry)
{
    i32 i; i32 k; EntryRow *row; void *handle; u32 zero; ObjEntry *next;
    entry->a=0;entry->b=0;i=1;
    for(;i!=-1;--i){ row=&entry->rows[1-i];{row->p[0].p=0;row->p[0].n=0;row->p[1].p=0;row->p[1].n=0;row->p[2].p=0;row->p[2].n=0;row->p[3].p=0;row->p[3].n=0;}}
    handle=(void *)entry->own; k=1; zero=0;
    for(;k!=-1;k--){TilePaletteManager_TilePool_Construct(handle);*((u32*)handle+1)=zero;handle=(u8*)handle+8;}
return entry;
}
/* Trick: evaluates to 0, but hides the zero from the optimizer so the compiler keeps the same code. */
#define OPAQUE_ZERO(x) (((u32)(u16)(u32)(x))>>16)
/* Releases the entry's owned handles, last first. */
static inline void DestroyEntry(ObjEntry *entry){EntryHandle *finish=entry->own+2;while(entry->own!=finish){--finish;TilePaletteManager_TilePool_ReleaseHandle(finish,finish->handle);TilePaletteManager_Unresolved_080079F0(finish,2);}}

/* Creates an Object for `base` (kind picks the id table: 1, 13 and 15 use the alternate one), fills its 10 entries
   from the resource's rows, stores the tail count and returns the object through *out. */
void **func_080AAA00(void **const out,void *base,i32 kind)
{
    struct EntryScratch scratch;
    ObjEntry *entry; void *tail; struct EntryScratch *lp; ObjEntry *t; EntryRow *rp; EntryRow *rp0; u8 *q; u32 zero; i32 n2; u16 vv; u32 idtmp;
    Object *o; void *resource; u32 i,j,id; u8 flag; void **vt; u32 v; u8 *slot; u8 *end; u32 *count; ObjEntry *entry_cursor; i32 n; i32 pd1,pd2,pd3,pd4,pd5,pd6,pd7,pd8,pd9,pd10,pd11,pd12,pd13,pd14,pd15,pd16,pd17,pd18,pd19,pd20,pd21,pd22,pd23,pd24,pd25,pd26,pd27,pd28,pd29,pd30,pd31,pd32,pd33,pd34,pd35,pd36,pd37,pd38,pd39,pd40,pd41,pd42,pd43,pd44,pd45,pd46,pd47,pd48,pd49,pd50,pd51,pd52,pd53,pd54,pd55,pd56,pd57,pd58,pd59,pd60,pd61,pd62,pd63,pd64,pd65,pd66,pd67,pd68,pd69,pd70,pd71,pd72,pd73,pd74,pd75,pd76,pd77,pd78,pd79,pd80,pd81,pd82,pd83,pd84,pd85,pd86,pd87,pd88,pd89,pd90,pd91,pd92,pd93,pd94,pd95,pd96,pd97,pd98,pd99,pd100; u32 count_off; i32 pe1,pe2,pe3,pe4,pe5; u32 tail_off;
    o=func_080005D4(1000);o->base=base;count_off=848;tail_off=872;
    switch(kind){default:flag=0;break;case 1:case 13:case 15:flag=1;break;}o->flag=flag;
    o->a=0;o->b=0;entry_cursor=o->entries;n=9;
    for(;n!=-1;n--){ObjEntry *e=entry_cursor;InitEntry(e);entry_cursor++;}
    (*(u32*)((u8*)o+count_off))=0;
    {i32 n3;u8 *tail_ptr=(u8*)o+tail_off;void **vt_base;n3=15;vt_base=*(void***)base;for(;n3!=-1;n3--){*((u8*)tail_ptr+4)=0;tail_ptr+=8;}
    resource=((void*(*)(void*))vt_base[25])(base);}
    for(i=0;i<10;i++){
        entry=&o->entries[i];
        lp=&scratch;
        /* entry id for slot i: the flagged table differs from the default one */
        if(o->flag){
            switch(i){
            case 0:idtmp=470;break;
            case 2:idtmp=417;break;
            case 1:idtmp=416;break;
            case 3:idtmp=419;break;
            case 4:idtmp=415;break;
            case 5:idtmp=325;break;
            case 6:idtmp=418;break;
            case 7:idtmp=420;break;
            case 8:idtmp=414;break;
            case 9:idtmp=413;break;
            default:idtmp=0;break;
            }
        }else{
            switch(i){
            case 0:idtmp=470;break;
            case 2:idtmp=279;break;
            case 1:idtmp=211;break;
            case 3:idtmp=429;break;
            case 4:idtmp=77;break;
            case 5:idtmp=325;break;
            case 6:idtmp=392;break;
            case 7:idtmp=434;break;
            case 8:idtmp=62;break;
            case 9:idtmp=60;break;
            default:idtmp=0;break;
            }
        }
        
        {ObjEntry *temp_entry=&lp->temp;id=idtmp;lp=(struct EntryScratch*)InitEntry(temp_entry);}
        
        
        
        
        
        for(j=0,rp=lp->temp.rows;j<2;rp++,j++){
            vt=*(void***)resource;
            {u8 *ids_base=(u8*)&scratch.ids;func_080D30D0(ids_base+OPAQUE_ZERO(rp)+OPAQUE_ZERO((u32)rp+j)+OPAQUE_ZERO((u32)rp^j)+OPAQUE_ZERO((u32)rp-j),resource,id,vt[3]);}
            {u32 next_id=*(u16*)((j<<2)+(u8*)scratch.ids.p);func_080D30D0((EntryRow*)((u8*)&scratch+OPAQUE_ZERO(next_id)+84),resource,next_id,vt[4]);}
            {u32 dst_off=OPAQUE_ZERO(j);u32 src_off=dst_off+84;func_080D314C((EntryRow*)((u8*)&scratch+dst_off+84),(EntryRow*)((u8*)&scratch+src_off),32);}
            *rp=scratch.row;
            if(rp->p[1].p!=0){vv=rp->p[1].n;}else{vv=0;}
            if(vv==0){break;}
            if(rp->p[2].p!=0){vv=rp->p[2].n;}else{vv=0;}
            if(vv==0){break;}
        }
        func_080E3BD0(entry,&scratch.temp);
        DestroyEntry(&scratch.temp);
    }
    {void **vt2=*(void***)base;v=func_080D30CC(base,3,vt2[18]);}
    if((*(u32*)((u8*)o+count_off))<16){slot=(u8*)((u32)&(*(u32*)((u8*)o+count_off))+4+(*(u32*)((u8*)o+count_off)));if(slot)*slot=v;(*(u32*)((u8*)o+count_off))++;}
    *out=o;return out;
}
