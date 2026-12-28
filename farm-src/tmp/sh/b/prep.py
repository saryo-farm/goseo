# sh.il (monodis 원본) → base.il : ilasm 으로 다시 조립되게 고침
import re, pefile
il=open('/tmp/sh/sh.il',encoding='utf-8').read()
pe=pefile.PE('/tmp/sh/sh.exe')
# 1) ldobj 등 뒤 중첩형 이름 따옴표
il='\n'.join(re.sub(r"(?<=/)(<[^'\s/:,()]+)",r"'\1'",l) if re.search(r'\b(ldobj|stobj|initobj|box|sizeof)\b',l) else l for l in il.split('\n'))
# 2) 64자리 16진 이름
il='\n'.join(re.sub(r"(?<!['\w$-])([0-9A-F]{64})(?!['\w])", r"'\1'", l) for l in il.split('\n'))
# 3) .data 덩어리
datas=[]
for m in re.finditer(r"valuetype '<PrivateImplementationDetails>'/'\$ArrayType=(\d+)' '[^']+' at (D_([0-9A-Fa-f]{8}))", il):
    n=int(m.group(1)); rva=int(m.group(3),16)
    b=pe.get_data(rva,n)
    datas.append(".data %s = bytearray (%s)" % (m.group(2), ' '.join('%02X'%x for x in b)))
if '.data D_' not in il:
    il=il+'\n'+'\n'.join(datas)+'\n'
open('/tmp/sh/b/base.il','w',encoding='utf-8').write(il)
print('data blobs', len(datas))
