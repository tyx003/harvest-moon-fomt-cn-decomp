#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Link-cable transfer protocol state at 0x0300041C: `kind` selects the role
 * (0 none, 1 handshake, 2/4 one side, 3 the receiving side), `phase` the
 * protocol stage.  Packet layout: byte0 command, byte1 sequence, bytes2-3 a
 * u16 payload.  Commands: 0x41/0x42 = hello carrying the transfer length,
 * 0x43 = length ack, 0x44 = data chunk (sequence number, two payload bytes
 * stored into data[]), 0x45 = checksum, 0x46 = checksum ack.
 * D_04000154 is the SIO transmit register (SendD), D_04000158 gets 0x30 on
 * connect; D_03000420 is the link buffer whose word +8 is compared in
 * handshake and word +0x184 counts received chunks.  Returns 0 to continue,
 * 1 handshake mismatch, 3 checksum mismatch, 4 length mismatch, 5/6/7/8
 * protocol errors, 9 unknown kind. */
typedef struct SerialStateD
{
  volatile u32 kind;
  u32 phase;
  volatile u32 index;
  u32 unknown;
  u8 *data;
  u32 unk14;
  u32 length;
  u16 checksum;
} SerialStateD;
extern SerialStateD *D_0300041C;
extern u8 *D_03000420;
extern volatile u32 D_04000154;
extern volatile u16 D_04000158;
void func_080D02F8(void);
/* Queue a reply packet: command in byte0, zero payload, then advance the
 * protocol phase. */
inline static void SendD(SerialStateD *s, u8 *reply, u8 cmd)
{
  u8 zero;
  zero = 0;
  reply[0] = cmd;
  reply[1] = zero;
  reply[2] = zero;
  reply[3] = zero;
  D_04000154 = *((u32 *) reply);
  s->phase++;
}

i32 func_080D0010(u8 *packet)
{
  SerialStateD *s;
  SerialStateD *d;
  u8 reply[8];
  u8 *new_var;
  u8 *dst;
  u32 payload;
  d = D_0300041C;
  switch (d->kind)
  {
    case 0:
      return 0;

    case 1:
      switch (D_0300041C->phase)
    {
      case 0:

      case 1:
        break;

      case 2:
        if ((*((u32 *) packet)) != (*((u32 *) (D_03000420 + 8))))
      {
        return 1;
      }
        D_04000158 = 0x30;
        func_080D02F8();
        break;

    }

      break;

    case 2:

    case 4:
      s = D_0300041C;
      switch (s->phase)
    {
      case 0:
        if (packet[0] == 0x42)
      {
        payload = packet[2] | (packet[3] << 8);
        if (payload != s->length)
        {
          return 4;
        }
        SendD(s, reply, 0x43);
      }
      else
        if (packet[0] == 0x41)
      {
        return 5;
      }
        break;

      case 1:
        return 7;

      case 2:
        if (packet[0] != 0x46)
      {
        return 7;
      }
        func_080D02F8();
        break;

    }

      break;

    case 3:
      s = D_0300041C;
      switch (s->phase)
    {
      case 0:
        if (packet[0] == 0x41)
      {
        payload = packet[2] | (packet[3] << 8);
        if (payload != s->length)
        {
          return 4;
        }
        SendD(s, reply, 0x43);
      }
      else
        if (packet[0] == 0x42)
      {
        return 6;
      }
        break;

      case 1:
        if (s->index < s->length)
        {
          if ((packet[0] != 0x44) || (packet[1] != (s->index & 255)))
          {
            goto invalid;
          }
          dst = (u8 *) ((s->index * 2) + ((u32) s->data));
          dst[0] = packet[2];
          dst[1] = packet[3];
        {
          /* reload the state pointer through the global (codegen): */
          d = D_0300041C;
          new_var = (u8 *) ((d->index * 2) + ((u32) d->data));
          dst = new_var;
          payload = dst[0] | (dst[1] << 8);
          d->checksum += payload;
          d->index++;
        }
        (*((u32 *) (D_03000420 + 0x184)))++;
      }
      else
      {
        if (packet[0] != 0x45)
        {
          goto invalid;
        }
        payload = packet[2] | (packet[3] << 8);
        if (s->checksum != payload)
        {
          return 3;
        }
        SendD(s, reply, 0x46);
      }
        break;

      case 2:
        goto invalid;

    }

      break;
      invalid:
    return 8;


    default:
      return 9;

  }

  return 0;
}
