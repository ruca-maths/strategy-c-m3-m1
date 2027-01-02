#!/bin/bash
# take_r28.sh <NN>... : 補題検証の結果を確かめて rounds/R28/verdicts に置く
export PYTHONUTF8=1
for a in "$@"; do i=1120; for k in 11 12 21 31 32 33 34 35; do i=$((i+1)); [ $k = $a ] && n=$i; done
f=record/calls/$n-13-C-R28-$a.json
python record/scratch/chk.py $f 13 && cp $f rounds/R28/verdicts/C-R28-$a.json; done; git status --short | grep -v 'calls/\|R28\|_r28\|STATE'
