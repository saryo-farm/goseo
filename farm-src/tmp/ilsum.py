import re,sys
# compact IL printer: drop IL_ labels' noise, decode bytearray strings
il=open(sys.argv[1],encoding='utf-8').read().split('\n')
a,b=int(sys.argv[2]),int(sys.argv[3])
out=[];i=a-1
while i<b:
    l=il[i]
    if 'ldstr bytearray (' in l:
        buf=l; 
        while ')' not in buf.split('ldstr bytearray (')[1]:
            i+=1; buf+=il[i]
        hexs=re.findall(r'\b([0-9a-f]{2})\b', re.sub(r'//[^|]*?(?=\s{2,}[0-9a-f]{2}\s|$)','',buf.split('(',1)[1]))
        body=buf.split('(',1)[1].split(')')[0]
        body=re.sub(r'//.*?(?=\t|$)','',body)
        hexs=re.findall(r'\b([0-9a-f]{2})\b',body)
        bb=bytes(int(h,16) for h in hexs); bb=bb[:len(bb)//2*2]
        out.append(l.split('ldstr')[0]+'ldstr '+repr(bb.decode('utf-16le','replace')))
    else:
        l=re.sub(r'class \[mscorlib\]|\[mscorlib\]|class \[System[\w.]*\]|\[System[\w.]*\]|SizeFitResizer\.|valuetype |class ','',l)
        out.append(l)
    i+=1
print('\n'.join(x for x in out if x.strip()))
