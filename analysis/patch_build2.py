BASE='D:/Gba/recon/fomt_cn'
P=BASE+'/fomt_cn.lds'
t=open(P,encoding='utf-8',errors='replace').read()
old=('  .cn_fill_043a 0x0803F550 : { *(.cn_fill_043a) }\n'
     '  .cn_obj_W1    0x08050BDC : { */src/window.o(.text) }\n'
     '  .cn_fill_043b 0x08050BE8 : { *(.cn_fill_043b) }')
if old not in t:
    import re
    print('当前 lds 相关行:'); 
    for l in t.splitlines():
        if 'window' in l or 'cn_fill_043' in l: print(repr(l))
    raise SystemExit('未匹配')
new=('  .cn_fill_043a1 0x0803F550 : { *(.cn_fill_043a1) }\n'
     '  .cn_obj_WA    0x08050AE8 : { */src/window_a.o(.text) }\n'
     '  .cn_fill_043a2 0x08050B18 : { *(.cn_fill_043a2) }\n'
     '  .cn_obj_W1    0x08050BDC : { */src/window.o(.text) }\n'
     '  .cn_obj_WB    0x08050BE8 : { */src/window_b.o(.text) }\n'
     '  .cn_fill_043b 0x08050C24 : { *(.cn_fill_043b) }')
t=t.replace(old,new,1)
open(P,'w',encoding='utf-8').write(t)
print('lds ok')
M=BASE+'/Makefile'
mt=open(M,encoding='utf-8',errors='replace').read()
anchor='              $(BUILD)/src/window.o'
mt=mt.replace(anchor, anchor+' \\\n              $(BUILD)/src/window_a.o \\\n              $(BUILD)/src/window_b.o',1)
open(M,'w',encoding='utf-8').write(mt)
print('Makefile ok')