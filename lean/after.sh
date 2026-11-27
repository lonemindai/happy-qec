#!/bin/bash
# waits for the rtrows unit to finish, then builds Signs and Tile, then runs the timing files
export PATH="$HOME/.elan/bin:$PATH"
cd /home/openclaw/.openclaw/workspace-einstein/happy-qec
L=logs/after.log
echo "wait $(date -Is)" > $L
while systemctl --user is-active --quiet rtrows; do sleep 30; done
echo "rtrows finished $(date -Is)" >> $L
./bld.sh HappyQEC.Signs >> $L 2>&1
./bld.sh HappyQEC.Tile >> $L 2>&1
./timing.sh >> $L 2>&1
echo "done $(date -Is)" >> $L
