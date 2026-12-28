import sys
from fontTools.ttLib import TTFont
src,dst,extra=sys.argv[1],sys.argv[2],float(sys.argv[3])
f=TTFont(src)
nm=f['name']
for rec in list(nm.names):
    if rec.nameID in (1,4,16) : nm.removeNames(nameID=rec.nameID)
for nid in (1,4,16):
    nm.setName('굴림', nid, 3, 1, 0x409)
    nm.setName('Gulim', nid, 1, 0, 0)
upm=f['head'].unitsPerEm; o=f['OS/2']
if extra>0:
    f['hhea'].ascent += int(upm*extra); o.sTypoAscender += int(upm*extra); o.usWinAscent += int(upm*extra)
elif extra<0:
    e=int(upm*-extra); f['hhea'].descent -= e; o.sTypoDescender -= e; o.usWinDescent += e
f.save(dst)
