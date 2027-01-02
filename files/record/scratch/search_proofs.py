"""Search ledger/proofs/L-*.md (and ledger/ledger.jsonl) for exact terms or regexes.
Prints hit counts and sorted matching L-xxxx IDs per query.
Usage:
  python -X utf8 record/scratch/search_proofs.py "term1" "term2" ...
  python -X utf8 record/scratch/search_proofs.py --file queries.txt [--regex] [--out report.md]
"""
import argparse, json, pathlib, re, sys

def load_docs():
    docs = {}
    for p in sorted(pathlib.Path('ledger/proofs').glob('L-*.md')):
        docs[p.stem] = p.read_text(encoding='utf-8', errors='replace')
    # Ensure ledger.jsonl statements are also indexed in case any proof file is missing
    for line in open('ledger/ledger.jsonl', encoding='utf-8'):
        if not line.strip():
            continue
        o = json.loads(line)
        lid = o['id']
        if lid not in docs:
            docs[lid] = o.get('statement', '')
    return docs

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('terms', nargs='*')
    ap.add_argument('--file', help='UTF-8 file with one query per line')
    ap.add_argument('--regex', action='store_true', help='Treat queries as regexes')
    ap.add_argument('--out', help='Optional markdown output path')
    ap.add_argument('--max-ids', type=int, default=60, help='Max IDs to display inline per query')
    args = ap.parse_args()

    queries = list(args.terms)
    if args.file:
        for line in open(args.file, encoding='utf-8'):
            s = line.strip()
            if s and not s.startswith('#'):
                queries.append(s)
    if not queries:
        print('No queries provided.', file=sys.stderr)
        sys.exit(2)

    docs = load_docs()
    lines = [f'# ledger/proofs/ 全文機械検索結果（対象 {len(docs)} 件）', '']
    for q in queries:
        pat = re.compile(q if args.regex else re.escape(q))
        hits = sorted(lid for lid, txt in docs.items() if pat.search(txt))
        shown = hits[:args.max_ids]
        suffix = f' …（他 {len(hits) - len(shown)} 件）' if len(hits) > len(shown) else ''
        id_str = ', '.join(shown) if shown else 'なし'
        lines.append(f'- `{q}`: **{len(hits)} 件** — {id_str}{suffix}')
    report = '\n'.join(lines) + '\n'
    if args.out:
        pathlib.Path(args.out).write_text(report, encoding='utf-8', newline='\n')
    print(report)

if __name__ == '__main__':
    main()
