import sys,numpy as np
from PIL import Image
im=np.array(Image.open(sys.argv[1]).convert('L'))
H,W=im.shape; s=W/210.0
L,T,w,h,gx,gy,cols,rows=[float(x) for x in sys.argv[2:10]]
dx=[];dy=[];res=[]
for r in range(int(rows)):
  for c in range(int(cols)):
    x0=L+c*(w+gx); y0=T+r*(h+gy)
    a=im[int(round(y0*s)):int(round((y0+h)*s)), int(round(x0*s)):int(round((x0+w)*s))]
    ink=np.argwhere(a<128)
    if len(ink)==0: continue
    (ya,xa),(yb,xb)=ink.min(0),ink.max(0)
    cy=(ya+yb)/2/s; cx=(xa+xb)/2/s
    dx.append(cx-w/2); dy.append(cy-h/2)
    # ink touching the cell edges?
    res.append((r,c,round(ya/s,2),round((a.shape[0]-yb)/s,2),round(xa/s,2),round((a.shape[1]-xb)/s,2)))
print('cells',len(dx),'center offset mm: dx mean %.2f (min %.2f max %.2f)  dy mean %.2f (min %.2f max %.2f)'%(np.mean(dx),min(dx),max(dx),np.mean(dy),min(dy),max(dy)))
print('first cell margins top/bottom/left/right mm:',res[0][2:])
