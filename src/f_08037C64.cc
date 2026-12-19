#include "prelude.h"
#include "entity_actor.hh"

// 0x08037C64  32 bytes -- GetBox override (14 x 9)
EC Box func_08037C64(AActorEntity const & self)
{
    return Box(self.x_q16 >> 16, self.y_q16 >> 16, 14, 9);
}