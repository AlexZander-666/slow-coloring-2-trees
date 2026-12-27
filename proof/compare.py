from pathlib import Path
a=Path('table.log').read_text().splitlines()[1:]
b=Path('second.log').read_text().splitlines()[1:]
assert len(a)==len(b)==11
for i,(p,q) in enumerate(zip(a,b),2):
    x=p.split()
    y,arms=q.split('|')
    assert int(x[0])==i and x[:2]+x[7:]==y.split()
    assert len(arms.split())==int(x[7].split('x')[1])
    if i in (10,11,12):assert list(map(int,arms.split()))=={10:[8],11:[9],12:[4,7,8]}[i]
    print(i,x[1],'histogram agrees, min-group sizes',arms.strip())
print('total',sum(int(p.split()[1]) for p in a))
