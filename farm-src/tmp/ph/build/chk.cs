using System; using System.Reflection;
class C{ static void Main(string[] a){
 var asm=Assembly.LoadFrom(a[0]);
 foreach(var t in asm.GetTypes()) foreach(MethodBase m in System.Linq.Enumerable.Concat<MethodBase>(t.GetMethods(BindingFlags.Public|BindingFlags.NonPublic|BindingFlags.Instance|BindingFlags.Static|BindingFlags.DeclaredOnly),t.GetConstructors(BindingFlags.Public|BindingFlags.NonPublic|BindingFlags.Instance|BindingFlags.Static|BindingFlags.DeclaredOnly))){
  if(m.IsAbstract || (m.MethodImplementationFlags & MethodImplAttributes.InternalCall)!=0 || (m.Attributes & MethodAttributes.PinvokeImpl)!=0) continue;
  try{ if(m.GetMethodBody()==null) Console.WriteLine("NOBODY "+t.FullName+"::"+m.Name);}catch(Exception e){Console.WriteLine("ERR "+t.FullName+"::"+m.Name+" "+e.GetType().Name);} }
}}
