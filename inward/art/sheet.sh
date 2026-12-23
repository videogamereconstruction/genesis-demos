#!/bin/sh
# contact sheet: art/sheet.sh [spp]
cd "$(dirname "$0")/.." && art/build/render 16 1280 48 1280 ${1:-16} 1 1 art/build/sheet.raw && ../.venv/bin/python -c "
import numpy as np;from PIL import Image
a=np.fromfile('art/build/sheet.raw',np.uint8).reshape(-1,136,320,4)[...,:3]
n=len(a);o=np.zeros((((n+3)//4)*140,4*324,3),np.uint8)
for i,f in enumerate(a):o[i//4*140:i//4*140+136,i%4*324:i%4*324+320]=f
Image.fromarray(o).save('art/build/sheet.png')"
