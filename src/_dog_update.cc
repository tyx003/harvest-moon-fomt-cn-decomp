// func_080204CC (Dog 每帧更新) 翻译草稿
// CN 地址 0x08020260，code_entities 对象内偏移 0x46C
#include "prelude.h"

#include "entity_actor.hh"
#include "dog.hh"

struct SearchArea
{
    /* +00 */ i32 x1, y1, x2, y2;
    /* +10 */ bool flag_10;
    /* +11 */ bool flag_11;
    /* +12 */ bool flag_12;
    /* +13 */ bool flag_13;
    /* +14 */ UnkMap map;
    /* +20 */ Box box;
    /* +28 */ i32 limit;
    /* +2C */ i32 w, h;
};

struct DogEnt : public AActorEntity
{
    DogEnt();

    /* +30 */ bool unk_30;
    /* +34 */ Dog * dog;
    /* +38 */ u32 unk_38;
    /* +3C */ i16 unk_3C;
    /* +3E */ i16 unk_3E;
    /* +40 */ bool unk_40;
};

EC void func_080200C4(DogEnt * self, u32 arg);
EC bool func_08020130(DogEnt * self);
EC void func_08020170(DogEnt * self, void * bounds);
EC void func_080211E4(DogEnt * self, u32 anim, u32 facing);
EC u32 func_08021264(DogEnt * self);
EC void func_080212C0(DogEnt * self);
EC void func_08020410(DogEnt * self, u32 arg);

EC u8 gUnk_080F0838[];
EC void func_080ABA90(SearchArea * area, Box const * box, u32 flag);
EC void * func_080ABC40(i32 a, i32 b, i32 c, i32 d, SearchArea * area, u32 facing);
EC void * func_080ABE58(i32 a, i32 b, i32 c, i32 d, SearchArea * area, u32 facing);
EC u32 func_080AB788(u32 max);
EC u32 func_080AB7A4(u32 a);
EC u32 func_080AB82C(u32 a, u32 b);
EC void func_080323C8(DogEnt * self);
EC void func_08038398(void * entity, u32 anim, u32 facing);
EC void func_08038374(void * entity, i32 x, i32 y, u32 anim, u32 facing);
EC void func_080AB85C(SearchArea * area);
EC void func_080AB8D0(SearchArea * area);
EC void func_080AB948(SearchArea * area);
EC void func_080AB9C4(SearchArea * area);

#define VF40(go, arg) ((void * (*)(GameObject *, u32))(*(void ***)(go))[0x40 / 4])((go), (arg))
#define VF14(go) ((u32 (*)(GameObject *))(*(void ***)(go))[0x14 / 4])(go)

static inline i32 iabs(i32 v)
{
    return v < 0 ? -v : v;
}

static inline void InitArea(SearchArea * area, UnkMap const & map, Box const & box, i32 w, i32 h)
{
    area->x1 = 0x21;
    area->y1 = -0x21;
    area->x2 = -0x21;
    area->y2 = 0x21;
    area->map = map;
    area->box = box;
    area->limit = 0x20;
    area->w = w;
    area->h = h;
}

EC void func_080204CC(DogEnt * self)
{
    GameObject * game_object = self->game_object;
    Dog * dog = self->dog;
    u32 growth = dog->GetGrowthStage();
    i32 map_id = self->location_map;
    UnkMap map = game_object->vfunc_34(map_id);
    SearchArea area;
    SearchArea tmpl;
    Box b0 = self->GetBox();
    bool wide = false;
    u32 in_map = map_id <= 8;
    wide = in_map && growth == 1;
    i32 w;
    i32 h;
    i32 prev_x, prev_y, tmp;
    i32 vx, vy;
    i32 nx, ny;

    if (wide)
        w = b0.x2 - b0.x1 + 0x10;
    else
        w = 0;

    if (wide)
        h = b0.y2 - b0.y1 + 0x10;
    else
        h = 0;

    InitArea(&area, map, b0, w, h);

    void * e0 = VF40(game_object, 0);
    void * found = 0;
    bool * flag = &self->unk_40;
    void * e1 = VF40(game_object, 0x4A);

    bool carried = *flag && self->unk_24 == 0;

    if (!carried)
        goto L_080206EE;

    // 0x5C8: carried branch
    *(u8 *)flag = (u8)(u32)found;

    self->x_q16 = self->unk_3C << 16;
    self->y_q16 = self->unk_3E << 16;

    b0 = self->GetBox();
    InitArea(&tmpl, map, b0, b0.x2 - b0.x1 + 0x10, b0.y2 - b0.y1 + 0x10);
    area = tmpl;

    if (e0 != 0 && *(u16 *)((char *)e0 + 4) == map_id)
    {
        Box box = ((AEntity *)e0)->GetBox();
        func_080ABA90(&area, &box, 1);
    }

    if (e1 != 0 && *(u16 *)((char *)e1 + 4) == map_id)
    {
        Box box = ((AEntity *)e1)->GetBox();
        func_080ABA90(&area, &box, 0);
    }

    func_080211E4(self, func_08021264(self), self->facing);

    if (dog->unk_20 != 5)
        goto L_080210A0;

    if (found == 0)
    {
        found = VF40(game_object, 0x4B);
        if (found == 0)
            goto L_080210A0;
    }

    if (*(u16 *)((char *)found + 4) != map_id)
        goto L_080210A0;

    func_08038398(found, self->anim_id, self->facing);
    goto L_080210A0;

L_080206EE:
    // 0x6EE: not carried
    if (e0 != 0 && *(u16 *)((char *)e0 + 4) == map_id)
    {
        Box box = ((AEntity *)e0)->GetBox();
        func_080ABA90(&area, &box, 1);
    }

    if (e1 != 0 && *(u16 *)((char *)e1 + 4) == map_id)
    {
        Box box = ((AEntity *)e1)->GetBox();
        func_080ABA90(&area, &box, 0);
    }

    if (*flag)
        goto L_0802089A;

    if (growth != 1)
        goto L_0802089A;

    // 0x748: pre-move
    prev_x = *(i16 *)((char *)self + 0x0A);
    prev_y = *(i16 *)((char *)self + 0x0E);
    vx = self->x_speed_q16;
    vy = self->y_speed_q16;
    nx = prev_x;
    ny = prev_y;

    if (vy > 0)
    {
        i32 v;
        if (area.x1 > area.limit)
        {
            func_080AB85C(&area);
            v = area.x1;
        }
        else
        {
            v = area.x1;
        }
        if (v == 0)
        {
            if (area.x1 > area.limit)
                func_080AB85C(&area);
            if (area.flag_10)
                ny += h;
        }
    }

    if (vy < 0)
    {
        i32 v;
        if (area.y1 < -area.limit)
        {
            func_080AB8D0(&area);
            v = area.y1;
        }
        else
        {
            v = area.y1;
        }
        if (v == 0)
        {
            if (area.y1 < -area.limit)
                func_080AB8D0(&area);
            if (area.flag_11)
                ny -= h;
        }
    }

    if (vx < 0)
    {
        i32 v;
        if (area.x2 < -area.limit)
        {
            func_080AB948(&area);
            v = area.x2;
        }
        else
        {
            v = area.x2;
        }
        if (v == 0)
        {
            if (area.x2 < -area.limit)
                func_080AB948(&area);
            if (area.flag_12)
                nx -= w;
        }
    }

    if (vx > 0)
    {
        i32 v;
        if (area.y2 > area.limit)
        {
            func_080AB9C4(&area);
            v = area.y2;
        }
        else
        {
            v = area.y2;
        }
        if (v == 0)
        {
            if (area.y2 > area.limit)
                func_080AB9C4(&area);
            if (area.flag_13)
                nx += w;
        }
    }

    if (nx == prev_x && ny == prev_y)
        goto L_0802089A;

    self->unk_3C = nx;
    self->unk_3E = ny;
    *(u8 *)flag = 1;
    func_080211E4(self, 0xC, self->facing);

    if (dog->unk_20 != 5)
        goto L_0802089A;

    if (found == 0)
    {
        found = VF40(game_object, 0x4B);
        if (found == 0)
            goto L_0802089A;
    }

    if (*(u16 *)((char *)found + 4) != map_id)
        goto L_0802089A;

    func_08038398(found, self->anim_id, self->facing);
    goto L_0802089A;

L_0802089A:
    if (dog->unk_20 > 6)
        goto L_080210A0;

    switch (dog->unk_20)
    {
    case 0:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 v = u->a.unk_00;

        if (v != 0)
        {
            bool hit = false;
            i32 vx = self->x_speed_q16;
            i32 vy = self->y_speed_q16;

            if (vx < 0)
            {
                if (area.x2 < -area.limit)
                    func_080AB948(&area);
                if (area.x2 > -0x10)
                    hit = true;
            }
            if (vx > 0)
            {
                if (area.y2 > area.limit)
                    func_080AB9C4(&area);
                if (area.y2 > 0xF)
                    hit = true;
            }
            if (vy < 0)
            {
                if (area.y1 < -area.limit)
                    func_080AB8D0(&area);
                if (area.y1 > -0x10)
                    hit = true;
            }
            if (vy > 0)
            {
                if (area.x1 > area.limit)
                    func_080AB85C(&area);
                if (area.x1 > 0xF)
                    hit = true;
            }

            if (hit)
                v = 0;
            else
                v--;
        }
        else if (!*flag && func_08020130(self))
        {
            if (dog->GetGrowthStage() == 1)
            {
                void * e = VF40(game_object, 0x2D);

                if (e != 0 && *(u16 *)((char *)e + 4) == map_id)
                {
                    UnkBarnAnimal2C p;

                    func_080200C4(self, 0xA9);
                    p.unk_00 = 0;
                    p.unk_02 = 0;
                    dog->method_0809BB9C(&p);
                    goto L_08020FD6;
                }
            }

            {
                u8 * info = (u8 *)VF40(game_object, 0xA2);
                u32 idx = (info[0xA] << 27) >> 27;
                u32 k = ((idx - 6) <= 0xE) ? 0 : 1;
                u32 g = dog->GetGrowthStage();
                u8 * base = &gUnk_080F0838[g * 0x34 + k * 0x68];
                i32 r = func_080AB82C((u32)base, 0xD);
                u8 * entry = base + r * 4;
                i32 delay = entry[1] * 0x3C + func_080AB788(entry[2] * 0x3C);
                u32 facing = self->facing;
                u32 rnd = func_080AB788(4);

                if (rnd != 0 && rnd != 3)
                    facing = func_080AB7A4(facing);

                u->a.unk_02 = (u8)r;
                func_080211E4(self, r, facing);
                v = (u16)delay;
            }
        }

        u->a.unk_00 = v;
        goto L_080210A0;
    }
    case 1:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 t0 = u->a.unk_00;
        i32 t2 = *(u16 *)((char *)u + 2);

        if (t0)
            t0--;
        if (t2)
            t2--;

        if (*flag)
        {
            u->a.unk_00 = t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }

        if (t0 == 0 || e0 == 0 || *(u16 *)((char *)e0 + 4) != map_id)
            goto L_case1_param;

        {
            i32 sx = *(i16 *)((char *)self + 0xA);
            i32 sy = *(i16 *)((char *)self + 0xE);
            i32 ex = *(i16 *)((char *)e0 + 0xA);
            i32 ey = *(i16 *)((char *)e0 + 0xE);

            if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
                goto L_case1_param;

            if (t2 != 0)
            {
                if (iabs(*(i16 *)((char *)u + 4) - sx) > 0xF)
                    goto L_case1_store;
                if (iabs(*(i16 *)((char *)u + 6) - sy) > 0xF)
                    goto L_case1_store;
            }

            {
                u32 facing = self->facing;
                u32 ret = (u32)func_080ABC40(sx, sy, ex, ey, &area, facing);

                func_080211E4(self, 2, ret);
                t2 = (i32)func_080AB788(0x1E) + 1;
                *(u16 *)((char *)u + 4) = (u16)ex;
                *(u16 *)((char *)u + 6) = (u16)ey;
            }

        L_case1_store:
            u->a.unk_00 = t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }

    L_case1_param:
        {
            UnkBarnAnimal2C p;

            p.unk_00 = 0xB4;
            p.unk_02 = 0;
            dog->method_0809BB48(&p);
        }
        goto L_08020FD6;
    }
    case 2:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 t0 = u->a.unk_00;
        u8 t2 = u->a.unk_02 & 0x7F;
        u8 t3 = u->a.unk_03;

        if (t0)
            t0--;
        if (t2)
            t2--;
        if (t3)
            t3--;

        if (*flag)
        {
            u->a.unk_00 = t0;
            goto L_case2_bits;
        }

        if (t0 == 0)
            goto L_case2_param;

        {
            void * e;

            if (u->a.unk_02 & 0x80)
                e = VF40(game_object, 0x2D);
            else
                e = e0;

            if (e == 0 || *(u16 *)((char *)e + 4) != map_id)
                goto L_case2_param;

            if (t3 == 0)
            {
                i32 sx = *(i16 *)((char *)self + 0xA);
                i32 sy = *(i16 *)((char *)self + 0xE);
                i32 ex = *(i16 *)((char *)e + 0xA);
                i32 ey = *(i16 *)((char *)e + 0xE);
                u32 facing = self->facing;
                u32 ret = (u32)func_080ABE58(sx, sy, ex, ey, &area, facing);

                func_080211E4(self, 2, ret);
                t3 = (u8)(func_080AB788(0x1E) + 1);
            }

            u->a.unk_00 = t0;
        }

    L_case2_bits:
        u->a.unk_02 = (u8)((u->a.unk_02 & 0x80) | t2);
        u->a.unk_03 = t3;
        goto L_080210A0;

    L_case2_param:
        {
            UnkBarnAnimal2C p;

            func_080323C8(self);
            p.unk_00 = 0xB4;
            p.unk_02 = 0;
            dog->method_0809BB48(&p);
        }
        goto L_08020FD6;
    }
    case 3:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 t0 = u->a.unk_00;
        i32 t2 = *(u16 *)((char *)u + 2);

        if (t0)
            t0--;
        if (t2)
            t2--;

        if (*flag)
        {
            u->a.unk_00 = t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }

        if (t0 == 0)
            goto L_case3_param;

        found = VF40(game_object, 0x4B);

        if (found == 0 || *(u16 *)((char *)found + 4) != map_id)
            goto L_case3_null;

        {
            i32 sx = *(i16 *)((char *)self + 0xA);
            i32 sy = *(i16 *)((char *)self + 0xE);
            i32 ex = *(i16 *)((char *)found + 0xA);
            i32 ey = *(i16 *)((char *)found + 0xE);

            if (iabs(ex - sx) <= 7 && iabs(ey - sy) <= 7)
                goto L_case3_close;

            if (t2 != 0)
            {
                if (iabs(*(i16 *)((char *)u + 4) - sx) > 7)
                    goto L_case3_store;
                if (iabs(*(i16 *)((char *)u + 6) - sy) > 7)
                    goto L_case3_store;
            }

            {
                u32 facing = self->facing;
                u32 ret = (u32)func_080ABC40(sx, sy, ex, ey, &area, facing);

                func_080211E4(self, 2, ret);
                t2 = (i32)func_080AB788(0x1E) + 1;
                *(u16 *)((char *)u + 4) = (u16)ex;
                *(u16 *)((char *)u + 6) = (u16)ey;
            }

        L_case3_store:
            u->a.unk_00 = t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;

        L_case3_close:
            {
                UnkBarnAnimal2C p;

                p.unk_00 = (u16)func_080AB788(0x78);
                dog->method_0809BB80(&p);
            }
            goto L_08020FD6;
        }

    L_case3_null:
        if (t2 != 0)
        {
            u->a.unk_00 = (u16)t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }

        func_080200C4(self, 0xAA);

    L_case3_param:
        {
            UnkBarnAnimal2C p;

            p.unk_00 = 0xB4;
            p.unk_02 = 0;
            dog->method_0809BB48(&p);
        }
        goto L_08020FD6;

    }
    case 4:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 t0;

        found = VF40(game_object, 0x4B);
        t0 = u->a.unk_00;
        if (t0)
            t0--;

        if (found == 0 || *(u16 *)((char *)found + 4) != map_id)
            goto L_case4_param;

        if (t0 != 0)
            goto L_case4_store;

        func_080200C4(self, 0xA9);

        {
            UnkBarnAnimal2C_x2 p;
            u32 aff = dog->GetAffection();
            u32 v = (aff * 15 * 64) / 0xFB + 0x1E0;

            *(u32 *)&p = (u16)v;
            dog->method_0809BB8C(&p);
        }

        func_080211E4(self, func_08021264(self), self->facing);
        func_08038374(found, self->x_q16, self->y_q16, self->anim_id, self->facing);
        goto L_080210A0;

    L_case4_store:
        u->a.unk_00 = (u16)t0;
        goto L_080210A0;

    L_case4_param:
        {
            UnkBarnAnimal2C p;

            func_080200C4(self, 0xAA);
            p.unk_00 = 0xB4;
            p.unk_02 = 0;
            dog->method_0809BB48(&p);
        }
        goto L_08020FD6;
    }
    case 5:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 t0;
        i32 t2;

        found = VF40(game_object, 0x4B);

        t0 = u->a.unk_00;
        if (t0)
            t0--;
        t2 = *(u16 *)((char *)u + 2);
        if (t2)
            t2--;

        if (*flag)
        {
            u->a.unk_00 = t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }

        if (found == 0 || *(u16 *)((char *)found + 4) != map_id)
            goto L_case5_null;

        if (t0 == 0 || e0 == 0 || *(u16 *)((char *)e0 + 4) != map_id)
            goto L_case5_param;

        {
            i32 sx = *(i16 *)((char *)self + 0xA);
            i32 sy = *(i16 *)((char *)self + 0xE);
            i32 ex = *(i16 *)((char *)e0 + 0xA);
            i32 ey = *(i16 *)((char *)e0 + 0xE);

            if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
                goto L_case5_close;

            if (t2 != 0)
            {
                if (iabs(*(i16 *)((char *)u + 4) - sx) > 0xF)
                    goto L_case5_store;
                if (iabs(*(i16 *)((char *)u + 6) - sy) > 0xF)
                    goto L_case5_store;
            }

            {
                u32 facing = self->facing;
                u32 ret = (u32)func_080ABC40(sx, sy, ex, ey, &area, facing);

                func_080211E4(self, 2, ret);
                func_08038398(found, self->anim_id, self->facing);
                t2 = (i32)func_080AB788(0x1E) + 1;
                *(u16 *)((char *)u + 4) = (u16)ex;
                *(u16 *)((char *)u + 6) = (u16)ey;
            }

        L_case5_store:
            u->a.unk_00 = t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;

        L_case5_close:
            func_080200C4(self, 0xA9);
            goto L_case5_param;
        }

    L_case5_null:
        if (t2 != 0)
        {
            u->a.unk_00 = (u16)t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }

        func_080200C4(self, 0xAA);

    L_case5_param:
        {
            UnkBarnAnimal2C p;

            func_080212C0(self);
            p.unk_00 = 0xB4;
            p.unk_02 = 0;
            dog->method_0809BB48(&p);
        }
        goto L_08020FD6;

    }
    case 6:
    {
        UnkBarnAnimal2C_x2 * u = &dog->unk_24;
        i32 t0 = u->a.unk_00;

        if (t0)
            t0--;

        if (*flag)
        {
            u->a.unk_00 = t0;
            goto L_080210A0;
        }

        found = VF40(game_object, 0x2D);

        if (found == 0 || *(u16 *)((char *)found + 4) != map_id)
            goto L_case6_param;

        {
            i32 sx = *(i16 *)((char *)self + 0xA);
            i32 sy = *(i16 *)((char *)self + 0xE);
            i32 ex = *(i16 *)((char *)found + 0xA);
            i32 ey = *(i16 *)((char *)found + 0xE);

            if (u->a.unk_02 != 0)
            {
                if (t0 != 0)
                    goto L_case6_store;

                if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
                {
                    void ** vt = *(void ***)((char *)found + 0x14);

                    if (((bool (*)(void *))vt[0x44 / 4])(found))
                    {
                        vt = *(void ***)((char *)found + 0x14);
                        ((void (*)(void *))vt[0x80 / 4])(found);
                    }
                }

                {
                    u32 r = func_080AB788(0xFB);
                    u32 adeq = dog->GetAdequacy();

                    if (r < 0xFB - adeq)
                    {
                        UnkBarnAnimal2C p;

                        p.unk_00 = (u16)func_080AB788(0xB4);
                        p.unk_02 = 0;
                        dog->method_0809BB48(&p);
                        goto L_08020FD6;
                    }
                }

                u->a.unk_02 = 0;
                t0 = (u16)(func_080AB788(0x1E) + 1);
                u->a.unk_00 = t0;
                goto L_080210A0;
            }

            if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)
                goto L_case6_close;

        L_case6_mid:
            if (t0 != 0)
                goto L_case6_store;

            {
                u32 facing = self->facing;
                u32 ret = (u32)func_080ABC40(sx, sy, ex, ey, &area, facing);

                func_080211E4(self, 2, ret);
                t0 = (u16)(func_080AB788(0x1E) + 1);
            }

        L_case6_store:
            u->a.unk_00 = t0;
            goto L_080210A0;

        L_case6_close:
            func_080200C4(self, 0xD2);
            func_080211E4(self, 0xB, self->facing);
            u->a.unk_02 = 1;
            u->a.unk_00 = 0x24;
            goto L_080210A0;
        }

    L_case6_param:
        {
            UnkBarnAnimal2C p;

            p.unk_00 = 0xB4;
            p.unk_02 = 0;
            dog->method_0809BB48(&p);
        }
        goto L_08020FD6;
    }
    }

L_08020FD6:
    func_080211E4(self, func_08021264(self), self->facing);
    goto L_080210A0;

L_080210A0:
    if (self->x_speed_q16 != 0 || self->y_speed_q16 != 0)
    {
        if (map_id == 2 || VF14(game_object) == map_id)
        {
            func_08020170(self, *flag ? 0 : &area);
        }
    }

    if (dog->unk_20 == 5 && found != 0 && *(u16 *)((char *)found + 4) == map_id)
    {
        *(i32 *)((char *)found + 8) = self->x_q16;
        *(i32 *)((char *)found + 0xC) = self->y_q16;
    }
}