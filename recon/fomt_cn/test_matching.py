"""Run with python -B -m unittest test_matching from recon/fomt_cn."""
import os
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

import build

sys.path.insert(0, str(build.REPO / "tools" / "ExtractTools"))
import extract_scripts as scripts


class BuildTests(unittest.TestCase):
    def test_header_invalidation(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            target = build.Target("a.o", "a.c", "a.c", "c")
            for name in ("a.c", "a.h", "a.o"):
                (root / name).touch()
            with patch.object(build, "ROOT", root):
                self.assertFalse(build.object_is_current(target, False))
                (root / "a.d").write_bytes(b"a.o: a.c \\\r\n a.h\r\n")
                self.assertTrue(build.object_is_current(target, False))
                later = (root / "a.o").stat().st_mtime + 5
                os.utime(root / "a.h", (later, later))
                self.assertFalse(build.object_is_current(target, False))

    def test_preprocessor_failure_stops_both_paths(self):
        target = build.make_source_target("build/src/barn.o", "src/barn.cc", "../../src/barn.cc")
        failure = subprocess.CompletedProcess([], 1, b"partial", b"missing header")
        with tempfile.TemporaryDirectory() as directory, patch.object(build, "ROOT", Path(directory)), \
                patch.dict(build.ARM, cpp=Path("cpp")), patch.object(build, "run_capture", return_value=failure), \
                patch.object(subprocess, "run") as compiler:
            with self.assertRaisesRegex(build.BuildError, "missing header"):
                build.compile_target(target)
            with self.assertRaisesRegex(build.BuildError, "missing header"):
                build._scan_warning_target(0, target, directory)
            compiler.assert_not_called()

    def test_failed_compile_cannot_reuse_stale_assembly(self):
        target = build.make_source_target("build/src/barn.o", "src/barn.cc", "../../src/barn.cc")
        with tempfile.TemporaryDirectory() as directory, patch.object(build, "ROOT", Path(directory)):
            old = Path(directory) / target.generated_s
            old.parent.mkdir(parents=True)
            old.write_bytes(b"old assembly")
            cpp = subprocess.CompletedProcess([], 0, b"source", b"")
            failure = subprocess.CompletedProcess([], 1, b"", b"compile error")
            with patch.object(build, "preprocess", return_value=cpp), \
                    patch.object(subprocess, "run", return_value=failure), patch.object(build, "assemble") as assembler:
                with self.assertRaisesRegex(build.BuildError, "compile error"):
                    build.compile_target(target)
                assembler.assert_not_called()
                self.assertFalse((Path(directory) / target.obj).with_suffix(".d").exists())

    def test_no_base_rom_slices_in_main_code(self):
        # The first raw input is the vtable region, not a code fallback.
        for target in build.make_targets():
            if target.kind not in ("asset", "asm"):
                continue
            for number, line in enumerate((build.ROOT / target.source).read_text(encoding="utf-8").splitlines(), 1):
                if line.lstrip().startswith(".incbin") and build.ROM.name in line:
                    offset = int(line.split(",")[1], 0)
                    self.assertGreaterEqual(offset, 0xE4E0C, f"{target.source}:{number}")


class ContainerTests(unittest.TestCase):
    def test_string_offset_must_point_inside_pool(self):
        data = struct.pack("<4sI4s4sII4sIIIc", b"RIFF", 41, b"SCR ", b"CODE", 4, 0,
                           b"STR ", 9, 1, 1, b"\0")
        self.assertIsNone(scripts.read_script_container(data, 0x08000000))

    def test_neighbor_bytes_cannot_complete_a_short_chunk(self):
        data = struct.pack("<4sI4s4sII", b"RIFF", 23, b"SCR ", b"CODE", 4, 0)
        self.assertIsNone(scripts.read_script_container(data + b"RIFF", 0x08000000))


@unittest.skipUnless(build.ROM.is_file(), "requires the Chinese base ROM")
class MatchingDataTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rom = build.ROM.read_bytes()

    def test_script_boundaries(self):
        for index in range(1, scripts.SCRIPT_COUNT):
            address, = struct.unpack_from("<I", self.rom, scripts.SCRIPT_TABLE - 0x08000000 + index * 4)
            chunks = scripts.read_script_container(self.rom, address)
            self.assertIsNotNone(chunks, index)
            # The matching loader reads one extra header. Never let it replace a real chunk.
            end = address - 0x08000000 + chunks["size"]
            tag, length = struct.unpack_from("<4sI", self.rom, end)
            self.assertNotIn(tag, (b"STR ", b"CODE", b"JUMP"), index)
            self.assertLess(chunks["size"] + 8 + length, 1 << 32, index)

    def test_centered_credits_fit(self):
        # f_08077020 selects this table; f_080775A4 centers by bytes, not glyphs.
        for index in range(128):
            address, = struct.unpack_from("<I", self.rom, 0xFBC88 + index * 4)
            if index == 127:
                self.assertEqual(address, 0)
                break
            start = address - 0x08000000
            self.assertGreaterEqual(start, 0, index)
            self.assertIn(b"\0", self.rom[start:start + 29], index)
