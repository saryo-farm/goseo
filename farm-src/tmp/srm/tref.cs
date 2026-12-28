using System; using System.IO; using System.Linq; using System.Collections.Generic; using System.Reflection.Metadata; using System.Reflection.PortableExecutable;
// 각 TypeRef가 .NET Framework(4.5 참조 어셈블리)의 그 어셈블리에 실제로 있는지 확인
var refDir = args[1];
var cache = new Dictionary<string, HashSet<string>>(StringComparer.OrdinalIgnoreCase);
HashSet<string> TypesOf(string asm){
  if (cache.TryGetValue(asm, out var s)) return s;
  s = new HashSet<string>();
  var p = Path.Combine(refDir, asm + ".dll");
  if (File.Exists(p)) { using var pe = new PEReader(File.OpenRead(p)); var md = pe.GetMetadataReader();
    foreach (var th in md.TypeDefinitions){ var t=md.GetTypeDefinition(th); if(!t.GetDeclaringType().IsNil) continue; s.Add(md.GetString(t.Namespace)+"."+md.GetString(t.Name)); }
    foreach (var eh in md.ExportedTypes){ var e=md.GetExportedType(eh); s.Add(md.GetString(e.Namespace)+"."+md.GetString(e.Name)); } }
  else s.Add("__MISSING_ASSEMBLY__");
  cache[asm]=s; return s;
}
using var pe0 = new PEReader(File.OpenRead(args[0])); var md0 = pe0.GetMetadataReader();
int bad=0;
foreach (var h in md0.TypeReferences){ var t=md0.GetTypeReference(h); if (t.ResolutionScope.Kind!=HandleKind.AssemblyReference) continue;
  var ar = md0.GetAssemblyReference((AssemblyReferenceHandle)t.ResolutionScope); var an = md0.GetString(ar.Name);
  var full = md0.GetString(t.Namespace)+"."+md0.GetString(t.Name);
  var set = TypesOf(an);
  if (set.Contains("__MISSING_ASSEMBLY__")) { Console.WriteLine($"NO ASSEMBLY {an} for {full}"); bad++; continue; }
  if (!set.Contains(full)) { Console.WriteLine($"NOT IN {an}: {full}"); bad++; } }
Console.WriteLine("bad="+bad);
