#!/bin/bash
# builds HappyQEC.RT then each RT row module sequentially (RAM guard), then RTAll
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
mkdir -p logs
L=logs/rtrows.log
echo "start $(date -Is)" > $L
./bld.sh HappyQEC.RT >> $L 2>&1
for r in $(seq -w 0 41); do
  ./bld.sh HappyQEC.RTRows.R$r >> $L 2>&1
  echo "row $r $(date -Is) $(grep -E '^EXIT' logs/build-HappyQEC.RTRows.R$r.log)" >> $L
done
./bld.sh HappyQEC.RTAll >> $L 2>&1
echo "done $(date -Is)" >> $L
