import re
il=open('/tmp/sy/sy.il',encoding='utf-8').read()
old="\tIL_0007:  ldarg.1 \n\tIL_0008:  stfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule"
assert il.count(old)==1
il=il.replace(old,"\tIL_0007:  ldarg.1 \n\tcall int32 SaryoTool.PrefixRule::Rule(int32)\n\tIL_0008:  stfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule")
i=il.index("default class SaryoTool.Plan Folderize ("); j=il.index("} // end of method Planner::Folderize",i)
seg=il[i:j]
old2="\t  IL_0358:  newobj instance void class SaryoTool.PlanItem::'.ctor'()"
assert seg.count(old2)==1
new2="""\t  IL_0358:  ldloc.0 
\tldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule
\tldc.i4.3
\tbne.un PFX_SKIP
\tldloc.s 16
\tldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey4'::b
\tcall string SaryoTool.PrefixRule::Key(string)
\tstloc.s 17
\tPFX_SKIP: newobj instance void class SaryoTool.PlanItem::'.ctor'()"""
il=il[:i]+seg.replace(old2,new2)+il[j:]
i=il.index("instance default void '.ctor' (string startFolder)  cil managed")
j=il.index("} // end of method MainForm::.ctor",i)
seg=il[i:j]
rets=[m for m in re.finditer(r"\n\t\s*(IL_[0-9a-f]+:  )ret \n",seg)]
print('rets',len(rets))
m=rets[-1]
seg=seg[:m.start()]+"\n\t"+m.group(1)+"ldarg.0\n\tcall void SaryoTool.PrefixRule::Attach(class [System.Windows.Forms]System.Windows.Forms.Form)\n\tret \n"+seg[m.end():]
il=il[:i]+seg+il[j:]
il=il.replace('.field public static literal  string Version = "1.2"','.field public static literal  string Version = "1.4"')
il=il.replace("(01 00 07 31 2E 32 2E 30 2E 30 00 00 )","(01 00 07 31 2E 34 2E 30 2E 30 00 00 )").replace(".ver  1:2:0:0",".ver  1:4:0:0")
def fix(m):
    b=bytes(int(h,16) for h in re.findall(r'\b([0-9a-f]{2})\b', re.sub(r'//[^\n]*','',m.group(1))))
    t=b[:len(b)//2*2].decode('utf-16le','replace')
    if '1.2' in t and ('프로그램' in t or 'BYC' in t):
        nb=t.replace('1.2','1.4').encode('utf-16le')+(b[-1:] if len(b)%2 else b'')
        return 'ldstr bytearray (\n\t'+' '.join('%02x'%x for x in nb)+' )'
    return m.group(0)
il=re.sub(r'ldstr bytearray \(\s*(.*?)\)', fix, il, flags=re.S)
il='\n'.join(re.sub(r"(?<=/)(<[^'\s/:,()]+)",r"'\1'",l) if ('ldobj' in l or 'stobj' in l or 'initobj' in l or 'box ' in l or 'sizeof' in l) else l for l in il.split('\n'))
il='\n'.join(re.sub(r"(?<!['\w])([0-9A-F]{64})(?!['\w])", r"'\1'", l) for l in il.split('\n'))
import sys; sys.path.insert(0,'/tmp/calm'); import apply as calm
il=calm.apply_all(il,'dog')
pr=open('/tmp/sy/b/pr.il',encoding='utf-8').read()
open('/tmp/sy/b/final.il','w',encoding='utf-8').write(il+'\n'+pr[pr.index('.namespace SaryoTool'):]+calm.calm_body())
