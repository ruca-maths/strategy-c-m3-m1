import json,re,pathlib
docs={p.stem:p.read_text(encoding='utf-8',errors='replace') for p in sorted(pathlib.Path('ledger/proofs').glob('L-*.md'))}
st={}
for l in open('ledger/ledger.jsonl',encoding='utf-8'):
    if l.strip():
        o=json.loads(l); st[o['id']]=re.sub(r'\s+',' ',o['statement'])
        docs.setdefault(o['id'],o['statement'])
dead={}
for l in open('ledger/dead_ends.jsonl',encoding='utf-8'):
    if l.strip():
        o=json.loads(l); dead[o['id']]=json.dumps(o,ensure_ascii=False)
lit={p.stem:p.read_text(encoding='utf-8',errors='replace') for p in pathlib.Path('literature/requests').glob('*.md')}
Q=[
('1 準基と開性',r'準基'),
('2 σ-イデアル',r'(σ|\\sigma\$?)[-‐ ]*イデアル'),
('3 ≤*-有界',r'≤\*|\\le(q)?\^\*|有限個を除く全ての i で'),
('4 反復量化子',r'∃⁺|∀ᵃ|反復量化子'),
('5 int cl ⋃',r'int\s*\(?cl|int_?\w*\(?\s*cl|\\operatorname\{int\}.{0,12}(overline|cl)'),
('6 正則閉',r'正則閉|cl\(?\s*int'),
('7 非M_1の判定',r'¬\s*(Proj\.)?IsM1|でないための|M_?1\$? ?(空間)?で(は)?ない'),
('8 E_¬CP / C_CP に入らない',r'E_\{?(\\neg|¬)|∉ C_CP|notin C_'),
('9 Y_0, 𝒩_ℚ',r'𝒩_ℚ|\\mathcal\{?N\}?_\{?\\mathbb|Y\(ℝ, ?ℚ|Y_0'),
('10 X_nw^ℕ, Y_0^ℕ',r'X_nw\^|Z_nw|Y_0\^(ℕ|ω)|X_\{nw\}\^'),
('11 E × …',r'E ?(×|\\times)'),
('12 可算積と M_3',r'(可算(無限)?(直)?積|可算冪).{0,60}M_?3|M_?3.{0,60}(可算(無限)?(直)?積|可算冪)'),
('13 可算積と M_1',r'(可算(無限)?(直)?積|可算冪).{0,60}(M_?1|IsM1)|(M_?1|IsM1).{0,60}(可算(無限)?(直)?積|可算冪)'),
('14 ファイバー積・逆極限',r'ファイバー積|引き戻し|逆極限|射影極限|fiber product|pullback'),
('15 境界保存',r'境界保存'),
('16 Z_Φ',r'Z_Φ|Z_\\Phi|Z\(X, ?I'),
('17 有理数値',r'f\(d_n\)|有理数値|f\(q\) ∈ ℚ'),
('18 疎集合の族',r'𝒩_D|𝒩_ℚ|疎集合'),
('19 C_k(ℙ, X_nw)',r'C_k\([^)]{1,12}, ?(X_nw|M\b|Y_0)'),
('20 超空間',r'超空間|Vietoris'),
('追 μ-空間',r'μ-空間|\\mu\$?-空間'),
('追 単射・連続全単射で M_3 や M_1 を引き戻す',r'連続(な)?(全)?単射'),
('追 距離化可能な粗い位相',r'粗い(距離|可分距離)|submetrizable|弱い距離|距離化可能な位相.{0,10}粗'),
]
out=[]
for n,q in Q:
    r=re.compile(q)
    a=[k for k in docs if r.search(docs[k])]; s=[k for k in a if r.search(st.get(k,''))]
    d=[k for k in dead if r.search(dead[k])]; l=[k for k in lit if r.search(lit[k])]
    out.append(f'- **{n}**：補題 {len(a)}（主張に含む {len(s)}：{", ".join(s[:40])}{" …" if len(s)>40 else ""}）／証明だけ：{", ".join([k for k in a if k not in s][:25])}／行き止まり {len(d)}：{", ".join(d[:30])}／文献 {len(l)}：{", ".join(l[:12])}')
open('record/scratch/R62/search.md','w',encoding='utf-8',newline='\n').write('# R62 機械検索（語の検索だけ。数学的な当否は見ていない）\n\n'+'\n'.join(out)+'\n')
print('\n'.join(out))
