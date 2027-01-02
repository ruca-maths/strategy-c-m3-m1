# strip_lean.py <files...> : コメントと example を除いて 1 つにつなぐ（03 に渡す用）
import re,sys
def nc(s):
    out='';i=0;d=0
    while i<len(s):
        if s.startswith('/-',i): d+=1;i+=2;continue
        if d and s.startswith('-/',i): d-=1;i+=2;continue
        if d: i+=1;continue
        if s.startswith('--',i):
            while i<len(s) and s[i]!='\n': i+=1
            continue
        out+=s[i];i+=1
    return out
seen=set()
for f in sys.argv[1:]:
    s=nc(open(f,encoding='utf-8').read())
    s=re.sub(r'(?ms)^example\b.*?(?=^(?:end|namespace|def|abbrev|theorem|lemma|structure|example|section|variable|open)\b|\Z)','',s)
    s=re.sub(r'\n\s*\n+','\n\n',s)
    print(f'-- file: {f.split("/")[-1]}');print(s.strip());print()
