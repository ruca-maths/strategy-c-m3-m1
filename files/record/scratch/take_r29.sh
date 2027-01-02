#!/bin/bash
# take_r29.sh <番号>:<候補>... : 補題検証の結果を確かめて rounds/R29/verdicts に置く
export PYTHONUTF8=1
for a in "$@"; do n=${a%%:*}; k=${a##*:}; f=record/calls/$n-13-C-R29-$k.json
python record/scratch/chk.py $f 13 && cp $f rounds/R29/verdicts/C-R29-$k.json; done; git status --short | grep -v 'calls/\|R29\|_r29\|STATE'
