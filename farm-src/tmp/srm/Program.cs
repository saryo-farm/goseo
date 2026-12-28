using System; using System.IO;
using System.Reflection.Metadata; using System.Reflection.Metadata.Ecma335; using System.Reflection.PortableExecutable;
var pe = new PEReader(File.OpenRead(args[0]));
var md = pe.GetMetadataReader();
int errs=0, methods=0;
Console.WriteLine($"corflags={pe.PEHeaders.CorHeader.Flags} entry=0x{pe.PEHeaders.CorHeader.EntryPointTokenOrRelativeVirtualAddress:X} subsys={pe.PEHeaders.PEHeader.Subsystem} machine={pe.PEHeaders.CoffHeader.Machine}");
Console.WriteLine($"rt version={md.MetadataVersion}");
foreach (var th in md.TypeDefinitions) {
  var t = md.GetTypeDefinition(th);
  string tn = md.GetString(t.Namespace)+"."+md.GetString(t.Name);
  foreach (var mh in t.GetMethods()) {
    var m = md.GetMethodDefinition(mh);
    try { md.GetBlobReader(m.Signature); } catch(Exception e){ Console.WriteLine("SIG "+tn+"::"+md.GetString(m.Name)+" "+e.Message); errs++; }
    if (m.RelativeVirtualAddress==0) { if ((m.Attributes & System.Reflection.MethodAttributes.Abstract)==0 && (m.ImplAttributes & System.Reflection.MethodImplAttributes.Runtime)==0 && (m.Attributes & System.Reflection.MethodAttributes.PinvokeImpl)==0 && (m.ImplAttributes & System.Reflection.MethodImplAttributes.InternalCall)==0) { Console.WriteLine("ZERO RVA "+tn+"::"+md.GetString(m.Name)); errs++; } continue; }
    methods++;
    try {
      var body = pe.GetMethodBody(m.RelativeVirtualAddress);
      if (!body.LocalSignature.IsNil) { var ss = md.GetStandaloneSignature(body.LocalSignature); md.GetBlobReader(ss.Signature); }
      var il = body.GetILReader();
      while (il.RemainingBytes>0) {
        int op = il.ReadByte(); if (op==0xFE) op = 0xFE00 | il.ReadByte();
        int size = OperandSize(op, ref il);
        if (size==-4) { int tok = il.ReadInt32(); Check(tok, tn, md.GetString(m.Name)); }
        else if (size>0) il.Offset += size;
      }
    } catch(Exception e) { Console.WriteLine("BODY "+tn+"::"+md.GetString(m.Name)+" "+e.Message); errs++; }
  }
}
foreach (var fh in md.FieldDefinitions){ var f=md.GetFieldDefinition(fh); if((f.Attributes & System.Reflection.FieldAttributes.HasFieldRVA)!=0){ int rva=f.GetRelativeVirtualAddress(); Console.WriteLine($"FIELDRVA {md.GetString(f.Name)} rva=0x{rva:X}"); } }
Console.WriteLine($"methods={methods} errors={errs}");

void Check(int tok, string tn, string mn){
  int table = tok>>24, row = tok&0xFFFFFF;
  if (table==0x70) { if (row >= md.GetHeapSize(HeapIndex.UserString)) { Console.WriteLine($"BADSTR {tn}::{mn} {tok:X}"); errs++; } return; }
  var t=(TableIndex)table;
  try { int cnt = md.GetTableRowCount(t); if (row<1||row>cnt){ Console.WriteLine($"BADTOK {tn}::{mn} {tok:X8} rows={cnt}"); errs++; } }
  catch { Console.WriteLine($"BADTABLE {tn}::{mn} {tok:X8}"); errs++; }
}
static int OperandSize(int op, ref BlobReader il){
  switch(op){
    case 0x20: case 0x22: return 4; case 0x21: case 0x23: return 8;
    case 0x28: case 0x29: case 0x6F: case 0x73: case 0x74: case 0x75: case 0x79: case 0x7B: case 0x7C: case 0x7D: case 0x7E: case 0x7F: case 0x80: case 0x81: case 0x8C: case 0x8D: case 0x8F: case 0xA3: case 0xA4: case 0xA5: case 0xC2: case 0xC6: case 0xD0: case 0x27: case 0x70: case 0x71: case 0x72:
      if (op==0x72) return -4; return -4;
    case 0xFE06: case 0xFE07: case 0xFE15: case 0xFE16: case 0xFE1C: case 0xFE1D: return -4;
    case 0x45: { int n = il.ReadInt32(); return n*4; }
    case 0x0E: case 0x0F: case 0x10: case 0x11: case 0x12: case 0x13: case 0x1F: case 0xDE: return 1;
    case 0x2B: case 0x2C: case 0x2D: case 0x2E: case 0x2F: case 0x30: case 0x31: case 0x32: case 0x33: case 0x34: case 0x35: case 0x36: case 0x37: return 1;
    case 0x38: case 0x39: case 0x3A: case 0x3B: case 0x3C: case 0x3D: case 0x3E: case 0x3F: case 0x40: case 0x41: case 0x42: case 0x43: case 0x44: case 0xDD: return 4;
    case 0xFE09: case 0xFE0A: case 0xFE0B: case 0xFE0C: case 0xFE0D: case 0xFE0E: return 2;
    case 0xFE12: case 0xFE19: case 0xFE1A: return 1;
    default: return 0;
  }
}
