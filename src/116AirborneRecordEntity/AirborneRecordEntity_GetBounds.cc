#define AirborneRecordEntity_GetBounds func_080380E0
#include "prelude.h"
#include "entity_actor.hh"

// 0x080380E0  32 bytes -- GetBox override (8 x 8)
EC Box AirborneRecordEntity_GetBounds(AActorEntity const & self)
{
    return Box(self.x_q16 >> 16, self.y_q16 >> 16, 8, 8);
}