#!/bin/sh
# Builds inward-32mb.bin (every frame) and inward-15mb.bin (600 frames, for carts that stop at 15 MB). Art first: art/render_all.sh
cd "$(dirname "$0")"; I=registry.gitlab.com/doragasu/docker-sgdk:v2.11
b() { D=out/$1; mkdir -p $D && cp -R src inc $D/ && docker run --rm --platform linux/amd64 -v "$PWD/$D:/m68k" $I release EXTRA_FLAGS="$2" > out/$1.log 2>&1 || { grep -E 'error|warning' out/$1.log; echo "$1 failed"; return 1; }; grep -E 'warning' out/$1.log; ../.venv/bin/python art/makerom.py $D/out/rom.bin art/build/frames.bin $3 $4; }
if [ "$1" = test ]; then b test "-DAUTOTEST" 1 out/test.bin; else b full "-DFRAMES=1280" 1 inward-32mb.bin & b half "-DFRAMES=600" 600 inward-15mb.bin & wait; fi
