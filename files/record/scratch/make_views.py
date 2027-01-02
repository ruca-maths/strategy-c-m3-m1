import json, sys, re

R = sys.argv[1]
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]
sq = lambda s: re.sub(r'\s+', ' ', str(s)).strip()

BRANCH_RE = re.compile(r'(?:^|[\s。；;、:])(\((?:[ivxIVX]{1,4}|[1-9]\d?[a-z]?|[a-e]|[α-ε])\)|（(?:[ivxIVX]{1,4}|[1-9]\d?[a-z]?|[a-e]|[α-ε])）)\s*')

def summarize_truncated_branches(full_s, cut_pos):
    """Extract 1-line summaries of all branch markers appearing after cut_pos."""
    matches = list(BRANCH_RE.finditer(full_s))
    after = [m for m in matches if m.start() >= cut_pos - 2]
    if not after:
        return ''
    items = []
    for idx, m in enumerate(after):
        # Skip likely math references like (1) right after a lemma ID L-xxxx
        prefix = full_s[max(0, m.start() - 10):m.start()]
        if re.search(r'L-\d{4}\s*\]?\s*$', prefix):
            continue
        label = m.group(1)
        end_pos = after[idx + 1].start() if idx + 1 < len(after) else len(full_s)
        chunk = full_s[m.end():end_pos].strip()
        # Keep first sentence (up to first 。 or 120 chars)
        sent = re.split(r'(?<=。)', chunk, maxsplit=1)[0].strip()
        if len(sent) > 120:
            sent = sent[:120] + '…'
        if sent:
            items.append(f'{label} {sent}')
    if not items:
        return ''
    return ' ／ 省略部分の枝番: ' + ' ; '.join(items)

def cut_lemma(s, n, lid):
    if len(s) <= n:
        return s
    rem = len(s) - n
    branch_note = summarize_truncated_branches(s, n)
    return s[:n] + f'［以下省略：残り {rem} 字、全文は ledger/proofs/{lid}.md］' + branch_note

def cut_plain(s, n, ref):
    if len(s) <= n:
        return s
    return s[:n] + f'［以下省略：残り {len(s)-n} 字、全文は {ref}］'

L = rd('ledger/ledger.jsonl')
with open(f'record/scratch/ledger_view_{R}.txt', 'w', encoding='utf-8', newline='\n') as f:
    for o in L:
        n = 600 if int(o['id'][2:]) >= 184 else 260
        lid = o['id']
        f.write(
            f"{lid} [{o['status']}/{o['formal_status']}] "
            f"deps=[{','.join(o.get('depends_on') or [])}]: "
            f"{cut_lemma(sq(o['statement']), n, lid)}\n"
        )

with open(f'record/scratch/dead_ends_view_{R}.txt', 'w', encoding='utf-8', newline='\n') as f:
    for o in rd('ledger/dead_ends.jsonl'):
        d = o.get('statement') or o.get('description') or o.get('approach') or ''
        w = o.get('counterexample') or o.get('reason') or o.get('why_failed') or ''
        f.write(
            f"{o['id']} ({o.get('round')}): {cut_plain(sq(d), 350, 'ledger/dead_ends.jsonl')} | "
            f"反例/理由: {cut_plain(sq(w), 250, 'ledger/dead_ends.jsonl')}\n"
        )

with open(f'record/scratch/attempts_recent_{R}.txt', 'w', encoding='utf-8', newline='\n') as f:
    for o in rd('record/attempts.jsonl')[-16:]:
        f.write(json.dumps(o, ensure_ascii=False) + '\n')
print(f"make_views done for {R}: {len(L)} lemmas")
