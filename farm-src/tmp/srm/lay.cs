using System; using System.IO; using System.Reflection.Metadata; using System.Reflection.PortableExecutable;
var pe=new PEReader(File.OpenRead(args[0])); var md=pe.GetMetadataReader();
foreach(var th in md.TypeDefinitions){var t=md.GetTypeDefinition(th); var l=t.GetLayout(); string n=md.GetString(t.Name); if(!l.IsDefault||n.Contains("Array")||n.Contains("Private")) Console.WriteLine($"{n} size={l.Size} pack={l.PackingSize} attrs={t.Attributes}");}
foreach(var fh in md.FieldDefinitions){var f=md.GetFieldDefinition(fh); int rva=f.GetRelativeVirtualAddress(); if(rva!=0){ var d=pe.GetSectionData(rva).GetContent(0,8); Console.WriteLine(md.GetString(f.Name)+" "+BitConverter.ToString(System.Linq.Enumerable.ToArray(d)));}}
