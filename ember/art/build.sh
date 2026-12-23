#!/bin/sh
# Sculpture -> light tables -> res/light.bin (a few seconds)
cd "$(dirname "$0")/.." && mkdir -p art/build res && swiftc -O -o art/build/render art/render.swift && art/build/render 4 art/build/face.f32 && ../.venv/bin/python art/light.py && ../.venv/bin/python art/pack.py
