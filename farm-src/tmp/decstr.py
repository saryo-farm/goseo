import re,sys
il=open(sys.argv[1],encoding='utf-8').read()
for m in re.finditer(r'ldstr bytearray \(\s*(.*?)\)', il, re.S):
    hexs=re.findall(r'\b([0-9a-f]{2})\b', re.sub(r'//[^\n]*','',m.group(1)))
    b=bytes(int(h,16) for h in hexs)
    if len(b)%2: b=b[:-1]
    s=b.decode('utf-16le','replace')
    line=il.count('\n',0,m.start())+1
    print(line, repr(s))
