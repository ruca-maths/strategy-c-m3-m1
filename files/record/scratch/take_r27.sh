#!/bin/bash
# take_r27.sh <NN>... : 補題検証の結果を確かめて rounds/R27/verdicts に置く
export PYTHONUTF8=1
for a in "$@"; do i=1080; for k in 01 11 12 13 51 21 22 23 24 25 26 27 31 32 33 34 35 36; do i=$((i+1)); [ $k = $a ] && n=$i; done
f=record/calls/$n-13-C-R27-$a.json
python record/scratch/chk.py $f 13 && cp $f rounds/R27/verdicts/C-R27-$a.json; done; git status --short | grep -v 'calls/\|R27\|_r27\|STATE'
