#!/bin/bash
# Summarise Lean profiler logs (logs/timing3/*.log, from timing-prof.sh).
# Reads only the final "cumulative profiling times:" block of each log (no double counting).
# check_s = elaboration + tactic execution + type checking + typeclass inference
#           (the cost of the check itself; `decide +kernel` kernel time lands in "type checking").
# fixed overhead (import, initialization, interpretation) is listed separately.
D=${1:-logs/timing3}
printf "%-30s %10s %10s %10s %10s %10s %6s\n" file check_s elab_s tactic_s kernel_s import_s exit
for f in $D/T*.log; do
  n=$(basename $f .log)
  awk -v n="$n" '
    function sec(v) { if (v ~ /ms$/) { sub(/ms$/, "", v); return v / 1000 } sub(/s$/, "", v); return v + 0 }
    /^cumulative profiling times:/ { c = 1; next }
    c && /^\t/ { v = $NF; $NF = ""; k = $0; gsub(/^[ \t]+|[ \t]+$/, "", k); t[k] = sec(v); next }
    /^EXIT/ { ex = $2 }
    END {
      chk = t["elaboration"] + t["tactic execution"] + t["type checking"] + t["typeclass inference"]
      printf "%-30s %10.3f %10.3f %10.3f %10.3f %10.3f %6s\n", n, chk, t["elaboration"], t["tactic execution"], t["type checking"], t["import"], ex
    }' $f
done
