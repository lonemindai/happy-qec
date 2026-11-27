#!/bin/bash
set -x
export PATH="$HOME/.elan/bin:/usr/local/bin:/usr/bin:/bin"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
date -Is
elan --version
lake update 2>&1 | tail -20
cat lake-manifest.json | grep -E '"name"|"rev"'
lake exe cache get 2>&1 | tail -5
date -Is
/usr/bin/time -v lake build QEC > build-qec.log 2>&1; echo BUILD_EXIT=$?; tail -40 build-qec.log
date -Is
