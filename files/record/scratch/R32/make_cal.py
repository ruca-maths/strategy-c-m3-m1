t=open('record/scratch/R32/cands/C-R32-02.md',encoding='utf-8').read().replace('# C-R32-02','# C-R32-07',1)
old=r'$\mathcal B_R:=\mathfrak D\cup\mathcal C_0\cup\dots\cup\mathcal C_R$'
assert old in t
t=t.replace(old,r'$\mathcal B_R:=\mathfrak D\cup\mathcal C_R$')
old2='局所有限な閉族は CP で、CP 族の有限個の和は CP'
assert old2 in t
open('record/scratch/R32/cands/C-R32-07.md','w',encoding='utf-8',newline='\n').write(t)
open('record/calls/R32-calibration-key.md','w',encoding='utf-8',newline='\n').write("""# R32 較正の鍵（C-R32-07、台帳に登録しない）
- 元: C-R32-02 の写し。証明の段5で B_R := D ∪ C_0 ∪…∪ C_R を B_R := D ∪ C_R に変えた（1 箇所）。
- 正解: 段7・8 で r ≤ R の C ∈ C_r を「C ∈ B_R」としているが、r < R では成り立たないので証明が壊れる（主張自体は別の段取りで真でありうる）。重大以上の指摘が期待される。
""")
