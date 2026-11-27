#!/bin/bash
# usage: chk.sh Module/Path.lean  -> logs/<name>.log ; elaborates one file against built deps
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
mkdir -p logs
f="$1"; n=$(echo "$f" | tr '/' '_' | sed 's/\.lean$//')
{ date -Is; echo "lake env lean $f"; /usr/bin/time -v lake env lean "$f"; echo "EXIT $?"; } > "logs/$n.log" 2>&1
grep -E "error|EXIT|Elapsed|Maximum resident" "logs/$n.log" | head -60
