#!/usr/bin/env bash
# ============================================================
# 三层 CI
#   层1 构建守卫  失败 exit 1
#   层2 账本校验  失败 exit 1
#   层3 审计报告  永不阻断
# 退出码：
#   0  全部通过
#   1  检查失败（构建不过 / 锚点不匹配 / ROM SHA1 错）
#   3  工具异常（依赖缺失 / hm verify 崩溃 / JSON 格式错）
#
#
# 新增 self-test 断言的前提：
#   一个真实的坑已经发生过（或极可能发生），且没有其他机制能拦住它。
#   不为「可能有用」加断言。
#
# 用法: ci.sh [--layers 1,2,3] [--self-test]     默认 1,2,3
# ============================================================
set -uo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

export PATH="/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH"

ROM="rom/HMCN_original.gba"
ROM_SHA1="12671948b0aafa155237973fc709fc21348c07c7"
DATA="${HM_DATA:-D:/Gba/analysis/data}"
TOOLS="${HM_TOOLS:-D:/Gba/analysis/tools/hm.py}"
PY="${HM_PY:-C:/Users/Administrator/.dsh/dsh-runtimes/dsh-primary-runtime/dependencies/python/python.exe}"

RED=""; GRN=""; YEL=""; RST=""
if [ -t 1 ]; then RED="\033[31m"; GRN="\033[32m"; YEL="\033[33m"; RST="\033[0m"; fi
ok()   { printf "  %sOK%s   %s\n" "$GRN" "$RST" "$1"; }
fail() { printf "  %sFAIL%s %s\n" "$RED" "$RST" "$1"; }
tool() { printf "  %sTOOL%s %s\n" "$YEL" "$RST" "$1"; }
info() { printf "  --   %s\n" "$1"; }

# ---- ROM SHA1 校验（可复用，返回 0/1）----
check_rom_sha1() {
  local f="$1" expect="$2"
  [ -f "$f" ] || return 1
  local a; a=$(sha1sum "$f" | cut -d" " -f1)
  [ "$a" = "$expect" ]
}

# ---- 退出码 ----
EXIT_CHECK=1
EXIT_TOOL=3

LAYERS="1,2,3"
SELF_TEST=0
NO_ROM=0
while [ $# -gt 0 ]; do
  case "$1" in
    --no-rom) NO_ROM=1; shift ;;
    --self-test) SELF_TEST=1; shift ;;
    --layers) LAYERS="$2"; shift 2 ;;
    --layers=*) LAYERS="${1#*=}"; shift ;;
    *) echo "unknown arg: $1" >&2; exit $EXIT_TOOL ;;
  esac
done
want() { echo ",$LAYERS," | grep -q ",$1,"; }

# ---- 工具依赖自检（缺失 = exit 3，不是内容问题）----
preflight() {
  local miss=0
  [ -f "$TOOLS" ] || { tool "缺少 hm 工具: $TOOLS"; miss=1; }
  [ -x "$PY" ] || [ -f "$PY" ] || { tool "缺少 python: $PY"; miss=1; }
  [ -d "$DATA" ] || { tool "缺少数据目录: $DATA"; miss=1; }
  [ -f "$DATA/progress.json" ] || { tool "缺少 progress.json"; miss=1; }
  [ -d assets ] || { tool "缺少 assets/"; miss=1; }
  [ -f Makefile ] || { tool "缺少 Makefile"; miss=1; }
  command -v make >/dev/null 2>&1 || { tool "缺少 make"; miss=1; }
  command -v arm-none-eabi-as >/dev/null 2>&1 || { tool "缺少 arm-none-eabi-as"; miss=1; }
  [ "$miss" = "0" ]
}

# ============================================================
layer1() {
  echo "== 层1 构建守卫 =="
  if [ ! -f "$ROM" ]; then fail "$ROM 不存在（见 README §构建依赖）"; return 1; fi
  local actual; actual=$(sha1sum "$ROM" | cut -d" " -f1)
  if [ "$actual" != "$ROM_SHA1" ]; then
    fail "$ROM SHA1 不符"; info "expected $ROM_SHA1"; info "actual   $actual"; return 1; fi
  ok "ROM 存在且 SHA1 正确"

  local bad; bad=$(grep -l '\.incbin "HMCN\.gba"' assets/*.s 2>/dev/null | wc -l)
  if [ "$bad" != "0" ]; then
    fail "$bad 个 assets/*.s 仍引用 .incbin \"HMCN.gba\""
    grep -n '\.incbin "HMCN\.gba"' assets/*.s | head -5; return 1; fi
  ok "assets/*.s 无 .incbin \"HMCN.gba\" 残留"

  local out; out=$(make clean >/dev/null 2>&1; make -j8 2>&1)
  # make 的退出码不可靠（field/barn 混编规则吞错误），扫描日志更稳
  # 白名单：只认「文件:行:列: error:」格式；裸 error: 不触发（避免误报致麻木）
  local ERR_RE='\.(c|cc|cpp|h|hh|s|S):[0-9]+:[0-9]+: (fatal )?error:'
  if echo "$out" | grep -qE "$ERR_RE" || echo "$out" | grep -qF "*** ["; then
    fail "构建输出含编译错误";
    echo "$out" | grep -E "$ERR_RE" | head -10 | sed "s/^/       /"; return 1; fi
  if ! echo "$out" | grep -q "LD hmcn.elf"; then
    fail "构建未产出 hmcn.elf"; echo "$out" | tail -15 | sed "s/^/       /"; return 1; fi
  ok "make clean && make 成功（无 error 输出）"

  out=$(make compare 2>&1)
  if ! echo "$out" | grep -q "hmcn.gba: OK"; then
    fail "make compare 未输出 OK"; echo "$out" | tail -5 | sed "s/^/       /"; return 1; fi
  ok "make compare: OK"

  if ! cmp -s hmcn.gba "$ROM"; then fail "cmp 非 0"; return 1; fi
  ok "cmp 0 字节差异"
  return 0
}

# ============================================================
layer2() {
  echo "== 层2 账本校验 =="
  local log="$ROOT/.ci_verify.log"
  local out rc
  out=$("$PY" "$TOOLS" verify 2>&1); rc=$?
  printf "%s\n" "$out" > "$log"
  if echo "$out" | grep -q "Traceback"; then
    tool "hm verify 崩溃"; echo "$out" | tail -8 | sed "s/^/       /"; return 3; fi
  if echo "$out" | grep -qiE "not valid JSON|Expecting (value|property)|JSONDecodeError|is not valid"; then
    tool "calls.json 格式错误"; echo "$out" | tail -5 | sed "s/^/       /"; return 3; fi
  if [ "$rc" != "0" ]; then
    fail "hm verify 失败 (exit $rc)"; echo "$out" | tail -20 | sed "s/^/       /"; return 1; fi
  ok "hm verify: $(echo "$out" | grep -o "verify:.*" | head -1)"

  # 定向回填：calls.json -> progress.json，只碰 call_semantic
  # 防坑：calls.json 只增不减时才回填。若某次提交删了条目，
  #       backfill.py 会返回 2 并打印 WARN，此时 progress.json 保持不动，
  #       ci.sh 只警告不失败，留给人工确认。
  # 不阻断统计：glyph □ 数量（手修后能看到变化）
  local gl="$DATA/../glyph_map_ocr.csv"
  if [ -f "$gl" ]; then
    local box tot
    box=$(awk -F, 'NR>1 && $2=="□"' "$gl" | wc -l)
    tot=$(awk -F, 'NR>1' "$gl" | wc -l)
    info "glyph: □ $box / $tot ($(awk "BEGIN{printf \"%.1f\", $box*100/$tot}")%)"
  fi

  local bf
  bf=$("$PY" scripts/backfill.py "$DATA" 2>&1)
  local bfrc=$?
  if [ "$bfrc" = "0" ]; then
    info "$bf"
  else
    tool "回填未执行（可能有条目被删除，需人工确认）"
    echo "$bf" | sed "s/^/       /"
  fi

  # 符号地址对照表必须与当前 nm 一致（README §7：符号名里的地址不可用）
  if [ -f hmcn.elf ]; then
    local sm
    sm=$("$PY" scripts/symbol_map.py --check "$DATA" hmcn.elf 2>&1)
    if [ $? = "0" ]; then
      ok "symbol_address_map 与 nm 一致（$(echo "$sm" | grep -o "[0-9]* mismatch")）"
    else
      fail "symbol_address_map 与 nm 不一致"; echo "$sm" | sed "s/^/       /"
      info "修复: python scripts/symbol_map.py --write <data> hmcn.elf"; return 1
    fi
  else
    info "无 hmcn.elf，跳过 symbol_address_map 检查"
  fi

  # build_evidence 自洽（只在层1 跑过时才有意义；否则用现有 hmcn.gba）
  if [ ! -f hmcn.gba ]; then
    info "无 hmcn.gba（层1 未跑），跳过 build_evidence 自洽检查"; return 0; fi
  local actual_sha1 diff_n
  actual_sha1=$(sha1sum hmcn.gba | cut -d" " -f1)
  diff_n=$(cmp -l hmcn.gba "$ROM" 2>/dev/null | wc -l | tr -d " ")
  local chk
  chk=$("$PY" - "$DATA" "$actual_sha1" "$diff_n" <<'PYEOF'
import json, sys
data, sha, dn = sys.argv[1], sys.argv[2], sys.argv[3]
try:
    d = json.load(open(data + "/progress.json", encoding="utf-8"))
except Exception as e:
    print("TOOL:" + str(e)); sys.exit(0)
ev = d.get("_meta", {}).get("build_evidence", "")
bad = []
if sha not in ev: bad.append("build_evidence 未包含实际 SHA1 " + sha)
if dn != "0": bad.append("实际差异 " + dn + " 字节，不是 0")
if ("OK" not in ev) and ("0 字节" not in ev): bad.append("build_evidence 未声明 OK / 0 字节")
print("BAD:" + " | ".join(bad) if bad else "SELF_CONSISTENT")
PYEOF
)
  case "$chk" in
    TOOL:*) tool "读取 progress.json 失败: ${chk#TOOL:}"; return 3 ;;
    SELF_CONSISTENT) ok "build_evidence 与实际构建自洽（sha1 + 0 字节）" ;;
    BAD:*) fail "build_evidence 与实际构建不自洽"; echo "       ${chk#BAD:}" | tr "|" "\n" | sed "s/^/       /"
           info "按 README §CI 规则3：先修构建，不许改账本字符串"; return 1 ;;
    *) tool "自洽检查返回未知结果: $chk"; return 3 ;;
  esac
  return 0
}

# ============================================================
layer3() {
  echo "== 层3 审计报告（不阻断）=="
  mkdir -p reports
  if "$PY" scripts/audit.py "$DATA" "reports/audit.md" > /dev/null 2>&1; then
    info "写入 reports/audit.md"
    sed "s/^/       /" reports/audit.md | head -20
  else
    info "报告生成异常（不阻断）"
  fi
  return 0
}

# ============================================================
# self-test：断言 CI 自身的守卫逻辑没有退化
# ============================================================
self_test() {
  echo "== self-test =="
  local bad=0

  # 1. ERR_RE 白名单
  local ERR_RE='\.(c|cc|cpp|h|hh|s|S):[0-9]+:[0-9]+: (fatal )?error:'
  if printf "src/x.cc:1:2: error: boom\n" | grep -qE "$ERR_RE"; then
    ok "ERR_RE 命中标准格式 (src/x.cc:1:2: error: boom)"
  else
    fail "ERR_RE 漏掉了标准格式"; bad=1; fi
  if printf "some error: blah\n" | grep -qE "$ERR_RE"; then
    fail "ERR_RE 误命中裸 error:"; bad=1
  else
    ok "ERR_RE 不命中裸 error: (some error: blah)"; fi

  # 2. ROM SHA1 校验函数对错误 SHA1 返回非 0
  if check_rom_sha1 "$ROM" "$ROM_SHA1"; then
    ok "SHA1 校验：正确 SHA1 返回 0"
  else
    fail "SHA1 校验：正确 SHA1 却返回非 0"; bad=1; fi
  if check_rom_sha1 "$ROM" "0000000000000000000000000000000000000000"; then
    fail "SHA1 校验：错误 SHA1 竟然返回 0"; bad=1
  else
    ok "SHA1 校验：错误 SHA1 返回非 0"; fi
  if check_rom_sha1 "/nonexistent.gba" "$ROM_SHA1"; then
    fail "SHA1 校验：文件不存在竟然返回 0"; bad=1
  else
    ok "SHA1 校验：文件不存在返回非 0"; fi

  # 3. calls.json 格式错误 -> hm verify exit 3（不是 1）
  local cj="$DATA/curated/calls.json" bk="$ROOT/.ci_calls.bak"
  if [ -f "$cj" ]; then
    cp "$cj" "$bk"
    printf "{ broken json\n" > "$cj"
    local rc3=0
    "$PY" "$TOOLS" verify > /dev/null 2>&1 || rc3=$?
    cp "$bk" "$cj"; rm -f "$bk"
    if [ "$rc3" = "3" ]; then
      ok "calls.json 格式错 -> hm verify exit 3"
    else
      fail "calls.json 格式错 -> hm verify exit $rc3（应为 3）"; bad=1; fi
  else
    info "calls.json 不存在，跳过断言 3"; fi

  # 7. data/README.md §3.1 退出码表契约（关键词检查）
  local rm="$DATA/README.md"
  if [ -f "$rm" ]; then
    if ! grep -qF "| 3 |" "$rm"; then
      fail "data/README.md 缺少退出码 \"| 3 |\""; bad=1
    elif ! grep -qF "工具异常" "$rm"; then
      fail "data/README.md 缺少 \"工具异常\" 说明"; bad=1
    elif grep -qF "文件缺失 → 2" "$rm"; then
      fail "data/README.md 仍含旧表述 \"文件缺失 → 2\""; bad=1
    else
      ok "data/README.md §3.1 退出码表契约完整 (| 3 | + 工具异常)"; fi
  else
    info "data/README.md 不存在，跳过断言 7"; fi

  if [ "$bad" = "0" ]; then echo "self-test: PASS"; return 0; fi
  echo "self-test: FAIL"; return 1
}

# ============================================================
# ============================================================
# B1：不依赖 ROM 的检查（CI 用）
#   - self-test 7 条
#   - assets/*.s 无 .incbin "HMCN.gba"
#   - symbol_address_map.json 存在且格式合法
#   - hm verify --todo（不读 ROM）
#
# ！B1 阶段 symbol_address_map 只检查格式，不检查与 nm 一致（CI 里没有 nm/ELF）。
#   CI 绿不代表映射是对的 —— 与 nm 的一致性只在 pre-commit（有 ELF）时保证。
#   完整链路见 B2（下载 ROM -> 构建 -> nm -> check 映射 -> compare），暂未实现。
# ============================================================
run_b1() {
  echo "== B1 不依赖 ROM 的检查 =="
  local bad=0
  self_test || bad=1
  echo
  local n; n=$(grep -l '\.incbin "HMCN\.gba"' assets/*.s 2>/dev/null | wc -l)
  if [ "$n" = "0" ]; then ok "assets/*.s 无 .incbin \"HMCN.gba\" 残留"
  else fail "$n 个 assets/*.s 仍引用 .incbin \"HMCN.gba\""; bad=1; fi
  local sm="$DATA/generated/symbol_address_map.json"
  local smr
  smr=$("$PY" -c "
import json,sys
try:
    d=json.load(open(sys.argv[1],encoding='utf-8'))
except Exception as e:
    print('BAD:'+str(e)); sys.exit(0)
m=d.get('mismatches')
if not isinstance(m,list): print('BAD: mismatches missing'); sys.exit(0)
need={'symbol','name_address','real_address'}
for x in m[:5]:
    if not need.issubset(x): print('BAD: entry missing fields'); sys.exit(0)
print('OK:%d'%len(m))
" "$sm" 2>&1)
  case "$smr" in
    OK:*) ok "symbol_address_map 格式合法（$(echo "$smr" | cut -d: -f2) 条；仅验格式，未与 nm 比对）" ;;
    *)   fail "symbol_address_map 格式非法: $smr"; bad=1 ;;
  esac
  local v
  v=$("$PY" "$TOOLS" verify --todo 2>&1)
  if [ $? = "0" ]; then ok "hm verify --todo: $(echo "$v" | head -1)"
  else fail "hm verify --todo 失败"; echo "$v" | sed "s/^/       /"; bad=1; fi
  echo
  if [ "$bad" = "0" ]; then echo "B1: PASS"; return 0; fi
  echo "B1: FAIL"; return 1
}

echo "=== hm CI  $(date +%Y-%m-%dT%H:%M:%S)  layers=$LAYERS ==="
if [ "$NO_ROM" = "1" ]; then
  run_b1 || exit $EXIT_CHECK
  exit 0
fi
echo
if ! preflight; then
  echo; echo "${YEL}工具依赖缺失 —— exit 3，不是提交内容的问题${RST}"; exit $EXIT_TOOL
fi
echo
if want 1; then
  layer1; rc=$?
  if [ "$rc" = "0" ]; then :; elif [ "$rc" = "3" ]; then
    echo; echo "${YEL}层1 工具异常 —— exit 3${RST}"; exit $EXIT_TOOL
  else
    echo; echo "${RED}层1 失败 —— 修源码，不许改账本绕过${RST}"; exit $EXIT_CHECK; fi
  echo
fi
if want 2; then
  layer2; rc=$?
  if [ "$rc" = "0" ]; then :; elif [ "$rc" = "3" ]; then
    echo; echo "${YEL}层2 工具异常 —— exit 3，先修脚本${RST}"; exit $EXIT_TOOL
  else
    echo; echo "${RED}层2 失败 —— 查 ROM/锚点，不许删锚点绕过${RST}"; exit $EXIT_CHECK; fi
  echo
fi
if want 3; then layer3 || true; echo; fi
if [ "$SELF_TEST" = "1" ]; then
  self_test || exit $EXIT_CHECK
  echo
fi
echo "=== 通过 ==="
exit 0
