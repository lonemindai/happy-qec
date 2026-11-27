#!/bin/bash
# Regenerates SUMMARY.txt: one line per HappyQEC module (every HappyQEC/*.lean and HappyQEC/RTRows/*.lean),
# from its own `lake build <module>` log in happy-qec/logs (bld.sh / rtrows.sh). Prints MISSING if a module has no log.
H=/home/openclaw/.openclaw/workspace-einstein/happy-qec
echo "# module | log start | EXIT | wall | max RSS kB   (generated $(date -Is) from happy-qec/logs/build-*.log)"
n=0
for f in $H/HappyQEC/*.lean $H/HappyQEC/RTRows/*.lean; do
  m=HappyQEC.$(realpath --relative-to=$H/HappyQEC $f | sed 's#/#.#g; s#\.lean$##'); n=$((n+1))
  L=$H/logs/build-$m.log
  if [ -f "$L" ]; then
    echo "$m | $(head -1 $L) | $(grep -E '^EXIT' $L | tail -1) | $(grep -E 'Elapsed' $L | awk '{print $NF}') | $(grep -E 'Maximum resident' $L | awk '{print $NF}')"
  else echo "$m | MISSING"; fi
done
echo "modules=$n"
