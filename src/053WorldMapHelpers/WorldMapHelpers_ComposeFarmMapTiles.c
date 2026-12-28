#define WorldMapHelpers_BlitIndexedBitmap32 BlitIndexedBitmap32
#define WorldMapHelpers_ComposeFarmMapTiles func_08016F8C
#include "prelude.h"

typedef struct
{
  u32 flag : 1;
  u32 rest : 31;
} TileFlag;
typedef struct
{
  u8 pad[24];
  u32 tiles;
  u32 indices;
  u16 width;
  u16 height;
} FarmMapLayout;
FarmMapLayout *GetMapHeader(u32);
u32 D_0800A084(void *); /* FieldPlotHasCrop: true when a plot holds a growing crop */
u32 D_0800BEF4(void *);
i32 D_0800CE44(void *);
i32 D_0800C540(void *);
void WorldMapHelpers_BlitIndexedBitmap32(u32 *, u16, void *, i32, u32);
extern u8 D_08106984[]; /* house graphics: normal / alternate palette */
extern u8 D_0810699C[];
extern u8 D_081069B4[];
extern u8 D_081069CC[];
extern u8 D_081069E4[];
extern u8 D_081069FC[];
extern u8 D_08106A14[]; /* second building graphics */
extern u8 D_08106A2C[];
extern u8 D_08106A44[];
extern u8 D_08106A5C[];
extern u8 D_08106A74[]; /* coop upgrade graphics */
extern u8 D_08106A8C[];
extern u8 D_08106AA4[];
extern u8 D_08106ABC[];
/* Compose the farm map tile array: copy the base map, flag cropped field plots,
 * then stamp the selected house, second building and coop bitmaps onto it. */
void WorldMapHelpers_ComposeFarmMapTiles(u32 *out, u8 *object, u8 variant)
{
  FarmMapLayout *map;
  u32 totalTiles;
  u32 i;
  u32 row;
  u32 col;
  u16 width;
  u32 *dst;
  u8 *plotBase;
  u8 *plot;
  u8 *topTile;
  u8 *bottomTile;
  u32 x;
  u32 y;
  u32 tileIndex;
  u32 hasCrop;
  u32 nextRow;
  void *buildingBitmap;
  map = GetMapHeader(variant != 0);
  width = map->width;
  {
    u16 height = map->height;
    i = 0;
    totalTiles = width * height;
  }
  if (i < totalTiles)
  {
    dst = out;
    do
    {
      *(dst++) = ((u32 *) map->tiles)[((u8 *) map->indices)[i]];
      i++;
    }
    while (i < totalTiles);
  }
  row = 0;
  plotBase = object + 0x9c8;
  do
  {
    y = (row * 2) + 22;
    col = 0;
    nextRow = row + 1;
    x = 34;
    plot = (u8 *) ((row * 172) + ((u32) plotBase));
    do
    {
      tileIndex = x + (y * width);
      hasCrop = D_0800A084(plot);
      topTile = (u8 *) ((tileIndex * 4) + ((u32) out));
      tileIndex += width;
      bottomTile = (u8 *) ((tileIndex * 4) + ((u32) out));
      {u32 m = 1; i32 k = -2; m &= hasCrop; bottomTile[4] = (bottomTile[4] & k) | m; bottomTile[0] = (bottomTile[0] & k) | m; topTile[4] = (topTile[4] & k) | m; topTile[0] = (topTile[0] & k) | m;}
      x += 2;
      plot += 4;
      col++;
    }
    while (col <= 42);
    row = nextRow;
  }
  while (row <= 24);
  switch (D_0800BEF4(object + 0x1e0))
  {
    case 0:
      buildingBitmap = D_08106984;
      if (variant)
    {
      buildingBitmap = D_0810699C;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 26, 3);
      break;

    case 1:
      buildingBitmap = D_081069B4;
      if (variant)
    {
      buildingBitmap = D_081069CC;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 18, 3);
      break;

    case 2:
      buildingBitmap = D_081069E4;
      if (variant)
    {
      buildingBitmap = D_081069FC;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 10, 2);
      break;

  }

  switch (D_0800CE44(object + 0x5dc))
  {
    case 0:
      buildingBitmap = D_08106A14;
      if (variant)
    {
      buildingBitmap = D_08106A2C;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 58, 2);
      break;

    case 1:
      buildingBitmap = D_08106A44;
      if (variant)
    {
      buildingBitmap = D_08106A5C;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 58, 2);
      break;

  }

  switch (D_0800C540(object + 0x3fc))
  {
    case 0:
      buildingBitmap = D_08106A74;
      if (variant)
    {
      buildingBitmap = D_08106A8C;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 14, 52);
      break;

    case 1:
      buildingBitmap = D_08106AA4;
      if (variant)
    {
      buildingBitmap = D_08106ABC;
    }
      WorldMapHelpers_BlitIndexedBitmap32(out, width, buildingBitmap, 14, 52);
      break;

  }

}
