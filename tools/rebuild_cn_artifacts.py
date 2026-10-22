#!/usr/bin/env python3
"""从 ROM + 上游源码重新生成汉化版专用的构建产物。

仓库里的 `recon/fomt_cn/cn_obj/*.o` 和 `recon/fomt_cn/cn_src/*.s`
是**生成物**，不是手写源码：

  - 它们由「Stan 源码编译出的对象」+「汉化 ROM 里的地址/字节」合成而来；
  - 合成需要 ROM，所以不能只靠 `make` 重现。

如果怀疑仓库里的二进制和当前源码/ROM 不匹配，跑一遍本脚本即可重建。

前提（见 README「如何搭建环境」）：
  <ROOT>/HMCN.gba              汉化版 ROM
  <ROOT>/ref/fomt/             上游工程（含 baserom.gba 与 agbcc 工具链）
  <ROOT>/analysis/*.py         分析脚本

用法：
  python tools/rebuild_cn_artifacts.py            # 重建全部
  python tools/rebuild_cn_artifacts.py item field # 只重建指定项

注意：脚本会临时改动 ref/fomt 里的源文件/对象（用汉化版 .def、汉化版 .cc），
      结束后会**自动还原**，不会破坏美版构建。
"""
import os
import shutil
import subprocess
import sys
import time

ROOT = os.environ.get('FOMT_CN_ROOT', r'D:\Gba')
STAN = os.path.join(ROOT, 'ref', 'fomt')
ANA = os.path.join(ROOT, 'analysis')
CNTREE = os.path.join(ROOT, 'recon', 'fomt_cn')
CNSRC = os.path.join(CNTREE, 'cn_src')
CNOBJ = os.path.join(CNTREE, 'cn_obj')
PY = sys.executable
MAKE = r'C:\msys64\usr\bin\make.exe'

ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\msys64\ucrt64\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')

ITEMS = {
    'main':                    ('asm/main.o',                   'obj'),
    'interrupt':               ('asm/interrupt.o',              'obj'),
    'sram_proxy_2':            ('asm/sram_proxy_2.o',           'obj'),
    'scene':                   ('src/scene.o',                  'asm_v1'),
    'hardware':                ('asm/hardware.o',               'obj'),
    'field':                   ('src/field.o',                  'cncc'),
    'item':                    ('src/item.o',                   'asm_v1_cndef'),
    'code_0800E2E4':           ('src/code_0800E2E4.o',          'obj_cncxx'),
    'game_scene':              ('asm/game_scene.o',             'obj'),
    'code_entities':           ('asm/code_entities.o',          'obj'),
    'code_entities_080320DC':  ('asm/code_entities_080320DC.o', 'obj'),
    'code_entities_08034CEC':  ('asm/code_entities_08034CEC.o', 'obj'),
    'script_engine':           ('src/script_engine.o',          'obj'),
    'code_actor_0809BFE8':     ('asm/code_actor_0809BFE8.o',    'obj'),
    'm4a_1':                   ('src/m4a_1.o',                  'obj'),
    'm4a':                     ('src/m4a.o',                    'obj'),
    'libgcc_call_via':         ('libgcc:_call_via_rX.o',        'libgcc'),
}


def run(cmd, cwd=ROOT, check=True):
    r = subprocess.run(cmd, cwd=cwd, env=ENV, capture_output=True, text=True)
    if check and r.returncode:
        print((r.stdout + r.stderr)[-600:])
        raise SystemExit('命令失败：%s' % ' '.join(cmd))
    return r


def build(obj, extra=None):
    run([MAKE] + (extra or []) + [os.path.join('build', obj)], cwd=STAN)


def with_saved(path):
    """上下文管理器：临时改文件，结束后还原"""
    class _S:
        def __enter__(self):
            self.bak = path + '.rebuild_bak'
            if os.path.exists(path):
                shutil.copyfile(path, self.bak)
            return path

        def __exit__(self, *a):
            if os.path.exists(self.bak):
                shutil.copyfile(self.bak, path)
                os.remove(self.bak)
    return _S()


def gen(name, obj, how):
    dst_s = os.path.join(CNSRC, name + '_cn.s')
    dst_o = os.path.join(CNOBJ, name + '_cn.o')

    if how == 'libgcc':
        tmp = os.path.join(CNOBJ, '_ar_tmp')
        os.makedirs(tmp, exist_ok=True)
        run(['ar', 'x', os.path.join(STAN, 'tools', 'agbcc', 'lib', 'libgcc.a'),
             '_call_via_rX.o'], cwd=tmp)
        shutil.copyfile(os.path.join(tmp, '_call_via_rX.o'), dst_o)
        shutil.rmtree(tmp, ignore_errors=True)
        return 'ok'

    if how == 'asm_v1_cndef':
        # item.cc 要用汉化版 .def 编译（字符串/数组步长来自汉化 ROM）
        run([PY, os.path.join(ANA, 'gen_cn_item_defs.py')])
        cppflags = ('-I "tools/agbcc/include" -I "tools/libagbc++" -I "tools/librt" '
                    '-I "tools/libc" -I "tools/libsix/include" '
                    '-iquote "%s" -iquote . -iquote include -Wno-trigraphs -fno-exceptions'
                    % os.path.join(CNTREE, 'defs').replace('\\', '/'))
        run([MAKE, '-B', 'build/src/item.o', 'CPPFLAGS=' + cppflags], cwd=STAN)
        run([PY, os.path.join(ANA, 'fix_item_lc.py'),
             os.path.join(STAN, 'build', 'src', 'item.s'),
             os.path.join(ROOT, 'HMCN.gba'), '0xE8AB4', dst_s])
        # 还原：用默认 flags 重新编译，保证美版构建不被污染
        run([MAKE, '-B', 'build/src/item.o'], cwd=STAN)
        return 'wrote ' + dst_s

    if how == 'cncc':
        base = 'field.cc' if name == 'field' else name + '.cc'
        src_cc = os.path.join(CNTREE, 'cn_cxx', base)
        dst_cc = os.path.join(STAN, 'src', base)
        if not os.path.exists(src_cc):
            raise SystemExit('缺少 ' + src_cc)
        bak = dst_cc + '.bak_rebuild'
        shutil.copyfile(dst_cc, bak)
        try:
            shutil.copyfile(src_cc, dst_cc)
            build(obj, ['-B'])
            sz = os.path.getsize(os.path.join(STAN, 'build', obj))
            print('    (CN 源码编译出 %d 字节)' % sz, flush=True)
            run([PY, os.path.join(ANA, 'migrate_obj2.py'), obj, '--force'])
        finally:
            shutil.copyfile(bak, dst_cc)
            os.remove(bak)
        os.utime(dst_cc, None)
        time.sleep(1.1)             # 避开 mtime 同秒导致 make 不重编
        build(obj, ['-B'])          # 还源码后重编，保持美版 object
        return 'ok'

    build(obj)
    if how == 'asm_v1':
        run([PY, os.path.join(ANA, 'migrate_obj.py'), obj])
        return 'wrote ' + dst_s

    run([PY, os.path.join(ANA, 'migrate_obj2.py'), obj, '--force'])
    return 'ok'


def main():
    targets = [a for a in sys.argv[1:] if not a.startswith('--')] or list(ITEMS)
    for name in targets:
        if name not in ITEMS:
            print('未知项：%s' % name)
            continue
        obj, how = ITEMS[name]
        print('==> %-24s (%s)' % (name, how), flush=True)
        try:
            st = gen(name, obj, how)
            print('    %s' % st, flush=True)
        except SystemExit as e:
            print('    FAILED: %s' % e, flush=True)


if __name__ == '__main__':
    main()
