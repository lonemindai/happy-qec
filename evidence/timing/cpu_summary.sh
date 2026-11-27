#!/bin/bash
# User/System CPU and wall per timing file for passes 1 and 2, read from the per-file /usr/bin/time -v logs
# in evidence/timing/pass1/ and pass2/ (compacted copies of happy-qec/logs/timing/ and timing2/).
cd "$(dirname "$0")"
printf '%-6s %-32s %9s %9s %10s %s\n' pass file user_s sys_s wall exit
for p in pass1 pass2; do for f in $p/*.log; do
  printf '%-6s %-32s %9s %9s %10s %s\n' $p "$(basename $f .log)" \
    "$(grep -m1 'User time' $f | awk '{print $NF}')" "$(grep -m1 'System time' $f | awk '{print $NF}')" \
    "$(grep -m1 'Elapsed' $f | awk '{print $NF}')" "$(grep -E '^EXIT|Exit status' $f | tail -1 | awk '{print $NF}')"
done; done
