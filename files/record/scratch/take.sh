#!/bin/bash
# take.sh <NN> : 補題検証の結果を確かめて rounds/R22/verdicts に置く
export PYTHONUTF8=1
n=$(printf %d "$((10#$1+894))"); f=record/calls/$n-13-C-R22-$1.md
python record/scratch/chk.py $f 13 && cp $f rounds/R22/verdicts/C-R22-$1.json; git status --short | grep -vE 'record/calls/(89|90)|verdicts/C-R22|take.sh'
