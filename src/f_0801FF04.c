#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct CamBounds
{
    i32 maxDown;  /* f0: how far the camera may scroll down (dy > 0) */
    i32 maxUp;    /* f4: how far up (dy < 0), negative */
    i32 maxLeft;  /* f8: how far left (dx < 0), negative */
    i32 maxRight; /* fC: how far right (dx > 0) */
    u8 pad[0x18];
    i32 limit;    /* refresh threshold for the per-direction bounds */
} CamBounds;

typedef struct CamState
{
    i32 pad0;
    i32 pad4;
    i32 x;
    i32 y;
    u8 pad10[8];
    i32 addX;
    i32 addY;
} CamState;

void func_080AB294(void *);
void func_080AB308(void *);
void func_080AB380(void *);
void func_080AB3FC(void *);

/* Clamp the camera's position to the scroll bounds: for each direction the
   camera moved, refresh that direction's limit if it went stale, then pull
   the position back so the scroll offset stays within maxUp/Down/Left/Right. */
void func_0801FF04(CamState *cam, CamBounds *bounds)
{
    i32 px = cam->x;
    i32 py = cam->y;
    i32 posX = px + cam->addX;
    i32 posY = py + cam->addY;

    if (bounds != NULL)
    {
        CamBounds *b = bounds;
        i32 baseX = px >> 16;
        i32 baseY = py >> 16;
        i32 dy = (posY >> 16) - baseY;
        i32 dx = (posX >> 16) - baseX;

        if (dy > 0)
        {
            i32 v = b->maxDown;
            i32 r;

            if (v > b->limit)
            {
                func_080AB294(b); /* refresh down bound */
                r = b->maxDown;
            }
            else
                r = v;

            if (dy > r)
            {
                v = b->maxDown;
                if (v > b->limit)
                {
                    func_080AB294(b);
                    r = b->maxDown;
                }
                else
                    r = v;
                posY = (baseY + r) << 16;
            }
        }
        if (dy < 0)
        {
            i32 v = b->maxUp;
            i32 r;

            if (v < -b->limit)
            {
                func_080AB308(b); /* refresh up bound */
                r = b->maxUp;
            }
            else
                r = v;

            if (dy < r)
            {
                v = b->maxUp;
                if (v < -b->limit)
                {
                    func_080AB308(b);
                    r = b->maxUp;
                }
                else
                    r = v;
                posY = (baseY + r) << 16;
            }
        }
        if (dx < 0)
        {
            i32 v = b->maxLeft;
            i32 r;

            if (v < -b->limit)
            {
                func_080AB380(b); /* refresh left bound */
                r = b->maxLeft;
            }
            else
                r = v;

            if (dx < r)
            {
                v = b->maxLeft;
                if (v < -b->limit)
                {
                    func_080AB380(b);
                    r = b->maxLeft;
                }
                else
                    r = v;
                posX = (baseX + r) << 16;
            }
        }
        if (dx > 0)
        {
            i32 v = b->maxRight;
            i32 r;

            if (v > b->limit)
            {
                func_080AB3FC(b); /* refresh right bound */
                r = b->maxRight;
            }
            else
                r = v;

            if (dx > r)
            {
                v = b->maxRight;
                if (v > b->limit)
                {
                    func_080AB3FC(b);
                    r = b->maxRight;
                }
                else
                    r = v;
                posX = (baseX + r) << 16;
            }
        }
    }
    cam->x = posX;
    cam->y = posY;
}
