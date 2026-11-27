#!/bin/bash
# Makes lean/HappyQEC/Data.lean.extract.txt from the built Data.lean: every line kept verbatim except the
# 42 rows of `certs` (lines starting "  [(" inside `def certs`), each replaced by a stub that keeps its first 60
# characters, its length and its sha256. The certificate rows are min-cut certificates that the kernel re-checks
# in every RT row module (`cutCertOK_sound`), so their values cannot make a false theorem pass.
F=/home/openclaw/.openclaw/workspace-einstein/happy-qec/HappyQEC/Data.lean
O="$(dirname "$0")/../lean/HappyQEC/Data.lean.extract.txt"
{
echo "-- EXTRACT of HappyQEC/Data.lean made by evidence/data_extract.sh at $(date -Is)"
echo "-- full file: $(wc -c < $F) bytes, $(wc -l < $F) lines, sha256 $(sha256sum $F | cut -d' ' -f1)"
awk '
/^def certs/ {inc=1; print; next}
inc && /^  \[\(/ { cmd="printf %s \"" $0 "\" | sha256sum"; cmd | getline h; close(cmd); split(h,a," ");
  printf "  -- [row %d elided: %d chars, sha256 %s] %s...\n", ++r, length($0), a[1], substr($0,1,60); next }
inc && /^\]/ {inc=0}
{print}' $F
} > "$O"
