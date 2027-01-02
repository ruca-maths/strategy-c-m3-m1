import re,sys
R,s=sys.argv[1:3]
out=[];skip=False;n=0
for l in open(f'rounds/{R}/drafts/{s}.md',encoding='utf-8'):
    if re.match(r'^##\s+.*自己点検',l): skip=True
    elif skip and re.match(r'^##\s',l): skip=False
    if skip: n+=1
    else: out.append(l)
open(f'rounds/{R}/drafts/{s}_stripped.md','w',encoding='utf-8',newline='\n').writelines(out)
print(s,len(out),'removed',n)
