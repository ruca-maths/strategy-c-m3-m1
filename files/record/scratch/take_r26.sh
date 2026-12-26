#!/bin/bash
# take_r26.sh <NN> : 補題検証の結果を確かめて rounds/R26/verdicts に置く
export PYTHONUTF8=1
i=1043; for k in 01 02 03 04 11 12 13 14 21 22 23 31 32; do i=$((i+1)); [ $k = $1 ] && n=$i; done
f=record/calls/$n-13-C-R26-$1.json
python record/scratch/chk.py $f 13 && cp $f rounds/R26/verdicts/C-R26-$1.json; git status --short | grep -v 'calls/\|R26\|_r26\|STATE'
