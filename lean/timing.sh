#!/bin/bash
# runs each timing file sequentially, capped at 900 s (memory cap: systemd-run -p MemoryMax=10G); logs to ${TD:-logs/timing}/<file>.log
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
mkdir -p ${TD:-logs/timing}
for f in ${@:-timing/T*.lean}; do
  n=$(basename $f .lean)
  { date -Is; echo "lake env lean $f (timeout 900s, MemoryMax via systemd-run)"; 
    /usr/bin/time -v timeout 900 lake env lean $f; echo "EXIT $?"; } > ${TD:-logs/timing}/$n.log 2>&1
  echo "$n $(grep -E 'Elapsed' ${TD:-logs/timing}/$n.log | awk '{print $NF}') $(grep -E '^EXIT' ${TD:-logs/timing}/$n.log)" >> ${TD:-logs/timing}/summary.txt
done
