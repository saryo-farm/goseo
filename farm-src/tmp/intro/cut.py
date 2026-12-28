import numpy as np
from PIL import Image
from scipy import ndimage
for n in ['rabbit','dog','cat','sheep','foal']:
    im=np.asarray(Image.open(f'/tmp/intro/src/{n}.png').convert('RGBA')).astype(float)
    rgb=im[...,:3]; a0=im[...,3]/255
    bg=np.median(rgb[[30,40,128,128],[128,128,20,236]] if False else rgb[a0>0.99][:0] if False else np.array([rgb[128,8],rgb[8,128],rgb[128,248],rgb[248,128]]).reshape(-1,3),axis=0)
    bg=rgb[20,128] if n!='rabbit' else rgb[40,60]
    d=np.sqrt(((rgb-bg)**2).sum(-1))
    a=np.clip((d-12)/40,0,1)*a0
    yy,xx=np.mgrid[:256,:256]; r=np.hypot(xx-127.5,yy-127.5)
    lum=rgb.mean(-1)
    if n=='rabbit': a[(r>108)&(r<130)&(lum<215)]=0
    outside=r>112
    a[outside]=np.where(lum[outside]>205, a[outside], 0)*a0[outside]
    # keep components of sufficient size
    lab,nl=ndimage.label(a>0.5); sizes=ndimage.sum(np.ones_like(a),lab,range(1,nl+1))
    keep=np.isin(lab,[i+1 for i,s in enumerate(sizes) if s>150])
    keep=ndimage.binary_dilation(keep,iterations=2)
    a=a*keep
    if n=='rabbit':
        for _ in range(3):
            edge=ndimage.binary_dilation(a<0.3,iterations=1)
            a[edge&(lum<225)&(yy>150)&(xx<120)]=0
    # fill holes (eyes etc. inside are dark, already far from bg)
    c=np.where(a[...,None]>0.02,(rgb-(1-a[...,None])*bg)/np.maximum(a[...,None],1e-3),rgb)
    c=np.clip(c,0,255)
    out=np.dstack([c,a*255]).astype(np.uint8)
    o=Image.fromarray(out,'RGBA'); bb=o.getbbox(); o=o.crop(bb); print(n,bb)
    o.save(f'/tmp/intro/src/{n}_cut.png')
