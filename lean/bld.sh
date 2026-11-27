#!/bin/bash
# usage: bld.sh HappyQEC.Module  -> logs/build-<Module>.log (lake build, oleans for dependents)
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
mkdir -p logs
m="$1"
{ date -Is; echo "lake build $m"; /usr/bin/time -v lake build "$m"; echo "EXIT $?"; } > "logs/build-$m.log" 2>&1
grep -E "error|EXIT|Elapsed|Maximum resident" "logs/build-$m.log" | head -40
