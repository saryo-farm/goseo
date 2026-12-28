using System; using System.IO; using System.Linq; using System.Reflection; using System.Runtime.CompilerServices; using System.Collections.Generic;
var alc = new MonoAlc(); var asm = alc.LoadFromAssemblyPath(Path.GetFullPath(args[0]));
var mod = asm.ManifestModule;
var res = new Dictionary<string,int>();
int typeRows = 0;
for (int i=2;i<5000;i++){ Type t; try { t = mod.ResolveType(0x02000000|i); } catch(ArgumentOutOfRangeException){ break; } catch(Exception e){ Console.WriteLine($"TYPEFAIL row {i}: {e.GetType().Name} {e.Message.Split('\n')[0]}"); continue; }
  typeRows++;
  MethodBase[] ms; try { ms = t.GetMethods(BindingFlags.DeclaredOnly|BindingFlags.Public|BindingFlags.NonPublic|BindingFlags.Instance|BindingFlags.Static).Cast<MethodBase>().Concat(t.GetConstructors(BindingFlags.DeclaredOnly|BindingFlags.Public|BindingFlags.NonPublic|BindingFlags.Instance|BindingFlags.Static)).ToArray(); }
  catch(Exception e){ Console.WriteLine($"METHODSFAIL {t.FullName}: {e.GetType().Name} {e.Message.Split('\n')[0]}"); continue; }
  foreach (var m in ms) {
    if (m.IsAbstract || m.ContainsGenericParameters) continue;
    try { RuntimeHelpers.PrepareMethod(m.MethodHandle); res["ok"]=res.GetValueOrDefault("ok")+1; }
    catch (Exception e) { var k=e.GetType().Name; var msg=e.Message.Split('\n')[0];
      bool missingAsm = e is FileNotFoundException || msg.Contains("System.Windows.Forms") || msg.Contains("System.Drawing");
      res[k]=res.GetValueOrDefault(k)+1;
      if(!missingAsm) Console.WriteLine($"JITFAIL {t.FullName}::{m.Name}: {k} {msg}"); }
  }
}
Console.WriteLine("types="+typeRows+" "+string.Join(" ",res.Select(kv=>kv.Key+"="+kv.Value)));

class MonoAlc : System.Runtime.Loader.AssemblyLoadContext {
  protected override Assembly Load(AssemblyName name) {
    var n = name.Name;
    if (n=="System.Drawing.Common") n="System.Drawing";
    if (n=="System.Windows.Forms"||n=="System.Drawing"||n=="Accessibility"||n=="Mono.Posix"||n=="Mono.WebBrowser"||n=="System.Configuration"||n=="System.Xml"||n=="System.Runtime.Serialization.Formatters.Soap") {
      var p="/usr/lib/mono/4.5/"+n+".dll"; if (File.Exists(p)) return LoadFromAssemblyPath(p); }
    return null;
  }
}
