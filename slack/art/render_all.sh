#!/bin/sh
# Renders 32 tumble frames of the spaceman and the station still.
cd "$(dirname "$0")"; mkdir -p build; cc -O3 -ffast-math -o build/render render.c -lm
{ echo station 0 1 build/station.raw; for f in 0 4 8 12 16 20 24 28; do echo man $f $((f+4)) build/man$(printf %02d $f).raw; done; } | xargs -P 9 -L1 build/render
