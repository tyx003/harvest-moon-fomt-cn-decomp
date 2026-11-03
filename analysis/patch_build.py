import re
BASE='D:/Gba/recon/fomt_cn'
# 1) lds
P=BASE+'/fomt_cn.lds'
txt=open(P,encoding='utf-8',errors='replace').read()
old='.cn_fill_043 0x0803F550 : { *(.cn_fill_043) }'
assert old in txt, 'lds 未找到目标行'
new=('.cn_fill_043a 0x0803F550 : { *(.cn_fill_043a) }\n'
     '  .cn_obj_W1    0x08050BDC : { */src/window.o(.text) }\n'
     '  .cn_fill_043b 0x08050BE8 : { *(.cn_fill_043b) }')
txt=txt.replace(old,new,1)
open(P,'w',encoding='utf-8').write(txt)
print('lds 已更新')
# 2) Makefile
M=BASE+'/Makefile'
mt=open(M,encoding='utf-8',errors='replace').read()
anchor='              $(BUILD)/src/tool_chest.o'
assert anchor in mt, 'Makefile 未找到 EXTRA_OBJS 结尾'
mt=mt.replace(anchor, anchor+' \\\n              $(BUILD)/src/window.o',1)
open(M,'w',encoding='utf-8').write(mt)
print('Makefile 已更新')