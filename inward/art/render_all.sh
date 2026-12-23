#!/bin/sh
# Renders the whole loop (plus 24 lead-in frames so palettes are settled at frame 0), then converts it.  about 2 minutes on an M2 Max
cd "$(dirname "$0")/.." && B=art/build && swiftc -O -o $B/render art/render.swift && cc -O3 -march=native -ffast-math -o $B/quant art/quant.c -lm
$B/render 1256 1280 1 1280 4 12 1 $B/lead.raw && $B/render 0 1280 1 1280 4 12 1 $B/loop.raw && cat $B/lead.raw $B/loop.raw > $B/all.raw && rm $B/lead.raw $B/loop.raw && $B/quant $B/all.raw 24 $B/frames.bin $B/frames.rgb
