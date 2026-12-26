#!/bin/sh
# Checks that need no hardware. Needs g++.
# The radio messages and orders are tested in the receiver's repository.
set -e
cd "$(dirname "$0")/.."
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
src=firmware/motor_starter_addon
g++ -std=c++17 -Wall -Wextra -I$src tests/test_motor_logic.cpp -o "$out/logic"
"$out/logic"
# The sketch itself, with a pretend panel and stand-ins for the board and the radio code
cp $src/motor_starter_addon.ino $src/motor_logic.h $src/panel.h $src/config.h $src/sensor_link.h $src/order_link.h \
  tests/fake_node/*.h tests/test_sketch.cpp "$out"
g++ -std=c++17 -Wall -Wextra -I"$out" "$out/test_sketch.cpp" -o "$out/sketch"
"$out/sketch"
