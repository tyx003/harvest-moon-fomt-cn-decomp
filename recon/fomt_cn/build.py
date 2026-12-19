#!/usr/bin/env python3
"""Build the Chinese Harvest Moon GBA ROM without a POSIX shell.

Usage:
    python build.py                 # build and compare (default)
    python build.py compare         # same
    python build.py build           # build only
    python build.py clean           # remove build artifacts
    python build.py check           # verify interpreter, toolchains and ROM

Every compiler, header tree and support file that affects bytes is pinned under
the repository's ``toolchain/`` directory and checked against SHA256SUMS before
compilation.  The Arm GNU toolchain is an external, version/hash-checked input.
"""

from __future__ import annotations

import argparse
import concurrent.futures
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
from dataclasses import dataclass, field
from pathlib import Path


ROOT = Path(__file__).resolve().parent
REPO = ROOT.parents[1]
TOOLCHAIN = REPO / "toolchain"
BUILD = ROOT / "build"
ROM = ROOT / "rom" / "HMCN_original.gba"
ROM_SHA1 = "12671948b0aafa155237973fc709fc21348c07c7"
ARM_LOCK = TOOLCHAIN / "arm-gnu.lock.json"
TC_REL = "../../toolchain"
EXE = ".exe" if os.name == "nt" else ""

CC1 = str(TOOLCHAIN / "bin" / f"agbcc{EXE}")
OLD_CC1 = str(TOOLCHAIN / "bin" / f"old_agbcc{EXE}")
CC1PLUS = str(TOOLCHAIN / "bin" / f"agbcp{EXE}")
TC_AGBCC = str(TOOLCHAIN / "tc_longcall" / "bin" / f"agbcc{EXE}")

CFLAGS = ["-g", "-mthumb-interwork", "-Wimplicit", "-Wparentheses", "-Werror", "-O2", "-fhex-asm"]
CXXFLAGS = ["-quiet", "-fno-exceptions", "-fno-rtti", "-fvtable-thunks"] + CFLAGS
CFLAGS_NOWERROR = [f for f in CFLAGS if f != "-Werror"]
CXXFLAGS_LENIENT = [f for f in CXXFLAGS if f != "-Werror"] + ["-fpermissive"]
INCFLAGS = [
    "-I",
    f"{TC_REL}/include",
    "-I",
    f"{TC_REL}/libagbc++",
    "-I",
    f"{TC_REL}/libsix/include",
    "-I",
    "../../include",
]
CPPFLAGS = INCFLAGS + [
    "-iquote",
    "../..",
    "-iquote",
    "../../include",
    "-Wno-trigraphs",
    "-fno-exceptions",
]
ASFLAGS = INCFLAGS + ["-I", "../..", "-I", "../../include", "-mcpu=arm7tdmi"]
ASSET_ASFLAGS = ["-mcpu=arm7tdmi", "-I", "../..", "-I", TC_REL]

ARM: dict[str, Path] = {}


class BuildError(RuntimeError):
    pass


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def run_capture(args: list[str | Path]) -> subprocess.CompletedProcess[bytes]:
    return subprocess.run(
        [str(a) for a in args],
        cwd=ROOT,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )


def check_python() -> None:
    if sys.version_info < (3, 12):
        raise BuildError("Python 3.12 or newer is required")
    print(f"Python {sys.version.split()[0]} OK")


def verify_toolchain() -> None:
    manifest = TOOLCHAIN / "SHA256SUMS"
    if not manifest.is_file():
        raise BuildError(f"missing {manifest}")
    count = 0
    for lineno, raw in enumerate(manifest.read_text(encoding="utf-8").splitlines(), 1):
        if not raw.strip():
            continue
        parts = raw.split(None, 1)
        if len(parts) != 2:
            raise BuildError(f"{manifest}:{lineno}: malformed line")
        expected, rel = parts[0].strip(), parts[1].strip()
        path = TOOLCHAIN / rel
        if not path.is_file():
            raise BuildError(f"missing toolchain file: {rel}")
        actual = sha256_file(path)
        if actual.lower() != expected.lower():
            raise BuildError(
                f"toolchain hash mismatch: {rel}\n"
                f"  expected: {expected}\n"
                f"  actual:   {actual}"
            )
        count += 1
    print(f"Toolchain manifest OK ({count} files)")


def find_arm_tool(name: str) -> Path:
    exts = (".exe", "") if os.name == "nt" else ("",)
    base = os.environ.get("ARM_GNU_BIN")
    if base:
        for ext in exts:
            candidate = Path(base) / f"{name}{ext}"
            if candidate.is_file():
                return candidate
        raise BuildError(f"ARM_GNU_BIN does not contain {name}{EXE}")
    found = shutil.which(name)
    if found:
        return Path(found)
    raise BuildError(
        f"{name}{EXE} not found on PATH; install Arm GNU Toolchain 15.2.Rel1 "
        "or set ARM_GNU_BIN to its bin directory"
    )


def verify_arm() -> None:
    lock = json.loads(ARM_LOCK.read_text(encoding="utf-8"))
    expected_version = lock["version"]
    for key in ("as", "ld", "objcopy", "cpp"):
        path = find_arm_tool(f"arm-none-eabi-{key}")
        proc = run_capture([path, "--version"])
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        if proc.returncode != 0 or expected_version not in output:
            raise BuildError(
                f"{path} is not the pinned arm-none-eabi toolchain\n"
                f"  expected version: {expected_version}\n"
                f"  output: {output.strip()[:500]}"
            )
        expected_hash = lock["tools"][f"arm-none-eabi-{key}"]
        actual_hash = sha256_file(path)
        if actual_hash.lower() != expected_hash.lower():
            raise BuildError(
                f"ARM tool hash mismatch: {path}\n"
                f"  expected: {expected_hash}\n"
                f"  actual:   {actual_hash}"
            )
        ARM[key] = path

    proc = run_capture([ARM["cpp"], "-print-prog-name=cc1"])
    text = proc.stdout.decode("utf-8", "replace").strip()
    if not text:
        text = proc.stderr.decode("utf-8", "replace").strip()
    if proc.returncode != 0 or not text:
        raise BuildError("arm-none-eabi-cpp could not locate cc1")
    cc1 = Path(text.splitlines()[0].strip())
    if not cc1.is_absolute():
        candidate = ROOT / cc1
        if candidate.is_file():
            cc1 = candidate
    if not cc1.is_file():
        raise BuildError(f"cc1 not found: {cc1}")
    expected_cc1 = lock["tools"]["cc1"]
    actual_cc1 = sha256_file(cc1)
    if actual_cc1.lower() != expected_cc1.lower():
        raise BuildError(
            f"cc1 hash mismatch: {cc1}\n"
            f"  expected: {expected_cc1}\n"
            f"  actual:   {actual_cc1}"
        )
    ARM["cc1"] = cc1
    print(f"ARM GNU toolchain OK ({expected_version})")


def check_rom() -> None:
    if not ROM.is_file():
        raise BuildError(f"missing ROM input: {ROM}")
    actual = hashlib.sha1(ROM.read_bytes()).hexdigest()
    if actual != ROM_SHA1:
        raise BuildError(
            f"ROM SHA1 mismatch: {ROM}\n"
            f"  expected: {ROM_SHA1}\n"
            f"  actual:   {actual}"
        )
    print(f"ROM OK: {ROM.relative_to(ROOT)}")


def check_environment() -> None:
    check_python()
    verify_toolchain()
    verify_arm()
    check_rom()


@dataclass
class Target:
    obj: str
    source: str
    repo_source: str
    kind: str
    compiler: str | None = None
    cflags: list[str] = field(default_factory=list)
    cppflags: list[str] = field(default_factory=list)
    asflags: list[str] = field(default_factory=list)
    generated_s: str | None = None
    assemble_s: str | None = None
    allow_failure: bool = False
    extra_deps: list[str] = field(default_factory=list)
    post_script: str | None = None
    post_args: list[str] = field(default_factory=list)
    pins: bool = False


SECTION_RE = re.compile(
    r'^\s*(\.[A-Za-z0-9_.]+)\s+0x([0-9A-Fa-f]+)(?:\s+\([^)]*\))?\s*:\s*\{\s*(.*?)\s*\}\s*$'
)
OBJECT_RE = re.compile(r"(\S+\.o)\([^)]+\)")
PROGBITS_RE = re.compile(rb'^\t\.section ([A-Za-z0-9_.]+),"ax",%progbits\r?$', re.M)

OLD_AGBCC = {
    "src/m4a.c",
    "src/f_08007580.c",
    "src/f_08032770.c",
    "src/f_08020034.c",
    "src/f_08021390.c",
    "src/f_080228CC.c",
}
EXPLICIT_F_SOURCES = {
    "src/f_080A4484.c",
    "src/f_080A5834.c",
    "src/f_080A2CDC.c",
    "src/f_0803ABEC.c",
    "src/f_0803B0FC.c",
    "src/f_0803AEBC.cc",
    "src/f_0801B77C.c",
    "src/f_0801805C.cc",
    "src/f_080AADB8.c",
    "src/f_080E03D8.c",
    "src/f_08023FB8.c",
}
C_EXTRA_FLAGS = {
    "src/f_080A4484.c": ["-mlong-calls"],
    "src/f_080A5834.c": ["-mlong-calls"],
    "src/f_0803ABEC.c": ["-mlong-calls"],
    "src/f_080AADB8.c": ["-fno-strength-reduce"],
    "src/f_080E03D8.c": ["-O1"],
    "src/f_08023FB8.c": ["-O1"],
}
TC_LONGCALL_SOURCES = {"src/f_0803B0FC.c", "src/f_0801B77C.c"}
FILL041_SOURCES = {"src/f_0803AEBC.cc", "src/f_0801805C.cc"}
SPECIAL_SOURCES = (
    OLD_AGBCC
    | EXPLICIT_F_SOURCES
    | set(C_EXTRA_FLAGS)
    | TC_LONGCALL_SOURCES
    | FILL041_SOURCES
    | {
        "src/state_all.cc",
        "src/field.cc",
        "src/barn.cc",
        "src/intro_scene_08000914.cc",
        "src/intro_scene_080035E0.cc",
    }
)


def parse_lds_objects() -> dict[str, int]:
    text = (ROOT / "fomt_cn.lds").read_text(encoding="utf-8")
    objects: dict[str, int] = {}
    for line in text.splitlines():
        m = SECTION_RE.match(line)
        if not m:
            continue
        address = int(m.group(2), 16)
        for om in OBJECT_RE.finditer(m.group(3)):
            obj = om.group(1)
            if obj.startswith("*/"):
                obj = obj[2:]
            obj = "build/" + obj
            objects[obj] = min(objects.get(obj, 1 << 60), address)
    return objects


def source_for_object(obj: str) -> tuple[str, str]:
    stem = Path(obj).stem
    if obj.startswith("build/asm/"):
        repo_rel = f"asm/{stem}.s"
        if not (REPO / repo_rel).is_file():
            raise BuildError(f"missing source for {obj}: {repo_rel}")
        return repo_rel, f"../../{repo_rel}"
    if obj.startswith("build/src/"):
        candidates = [
            f"src/{stem}{ext}"
            for ext in (".c", ".cc", ".cpp", ".s")
            if (REPO / f"src/{stem}{ext}").is_file()
        ]
        if len(candidates) != 1:
            raise BuildError(f"expected exactly one source for {obj}, got {candidates}")
        repo_rel = candidates[0]
        return repo_rel, f"../../{repo_rel}"
    raise BuildError(f"cannot map object to source: {obj}")


def make_source_target(obj: str, repo_source: str, command_source: str) -> Target:
    if repo_source.endswith(".s"):
        return Target(
            obj=obj,
            source=command_source,
            repo_source=repo_source,
            kind="asm",
            asflags=ASFLAGS,
        )

    is_cpp = repo_source.endswith((".cc", ".cpp"))
    is_f = Path(repo_source).name.startswith("f_")
    if is_cpp:
        compiler = CC1PLUS
        cflags = CXXFLAGS_LENIENT if is_f else CXXFLAGS
        kind = "cpp"
    else:
        compiler = CC1
        cflags = CFLAGS_NOWERROR if is_f else CFLAGS
        kind = "c"

    if repo_source in OLD_AGBCC:
        compiler = OLD_CC1

    stem = Path(repo_source).stem
    if repo_source in EXPLICIT_F_SOURCES:
        generated_s = f"build/src/{stem}.s"
    else:
        general_stem = stem[2:] if stem.startswith("f_") else stem
        generated_s = f"build/src/{general_stem}.s"

    target = Target(
        obj=obj,
        source=command_source,
        repo_source=repo_source,
        kind=kind,
        compiler=compiler,
        cflags=list(cflags),
        cppflags=list(CPPFLAGS),
        generated_s=generated_s,
        assemble_s=generated_s,
    )

    if repo_source in C_EXTRA_FLAGS:
        target.cflags += C_EXTRA_FLAGS[repo_source]

    if repo_source in TC_LONGCALL_SOURCES:
        target.compiler = TC_AGBCC
        target.cflags = list(CFLAGS_NOWERROR)
        target.cppflags = [
            "-I",
            f"{TC_REL}/tc_longcall/include",
            "-I",
            f"{TC_REL}/libagbc++",
            "-I",
            f"{TC_REL}/libsix/include",
            "-iquote",
            "../..",
            "-iquote",
            "../../include",
            "-Wno-trigraphs",
            "-fno-exceptions",
        ]

    if repo_source in FILL041_SOURCES:
        target.compiler = CC1PLUS
        target.cflags = list(CXXFLAGS_LENIENT)
        target.cppflags = [
            "-I",
            f"{TC_REL}/fill041_tc/stlport",
            "-I",
            f"{TC_REL}/fill041_tc/cpp-include",
            "-I",
            f"{TC_REL}/fill041_tc/include",
        ] + CPPFLAGS

    if repo_source == "src/state_all.cc":
        target.cflags = list(CXXFLAGS_LENIENT)
        target.allow_failure = True
        target.generated_s = "build/src/state_all_raw.s"
        target.assemble_s = "build/src/state_all.s"
        target.post_script = "fix_state_bb_tail.py"
        target.post_args = [target.generated_s, target.assemble_s]
        target.extra_deps.append("../../analysis/fix_state_bb_tail.py")
    elif repo_source == "src/field.cc":
        target.cflags = list(CXXFLAGS)
        target.allow_failure = True
        target.generated_s = "build/src/field_raw.s"
        target.assemble_s = "build/src/field.s"
        target.post_script = "splice_cn_blobs.py"
        target.post_args = [
            "field",
            target.generated_s,
            target.assemble_s,
            "../../analysis/field_cn_blobs.bin",
        ]
        target.extra_deps += [
            "../../analysis/field_cn_blobs.bin",
            "../../analysis/splice_cn_blobs.py",
        ]
    elif repo_source == "src/barn.cc":
        target.cflags = list(CXXFLAGS)
        target.allow_failure = True
        target.generated_s = "build/src/barn_raw.s"
        target.assemble_s = "build/src/barn.s"
        target.post_script = "splice_cn_blobs.py"
        target.post_args = [
            "barn",
            target.generated_s,
            target.assemble_s,
            "../../analysis/barn_cn_blobs.bin",
        ]
        target.extra_deps += [
            "../../analysis/barn_cn_blobs.bin",
            "../../analysis/splice_cn_blobs.py",
        ]
    elif repo_source == "src/intro_scene_08000914.cc":
        target.cflags = list(CXXFLAGS)
        target.allow_failure = True
        target.generated_s = "build/src/intro_scene_08000914_raw.s"
        target.assemble_s = "build/src/intro_scene_08000914.s"
        target.post_script = "fix_end_pool.py"
        target.post_args = [target.generated_s, target.assemble_s]
        target.extra_deps.append("../../analysis/fix_end_pool.py")
    elif repo_source == "src/intro_scene_080035E0.cc":
        target.cflags = list(CXXFLAGS)
        target.allow_failure = True
        target.generated_s = "build/src/intro_scene_080035E0_raw.s"
        target.assemble_s = "build/src/intro_scene_080035E0.s"
        target.post_script = "fix_drawpart_sched.py"
        target.post_args = [target.generated_s, target.assemble_s]
        target.extra_deps.append("../../analysis/fix_drawpart_sched.py")

    if repo_source == "src/f_080A2CDC.c":
        target.pins = True
        target.extra_deps.append("../../analysis/apply_pins.py")

    return target


def make_targets() -> list[Target]:
    objects = parse_lds_objects()
    targets: list[Target] = []
    for obj in sorted(objects, key=lambda name: (objects[name], name)):
        repo_source, command_source = source_for_object(obj)
        targets.append(make_source_target(obj, repo_source, command_source))

    assets = sorted((ROOT / "assets").glob("*.s"), key=lambda path: path.name)
    for path in assets:
        name = path.stem
        targets.append(
            Target(
                obj=f"build/{name}.o",
                source=f"assets/{path.name}",
                repo_source=f"assets/{path.name}",
                kind="asset",
                asflags=ASSET_ASFLAGS,
            )
        )

    target_objs = [t.obj for t in targets]
    if len(set(target_objs)) != len(target_objs):
        raise BuildError("duplicate object paths in build plan")
    used_special = {t.repo_source for t in targets} & SPECIAL_SOURCES
    missing = SPECIAL_SOURCES - used_special
    if missing:
        raise BuildError(f"special source(s) not linked by fomt_cn.lds: {sorted(missing)}")
    return targets


def object_is_current(target: Target, force: bool) -> bool:
    if force:
        return False
    obj = ROOT / target.obj
    if not obj.is_file():
        return False
    deps = [ROOT / target.source] + [ROOT / dep for dep in target.extra_deps]
    obj_mtime = obj.stat().st_mtime
    for dep in deps:
        if not dep.is_file():
            raise BuildError(f"missing dependency for {target.obj}: {dep}")
        if dep.stat().st_mtime > obj_mtime:
            return False
    return True


def align_sections(path: Path) -> None:
    data = path.read_bytes()
    names = [m.decode("ascii") for m in PROGBITS_RE.findall(data)]
    extra = bytearray()
    for name in names:
        extra += b'\t.section "' + name.encode("ascii") + b'"\n'
        extra += b"\t.align 2, 0\n"
    extra += b"\t.text\n\t.align 2, 0\n"
    path.write_bytes(data + bytes(extra))


def run_script(name: str, args: list[str]) -> None:
    script = REPO / "analysis" / name
    if not script.is_file():
        raise BuildError(f"missing analysis script: {script}")
    proc = run_capture([sys.executable, script, *args])
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"{name} failed for {args}:\n{output[-4000:]}")


def assemble(target: Target, source_s: str) -> None:
    obj_path = ROOT / target.obj
    obj_path.parent.mkdir(parents=True, exist_ok=True)
    proc = run_capture([ARM["as"], *target.asflags, source_s, "-o", target.obj])
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"assembler failed for {target.obj}:\n{output[-4000:]}")


def compile_target(target: Target) -> str:
    if target.kind in ("asset", "asm"):
        assemble(target, target.source)
        return f"AS {target.source}"

    assert target.generated_s is not None
    assert target.assemble_s is not None
    assert target.compiler is not None
    (ROOT / target.generated_s).parent.mkdir(parents=True, exist_ok=True)

    cpp = run_capture([ARM["cpp"], *target.cppflags, target.source])
    compile_proc = subprocess.run(
        [target.compiler, *target.cflags, "-o", target.generated_s],
        cwd=ROOT,
        input=cpp.stdout,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    if compile_proc.returncode != 0 and not target.allow_failure:
        output = (
            cpp.stderr
            + compile_proc.stdout
            + compile_proc.stderr
        ).decode("utf-8", "replace")
        raise BuildError(
            f"compiler failed for {target.source} -> {target.obj}:\n{output[-4000:]}"
        )

    align_sections(ROOT / target.generated_s)
    if target.post_script:
        run_script(target.post_script, target.post_args)

    assemble(target, target.assemble_s)
    if target.pins:
        run_script("apply_pins.py", [target.source, target.obj])

    return f"{'CP' if target.kind == 'cpp' else 'CC'} {target.source}"


def build_objects(targets: list[Target], jobs: int, force: bool) -> None:
    pending = [t for t in targets if not object_is_current(t, force)]
    print(f"Objects: {len(targets)} total, {len(pending)} to build, {len(targets) - len(pending)} up to date")
    if not pending:
        return
    errors: list[Exception] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as executor:
        futures = {executor.submit(compile_target, t): t for t in pending}
        for future in concurrent.futures.as_completed(futures):
            try:
                message = future.result()
            except Exception as exc:
                errors.append(exc)
                for other in futures:
                    other.cancel()
                break
            print(message)
    if errors:
        raise errors[0]


def link(targets: list[Target]) -> None:
    rsp = ROOT / "hmcn_objs.rsp"
    rsp.write_text("\n".join(t.obj for t in targets) + "\n", encoding="utf-8", newline="\n")
    for name in ("hmcn.elf", "hmcn.gba"):
        path = ROOT / name
        if path.exists():
            path.unlink()

    proc = run_capture(
        [
            ARM["ld"],
            "--allow-multiple-definition",
            "-T",
            "fomt_cn.lds",
            "-Map",
            "hmcn.map",
            "-o",
            "hmcn.elf",
            "@hmcn_objs.rsp",
        ]
    )
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"linker failed:\n{output[-4000:]}")
    if not (ROOT / "hmcn.elf").is_file():
        raise BuildError("linker did not produce hmcn.elf")

    proc = run_capture(
        [ARM["objcopy"], "-O", "binary", "hmcn.elf", "hmcn.gba"]
    )
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).decode("utf-8", "replace")
        raise BuildError(f"objcopy failed:\n{output[-4000:]}")
    if not (ROOT / "hmcn.gba").is_file():
        raise BuildError("objcopy did not produce hmcn.gba")


def compare_rom() -> None:
    built = (ROOT / "hmcn.gba").read_bytes()
    expected = ROM.read_bytes()
    if built != expected:
        limit = min(len(built), len(expected))
        offset = next((i for i in range(limit) if built[i] != expected[i]), limit)
        raise BuildError(
            f"hmcn.gba does not match {ROM.name}: "
            f"length {len(built)} vs {len(expected)}, first difference at 0x{offset:X}"
        )
    print("hmcn.gba: OK")


def clean() -> None:
    targets = [
        BUILD,
        ROOT / "hmcn.elf",
        ROOT / "hmcn.gba",
        ROOT / "hmcn.map",
        ROOT / "hmcn_objs.rsp",
    ]
    for path in targets:
        if path.is_dir():
            shutil.rmtree(path)
        elif path.exists():
            path.unlink()
    print("clean: removed build outputs")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "command",
        nargs="?",
        choices=("build", "compare", "clean", "check"),
        default="compare",
    )
    parser.add_argument("-j", "--jobs", type=int, default=None)
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()

    if args.command == "clean":
        clean()
        return 0

    try:
        check_environment()
        if args.command == "check":
            print("build environment OK")
            return 0
        jobs = args.jobs if args.jobs is not None else min(8, os.cpu_count() or 4)
        if jobs < 1:
            raise BuildError("--jobs must be at least 1")
        targets = make_targets()
        build_objects(targets, jobs, args.force)
        link(targets)
        if args.command == "compare":
            compare_rom()
        return 0
    except BuildError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
