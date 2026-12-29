/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"

#define DEADS season=1;season=2;season=3;season=4;season=5;season=6;season=7;season=8;season=9;season=10;season=11;season=12;season=13;season=14;season=15;season=16;season=17;season=18;season=19;season=20;season=21;season=22;season=23;season=24;season=25;season=26;season=27;season=28;season=29;season=30;season=31;season=32;season=33;season=34;season=35;season=36;season=37;season=38;season=39;season=40;season=41;season=42;season=43;season=44;season=45;season=46;season=47;season=48;season=49;season=50;season=51;season=52;season=53;season=54;season=55;season=56;season=57;season=58;season=59;season=60;season=61;season=62;season=63;season=64;season=65;season=66;season=67;season=68;season=69;season=70;season=71;season=72;season=73;season=74;season=75;season=76;season=77;season=78;season=79;season=80;season=81;season=82;season=83;season=84;season=85;season=86;season=87;season=88;season=89;season=90;
#ifdef __cplusplus
extern "C" {
#endif
extern void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
typedef struct { i32 a,b,c,d; } Elem;
static inline Elem MakeElem(i32 source,i32 destination,i32 size) { Elem e;DmaTransfer_BuildCopyDescriptor(&e,source,destination,size);return e; }
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { lblV: *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}


typedef struct { const u8 *data; u16 count; } ResourcePart;
extern void *func_080D314C(void *,const void *,u32);
typedef struct { ResourcePart section0,section1,section2,section3; } ResourceBundle;
static inline const u8 *PartData(const ResourcePart *p) {return p->data;}
static inline u32 PartSize(const ResourcePart *p) {return p->data?p->count:0;}
static inline void InitPart(ResourcePart *p) {p->data=0;p->count=0;}
static inline void InitBundle(ResourceBundle *b) {
 InitPart(&b->section0);InitPart(&b->section1);InitPart(&b->section2);InitPart(&b->section3);
}
typedef struct ResourceArchive ResourceArchive;
typedef struct {
    void *reserved[3];
    ResourcePart (*getEntry)(ResourceArchive *, u16);
    ResourceBundle (*getBundle)(ResourceArchive *, u16);
} ResourceArchiveVTable;
extern void *func_0805E410(void *,const void *);
extern u8 D_080E4E68[];
struct ResourceArchive {
    ResourceArchiveVTable *vtable;
    u8 *p4,*p8,*pC,*p10,*p14,*p18,*p1C;
    u16 c20,c22,c24,c26,c28,c2A,c2C;
};
typedef struct { u8 flags,pad[3]; void *parent,*left,*right; i32 kind; u16 tile; } ResourceNode;
typedef struct { u16 tile:10;u16 flipX:1;u16 flipY:1;u16 palette:4; } __attribute__((packed)) MapTile;
typedef struct {
    i32 map,tileset; u8 unknown08[0xc];
    MapTile *tilemap1,*tilemap2; u8 unknown1c[0x78];
    u8 *world; u8 flag98; u8 unknown99[3]; u8 resources[0x10];
} MapRenderer;
typedef struct { u8 data[0x20]; u16 width,height; } MapDefinition;
extern void func_080A58D8(void *);
extern i32 GameDate_GetEffectiveSeason(void *);
extern void *func_0805E410(void *, const void *);
extern void func_080A54E8(void *, const void *, i32, Vec *);
extern void *func_080D314C(void *, const void *, u32);
extern void func_080D07E4(const void *, void *);
typedef struct { ResourceNode *node; } ResourceIterator;
static inline u8 IteratorDifferent(ResourceIterator a,ResourceIterator b) {return a.node != b.node;}
extern ResourceIterator func_080AA948(void *);
extern ResourceIterator func_080AA954(void *);
extern u16 func_080AA960(i32,u8);
extern ResourceNode *func_080E22C8(ResourceNode *);
extern MapDefinition *func_080A40D0(i32);
extern u8 func_0800BFD4(void *),func_0800BFB4(void *),func_0800BFC4(void *),func_0800BFBC(void *);
extern u8 func_0800BFE4(void *),func_0800BFDC(void *),func_0800BFCC(void *),func_0800BFEC(void *);
extern i32 func_0800BF54(void *),func_0800BF5C(void *),func_0800BF4C(void *);
extern u8 D_083ED9FC[],D_0845B664[],D_0845C7F4[],D_0841EF70[],D_08420200[],D_0841DA7C[];
extern u8 D_08106C8C[],D_08106C94[],D_08106C9C[];
extern u8 D_08106C24[],D_08106C2C[],D_08106C34[],D_08106C3C[],D_08106C44[],D_08106C4C[];
extern u8 D_08106F76[];
extern u8 D_08106DA4[],D_08106E54[],D_08106D78[],D_08106D4C[],D_08106DFC[],D_08106DD0[],D_08106E28[];
extern u8 D_080E4E68[];

static inline ResourceBundle *GetResourceBundle(ResourceBundle *result,ResourceArchive *archive,u16 id) {
 ResourceArchiveVTable *vtable=archive->vtable;
 ResourcePart entry=vtable->getEntry(archive,id);
 {u16 ix=*(u16 *)entry.data; ((void (*)(ResourceBundle *,ResourceArchive *,u16))vtable->getBundle)((ResourceBundle*)((u8*)archive+80+((u32)ix>>16)),archive,ix);}
 return result;
}
static inline ResourceBundle GetBundleV(ResourceArchive *archive,u16 id) {
 ResourceArchiveVTable *vtable=archive->vtable;
 ResourcePart entry=vtable->getEntry(archive,id);
 return vtable->getBundle(archive,*(u16 *)entry.data);
}
static inline void PushValue(Vec *out,Elem value) { PushBack(out,&value); }
static inline void UploadArchive(Vec *out,ResourceArchive *archive,ResourceBundle *copy,u16 id,u32 destination) {
    union {ResourceBundle bundle;Elem elem;} temp;
    {ResourceBundle *t=GetResourceBundle(&temp.bundle,archive,id);func_080D314C(t,t,32);*copy=*t;}
    DmaTransfer_BuildCopyDescriptor(&temp.elem,(i32)PartData(&copy->section1),destination,PartSize(&copy->section1));
    PushBack(out,&temp.elem);
}
static inline void Upload(Vec *out,const void *source,u32 destination,u32 length) {
    Elem e; DmaTransfer_BuildCopyDescriptor(&e,(i32)source,destination,length);PushBack(out,&e);
}
static inline void LoadGraphics(const u8 *table) {
    const void *source=*(const void **)(table+0x18);
    if(source)func_080D07E4(source,(void *)(MEM_VRAM+(*(u32 *)(table+0x1c)<<5)));
}
static inline void SetPaletteRectangle(MapRenderer *self,u32 x0,u32 x1,u32 y0,u32 y1,const u8 *palette,i32 which) {
    u32 y,x;u32 k5;
    for(y=y0,k5=0x1f4;y<=y1;y++)for(x=x0;x<=x1;x++) {
        u8 indices[3];u32 data=(u32)indices;u32 index;MapTile *target;
        func_080D314C(indices,palette,3);
        index=y*func_080A40D0(self->tileset)->width+x;
        target=self->tilemap1+index;
        target->palette=*(u8 *)(data+(which==0?func_0800BF54(self->world+k5):func_0800BF5C(self->world+k5)));
        target=self->tilemap2+index;
        target->palette=*(u8 *)(data+(which==0?func_0800BF54(self->world+k5):func_0800BF5C(self->world+k5)));
    }
}
void func_080A6EC4(MapRenderer *self,Vec *out) {
    u8 *state;
    i32 season;
    ResourceIterator node,end;
    i32 pd0,pd1,pd2,pd3,pd4,pd5,pd6,pd7,pd8,pd9,pd10,pd11,pd12,pd13,pd14,pd15,pd16,pd17,pd18,pd19,pd20,pd21,pd22,pd23,pd24,pd25,pd26,pd27,pd28,pd29,pd30,pd31,pd32,pd33,pd34,pd35,pd36,pd37,pd38,pd39,pd40,pd41,pd42,pd43,pd44,pd45,pd46,pd47,pd48,pd49,pd50,pd51,pd52,pd53,pd54,pd55,pd56,pd57,pd58,pd59,pd60,pd61,pd62,pd63,pd64,pd65,pd66,pd67,pd68,pd69,pd70,pd71,pd72,pd73,pd74,pd75,pd76,pd77,pd78,pd79,pd80,pd81,pd82,pd83,pd84,pd85,pd86,pd87,pd88,pd89,pd90,pd91,pd92,pd93,pd94,pd95,pd96,pd97,pd98,pd99,pd100,pd101,pd102,pd103,pd104,pd105,pd106,pd107,pd108,pd109,pd110,pd111,pd112,pd113,pd114,pd115,pd116,pd117,pd118,pd119,pd120,pd121,pd122,pd123,pd124,pd125,pd126,pd127,pd128,pd129,pd130,pd131,pd132,pd133,pd134,pd135,pd136,pd137,pd138,pd139,pd140,pd141,pd142,pd143,pd144,pd145,pd146,pd147,pd148,pd149,pd150,pd151,pd152,pd153,pd154,pd155,pd156,pd157,pd158,pd159,pd160,pd161,pd162,pd163,pd164,pd165,pd166,pd167,pd168,pd169,pd170,pd171,pd172,pd173,pd174,pd175,pd176,pd177,pd178,pd179,pd180,pd181,pd182,pd183,pd184,pd185,pd186,pd187,pd188,pd189,pd190,pd191,pd192,pd193,pd194,pd195,pd196,pd197,pd198,pd199,pd200,pd201,pd202,pd203,pd204,pd205,pd206,pd207,pd208,pd209,pd210,pd211,pd212,pd213,pd214,pd215,pd216,pd217,pd218,pd219,pd220,pd221,pd222,pd223,pd224,pd225,pd226,pd227,pd228,pd229,pd230,pd231,pd232,pd233,pd234,pd235,pd236,pd237,pd238,pd239,pd240,pd241,pd242,pd243,pd244,pd245,pd246,pd247,pd248,pd249,pd250,pd251,pd252,pd253,pd254,pd255,pd256,pd257,pd258,pd259,pd260,pd261,pd262,pd263,pd264,pd265,pd266,pd267,pd268,pd269,pd270,pd271,pd272,pd273,pd274,pd275,pd276,pd277,pd278,pd279,pd280,pd281,pd282,pd283,pd284,pd285,pd286,pd287,pd288,pd289,pd290,pd291,pd292,pd293,pd294,pd295,pd296,pd297,pd298,pd299,pd300,pd301,pd302,pd303,pd304,pd305,pd306,pd307,pd308,pd309,pd310,pd311,pd312,pd313,pd314,pd315,pd316,pd317,pd318,pd319,pd320,pd321,pd322,pd323,pd324,pd325,pd326,pd327,pd328,pd329,pd330,pd331,pd332,pd333,pd334,pd335,pd336,pd337,pd338,pd339,pd340,pd341,pd342,pd343,pd344,pd345,pd346,pd347,pd348,pd349,pd350,pd351,pd352,pd353,pd354,pd355,pd356,pd357,pd358,pd359,pd360,pd361,pd362,pd363,pd364,pd365,pd366,pd367,pd368,pd369,pd370,pd371,pd372,pd373,pd374,pd375,pd376,pd377,pd378,pd379,pd380,pd381,pd382,pd383,pd384,pd385,pd386,pd387,pd388,pd389,pd390,pd391,pd392,pd393,pd394,pd395,pd396,pd397,pd398,pd399,pd400,pd401,pd402,pd403,pd404,pd405,pd406,pd407,pd408,pd409,pd410,pd411,pd412,pd413,pd414,pd415,pd416,pd417,pd418,pd419,pd420,pd421,pd422,pd423,pd424,pd425,pd426,pd427,pd428,pd429,pd430,pd431,pd432,pd433,pd434,pd435,pd436,pd437,pd438,pd439,pd440,pd441,pd442,pd443,pd444,pd445,pd446,pd447,pd448,pd449,pd450,pd451,pd452,pd453,pd454,pd455,pd456,pd457,pd458,pd459,pd460,pd461,pd462,pd463,pd464,pd465,pd466,pd467,pd468,pd469,pd470,pd471,pd472,pd473,pd474,pd475,pd476,pd477,pd478,pd479,pd480,pd481,pd482,pd483,pd484,pd485,pd486,pd487,pd488,pd489,pd490,pd491,pd492,pd493,pd494,pd495,pd496,pd497,pd498,pd499,pd500,pd501,pd502,pd503,pd504,pd505,pd506,pd507,pd508,pd509,pd510,pd511,pd512,pd513,pd514,pd515,pd516,pd517,pd518,pd519,pd520,pd521,pd522,pd523,pd524,pd525,pd526,pd527,pd528,pd529,pd530,pd531,pd532,pd533,pd534,pd535,pd536,pd537,pd538,pd539,pd540,pd541,pd542,pd543,pd544,pd545,pd546,pd547,pd548,pd549,pd550,pd551,pd552,pd553,pd554,pd555,pd556,pd557,pd558,pd559,pd560,pd561,pd562,pd563,pd564,pd565,pd566,pd567,pd568,pd569,pd570,pd571,pd572,pd573,pd574,pd575,pd576,pd577,pd578,pd579,pd580,pd581,pd582,pd583,pd584,pd585,pd586,pd587,pd588,pd589,pd590,pd591,pd592,pd593,pd594,pd595,pd596,pd597,pd598,pd599,pd600,pd601,pd602,pd603,pd604,pd605,pd606,pd607,pd608,pd609,pd610,pd611,pd612,pd613,pd614,pd615,pd616,pd617,pd618,pd619,pd620,pd621,pd622,pd623,pd624,pd625,pd626,pd627,pd628,pd629,pd630,pd631,pd632,pd633,pd634,pd635,pd636,pd637,pd638,pd639,pd640,pd641,pd642,pd643,pd644,pd645,pd646,pd647,pd648,pd649,pd650,pd651,pd652,pd653,pd654,pd655,pd656,pd657,pd658,pd659,pd660,pd661,pd662,pd663,pd664,pd665,pd666,pd667,pd668,pd669,pd670,pd671,pd672,pd673,pd674,pd675,pd676,pd677,pd678,pd679,pd680,pd681,pd682,pd683,pd684,pd685,pd686,pd687,pd688,pd689,pd690,pd691,pd692,pd693,pd694,pd695,pd696,pd697,pd698,pd699,pd700,pd701,pd702,pd703,pd704,pd705,pd706,pd707,pd708,pd709,pd710,pd711,pd712,pd713,pd714,pd715,pd716,pd717,pd718,pd719,pd720,pd721,pd722,pd723,pd724,pd725,pd726,pd727,pd728,pd729,pd730,pd731,pd732,pd733,pd734,pd735,pd736,pd737,pd738,pd739,pd740,pd741,pd742,pd743,pd744,pd745,pd746,pd747,pd748,pd749,pd750,pd751,pd752,pd753,pd754,pd755,pd756,pd757,pd758,pd759;
    ResourceArchive archive;
    func_080A58D8(self);
    state=self->world+0x214c;
    season=GameDate_GetEffectiveSeason(self->world+0x10);
    func_0805E410(&archive,D_083ED9FC);
    switch(self->map) {case 45:case 46:season=1;break;case 47:season=3;break;case 44:default:break;}
    switch(self->tileset) {
    case 42:case 43: { ResourceBundle copy; u8 *house; InitBundle(&copy);
        house=self->world+0x1f4;
        if(func_0800BFD4(house))UploadArchive(out,&archive,&copy,0x1d8,(MEM_VRAM + 0x45A0));
        if(func_0800BFB4(house))UploadArchive(out,&archive,&copy,0x109,(MEM_VRAM + 0x4620));
        if(func_0800BFC4(house))UploadArchive(out,&archive,&copy,0x15a,(MEM_VRAM + 0x46A0));
        if(func_0800BFBC(house))UploadArchive(out,&archive,&copy,0xcc,(MEM_VRAM + 0x4720));
        if(func_0800BFE4(house))UploadArchive(out,&archive,&copy,0x147,(MEM_VRAM + 0x47A0));
        if(func_0800BFDC(house))UploadArchive(out,&archive,&copy,0x139,(MEM_VRAM + 0x4820));
        if(func_0800BFCC(house))UploadArchive(out,&archive,&copy,0x40,(MEM_VRAM + 0x48A0));
        if(func_0800BFEC(house))UploadArchive(out,&archive,&copy,0x190,(MEM_VRAM + 0x4920));
        break;
    }
    case 0:
        Upload(out,D_0845B664,(MEM_VRAM + 0x5FC0),0xe60);
        switch(season) {
        case 0:Upload(out,D_0841EF70,(MEM_VRAM + 0x6E20),0x11e0);break;
        case 1:Upload(out,D_08420200,(MEM_VRAM + 0x6E20),0x11e0);break;
        case 2:Upload(out,D_0841DA7C,(MEM_VRAM + 0x6E20),0x11e0);break;
        }
        func_080A54E8(self,D_08106C8C,0,out);
        func_080A54E8(self,D_08106C24,func_0800BF54(self->world+0x1f4),out);
        SetPaletteRectangle(self,34,35,6,8,D_08106F76,0);
        func_080A54E8(self,D_08106C34,func_0800BF5C(self->world+0x1f4),out);
        SetPaletteRectangle(self,49,51,7,10,D_08106F76+3,1);
        func_080A54E8(self,D_08106C44,func_0800BF4C(self->world+0x1f4),out);
        break;
    case 1:
        Upload(out,D_0845C7F4,(MEM_VRAM + 0x5FC0),0xe60);
        func_080A54E8(self,D_08106C94,0,out);
        func_080A54E8(self,D_08106C2C,func_0800BF54(self->world+0x1f4),out);
        SetPaletteRectangle(self,34,35,6,8,D_08106F76+6,0);
        func_080A54E8(self,D_08106C3C,func_0800BF5C(self->world+0x1f4),out);
        SetPaletteRectangle(self,49,51,7,10,D_08106F76+3,1);
        func_080A54E8(self,D_08106C4C,func_0800BF4C(self->world+0x1f4),out);
        break;
    case 51: { ResourceBundle copy; InitBundle(&copy);
        switch(season) {
        case 0:UploadArchive(out,&archive,&copy,0x12f,(MEM_VRAM + 0x3000));break;
        case 1:UploadArchive(out,&archive,&copy,0x151,(MEM_VRAM + 0x3000));break;
        case 2:UploadArchive(out,&archive,&copy,0x110,(MEM_VRAM + 0x3000));break;
        }
        break;
    }
    case 6:
        if(season==1)Upload(out,(void *)(MEM_VRAM + 0x7D00),(MEM_VRAM + 0x7C80),0x80);
    case 4: { ResourceBundle copy; InitBundle(&copy);
        switch(season) {
        case 0:UploadArchive(out,&archive,&copy,0x12f,(MEM_VRAM + 0x7C00));break;
        case 1:UploadArchive(out,&archive,&copy,0x151,(MEM_VRAM + 0x7C00));break;
        case 2:UploadArchive(out,&archive,&copy,0x110,(MEM_VRAM + 0x7C00));break;
        }
        break;
    }
    case 36:case 37:case 38:case 39:func_080A54E8(self,D_08106C9C,0,out);break;
    }
    switch(self->map) {
    case 8:break;
    case 29:self->flag98=1;break;
    case 6:
        if((((u32)state[0x5d]<<30)>>30)==1)LoadGraphics(D_08106DA4);
        if((((u32)state[0x54]<<30)>>30)==1)LoadGraphics(D_08106E54);
        if((((u32)*(u16 *)(state+0x4e)<<23)>>30)==1)LoadGraphics(D_08106D78);
        if((((u32)state[0x4f]<<26)>>30)==1)LoadGraphics(D_08106D78);
        if((((u32)state[0x4e]<<28)>>30)==1){LoadGraphics(D_08106D4C);LoadGraphics(D_08106DFC);}
        if((((u32)state[0x51]<<27)>>30)==1)LoadGraphics(D_08106DD0);
        if((((u32)state[0x52]<<29)>>30)==1)LoadGraphics(D_08106D4C);
        if((((u32)state[0x55]<<27)>>30)==1){LoadGraphics(D_08106D4C);LoadGraphics(D_08106DFC);}
        if((((u32)state[0x56]<<29)>>30)==1)LoadGraphics(D_08106D4C);
        if((state[0x4c]>>6)==1){LoadGraphics(D_08106E28);LoadGraphics(D_08106D78);}
        break;
    }
    node=func_080AA948(self->resources);
    end=func_080AA954(self->resources);
    while(IteratorDifferent(node,end)) {
            u16 id=func_080AA960(node.node->kind,0);
        ResourceBundle resource=GetBundleV(&archive,id); Elem elem;
        {const u8 *data=PartData(&resource.section1);u32 tile=node.node->tile;ResourcePart *part=&resource.section1;u32 count=0;if(data)count=part->count;DmaTransfer_BuildCopyDescriptor(&elem,(i32)data,MEM_VRAM+(tile<<5),count);PushBack(out,(Elem *)((u8 *)&archive+80+((u32)(u16)(u32)out>>16)));}
        node.node=func_080E22C8(node.node);
    }
    archive.vtable=(ResourceArchiveVTable *)D_080E4E68;
    DEADS
}
#ifdef __cplusplus
}
#endif
