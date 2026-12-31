import json,re
p=json.load(open('parts.json'))
ui=open('viewer.il',encoding='utf-8').read().split('\n')
bs=next(i for i,l in enumerate(ui) if l.startswith('.module'))+1
body=ui[bs:]
body=[re.sub(r"(?<!['\w])([0-9A-F]{64})(?!['\w])", r"'\1'", l) for l in body]
body='\n'.join(body).replace('[PhEngine]','').replace("'<PrivateImplementationDetails>'","'<PrivateImplementationDetailsV>'")
if ' at D_' in body: raise SystemExit('viewer has static data')
hdr='\n'.join(p['header'])
hdr=hdr.replace("(01 00 07 31 2E 34 2E 30 2E 30 00 00 )","(01 00 07 31 2E 37 2E 30 2E 30 00 00 )").replace(".ver  1:4:0:0",".ver  1:7:0:0")
keep='\n'.join(p['keep']).replace('.field public static literal  string Version = "1.4"','.field public static literal  string Version = "1.7"')
# version strings inside bytearrays: '... 1.4' (31 00 2e 00 34 00)
def fix(m):
    body_=m.group(1)
    hexs=re.findall(r'\b([0-9a-f]{2})\b', re.sub(r'//[^\n]*','',body_))
    b=bytes(int(h,16) for h in hexs); t=b[:len(b)//2*2].decode('utf-16le','replace')
    if ('v1.4' in t or '프로그램 1.4' in t):
        nb=t.replace('1.4','1.7').encode('utf-16le')+(b[-1:] if len(b)%2 else b'')
        return 'ldstr bytearray (\n\t'+' '.join('%02x'%x for x in nb)+' )'
    return m.group(0)
keep=keep.replace('.entrypoint','// entrypoint moved to SafeMain',1) if keep.count('.entrypoint')==1 else exit('entrypoint count')
mi=body.find('SafeMain::Main') if False else None
import re as _re
m=_re.search(r"(\.method public static hidebysig\s+default int32 Main \(string\[\] args\)\s+cil managed\s*\{)", body)
if not m: raise SystemExit('SafeMain Main not found')
body=body[:m.end()]+"\n\t.entrypoint"+body[m.end():]
keep=re.sub(r'ldstr bytearray \(\s*(.*?)\)', fix, keep, flags=re.S)
# 1.6: CatBoost 연결 — MainForm 생성자 끝 Attach, SaveRun 은 CatBoost.SaveRun 으로 넘김
def mrange(text, sigpat, endname):
    m=re.search(sigpat, text); b=text.index('{', m.end()); e=text.index('} // end of method '+endname, b); return b, e
b,e=mrange(keep, r"instance default void '\.ctor' \(string\[\] args\)\s+cil managed", 'MainForm::.ctor')
seg=keep[b:e]; rets=list(re.finditer(r'\n(\t\s*)(IL_[0-9a-f]+:  )ret \n', seg)); mm=rets[-1]
seg=seg[:mm.start()]+'\n'+mm.group(1)+mm.group(2)+'ldarg.0\n\tcall void SaryoPhoto.CatBoost::Attach(class [System.Windows.Forms]System.Windows.Forms.Form)\n\tret \n'+seg[mm.end():]
keep=keep[:b]+seg+keep[e:]
b,e=mrange(keep, r"instance default void SaveRun \(class [^)]*\)\s+cil managed", 'MainForm::SaveRun')
k=keep.index('IL_0000:', b)
keep=keep[:k]+'ldarg.0\n\tldarg.1\n\tcall void SaryoPhoto.CatBoost::SaveRun(class [System.Windows.Forms]System.Windows.Forms.Form, class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Photo>)\n\tret\n\t'+keep[k:]
import sys as _sys; _sys.path.insert(0,'/tmp/calm'); import apply as calm
keep=calm.patch_th_setters(keep); keep=calm.patch_th_resource(keep); keep=calm.tag_head(keep)
keep='\n'.join(re.sub(r"(?<=/)(<[^'\s/:,()]+)",r"'\1'",l) if ('ldobj' in l or 'stobj' in l or 'initobj' in l or 'box ' in l or 'sizeof' in l) else l for l in keep.split('\n'))
body='\n'.join(re.sub(r"(?<=/)(<[^'\s/:,()]+)",r"'\1'",l) if ('ldobj' in l or 'stobj' in l or 'initobj' in l or 'box ' in l or 'sizeof' in l) else l for l in body.split('\n'))
open('final.il','w',encoding='utf-8').write(hdr+'\n'+keep+'\n'+body+'\n'+open('data.il').read())
