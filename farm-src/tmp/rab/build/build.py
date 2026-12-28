import json,re,sys
src=open('/tmp/rab/rab.il',encoding='utf-8').read().split('\n')
blocks=json.load(open('blocks.json'))
first=blocks[0]['start']
header=src[:first]
def blk(b): return src[b['start']:b['end']+1]
def name(b):
    for l in blk(b):
        s=l.strip()
        if s.startswith('.class'): return s.split()[-1]
    return ''
skip_ui={'Item','Job','MainForm'}
engine=[];program=[]
for b in blocks:
    n=name(b)
    if n in skip_ui: continue
    if n=='Program': program+=blk(b)+['']
    else: engine+=blk(b)+['']
def publicize(lines):
    out=[]
    for l in lines:
        s=l.lstrip()
        if s.startswith('.class '):
            l=re.sub(r'\.class (nested )?(private|assembly|famandassem|family|famorassem) ', lambda m: '.class '+(m.group(1) or '')+'public ', l)
            l=l.replace('.class private ','.class public ')
        elif s.startswith('.method ') or s.startswith('.field '):
            l=re.sub(r'^(\s*\.(?:method|field)\s+)(private|assembly|famandassem|family|famorassem)\b', r'\1public', l)
        out.append(l)
    return out
engine=publicize(engine)
hdr='\n'.join(header)
open('engine_dll.il','w',encoding='utf-8').write(hdr.replace(".assembly 'SizeFitResizer'",".assembly 'SfrEngine'").replace('.module SizeFitResizer.exe','.module SfrEngine.dll')+'\n'+'\n'.join(engine))
json.dump({'header':header,'engine':engine,'program':program},open('parts.json','w'))
print(len(engine),len(program))
