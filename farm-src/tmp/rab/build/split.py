import re,sys,json
src=open(sys.argv[1],encoding='utf-8').read().split('\n')
def clean(l):
    out=[];i=0;q=False
    while i<len(l):
        c=l[i]
        if q:
            if c=='\\': i+=2; continue
            if c=='"': q=False
            i+=1; continue
        if c=='"': q=True; i+=1; continue
        if c=="'":  # quoted identifiers
            j=l.find("'",i+1); i = (j+1) if j>0 else len(l); continue
        if l.startswith('//',i): break
        out.append(c); i+=1
    return ''.join(out)
# find top-level blocks: header (before first .namespace/.class), then sequence of top-level items
depth=0; blocks=[]; cur=None; start=0
for n,l in enumerate(src):
    c=clean(l)
    if depth==0 and (c.strip().startswith('.namespace') or c.strip().startswith('.class')) and cur is None:
        cur={'start':n,'head':c.strip()}
    depth+=c.count('{')-c.count('}')
    if cur is not None and depth==0 and ('}' in c):
        cur['end']=n; blocks.append(cur); cur=None
print(len(blocks))
for b in blocks:
    # find classes inside namespace
    seg=src[b['start']:b['end']+1]
    cls=[clean(x).strip() for x in seg if clean(x).strip().startswith('.class')][:1]
    print(b['start']+1,b['end']+1,b['head'][:40],cls[0][:90] if cls else '')
json.dump(blocks,open('/tmp/rab/build/blocks.json','w'))
