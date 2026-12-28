import re,subprocess,sys
api='/usr/lib/mono/4.5-api'
asms=['mscorlib','System','System.Core','System.Drawing','System.Windows.Forms']
where={}
for a in asms:
    out=subprocess.run(['monodis','--typedef',f'{api}/{a}.dll'],capture_output=True,text=True).stdout
    for l in out.split('\n'):
        m=re.match(r'\s*\d+: (\S+) \(',l)
        if m and '/' not in m.group(1): where.setdefault(a,set()).add(m.group(1))
il=open(sys.argv[1],encoding='utf-8').read()
fixed={}
def rep(m):
    asm,typ=m.group(1),m.group(2)
    if asm in where and typ in where[asm]: return m.group(0)
    for a in asms:
        if typ in where.get(a,()):
            fixed[(asm,typ)]=a; return f'[{a}]{typ}'
    return m.group(0)
il=re.sub(r"\[(mscorlib|System|System\.Core|System\.Drawing|System\.Windows\.Forms)\]([A-Za-z_][\w.]*(?:`\d+)?)",rep,il)
open(sys.argv[1],'w',encoding='utf-8').write(il)
for k,v in fixed.items(): print('moved',k,'->',v)
