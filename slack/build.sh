#!/bin/sh
# Builds slack.bin with the SGDK 2.11 Docker image. Art is rebuilt with: art/render_all.sh && ../.venv/bin/python art/convert.py
cd "$(dirname "$0")" && docker run --rm --platform linux/amd64 -v "$PWD:/m68k" registry.gitlab.com/doragasu/docker-sgdk:v2.11 "$@" && [ -f out/rom.bin ] && cp out/rom.bin slack.bin && ls -l slack.bin
