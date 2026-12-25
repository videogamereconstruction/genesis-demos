#!/bin/sh
# Builds glint.bin. The tables in src are already made; to make them again make an out folder and run art/tables.py, art/world.py and art/scan.py from this folder, in that order
cd "$(dirname "$0")" && mkdir -p out res && rm -f out/rom.bin && docker run --rm --platform linux/amd64 -v "$PWD:/m68k" registry.gitlab.com/doragasu/docker-sgdk:v2.11 release > out/build.log 2>&1; grep -E 'error|undefined' out/build.log; [ -f out/rom.bin ] && cp out/rom.bin glint.bin && ls -l glint.bin
