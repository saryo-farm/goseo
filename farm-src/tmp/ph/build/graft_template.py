import pefile, struct
orig=pefile.PE('/tmp/rab/rab.exe'); new=pefile.PE('/tmp/rab/build/merged.exe')
rs=[s for s in orig.sections if s.Name.startswith(b'.rsrc')][0]
rsrc=bytearray(rs.get_data()[:rs.Misc_VirtualSize]); old_rva=rs.VirtualAddress
last=new.sections[-1]; SA=new.OPTIONAL_HEADER.SectionAlignment; FA=new.OPTIONAL_HEADER.FileAlignment
new_rva=(last.VirtualAddress+last.Misc_VirtualSize+SA-1)//SA*SA; delta=new_rva-old_rva
def walk(off):
    nn,ni=struct.unpack_from('<HH',rsrc,off+12)
    for i in range(nn+ni):
        e=off+16+i*8; name,ptr=struct.unpack_from('<II',rsrc,e)
        if ptr&0x80000000: walk(ptr&0x7fffffff)
        else:
            rva,=struct.unpack_from('<I',rsrc,ptr); struct.pack_into('<I',rsrc,ptr,rva+delta)
walk(0)
for a,b in [('1.8.0.0','1.9.3.0')]:
    rsrc[:]=rsrc.replace(a.encode('utf-16le'),b.encode('utf-16le'))
i=rsrc.find(struct.pack('<I',0xFEEF04BD))
if i>=0:
    for o in (8,16):
        if struct.unpack_from('<I',rsrc,i+o)[0]==(1<<16|8): struct.pack_into('<I',rsrc,i+o,(1<<16|9)); struct.pack_into('<I',rsrc,i+o+4,(3<<16))
data=bytearray(open('/tmp/rab/build/merged.exe','rb').read())
hdr_old=new.OPTIONAL_HEADER.SizeOfHeaders; pe_off=new.DOS_HEADER.e_lfanew; oh=pe_off+24
sec_tab=oh+new.FILE_HEADER.SizeOfOptionalHeader
need=sec_tab+(len(new.sections)+1)*40
shift=0
if need>hdr_old: shift=((need+FA-1)//FA*FA)-hdr_old
out=bytearray(data[:hdr_old])+bytearray(shift)+data[hdr_old:]
while len(out)%FA: out.append(0)
raw=len(out); rsize=(len(rsrc)+FA-1)//FA*FA
out+=rsrc+bytearray(rsize-len(rsrc))
struct.pack_into('<H',out,pe_off+6,len(new.sections)+1)
struct.pack_into('<I',out,oh+56,new_rva+(len(rsrc)+SA-1)//SA*SA)
struct.pack_into('<I',out,oh+60,hdr_old+shift)
struct.pack_into('<H',out,oh+68,2)
struct.pack_into('<II',out,oh+96+16,new_rva,len(rsrc))
for k,s in enumerate(new.sections): struct.pack_into('<I',out,sec_tab+k*40+20,s.PointerToRawData+shift)
k=len(new.sections)
struct.pack_into('<8sIIIIIIHHI',out,sec_tab+k*40,b'.rsrc',len(rsrc),new_rva,rsize,raw,0,0,0,0,0x40000040)
open('/tmp/rab/build/용량맞춤변환프로그램.exe','wb').write(out)
print('ok',len(out))
