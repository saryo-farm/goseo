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
hdr=hdr.replace("(01 00 07 31 2E 38 2E 30 2E 30 00 00 )","(01 00 07 31 2E 39 2E 33 2E 30 00 00 )").replace(".ver  1:8:0:0",".ver  1:9:3:0")
data=open('/tmp/rab/build/data.il').read()
uidata=''
open('/tmp/rab/build/final.il','w',encoding='utf-8').write(hdr+'\n'+'\n'.join(p['engine'])+'\n'+'\n'.join(p['program'])+'\n'+body+'\n'+data)
print('externs added:',[n for n,_ in ext if n not in have and n!='SfrEngine'])
