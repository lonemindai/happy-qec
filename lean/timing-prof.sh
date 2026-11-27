#!/bin/bash
# pass 3: Lean's own profiler (-Dprofiler=true, threshold 1 ms) on each timing file, so the check's
# elaboration + kernel time is separated from the import-loading time that dominates wall clock.
# usage: timing-prof.sh files... ; logs to logs/timing3/<file>.log and logs/timing3/summary.txt
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
D=logs/timing3; mkdir -p $D
for f in "$@"; do
  n=$(basename $f .lean)
  { date -Is; echo "lake env lean -Dprofiler=true -Dprofiler.threshold=1 $f (timeout 900s)";
    timeout 900 lake env lean -Dprofiler=true -Dprofiler.threshold=1 $f; echo "EXIT $?"; } > $D/$n.log 2>&1
  # sum every "took <x>ms|s" line (profiler categories: elaboration, tactic execution, type checking, ...)
  tot=$(grep -oE "took [0-9.]+(ms|s)" $D/$n.log | awk '{v=$2; if (v ~ /ms$/) {sub(/ms/,"",v); s+=v/1000} else {sub(/s/,"",v); s+=v}} END {printf "%.3f", s}')
  echo "$n profiled_total_s=$tot $(grep -E '^EXIT' $D/$n.log)" >> $D/summary.txt
done
