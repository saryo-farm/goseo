import pefile, struct, sys
orig=pefile.PE('orig.exe'); new=pefile.PE('new.exe')
rs=[s for s in orig.sections if s.Name.startswith(b'.rsrc')][0]
rsrc=bytearray(rs.get_data()[:rs.Misc_VirtualSize])
old_rva=rs.VirtualAddress
last=new.sections[-1]
SA=0x2000; FA=0x200
new_rva=(last.VirtualAddress+last.Misc_VirtualSize+SA-1)//SA*SA
delta=new_rva-old_rva
# walk resource tree, fix data entries
def walk(off):
    n_named,n_id=struct.unpack_from('<HH',rsrc,off+12)
    for i in range(n_named+n_id):
        e=off+16+i*8
        name,ptr=struct.unpack_from('<II',rsrc,e)
        if ptr&0x80000000: walk(ptr&0x7fffffff)
        else:
            rva,=struct.unpack_from('<I',rsrc,ptr)
            struct.pack_into('<I',rsrc,ptr,rva+delta)
walk(0)
# version strings 1.3 -> 1.4
for a,b in [('1.3.0.0','1.4.0.0')]:
    A=a.encode('utf-16le'); B=b.encode('utf-16le')
    print('ver strings', rsrc.count(A)); rsrc[:]=rsrc.replace(A,B)
# VS_FIXEDFILEINFO: signature 0xFEEF04BD, then StrucVersion, FileVersionMS(1<<16|3), LS, ProductMS, LS
sig=struct.pack('<I',0xFEEF04BD); i=rsrc.find(sig)
if i>=0:
    ms=struct.unpack_from('<I',rsrc,i+8)[0]
    print('fixed file ver ms',hex(ms))
    for o in (8,16):
        v=struct.unpack_from('<I',rsrc,i+o)[0]
        if v==(1<<16|3): struct.pack_into('<I',rsrc,i+o,(1<<16|4))
data=bytearray(open('new.exe','rb').read())
hdr_end_old=new.OPTIONAL_HEADER.SizeOfHeaders
shift=0x400-hdr_end_old
body=data[hdr_end_old:]
out=bytearray(data[:hdr_end_old])+bytearray(shift)+body
# pad to FA
while len(out)%FA: out.append(0)
raw_ptr=len(out)
rsize=(len(rsrc)+FA-1)//FA*FA
out+=rsrc+bytearray(rsize-len(rsrc))
pe_off=new.DOS_HEADER.e_lfanew
fh=pe_off+4; oh=fh+20
struct.pack_into('<H',out,fh+2,new.FILE_HEADER.NumberOfSections+1)
# optional header (PE32): SizeOfImage @56, SizeOfHeaders @60, Subsystem @68, DataDir @96
struct.pack_into('<I',out,oh+56,new_rva+(len(rsrc)+SA-1)//SA*SA)
struct.pack_into('<I',out,oh+60,0x400)
struct.pack_into('<H',out,oh+68,2)
struct.pack_into('<II',out,oh+96+2*8,new_rva,len(rsrc))
# initialized data size
sec_tab=oh+new.FILE_HEADER.SizeOfOptionalHeader
for k,s in enumerate(new.sections):
    struct.pack_into('<I',out,sec_tab+k*40+20,s.PointerToRawData+shift)
k=len(new.sections)
struct.pack_into('<8sIIIIIIHHI',out,sec_tab+k*40,b'.rsrc',len(rsrc),new_rva,rsize,raw_ptr,0,0,0,0,0x40000040)
assert sec_tab+(k+1)*40<=0x400
open('라벨인쇄프로그램.exe','wb').write(out)
print('ok',len(out))
