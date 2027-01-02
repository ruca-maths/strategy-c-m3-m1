"""M_1 判定・障害に関わる一般の補題を、主張を切らずに分割ファイルで並べ、
先頭にコンパクトな索引（<= 15,000 字）を作る。
Usage: python -X utf8 record/scratch/make_criteria.py R55"""
import json, re, sys, pathlib

R = sys.argv[1]
LIMIT = 15000
L = [json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip()]

m1 = re.compile(r'M_1|M₁|IsM1')
m3 = re.compile(r'M_3|M₃|IsM3')
spec = re.compile(r'C_k\(|X_nw|Z_nw|Y_\{?3,1|Y_0|P_fan|P_\{\\mathrm\{fan|S_2|A\(E\)|\\mathcal K_S|\\Psi')
concl = re.compile(r'(M_1|M₁|IsM1)[^。；;]{0,60}(である|成り立つ|となる|満たす|同値)')
FORCE = {'L-0166', 'L-0188', 'L-0281', 'L-0370', 'L-0434', 'L-0438', 'L-0441', 'L-0446', 'L-0447', 'L-0471', 'L-0480', 'L-0557', 'L-0559', 'L-0578', 'L-0636', 'L-0637', 'L-0638'}

out = [
    o for o in L
    if o['id'] in FORCE
    or (m1.search(o['statement']) and m3.search(o['statement']) and concl.search(o['statement']) and not spec.search(o['statement']))
]

# Remove old split files for this round
for p in pathlib.Path('record/scratch').glob(f'm1_criteria_{R}_part*.md'):
    p.unlink()

def classify_conclusion(stmt):
    s = stmt
    tags = []
    if re.search(r'(?:IsM1\([A-Za-z0-9_]+\)|全体.*M_1|は\s*M_1\s*である|M_1\s*空間である|Proj\.IsM1\s*(?:である|\(|[A-Z]))', s):
        tags.append('全体が M_1')
    if re.search(r'C_CP|∈\s*C_\\mathrm\{CP\}|単一\s*CP\s*(?:開|閉)近傍基', s):
        tags.append('ある点が C_CP に入る')
    if re.search(r'A_H[^。；;]{0,25}(?:≠\s*∅|空でない|nonempty|に属する|に入る)', s):
        tags.append('A_H が空でない')
    if re.search(r'K_H[^。；;]{0,25}(?:=\s*∅|空である|空集合)', s):
        tags.append('K_H が空')
    if re.search(r'(?:部分空間|閉像|商|連続.*像|同相|埋め込み|開部分空間|閉部分空間|レトラクト|直積)[^。；;]{0,40}(?:M_1|M_3|IsM1|IsM3|遺伝|保存|不変)', s):
        tags.append('部分空間や像への遺伝')
    if not tags:
        tags.append('その他')
    return '/'.join(tags)

def classify_hyp(hyps, stmt):
    s = (' '.join(hyps) if isinstance(hyps, list) else str(hyps or '')) + ' ' + stmt[:260]
    tags = []
    if re.search(r'局所閉|locally\s*closed', s, re.I): tags.append('局所閉被覆')
    if re.search(r'閉集合.*(?:列|可算|⋃)|σ-閉|F_σ|可算和', s): tags.append('可算閉被覆')
    if re.search(r'閉集合.*F|補集合|X\s*∖\s*F', s): tags.append('閉+補')
    if re.search(r'距離化|metriz', s, re.I): tags.append('距離')
    if re.search(r'Fr[eé]chet|逐次|第一可算|first\s*count', s, re.I): tags.append('FU/第一可算')
    if re.search(r'\(E\)|CP\s*外開基', s): tags.append('(E)')
    if re.search(r'\(P\)', s): tags.append('(P)')
    if re.search(r'K_H', s): tags.append('K_H')
    if re.search(r'A_H', s): tags.append('A_H')
    if re.search(r'μ|ミュー', s): tags.append('μ')
    if re.search(r'G_δ|G_\\delta', s): tags.append('G_δ')
    if re.search(r'cl\s*V|正則閉|開集合.*閉包', s): tags.append('開集合閉包')
    if not tags:
        if re.search(r'M_3|IsM3', s): tags.append('M_3')
        else: tags.append('一般')
    return ','.join(tags[:4])

def branch_labels(stmt):
    found = []
    for m in re.finditer(r'(?:^|[\s。；;、:])(\((?:[ivx]{1,4}|[1-9]\d?[a-z]?)\))', stmt):
        lab = m.group(1)
        # Skip likely citation markers right after L-xxxx
        pref = stmt[max(0, m.start() - 10):m.start()]
        if re.search(r'L-\d{4}\s*\]?\s*$', pref):
            continue
        if lab not in found:
            found.append(lab)
    return ','.join(found[:8]) if found else '-'

# Split full statements into part files strictly <= LIMIT chars
header_tpl = '# M_1 判定に関わる一般の補題（{R} part{k}）\n（主張は全文。索引は m1_criteria_{R}_index.md）\n\n'
parts = []
cur_lines = []
cur_len = 0
part_num = 1
part_map = {}

def flush_part(pnum, lines):
    fname = f'record/scratch/m1_criteria_{R}_part{pnum}.md'
    body = header_tpl.format(R=R, k=pnum) + ''.join(lines)
    assert len(body) <= LIMIT, f'{fname} exceeds {LIMIT}: {len(body)}'
    open(fname, 'w', encoding='utf-8', newline='\n').write(body)
    parts.append((pnum, fname, len(body)))

for o in out:
    entry = f"## {o['id']} [{o['status']}/{o['formal_status']}]\n{o['statement'].strip()}\n\n"
    # Handle single oversized lemma gracefully (should not normally happen)
    if len(header_tpl.format(R=R, k=part_num)) + len(entry) > LIMIT:
        if cur_lines:
            flush_part(part_num, cur_lines)
            part_num += 1
            cur_lines = []
            cur_len = 0
        # Split oversized lemma across chunks by paragraph/sentence
        hdr = f"## {o['id']} [{o['status']}/{o['formal_status']}]（分割続き）\n"
        max_chunk = LIMIT - len(header_tpl.format(R=R, k=part_num)) - len(hdr) - 100
        text = o['statement'].strip()
        pnames = []
        for idx in range(0, len(text), max_chunk):
            chunk = text[idx:idx + max_chunk]
            flush_part(part_num, [f"## {o['id']} [{o['status']}/{o['formal_status']}]" + ("" if idx == 0 else "（続き）") + "\n" + chunk + "\n\n"])
            pnames.append(f'part{part_num}')
            part_num += 1
        part_map[o['id']] = '+'.join(pnames)
        continue
    if cur_lines and len(header_tpl.format(R=R, k=part_num)) + cur_len + len(entry) > LIMIT:
        flush_part(part_num, cur_lines)
        part_num += 1
        cur_lines = []
        cur_len = 0
    cur_lines.append(entry)
    cur_len += len(entry)
    part_map[o['id']] = f'part{part_num}'

if cur_lines:
    flush_part(part_num, cur_lines)

# Build compact index strictly <= LIMIT chars
idx_header = (
    f'# M_1 判定に関わる一般の補題 索引（{R}、全 {len(out)} 件、全文は {len(parts)} 分割）\n'
    f'形式: `ID | 枝番 | 状態/形式 | 仮定の型 | 結論の型 | ファイル`\n'
    f'注: 語による機械抽出。ここにないことは台帳にないことを意味しない。計画確定前に進行役が ledger/proofs/ を全文検索する。\n\n'
)
idx_rows = []
for o in out:
    lid = o['id']
    br = branch_labels(o['statement'])
    st = f"{o['status'][:2]}/{o['formal_status'][:2]}"
    ht = classify_hyp(o.get('hypotheses'), o['statement'])
    ct = classify_conclusion(o['statement'])
    pn = part_map[lid]
    idx_rows.append(f"{lid} | {br} | {st} | {ht} | {ct} | {pn}\n")

idx_text = idx_header + ''.join(idx_rows)
idx_path = f'record/scratch/m1_criteria_{R}_index.md'
assert len(idx_text) <= LIMIT, f'{idx_path} exceeds {LIMIT}: {len(idx_text)}'
open(idx_path, 'w', encoding='utf-8', newline='\n').write(idx_text)

print(f'index: {idx_path} ({len(idx_text)} chars), parts: {len(parts)}, lemmas: {len(out)}')
for pnum, fname, ln in parts:
    print(f'  part{pnum}: {fname} ({ln} chars)')
