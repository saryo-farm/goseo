import json,re,sys,subprocess
sys.argv=['x','/tmp/ph/ph.il']
src=open('/tmp/ph/ph.il',encoding='utf-8').read().split('\n')
exec(open('/tmp/rab/build/split.py').read().split("print(len(blocks))")[0].replace("src=open(sys.argv[1],encoding='utf-8').read().split('\\n')",""))
def name(b):
    for l in src[b['start']:b['end']+1]:
        s=l.strip()
        if s.startswith('.class'): return s.split()[-1]
    return ''
first=blocks[0]['start']; header=src[:first]
viewer={'ViewerPanel','ThumbBar','ImgView','ViewHint'}
keep=[];dllb=[]
for b in blocks:
    n=name(b); seg=src[b['start']:b['end']+1]
    if n in viewer: continue
    keep+=seg+['']
    if n not in ('MainForm','Program'): dllb+=seg+['']
def publicize(lines):
    out=[]
    for l in lines:
        s=l.lstrip()
        if s.startswith('.class '):
            l=re.sub(r'\.class (nested )?(private|assembly|famandassem|family|famorassem) ', lambda m: '.class '+(m.group(1) or '')+'public ', l)
        elif s.startswith('.method ') or s.startswith('.field '):
            l=re.sub(r'^(\s*\.(?:method|field)\s+)(private|assembly|famandassem|family|famorassem)\b', r'\1public', l)
        out.append(l)
    return out
q=lambda ls:[re.sub(r"(?<!['\w])([0-9A-F]{64})(?!['\w])", r"'\1'", l) for l in ls]
dllb=q(publicize(dllb)); keep=q(keep)
hdr='\n'.join(header)
open('engine_dll.il','w',encoding='utf-8').write(hdr.replace(".assembly 'SaryoPhoto'",".assembly 'PhEngine'")+'\n'+'\n'.join(dllb))
json.dump({'header':header,'keep':keep},open('parts.json','w'))
print('ok',len(keep),len(dllb))
