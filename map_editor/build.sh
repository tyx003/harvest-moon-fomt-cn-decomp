#!/usr/bin/env bash
# Builds the map editor with the MSYS2 UCRT64 toolchain.
set -e
cd "$(dirname "$0")"

CXX=${CXX:-/c/msys64/ucrt64/bin/g++}
OUT=build
mkdir -p "$OUT"

IMGUI=third_party/imgui
ZLIB=/c/msys64/ucrt64/lib/libz.a
CORE="src/popuri.cpp src/rom.cpp src/maps.cpp src/render.cpp src/util.cpp src/export.cpp src/script.cpp src/exits.cpp src/readable.cpp src/sprite.cpp src/schedule.cpp src/eventedit.cpp src/actors.cpp src/mapedit.cpp src/pieces.cpp src/cli.cpp"
FLAGS="-std=c++17 -O2 -Wall -Wextra -Wno-unused-parameter -Isrc"

echo "== console build =="
$CXX $FLAGS $CORE src/main.cpp "$ZLIB" -o "$OUT/map_editor_cli.exe"
echo "built $OUT/map_editor_cli.exe"

echo "== gui build =="
$CXX $FLAGS -I"$IMGUI" -I"$IMGUI/backends" \
  $CORE src/ui.cpp src/gui_main.cpp \
  "$IMGUI/imgui.cpp" "$IMGUI/imgui_draw.cpp" "$IMGUI/imgui_tables.cpp" "$IMGUI/imgui_widgets.cpp" \
  "$IMGUI/backends/imgui_impl_glfw.cpp" "$IMGUI/backends/imgui_impl_opengl3.cpp" \
  -lglfw3 -lopengl32 -lgdi32 -lcomdlg32 -limm32 -lole32 -luuid -lshell32 \
  "$ZLIB" -mwindows -o "$OUT/map_editor.exe"
echo "built $OUT/map_editor.exe"
