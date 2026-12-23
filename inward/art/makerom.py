"""usage: makerom.py code.bin frames.bin step out.bin  -> appends the frame banks and fixes the header"""
import struct, sys
code=bytearray(open(sys.argv[1],'rb').read()); fr=open(sys.argv[2],'rb').read(); step=int(sys.argv[3]); S=24064; B=0x80000
n=len(fr)//S; ids=range(0,n,step) if step<100 else [i*n//step for i in range(step)]
assert len(code)<=B; code+=bytes(B-len(code)); ids=list(ids)
for i in range(0,len(ids),21): code+=b''.join(fr[k*S:(k+1)*S] for k in ids[i:i+21]).ljust(B,b'\0')
code[0x100:0x110]=b'SEGA SSF        '; code[0x120:0x180]=(b'INWARD'.ljust(48))*2; code[0x1A4:0x1A8]=struct.pack('>I',len(code)-1)
import array; a=array.array('H',bytes(code[0x200:])); a.byteswap(); code[0x18E:0x190]=struct.pack('>H',sum(a)&0xFFFF)
open(sys.argv[4],'wb').write(code); print(sys.argv[4],len(ids),'frames',len(code)/2**20,'MB')
