# Pinned build toolchain

This directory contains the exact C/C++ front ends and support headers used to
build the Chinese ROM.  `recon/fomt_cn/build.py` verifies every file against
`SHA256SUMS` before compiling anything.

- `bin/agbcc.exe`: current C front end (not the copy under `vendor/agbcc`, which
  has a different hash).
- `bin/old_agbcc.exe`: old C front end used for the recorded legacy functions.
- `bin/agbcp.exe`: C++ front end.
- `include/`: standard C headers used by `agbcc`/`old_agbcc` (identical to the
  external `notyourav32bit/include` tree).
- `libagbc++/`, `libsix/`: headers used by `agbcp`.
- `tc_longcall/`: patched `agbcc` and headers used for two `long_call` functions.
- `stlport_4_1b4/`: STLport headers used for two special C++ functions.
- `arm-gnu.lock.json`: hashes and version of the external Arm GNU toolchain
  (not stored here because of its size).

The Arm GNU toolchain must be installed separately and found on `PATH` (or via
`ARM_GNU_BIN`).  The build checks its version and the SHA256 of `as`, `ld`,
`objcopy`, `cpp` and the `cc1` helper.

The agbcc front ends and the Arm GNU Toolchain remain under their upstream
licenses (GPL-2.0 and GPL-3.0 respectively); this directory records the exact
binaries used by the matching build.
