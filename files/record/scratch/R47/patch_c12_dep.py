import json, pathlib
p = pathlib.Path('record/scratch/R47/cands/C-R47-12.md')
t = p.read_text(encoding='utf-8')
l188 = next(json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip() and json.loads(l)['id'] == 'L-0188')
t2 = t.replace('## 依存\n', '## 依存\nL-0188, ', 1).replace(
    '## 参照される主張の全文（検証用）\n\n',
    f"## 参照される主張の全文（検証用）\n\n### L-0188（{l188['status']} / {l188['formal_status']} (FT-0033)）\n{l188['statement']}\n\n",
    1,
)
assert t != t2
p.write_text(t2, encoding='utf-8', newline='\n')
print('PATCHED C-R47-12.md')
