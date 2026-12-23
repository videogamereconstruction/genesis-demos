# quick full-quality preview of the sculpture under one light: look.py out.png lightx lighty
import numpy as np, sys
from PIL import Image
S=4; a=np.fromfile('art/build/face.f32',np.float32).reshape(224*S,320*S,4); n,z=a[...,:3],a[...,3]
y,x=np.mgrid[0:224*S,0:320*S]; X=(x/S-160)*.00914; Y=(112-y/S)*.01; ims=[]
for lx,ly in ((-.9,.6),(.7,.1),(0,-.9)):
    L=np.stack([lx-X,ly-Y,1.0-z],-1); r=np.linalg.norm(L,axis=-1); c=np.clip((n*L).sum(-1)/r,0,1)*1.5/(.4+r*r); ims.append(c)
im=np.concatenate(ims,1); Image.fromarray((np.clip(im,0,1)**(1/2.0)*255).astype(np.uint8)).resize((1920,448),Image.LANCZOS).save(sys.argv[1])
