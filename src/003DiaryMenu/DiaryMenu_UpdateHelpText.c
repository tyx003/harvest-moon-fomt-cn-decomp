/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_UpdateHelpText func_08003F04
/*菜单帮助/说明文本选择器
它根据 *(u32*)(object+0x80) 处的菜单状态（0~5）选择一段说明文字，再调用 func_08050B54(object+0x10, label, 0, 0) 写入窗口文本（内部调用 func_080501B0）。各状态取到的说明文字如下：

state	取到的文本
0	object[0x84] != 0 ? "读日记" : "记日记"
1	存档槽：object[0x85] 是槽号，槽数据在 object + 0x98 + slot*0x80；如果该槽第一个字节为 0，就取 "没有存档、"，否则取该槽自身的文本
2	"操作````其１其２\n十字键```走路跑动\nＲ键````跑动走路"`
3	"决定在地图画面是否\n显示时钟、"
4	"决定在对话窗口?是否显示说话者的头像、"
5	"决定在对话窗口?是否显示说话者的名字、"*/
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_080E7BA0[], gUnk_080E7BAC[], gUnk_080E7BBC[], gUnk_080E7BD8[],
          gUnk_080E7C28[], gUnk_080E7C5C[], gUnk_080E7AE0[], gUnk_080E7CAC[];
EC void func_08050B54(void *, void *, i32, i32);

EC void DiaryMenu_UpdateHelpText(u8 *object)
{
    void *label = 0;

    switch (*(u32 *)(object + 0x80)) {
    case 0: {
        i32 byte = *(u8 *)(object + 0x84);
        label = gUnk_080E7BAC;
        if (byte != 0)
            label = gUnk_080E7BA0;
        break;
    }
    case 1: {
        u8 *p = (u8 *)((*(u8 *)(object + 0x85) << 7) + (u32)object);
        i32 flag;

        p += 0x98;
        flag = 0;
        if (*p == 0)
            flag = 1;
        if (flag == 0)
            label = (u8 *)((*(u8 *)(object + 0x85) << 7) + (u32)object + 0x98);
        else
            label = gUnk_080E7BBC;
        break;
    }
    case 2:
        label = gUnk_080E7BD8;
        break;
    case 3:
        label = gUnk_080E7C28;
        break;
    case 4:
        label = gUnk_080E7C5C;
        break;
    case 5:
        label = gUnk_080E7CAC;
        break;
    }
    func_08050B54(object + 0x10, label ? label : gUnk_080E7AE0, 0, 0);
}
