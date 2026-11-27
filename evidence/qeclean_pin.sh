#!/bin/bash
# Records QECLean's own pin: its lean-toolchain file, the checked-out commit, tags at that commit, and our toolchain.
Q=/home/openclaw/.openclaw/workspace-einstein/happy-qec/.lake/packages/QEC
date -Is
echo "== QECLean lean-toolchain ($Q/lean-toolchain)"; cat $Q/lean-toolchain
echo "== our lean-toolchain"; cat /home/openclaw/.openclaw/workspace-einstein/happy-qec/lean-toolchain
echo "== QECLean HEAD"; git -C $Q rev-parse HEAD
echo "== tags pointing at HEAD"; git -C $Q tag --points-at HEAD
echo "== git describe"; git -C $Q describe --tags --always
echo "== remote"; git -C $Q remote -v | head -1
echo "== lean --version"; /home/openclaw/.elan/bin/lean --version
