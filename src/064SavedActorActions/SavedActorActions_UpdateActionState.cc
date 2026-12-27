#define SavedActorActions_UpdateActionState func_08020260
#include "prelude.h"
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

// Operational layouts supported by original Box/dog headers and collision callees.
namespace N204 {
#define F204(p,t,o) (*(t)((u8*)(p)+(o)))
struct Map204 { const u32 *tiles; const u8 *indices; u16 width,height; };
struct Box204 { i16 x1,y1,x2,y2; };
struct Action204 { u16 timer; u8 mode,extra; };
struct ActionPair204 { u32 timer; Action204 b; };
struct Choice204 { u8 weight,base,range,unknown; };
struct St204 { u16 timer; u16 cool; i16 x,y; };
struct St2_204 { u32 timer:16; u32 idx:7; u32 flag:1; u32 cnt:8; };
struct St6_204 { u16 timer; u8 hit; };
struct St0_204 { u16 timer; i8 choice; };
#define ABS204(v) ({ i32 _a = (v); if (_a < 0) _a = -_a; _a; })
#define GET204(id) F204(*spD8, void *(**)(void **, i32), 0x40)(spD8, (id))
#define DOWN204(b) ({ i32 _r; if ((b)->down > (b)->limit) { func_080AB294(b); _r = (b)->down; } else { _r = (b)->down; } _r; })
#define UP204(b) ({ i32 _r; i32 _u = (b)->up; if (_u < -(b)->limit) { func_080AB308(b); _r = (b)->up; } else { _r = (b)->up; } _r; })
#define LEFT204(b) ({ i32 _r; i32 _u = (b)->left; if (_u < -(b)->limit) { func_080AB380(b); _r = (b)->left; } else { _r = (b)->left; } _r; })
#define RIGHT204(b) ({ i32 _r; if ((b)->right > (b)->limit) { func_080AB3FC(b); _r = (b)->right; } else { _r = (b)->right; } _r; })
#define DIR204 F204(arg0, u8 *, 0x20)
// A directional-bounds prefix constructs before the map and box value members.
struct Bounds204 {
 i32 down,up,left,right;
 u8 freeDown,freeUp,freeLeft,freeRight;
 Bounds204():down(33),up(-33),left(-33),right(33) {}
};
struct Collision204: Bounds204 {
 Map204 map;
 Box204 box;
 i32 limit,extraX,extraY;
 Collision204(const Map204& m,const Box204& b,i32 x,i32 y):
  map(m),box(b),limit(32),extraX(x),extraY(y) {}
};
typedef char MapSize204[sizeof(Map204)==12?1:-1];
typedef char BoxSize204[sizeof(Box204)==8?1:-1];
typedef char CollisionSize204[sizeof(Collision204)==52?1:-1];
typedef char ActionSize204[sizeof(Action204)==4?1:-1];
extern "C" {
extern Choice204 D_080F0884[52];
void func_0801FE58(void*,i32);
i32 sub_08020144(void*);
void sub_08020184(void*,Collision204*);
i32 sub_080211F8(void*,i32,i32);
i32 sub_08021278(void*);
void sub_080212D4(void*);
void func_0803215C(void*);
void sub_08038388(void*,i32,i32,u16,i32);
void sub_080383AC(void*,u16,u8);
i32 sub_0809B258(void*);
i32 sub_0809B3A4(void*);
i32 sub_0809BB64(void*);
void func_0809B580(void*,const Action204*);
void sub_0809BBB0(void*,const Action204*);
void sub_0809BBBC(void*,const ActionPair204*);
void sub_0809BBCC(void*,const Action204*);
u32 func_080AB1C0(i32);
i32 func_080AB1DC(i32,i32);
u32 func_080AB264(const Choice204*,u32);
void func_080AB294(Collision204*);
void func_080AB308(Collision204*);
void func_080AB380(Collision204*);
void func_080AB3FC(Collision204*);
void func_080AB4C8(Collision204*,const Box204*,i32);
i32 func_080AB678(i32,i32,i32,i32,Collision204*,i32);
i32 func_080AB890(i32,i32,i32,i32,Collision204*,i32);
i32 func_080D0692(i32,i32);
void SavedActorActions_UpdateActionState(void *arg0) {
    Action204 actionAC, actionB0, actionB4, actionB8, actionBC;
    ActionPair204 actionC0;
    Action204 actionC8, actionCC, actionD0, actionD4;
    const Action204 *idleAction;
    void **spD8;
    i32 spDC, spE0, spE4;
    void *spE8;
    i32 spEC, spF0, spF4;
    i32 temp_r0;
    i32 temp_r0_10;
    i32 temp_r1_2;
    i32 temp_r1_4;
    i32 temp_r1_5;
    i32 temp_r1_6;
    i32 temp_r2;
    i32 temp_r2_2;
    i32 temp_r2_3;
    i32 temp_r3;
    i32 temp_r3_2;
    i32 temp_r3_3;
    i32 temp_r3_4;
    i32 temp_r3_5;
    i32 temp_r4_4;
    i32 temp_r4_5;
    i32 temp_r7_4;
    i32 temp_r7_5;
    i32 var_r4;
    i32 var_r5;
    Collision204 *var_r1_5;
    i32 temp_r1_3;
    const Choice204 *temp_r4;
    i32 temp_r5;
    i32 temp_r5_2;
    i32 temp_r7_2;
    i32 temp_r7_3;
    i32 temp_r8;
    i32 var_r0;
    i32 var_r0_10;
    i32 var_r0_11;
    i32 var_r0_12;
    i32 var_r0_13;
    i32 var_r0_14;
    i32 var_r0_15;
    i32 var_r0_16;
    i32 var_r0_2;
    i32 var_r0_3;
    i32 var_r0_4;
    i32 var_r0_5;
    i32 var_r0_6;
    i32 var_r0_7;
    i32 var_r0_8;
    i32 var_r0_9;
    i32 var_r1;
    i32 var_r1_2;
    i32 var_r1_4;
    i32 var_r4_3;
    i32 var_r8;
    u32 temp_r0_5;
    u32 temp_r0_6;
    i32 temp_r0_7;
    u32 temp_r4_6;
    i32 var_r1_3;
    i32 var_r2;
    i32 var_r2_2;
    i32 var_r4_2;
    i32 var_r4_5;
    i32 var_r4_6;
    i32 var_r5_3;
    i32 var_r7;
    i32 var_r7_2;
    i32 var_r8_2;
    u32 temp_r0_3;
    u32 var_r5_4;
    i32 var_r4_4;
    i32 var_r5_2;
    void *temp_r0_11;
    void *temp_r0_2;
    void *temp_r0_4;
    void *temp_r0_8;
    void *temp_r0_9;
    void *temp_r1;
    const Choice204 *temp_r4_2;
    void *temp_r4_3;
    void *temp_r5_3;
    void *temp_r5_4;
    void *temp_r5_5;
    void *temp_r7;
    void *temp_r7_6;
    void *temp_sb;
    void *var_r3;

    spD8 = F204(arg0, void ***, 0);
    temp_r1 = F204(arg0, void **, 0x34);
    temp_r5 = sub_0809BB64(temp_r1);
    spDC = (i32) F204(arg0, u16 *, 4);
    Map204 map = F204(*spD8,Map204(**)(void**,u32),0x34)(spD8,spDC);
    Box204 box = F204(F204(arg0,void**,0x14),Box204(**)(void*),0xC)(arg0);
    i32 grow = ({ i32 _g = 0; if (({ i32 _s = 0; if (spDC <= 8) _s = 1; _s; }) && temp_r5 == 1) _g = 1; _g; });
    if (grow != 0) {
        spE0 = (box.x2 - box.x1) + 0x10;
    } else {
        spE0 = 0;
    }
    if (grow != 0) {
        spE4 = (box.y2 - box.y1) + 0x10;
    } else {
        spE4 = 0;
    }
    Collision204 bounds(map, box, spE0, spE4);
    temp_sb = F204(*spD8, void *(**)(void **, i32), 0x40)(spD8, 0);
    temp_r7 = F204(*spD8, void *(**)(void **, i32), 0x40)(spD8, 0x4A);
    spE8 = NULL;
    if (F204(arg0, u8 *, 0x40) != 0 && ({ i32 _b = 0; if (F204(arg0, u16 *, 0x24) == 0) _b = 1; _b; })) {
        F204(arg0, u8 *, 0x40) = 0;
        F204(arg0, i32 *, 8) = (i32) ((u32)(i32)F204(arg0, i16 *, 0x3C) << 16);
        F204(arg0, i32 *, 0xC) = (i32) ((u32)(i32)F204(arg0, i16 *, 0x3E) << 16);
        Box204 refreshedBox = F204(F204(arg0,void**,0x14),Box204(**)(void*),0xC)(arg0);
        box = refreshedBox;
        do { i32 ex = (box.x2-box.x1)+16; i32 ey = (box.y2-box.y1)+16; Collision204 refreshed(map, box, ex, ey);
        bounds = refreshed; } while (0);
        if ((temp_sb != NULL) && (F204(temp_sb, u16 *, 4) == spDC)) {
            Box204 playerBox2 = F204(F204(temp_sb,void**,0x14),Box204(**)(void*),0xC)(temp_sb);
            func_080AB4C8(&bounds, &playerBox2, 1);
        }
        if ((temp_r7 != NULL) && (F204(temp_r7, u16 *, 4) == spDC)) {
            Box204 otherBox2 = F204(F204(temp_r7,void**,0x14),Box204(**)(void*),0xC)(temp_r7);
            func_080AB4C8(&bounds, &otherBox2, 0);
        }
        sub_080211F8(arg0, sub_08021278(arg0), F204(arg0, u8 *, 0x20));
        if (F204(temp_r1, u32 *, 0x20) != 5) {

        } else if ((spE8 == NULL) && (temp_r0_11 = F204(*spD8, void *(**)(void **, i32), 0x40)(spD8, 0x4B), spE8 = temp_r0_11, (temp_r0_11 == NULL))) {

        } else if (F204(spE8, u16 *, 4) != spDC) {

        } else {
            sub_080383AC(spE8, F204(arg0, u16 *, 0x22), F204(arg0, u8 *, 0x20));
        }
    } else {

        if ((temp_sb != NULL) && (F204(temp_sb, u16 *, 4) == spDC)) {
            Box204 playerBox = F204(F204(temp_sb,void**,0x14),Box204(**)(void*),0xC)(temp_sb);
            func_080AB4C8(&bounds, &playerBox, 1);
        }
        if ((temp_r7 != NULL) && (F204(temp_r7, u16 *, 4) == spDC)) {
            Box204 otherBox = F204(F204(temp_r7,void**,0x14),Box204(**)(void*),0xC)(temp_r7);
            func_080AB4C8(&bounds, &otherBox, 0);
        }
        if (F204(arg0, u8 *, 0x40) != 0) {

        } else if (temp_r5 != 1) {

        } else {
            temp_r0 = F204(arg0, i16 *, 0xA);
            spEC = (i32) temp_r0;
            temp_r2 = F204(arg0, i16 *, 0xE);
            spF0 = (i32) temp_r2;
            temp_r8 = F204(arg0, i32 *, 0x18);
            temp_r7_2 = F204(arg0, i32 *, 0x1C);
            var_r4 = temp_r0;
            var_r5 = temp_r2;
            if (temp_r7_2 > 0) {
                if (DOWN204(&bounds) == 0) {
                    if (bounds.down > bounds.limit) func_080AB294(&bounds);
                    if (bounds.freeDown != 0) {
                        var_r5 += spE4;
                    }
                }
            }
            if (temp_r7_2 < 0) {
                if (UP204(&bounds) == 0) {
                    if (bounds.up < -bounds.limit) func_080AB308(&bounds);
                    if (bounds.freeUp != 0) {
                        var_r5 -= spE4;
                    }
                }
            }
            if (temp_r8 < 0) {
                if (LEFT204(&bounds) == 0) {
                    if (bounds.left < -bounds.limit) func_080AB380(&bounds);
                    if (bounds.freeLeft != 0) {
                        var_r4 -= spE0;
                    }
                }
            }
            if (temp_r8 > 0) {
                if (RIGHT204(&bounds) == 0) {
                    if (bounds.right > bounds.limit) func_080AB3FC(&bounds);
                    if (bounds.freeRight != 0) {
                        var_r4 += spE0;
                    }
                }
            }
            if ((var_r4 != spEC) || (var_r5 != spF0)) {
                F204(arg0, i16 *, 0x3C) = var_r4;
                F204(arg0, i16 *, 0x3E) = var_r5;
                F204(arg0, u8 *, 0x40) = 1;
                sub_080211F8(arg0, 0xC, F204(arg0, u8 *, 0x20));
                if ((F204(temp_r1, u32 *, 0x20) == 5) && ((spE8 != NULL) || (temp_r0_2 = F204(*spD8, void *(**)(void **, i32), 0x40)(spD8, 0x4B), spE8 = temp_r0_2, (temp_r0_2 != NULL))) && (F204(spE8, u16 *, 4) == spDC)) {
                    sub_080383AC(spE8, F204(arg0, u16 *, 0x22), F204(arg0, u8 *, 0x20));
                }
            }
        }
        switch (F204(temp_r1, u32 *, 0x20)) {
        case 0: {
            St0_204 *st0 = (St0_204 *)((u8 *)temp_r1 + 0x24);
            i32 t0 = F204(temp_r1, u16 *, 0x24);
            if (t0 != 0) {
                i32 dx = F204(arg0, i32 *, 0x18);
                i32 dy = F204(arg0, i32 *, 0x1C);
                i32 hit = 0;
                if (dx < 0) {
                    if (LEFT204(&bounds) > -0x10) goto hit0;
                }
                if (dx > 0) {
                    if (RIGHT204(&bounds) <= 0xF) goto hit0;
                }
                if (dy < 0) {
                    if (UP204(&bounds) > -0x10) goto hit0;
                }
                if (dy > 0) {
                    if (DOWN204(&bounds) <= 0xF) {
hit0:
                        hit = 1;
                    }
                }
                if (hit != 0) {
                    t0 = 0;
                } else {
                    t0 -= 1;
                }
            } else if (F204(arg0, u8 *, 0x40) == 0 && (u8)sub_08020144(arg0) != 0) {
                void *e;
                if (sub_0809BB64(temp_r1) == 1 && (e = GET204(0x2D)) != NULL && F204(e, u16 *, 4) == spDC) {
                    func_0801FE58(arg0, 0xA9);
                    actionAC.timer = 0; actionAC.mode = 0;
                    sub_0809BBCC(temp_r1, &actionAC);
                    sub_080211F8(arg0, sub_08021278(arg0), DIR204);
                    break;
                } else {
                    u32 lv = ((u32) (F204(F204(*spD8, void *(**)(void **), 0x144)(spD8), u8 *, 0xA) << 0x1B) >> 0x1B);
                    i32 far = 0;
                    if ((u32) (lv - 6) > 0xEU) {
                        far = 1;
                    }
                    const Choice204 *tab = D_080F0884 + 26 * far + 13 * sub_0809BB64(temp_r1);
                    u32 pick = func_080AB264(tab, 0xD);
                    const Choice204 *ch = tab + pick;
                    i32 sixty = 0x3C;
                    t0 = (sixty * ch->base) + func_080AB1C0(sixty * ch->range);
                    i32 dir = DIR204;
                    u32 r0 = func_080AB1C0(4);
                    if (r0 != 0 && r0 != 3) {
                        dir = func_080AB1DC(dir, r0);
                    }
                    st0->choice = pick;
                    sub_080211F8(arg0, pick, dir);
                }
            }
            st0->timer = t0;
            break;
        }
        case 1: {
            St204 *st1 = (St204 *)((u8 *)temp_r1 + 0x24);
            i32 t1 = F204(temp_r1, u16 *, 0x24);
            if (t1 != 0) t1 -= 1;
            i32 c1 = st1->cool;
            if (c1 != 0) c1 -= 1;
            if (F204(arg0, u8 *, 0x40) != 0) {
                F204(temp_r1, u16 *, 0x24) = t1;
                st1->cool = c1;
                break;
            }
            if (t1 != 0 && temp_sb != NULL && F204(temp_sb, u16 *, 4) == spDC) {
                i32 x1 = F204(arg0, i16 *, 0xA);
                i32 y1 = F204(arg0, i16 *, 0xE);
                i32 py1; i32 px1 = F204(temp_sb, i16 *, 0xA);
                py1 = F204(temp_sb, i16 *, 0xE);
                if (ABS204(px1 - x1) > 0xF || ABS204(py1 - y1) > 0xF) {
                    if (c1 == 0 || (ABS204(st1->x - x1) <= 0xF && ABS204(st1->y - y1) <= 0xF)) {
                        { i32 d1 = DIR204; sub_080211F8(arg0, 2, func_080AB678(x1, y1, px1, py1, &bounds, d1)); }
                        c1 = func_080AB1C0(0x1E) + 1;
                        st1->x = px1;
                        st1->y = py1;
                    }
                    st1->timer = t1;
                    st1->cool = c1;
                    break;
                }
            }
            actionB0.timer = 180; actionB0.mode = 0;
            func_0809B580(temp_r1, &actionB0);
            sub_080211F8(arg0, sub_08021278(arg0), DIR204);
            break;
        }
        case 2: {
            St2_204 *st2 = (St2_204 *)((u8 *)temp_r1 + 0x24);
            i32 t2 = F204(temp_r1, u16 *, 0x24);
            if (t2 != 0) t2 -= 1;
            u32 w22 = F204(temp_r1, u32 *, 0x24);
            u32 idx2 = (w22 << 9) >> 25;
            if (idx2 != 0) idx2 -= 1;
            i32 cnt2 = st2->cnt;
            if (cnt2 != 0) cnt2 -= 1;
            if (F204(arg0, u8 *, 0x40) != 0) {
                F204(temp_r1, u16 *, 0x24) = t2;
            } else {
                void *tgt2;
                if (t2 == 0) goto idle2;
                if ((i32)(w22 << 8) < 0) {
                    tgt2 = GET204(0x2D);
                } else {
                    tgt2 = temp_sb;
                }
                if (tgt2 == NULL || F204(tgt2, u16 *, 4) != spDC) goto idle2;
                if (cnt2 == 0) {
                    { i32 a2 = F204(arg0, i16 *, 0xA); i32 b2 = F204(arg0, i16 *, 0xE); i32 c2 = F204(tgt2, i16 *, 0xA); i32 e2 = F204(tgt2, i16 *, 0xE); i32 d2 = DIR204; sub_080211F8(arg0, 2, func_080AB890(a2, b2, c2, e2, &bounds, d2)); }
                    cnt2 = func_080AB1C0(0x1E) + 1;
                }
                st2->timer = t2;
            }
            do { st2->idx = idx2;
            st2->cnt = cnt2; } while (0);
            break;
        idle2:
            func_0803215C(arg0);
            actionB4.timer = 180; actionB4.mode = 0;
            func_0809B580(temp_r1, &actionB4);
            sub_080211F8(arg0, sub_08021278(arg0), DIR204);
            break;
        }
        case 3: {
            St204 *st3 = (St204 *)((u8 *)temp_r1 + 0x24);
            i32 t3 = F204(temp_r1, u16 *, 0x24);
            if (t3 != 0) t3 -= 1;
            i32 c3 = st3->cool;
            if (c3 != 0) c3 -= 1;
            if (F204(arg0, u8 *, 0x40) != 0) {
                F204(temp_r1, u16 *, 0x24) = t3;
                st3->cool = c3;
                break;
            }
            if (t3 == 0) goto idle3;
            spE8 = GET204(0x4B);
            if (spE8 != NULL && F204(spE8, u16 *, 4) == spDC) {
                i32 x3 = F204(arg0, i16 *, 0xA);
                i32 y3 = F204(arg0, i16 *, 0xE);
                i32 py3; i32 px3 = F204(spE8, i16 *, 0xA);
                py3 = F204(spE8, i16 *, 0xE);
                if (ABS204(px3 - x3) > 7 || ABS204(py3 - y3) > 7) {
                    if (c3 == 0 || (ABS204(st3->x - x3) <= 7 && ABS204(st3->y - y3) <= 7)) {
                        { i32 d3 = DIR204; sub_080211F8(arg0, 2, func_080AB678(x3, y3, px3, py3, &bounds, d3)); }
                        c3 = func_080AB1C0(0x1E) + 1;
                        st3->x = px3;
                        st3->y = py3;
                    }
                    goto store3;
                }
                actionB8.timer = func_080AB1C0(120);
                sub_0809BBB0(temp_r1, &actionB8);
                sub_080211F8(arg0, sub_08021278(arg0), DIR204);
                break;
            }
            if (c3 != 0) {
            store3:
                st3->timer = t3;
                st3->cool = c3;
                break;
            }
            func_0801FE58(arg0, 0xAA);
        idle3:
            actionBC.timer = 180; actionBC.mode = 0;
            func_0809B580(temp_r1, &actionBC);
            sub_080211F8(arg0, sub_08021278(arg0), DIR204);
            break;
        }
        case 4: {
            spE8 = GET204(0x4B);
            i32 t4 = F204(temp_r1, u16 *, 0x24);
            if (t4 != 0) t4 -= 1;
            if (spE8 != NULL && F204(spE8, u16 *, 4) == spDC) {
                if (t4 == 0) {
                    func_0801FE58(arg0, 0xA9);
                    { u32 tm = (u32)(func_080D0692(sub_0809B258(temp_r1) * 960, 251) + 480) << 16; ActionPair204 *pp = &actionC0; pp->timer = tm >> 16; }
                    sub_0809BBBC(F204(arg0, void **, 0x34), &actionC0);
                    sub_080211F8(arg0, sub_08021278(arg0), DIR204);
                    sub_08038388(spE8, F204(arg0, i32 *, 8), F204(arg0, i32 *, 0xC), F204(arg0, u16 *, 0x22), DIR204);
                } else {
                    F204(temp_r1, u16 *, 0x24) = t4;
                }
            } else {
                func_0801FE58(arg0, 0xAA);
                actionC8.timer = 180; actionC8.mode = 0;
                func_0809B580(temp_r1, &actionC8);
                sub_080211F8(arg0, sub_08021278(arg0), DIR204);
            }
            break;
        }
        case 5: {
            St204 *st5 = (St204 *)((u8 *)temp_r1 + 0x24);
            spE8 = GET204(0x4B);
            i32 t5 = F204(temp_r1, u16 *, 0x24);
            if (t5 != 0) t5 -= 1;
            i32 c5 = st5->cool;
            if (c5 != 0) c5 -= 1;
            if (F204(arg0, u8 *, 0x40) != 0) {
                F204(temp_r1, u16 *, 0x24) = t5;
                st5->cool = c5;
                break;
            }
            if (spE8 != NULL && F204(spE8, u16 *, 4) == spDC) {
                if (t5 == 0 || temp_sb == NULL || F204(temp_sb, u16 *, 4) != spDC) goto idle5;
                {
                    i32 x5 = F204(arg0, i16 *, 0xA);
                    i32 y5 = F204(arg0, i16 *, 0xE);
                    i32 py5; i32 px5 = F204(temp_sb, i16 *, 0xA);
                    py5 = F204(temp_sb, i16 *, 0xE);
                    if (ABS204(px5 - x5) > 0xF || ABS204(py5 - y5) > 0xF) {
                        if (c5 == 0 || (ABS204(st5->x - x5) <= 0xF && ABS204(st5->y - y5) <= 0xF)) {
                            { i32 d5 = DIR204; sub_080211F8(arg0, 2, func_080AB678(x5, y5, px5, py5, &bounds, d5)); }
                            sub_080383AC(spE8, F204(arg0, u16 *, 0x22), DIR204);
                            c5 = func_080AB1C0(0x1E) + 1;
                            st5->x = px5;
                            st5->y = py5;
                        }
                        goto store5;
                    }
                    func_0801FE58(arg0, 0xA9);
                    goto idle5;
                }
            }
            if (c5 != 0) {
            store5:
                st5->timer = t5;
                st5->cool = c5;
                break;
            }
            func_0801FE58(arg0, 0xAA);
        idle5:
            sub_080212D4(arg0);
            actionCC.timer = 180; actionCC.mode = 0;
            func_0809B580(temp_r1, &actionCC);
            sub_080211F8(arg0, sub_08021278(arg0), DIR204);
            break;
        }
        case 6: {
            St6_204 *st6a = (St6_204 *)((u8 *)temp_r1 + 0x24);
            St6_204 *st6 = st6a;
            i32 t6 = F204(temp_r1, u16 *, 0x24);
            if (t6 != 0) t6 -= 1;
            if (F204(arg0, u8 *, 0x40) != 0) {
                F204(temp_r1, u16 *, 0x24) = t6;
                break;
            }
            void *tgt6 = GET204(0x2D);
            if (tgt6 != NULL && F204(tgt6, u16 *, 4) == spDC) {
                i32 tx6;
                i32 x6 = F204(arg0, i16 *, 0xA);
                i32 y6 = F204(arg0, i16 *, 0xE);
                tx6 = F204(tgt6, i16 *, 0xA);
                i32 ty6 = F204(tgt6, i16 *, 0xE);
                if (st6a->hit != 0) {
                    if (t6 == 0) {
                        if (ABS204(tx6 - x6) <= 0xF && ABS204(ty6 - y6) <= 0xF && (u8)F204(F204(tgt6, void **, 0x14), i32 (**)(void *), 0x44)(tgt6) != 0) {
                            F204(F204(tgt6, void **, 0x14), void (**)(void *), 0x80)(tgt6);
                        }
                        u32 r6 = func_080AB1C0(0xFB);
                        if (r6 < (u32) (0xFB - sub_0809B3A4(temp_r1))) {
                            actionD0.timer = func_080AB1C0(180); actionD0.mode = 0;
                            func_0809B580(temp_r1, &actionD0);
                            sub_080211F8(arg0, sub_08021278(arg0), DIR204);
                            break;
                        }
                        st6->hit = 0;
                        t6 = func_080AB1C0(0x1E) + 1;
                    }
                    st6->timer = t6;
                } else if (ABS204(tx6 - x6) > 0xF || ABS204(ty6 - y6) > 0xF) {
                    if (t6 == 0) {
                        { i32 d6 = DIR204; sub_080211F8(arg0, 2, func_080AB678(x6, y6, tx6, ty6, &bounds, d6)); }
                        t6 = func_080AB1C0(0x1E) + 1;
                    }
                    st6->timer = t6;
                } else {
                    func_0801FE58(arg0, 0xD2);
                    sub_080211F8(arg0, 0xB, DIR204);
                    st6->hit = 1;
                    F204(temp_r1, u16 *, 0x24) = 0x24;
                }
            } else {
                actionD4.timer = 180; actionD4.mode = 0;
                func_0809B580(temp_r1, &actionD4);
                sub_080211F8(arg0, sub_08021278(arg0), DIR204);
            }
            break;
        }
        }
    }
    if (((F204(arg0, i32 *, 0x18) != 0) || (F204(arg0, i32 *, 0x1C) != 0)) && ((spDC == 2) || (spDC == F204(*spD8, i32 (**)(void **), 0x14)(spD8)))) {
        if (F204(arg0, u8 *, 0x40) != 0) {
            var_r1_5 = 0;
        } else {
            var_r1_5 = &bounds;
        }
        sub_08020184(arg0, var_r1_5);
    }
    if ((F204(temp_r1, u32 *, 0x20) == 5) && (spE8 != NULL) && (F204(spE8, u16 *, 4) == spDC)) {
        F204(spE8, i32 *, 8) = (i32) F204(arg0, i32 *, 8);
        F204(spE8, i32 *, 0xC) = (i32) F204(arg0, i32 *, 0xC);
    }
}

}
}
#undef F204
