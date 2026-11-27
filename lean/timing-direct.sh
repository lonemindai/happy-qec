#!/bin/bash
# pass 4: run `lean` itself (not `lake env lean`) under /usr/bin/time and timeout, so the
# measured process is the one doing the work and the 900 s cap kills it directly.
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
LP=$(lake env printenv LEAN_PATH); LEAN=$(lake env which lean)
TD=logs/timing4; mkdir -p $TD
for f in "$@"; do
  n=$(basename $f .lean)
  { date -Is; echo "LEAN_PATH=<lake env> $LEAN $f (timeout -s KILL 900s; lean is the direct child of time)";
    LEAN_PATH=$LP /usr/bin/time -v timeout -s KILL 900 $LEAN $f; echo "EXIT $?"; date -Is; } > $TD/$n.log 2>&1
done
echo "done $(date -Is)" >> $TD/done.txt
