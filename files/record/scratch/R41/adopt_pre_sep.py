import json, pathlib

# Copy verdict to rounds/R41/verdicts/C-R41-00.json
v_text = pathlib.Path('record/calls/1490-13-C-R41-00.json').read_text(encoding='utf-8')
v = json.loads(v_text)
assert v['verdict'] == '合格' and v['confidence'] >= 0.7
pathlib.Path('rounds/R41/verdicts/C-R41-00.json').write_text(v_text, encoding='utf-8', newline='\n')

# Extract candidate parts from C-R41-00.md
raw = pathlib.Path('record/scratch/R41/cands/C-R41-00.md').read_text(encoding='utf-8')
body = raw.split('\n---\n')[0]
st = body.split('## 主張\n')[1].split('\n\n## 仮定\n')[0].strip()
hy = [l[2:].strip() for l in body.split('## 仮定\n')[1].split('\n\n## 依存\n')[0].strip().splitlines() if l.startswith('- ')]
deps = [x.strip() for x in body.split('## 依存\n')[1].split('\n\n## 証明\n')[0].strip().split(',')]
proof = body.split('## 証明\n')[1].strip()

# Apply all 4 Rule-3 1-line suggested_fix edits verbatim
r1_old = r'$\mathbb{N}$ の整列性により、$a_0 := \min g(I)$、$a_{k+1} := \min (g(I) \setminus \{a_0, \dots, a_k\})$ と帰納的に定義できる（各段階で $g(I)$ は無限ゆえ差集合は非空）。定義より全ての $k \in \mathbb{N}$ で $a_k < a_{k+1}$ であるから $k \mapsto a_k$ は単射であり、帰納法で $a_k \ge k$ が成り立つ。'
r1_new = r'$\mathbb{N}$ の整列性により、$S_0 := g(I)$、$S_{k+1} := g(I) \setminus \{a_0, \dots, a_k\}$ とおき、$a_k := \min S_k$ と帰納的に定義できる（各段階で $g(I)$ は無限、$\{a_0, \dots, a_{k-1}\}$ は有限ゆえ $S_k$ は非空）。$a_{k+1} \in S_{k+1} \subseteq S_k$ より $a_k = \min S_k \le a_{k+1}$ であり、また $a_{k+1} \notin \{a_0, \dots, a_k\}$ より $a_{k+1} \neq a_k$ なので、全ての $k \in \mathbb{N}$ で $a_k < a_{k+1}$ である。よって $k \mapsto a_k$ は単射であり、帰納法で $a_k \ge k$ が成り立つ。'
assert proof.count(r1_old) == 1
proof = proof.replace(r1_old, r1_new)

r2_old = r'$a_m \ge m$ より $a_k > m$ を満たす $k$（例：$k = m + 1$）が存在するので、そのような最小の $k$ をとる。'
r2_new = r'$a_{m+1} > a_m \ge m$ より $a_k > m$ を満たす $k$（例：$k = m + 1$）が存在するので、そのような最小の $k$ をとる。'
assert proof.count(r2_old) == 1
proof = proof.replace(r2_old, r2_new)

r3_old = r'したがって $k \mapsto a_k$ は全単射 $\mathbb{N} \to g(I)$ であり、$g^{-1} : g(I) \to I$ との合成で全単射 $\mathbb{N} \to I$ を得る。'
r3_new = r'したがって $k \mapsto a_k$ は全単射 $\mathbb{N} \to g(I)$ である。$g$ は像 $g(I)$ への写像として全単射ゆえ逆写像 $g^{-1} : g(I) \to I$ も全単射であり、$k \mapsto a_k$ との合成で全単射 $\mathbb{N} \to I$ を得る。'
assert proof.count(r3_old) == 1
proof = proof.replace(r3_old, r3_new)

r4_old = r'ステップ 3.8 より $\mathrm{Iso}(Y)$ は高々可算でもあるので、ステップ 2.3 と同じ構成（整列性により単射像 $h(\mathrm{Iso}(Y)) \subseteq \mathbb{N}$ を狭義単調に枚挙）により全単射 $\mathbb{N} \to \mathrm{Iso}(Y)$ が存在し、$\mathrm{Iso}(Y) = D$ は可算無限である。'
r4_new = r'ステップ 3.8 の単射 $g := h|_{\mathrm{Iso}(Y)} : \mathrm{Iso}(Y) \to \mathbb{N}$ による像 $g(\mathrm{Iso}(Y)) \subseteq \mathbb{N}$ は無限集合であるので、ステップ 2.3 と同じ構成（整列性により $g(\mathrm{Iso}(Y))$ を狭義単調に枚挙）により全単射 $\mathbb{N} \to \mathrm{Iso}(Y)$ が存在し、$\mathrm{Iso}(Y) = D$ は可算無限である。'
assert proof.count(r4_old) == 1
proof = proof.replace(r4_old, r4_new)

# Verify ledger counts before appending
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]
L = rd('ledger/ledger.jsonl')
assert len(L) == 470, f'Expected 470, got {len(L)}'
ids = {o['id'] for o in L}
for d in deps:
    assert d in ids, f'Missing dep: {d}'

note = (
    "R41 前処理（引き継ぎ (i)）単独検証: 合格（confidence: 0.9、規則 3）。"
    "軽微な注記 4 件（rounds/R41/verdicts/C-R41-00.json）の差し替え文をすべて証明に適用済み"
    "（適用箇所: ステップ 2.3 の S_k 定義・狭義単調性、ステップ 2.3 の a_{m+1}>a_m≥m、ステップ 2.3 の g^{-1} 全単射性、ステップ 3.9 の g:=h|_{Iso(Y)} の像）。"
    "これにより (3) で L-0397（LLM 検証のみ・形式未着手・文献書き起こし）の下で Φ_sep ⇔ Ψ_sep ⇔ Ψ_sep^∞ が確認された。"
)

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

lg_entry = dict(
    id='L-0471', provisional_id='C-R41-00', statement=st, hypotheses=hy,
    depends_on=sorted(set(deps)), unverified_premises=[],
    status='非形式検証済み', formal_status='未着手',
    source='R41-pre-sep/D-L1', round='R41', confidence=v['confidence'], difficulty='S',
    proof_file='ledger/proofs/L-0471.md', notes=note
)
q_entry = dict(
    id='L-0471', provisional_id='C-R41-00', priority=471, difficulty='S',
    source='R41-pre-sep/D-L1', round='R41', status='queued', split_note='', statement=st
)
app('ledger/ledger.jsonl', [lg_entry])
app('formal/queue.jsonl', [q_entry])

iss = ''.join(f"- {x['location']}: {x['description']}（差し替え文を証明に適用済み）\n" for x in v['issues'])
pathlib.Path('ledger/proofs/L-0471.md').write_text(
    f"# L-0471\n\n"
    f"- **仮ID**: C-R41-00\n"
    f"- **出典**: R41-pre-sep/D-L1（ラウンド R41 前処理）\n"
    f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
    f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}、規則 3。軽微な指摘 4 件の差し替え文を証明に適用済み）\n"
    f"- **難易度見積もり**: S\n\n"
    f"## 主張\n{st}\n\n"
    f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
    f"\n## 依存補題\n" + ''.join(f'- [{d}]\n' for d in sorted(set(deps))) +
    f"\n## 未検証の前提\nなし（ただし (3) は仮定として `[L-0397]` を明示。`[L-0397]` は非形式検証済み・LLM 検証のみ・形式未着手・文献書き起こし）\n"
    f"\n## 証明\n{proof}\n\n"
    f"## 検証注記（軽微）\n{iss}",
    encoding='utf-8',
    newline='\n',
)
assert len(rd('ledger/ledger.jsonl')) == 471
print('OK: L-0471 adopted, ledger count = 471')
