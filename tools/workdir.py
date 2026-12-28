"""统一的工作目录管理。

背景：`tempfile.mkdtemp()` 落在 %LOCALAPPDATA%\\Temp，本机上 agbcp.exe 往那里写
会被拒绝（Permission denied），导致 shape.py / seqdiff.py 等工具编译失败。

改成固定放在 analysis/out/work/ 下，每次运行前清空。
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / 'out' / 'work'


def mkwork(prefix: str) -> Path:
    d = ROOT / prefix
    if d.exists():
        for p in sorted(d.rglob('*'), reverse=True):
            try:
                p.unlink() if p.is_file() else p.rmdir()
            except OSError:
                pass
    else:
        d.mkdir(parents=True, exist_ok=True)
    d.mkdir(parents=True, exist_ok=True)
    return d
