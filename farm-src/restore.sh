#!/bin/sh
# farm-src/tmp/* 를 /tmp 로 되살림 (빌드 스크립트가 /tmp/... 경로를 씀)
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
cp -r "$HERE/tmp/." /tmp/
[ -f /tmp/ph/build/pefix.py ] && echo "재료를 /tmp 에 풀었습니다. farm-src/BUILD.md 를 보세요."
