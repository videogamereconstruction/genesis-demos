#!/bin/sh
# Builds ember.bin. Art first: art/build.sh
cd "$(dirname "$0")" && touch src/light_data.s src/main.c && docker run --rm --platform linux/amd64 -v "$PWD:/m68k" registry.gitlab.com/doragasu/docker-sgdk:v2.11 release > out/build.log 2>&1; grep -E 'error|warning' out/build.log; [ -f out/rom.bin ] && cp out/rom.bin ember.bin && ls -l ember.bin
