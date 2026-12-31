import json,re,subprocess
p=json.load(open('/tmp/rab/build/parts.json'))
ui=open('/tmp/rab/build/ui.il',encoding='utf-8').read().split('\n')
# find ui externs and body (after .module line)
ext=[];body_start=None;i=0
while i<len(ui):
    l=ui[i]
    if l.startswith('.assembly extern'):
        name=l.split()[-1]; blk=[l]; i+=1
        while not ui[i].startswith('}'): blk.append(ui[i]); i+=1
        blk.append(ui[i]); ext.append((name,blk))
    if l.startswith('.module'): body_start=i+1; break
    i+=1
body=ui[body_start:]
body=[re.sub(r"(?<!['\w])([0-9A-F]{64})(?!['\w])", r"'\1'", l) for l in body]
body='\n'.join(body).replace('[SfrEngine]','').replace("'<PrivateImplementationDetails>'","'<PrivateImplementationDetailsUI>'")
hdr='\n'.join(p['header'])
have=set(re.findall(r"^\.assembly extern (\S+)",hdr,re.M))
add=''
for name,blk in ext:
    if name=='SfrEngine' or name in have: continue
    add+='\n'.join(blk)+'\n'
hdr=add+hdr
hdr=hdr.replace("(01 00 07 31 2E 38 2E 30 2E 30 00 00 )","(01 00 07 32 2E 30 2E 30 2E 30 00 00 )").replace(".ver  1:8:0:0",".ver  2:0:0:0")
data=open('/tmp/rab/build/data.il').read()
uidata=''
# 2.0: 차분한 모양 — Theme 색 필드 initonly 떼기, Theme.Mascot·머리띠 그림을 FarmCalm 으로
eng='\n'.join(p['engine'])
a=eng.index('beforefieldinit Theme\n'); b=eng.index('} // end of class SizeFitResizer.Theme', a)
th=eng[a:b].replace('.field  public static initonly  valuetype [System.Drawing]System.Drawing.Color','.field  public static  valuetype [System.Drawing]System.Drawing.Color')
mm=re.search(r'default class \[System.Drawing\]System.Drawing.Image get_Mascot \(\)[^{]*\{', th)
k=th.index('IL_0000:', mm.end()); t=th.find('.try', mm.end())
if 0<=t<k: k=th.rfind('\n',0,t)+1
th=th[:k]+'call class [System.Drawing]System.Drawing.Image FarmCalm.Calm::RabbitBig()\n\tdup\n\tbrfalse CALM_M_SKIP\n\tret\n\tCALM_M_SKIP: pop\n\t'+th[k:]
eng=eng[:a]+th+eng[b:]
a=eng.index('beforefieldinit Header\n'); b=eng.index('} // end of class SizeFitResizer.Header', a)
hd=eng[a:b]; n0=hd.count('call class [System.Drawing]System.Drawing.Image class SizeFitResizer.Theme::get_Mascot()')
hd=hd.replace('call class [System.Drawing]System.Drawing.Image class SizeFitResizer.Theme::get_Mascot()','call class [System.Drawing]System.Drawing.Image class SizeFitResizer.Theme::get_Mascot()\n\tcall class [System.Drawing]System.Drawing.Image FarmCalm.Calm::RabbitHead(class [System.Drawing]System.Drawing.Image)')
assert n0>=1
eng=eng[:a]+hd+eng[b:]
prog='\n'.join(p['program'])
import sys; sys.path.insert(0,'/tmp/calm'); import apply as calm
allil=hdr+'\n'+eng+'\n'+prog+'\n'+body+'\n'+data
allil=calm.add_init(allil,'rabbit')
open('/tmp/rab/build/final.il','w',encoding='utf-8').write(allil)
print('externs added:',[n for n,_ in ext if n not in have and n!='SfrEngine'])
