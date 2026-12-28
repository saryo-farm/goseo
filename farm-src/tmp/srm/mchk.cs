using System; using System.IO; using System.Linq; using System.Collections.Generic; using System.Reflection.Metadata; using System.Reflection.PortableExecutable;
var api=args[1];
var readers=new Dictionary<string,MetadataReader>(StringComparer.OrdinalIgnoreCase); var keepAlive=new List<PEReader>();
MetadataReader R(string a){ if(readers.TryGetValue(a,out var r)) return r; var p=Path.Combine(api,a+".dll"); if(File.Exists(p)){ var per=new PEReader(File.OpenRead(p)); keepAlive.Add(per); r=per.GetMetadataReader(); } else r=null; readers[a]=r; return r; }
string[] asms={"mscorlib","System","System.Core","System.Drawing","System.Windows.Forms"};
(MetadataReader, TypeDefinition)? Find(string full){ foreach(var a in asms){ var r=R(a); if(r==null) continue; foreach(var th in r.TypeDefinitions){ var t=r.GetTypeDefinition(th); if(!t.GetDeclaringType().IsNil) continue; if(r.GetString(t.Namespace)+"."+r.GetString(t.Name)==full) return (r,t);} } return null; }
var memo=new Dictionary<string,HashSet<string>>();
HashSet<string> Members(string full){ if(memo.TryGetValue(full,out var s)) return s; s=new HashSet<string>(); memo[full]=s; var f=Find(full); if(f==null){ s.Add("?"); return s;} var (r,t)=f.Value;
  foreach(var m in t.GetMethods()) s.Add(r.GetString(r.GetMethodDefinition(m).Name)); foreach(var fl in t.GetFields()) s.Add(r.GetString(r.GetFieldDefinition(fl).Name));
  var b=t.BaseType; string bn=null; if(b.IsNil){} else if(b.Kind==HandleKind.TypeReference){var tr=r.GetTypeReference((TypeReferenceHandle)b); bn=r.GetString(tr.Namespace)+"."+r.GetString(tr.Name);} else if(b.Kind==HandleKind.TypeDefinition){var td=r.GetTypeDefinition((TypeDefinitionHandle)b); bn=r.GetString(td.Namespace)+"."+r.GetString(td.Name);}
  if(bn!=null) foreach(var x in Members(bn)) s.Add(x);
  foreach(var ih in t.GetInterfaceImplementations()){ var it=r.GetInterfaceImplementation(ih).Interface; if(it.Kind==HandleKind.TypeReference){var tr=r.GetTypeReference((TypeReferenceHandle)it); foreach(var x in Members(r.GetString(tr.Namespace)+"."+r.GetString(tr.Name))) s.Add(x);} }
  return s; }
using var pe=new PEReader(File.OpenRead(args[0])); var md=pe.GetMetadataReader(); int bad=0;
foreach(var h in md.MemberReferences){ var mr=md.GetMemberReference(h); string name=md.GetString(mr.Name); EntityHandle par=mr.Parent;
  if(par.Kind==HandleKind.TypeSpecification){ var bl=md.GetBlobReader(md.GetTypeSpecification((TypeSpecificationHandle)par).Signature); var code=bl.ReadByte(); if(code!=0x15) continue; bl.ReadByte(); par=bl.ReadTypeHandle(); }
  if(par.Kind!=HandleKind.TypeReference) continue; var t=md.GetTypeReference((TypeReferenceHandle)par); if(t.ResolutionScope.Kind!=HandleKind.AssemblyReference) continue;
  string full=md.GetString(t.Namespace)+"."+md.GetString(t.Name); var mem=Members(full); if(mem.Contains("?")) continue;
  if(!mem.Contains(name)){ Console.WriteLine("MISSING MEMBER "+full+"::"+name); bad++; } }
Console.WriteLine("bad="+bad);
