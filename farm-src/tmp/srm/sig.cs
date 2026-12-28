using System; using System.IO; using System.Linq; using System.Collections.Generic; using System.Collections.Immutable;
using System.Reflection.Metadata; using System.Reflection.Metadata.Ecma335; using System.Reflection.PortableExecutable;
class P : ISignatureTypeProvider<string, object> {
  public MetadataReader md; public HashSet<string> seen = new();
  public string where="";
  string Name(EntityHandle h){ if(h.Kind==HandleKind.TypeDefinition){var t=md.GetTypeDefinition((TypeDefinitionHandle)h); var dn=t.GetDeclaringType(); return (dn.IsNil?md.GetString(t.Namespace):Name(dn)+"/")+"."+md.GetString(t.Name);} var r=md.GetTypeReference((TypeReferenceHandle)h); return md.GetString(r.Namespace)+"."+md.GetString(r.Name);}
  string Rec(EntityHandle h, byte k){ string n=Name(h); seen.Add(n+"|"+(k==0x11?"V":k==0x12?"C":"?")); return n; }
  public string GetTypeFromDefinition(MetadataReader r, TypeDefinitionHandle h, byte k)=>Rec(h,k);
  public string GetTypeFromReference(MetadataReader r, TypeReferenceHandle h, byte k)=>Rec(h,k);
  public string GetTypeFromSpecification(MetadataReader r, object c, TypeSpecificationHandle h, byte k)=>r.GetTypeSpecification(h).DecodeSignature(this,c);
  public string GetPrimitiveType(PrimitiveTypeCode t)=>t.ToString();
  public string GetSZArrayType(string e)=>e+"[]"; public string GetArrayType(string e, ArrayShape s)=>e+"[,]";
  public string GetByReferenceType(string e)=>e+"&"; public string GetPointerType(string e)=>e+"*";
  public string GetGenericInstantiation(string g, ImmutableArray<string> a)=>g+"<"+string.Join(",",a)+">";
  public string GetGenericTypeParameter(object c,int i)=>"!"+i; public string GetGenericMethodParameter(object c,int i)=>"!!"+i;
  public string GetFunctionPointerType(MethodSignature<string> s)=>"fnptr"; public string GetModifiedType(string m,string u,bool req)=>u; public string GetPinnedType(string e)=>e;
}
class M{ static void Main(string[] a){
 var pe=new PEReader(File.OpenRead(a[0])); var md=pe.GetMetadataReader(); var p=new P{md=md};
 foreach(var th in md.TypeDefinitions){var t=md.GetTypeDefinition(th);
   foreach(var fh in t.GetFields()) try{md.GetFieldDefinition(fh).DecodeSignature(p,null);}catch(Exception e){Console.WriteLine("ERRF "+e.Message);}
   foreach(var mh in t.GetMethods()){var m=md.GetMethodDefinition(mh); try{m.DecodeSignature(p,null);}catch(Exception e){Console.WriteLine("ERRM "+e.Message);}
     if(m.RelativeVirtualAddress!=0){var b=pe.GetMethodBody(m.RelativeVirtualAddress); if(!b.LocalSignature.IsNil) try{md.GetStandaloneSignature(b.LocalSignature).DecodeLocalSignature(p,null);}catch(Exception e){Console.WriteLine("ERRL "+e.Message);} }}}
 foreach(var h in md.MemberReferences){var r=md.GetMemberReference(h); try{ if(r.GetKind()==MemberReferenceKind.Method) r.DecodeMethodSignature(p,null); else r.DecodeFieldSignature(p,null);}catch(Exception e){Console.WriteLine("ERRR "+e.Message);} }
 for(int i=1;i<=md.GetTableRowCount(TableIndex.MethodSpec);i++){ try{md.GetMethodSpecification(MetadataTokens.MethodSpecificationHandle(i)).DecodeSignature(p,null);}catch{} }
 for(int i=1;i<=md.GetTableRowCount(TableIndex.TypeSpec);i++){ try{ md.GetTypeSpecification(MetadataTokens.TypeSpecificationHandle(i)).DecodeSignature(p,null);}catch(Exception e){Console.WriteLine("ERRT "+e.Message);} }
 // which typedefs are value types
 foreach(var th in md.TypeDefinitions){var t=md.GetTypeDefinition(th); var bt=t.BaseType; if(bt.Kind==HandleKind.TypeReference){var r=md.GetTypeReference((TypeReferenceHandle)bt); var bn=md.GetString(r.Name); if(bn=="ValueType"||bn=="Enum") Console.WriteLine("VALUETYPEDEF "+p.GetTypeFromDefinition(md,th,0x11));}}
 foreach(var s in p.seen.OrderBy(x=>x)) Console.WriteLine("USE "+s);
}}
