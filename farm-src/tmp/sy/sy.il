.assembly extern mscorlib
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.Core
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.Drawing
{
  .ver 4:0:0:0
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A ) // .?_....:
}
.assembly extern System.Windows.Forms
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.IO.Compression
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.Xml
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly 'SaryoFileTool'
{
  .custom instance void class [mscorlib]System.Reflection.AssemblyTitleAttribute::'.ctor'(string) =  (
		01 00 21 EC 82 AC EB A3 8C 20 ED 8C 8C EC 9D BC   // ..!...... ......
		20 EC A0 95 EB A6 AC 20 ED 94 84 EB A1 9C EA B7   //  ...... ........
		B8 EB 9E A8 00 00                               ) // ......

  .custom instance void class [mscorlib]System.Reflection.AssemblyProductAttribute::'.ctor'(string) =  (
		01 00 21 EC 82 AC EB A3 8C 20 ED 8C 8C EC 9D BC   // ..!...... ......
		20 EC A0 95 EB A6 AC 20 ED 94 84 EB A1 9C EA B7   //  ...... ........
		B8 EB 9E A8 00 00                               ) // ......

  .custom instance void class [mscorlib]System.Reflection.AssemblyDescriptionAttribute::'.ctor'(string) =  (
		01 00 58 EA B5 AD EC 82 AC ED 8E B8 EC B0 AC EC   // ..X.............
		9C 84 EC 9B 90 ED 9A 8C 20 EC 82 AC EB A3 8C EC   // ........ .......
		A1 B0 EC 82 AC EC 8B A4 20 C2 B7 20 EC 82 AC EB   // ........ .. ....
		A3 8C 20 ED 8C 8C EC 9D BC 20 EC 9D B4 EB A6 84   // .. ...... ......
		20 EB B0 94 EA BE B8 EA B8 B0 EC 99 80 20 ED 8F   //  ............ ..
		B4 EB 8D 94 20 EC A0 95 EB A6 AC 00 00          ) // .... ........

  .custom instance void class [mscorlib]System.Reflection.AssemblyCompanyAttribute::'.ctor'(string) =  (01 00 03 42 59 43 00 00 ) // ...BYC..

  .custom instance void class [mscorlib]System.Reflection.AssemblyCopyrightAttribute::'.ctor'(string) =  (
		01 00 0D EB A7 8C EB 93 A0 EC 9D B4 20 42 59 43   // ............ BYC
		00 00                                           ) // ..

  .custom instance void class [mscorlib]System.Reflection.AssemblyFileVersionAttribute::'.ctor'(string) =  (01 00 07 31 2E 32 2E 30 2E 30 00 00 ) // ...1.2.0.0..

  .custom instance void class [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::'.ctor'() =  (
		01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
		63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01       ) // ceptionThrows.

  .hash algorithm 0x00008004
  .ver  1:2:0:0
}
.mresource public 'badge.png'
{
}
.module SaryoFileTool.exe // GUID = {AB561903-A725-46AE-82BE-3170D6BC2FC2}

.module extern 'user32.dll'

.namespace SaryoTool
{
  .class public auto ansi sealed ItemState
  	extends [mscorlib]System.Enum
  {
    .field  public specialname rtspecialname  int32 value__
    .field public static literal  valuetype SaryoTool.ItemState Ready = int32(0x00000000)
    .field public static literal  valuetype SaryoTool.ItemState NoChange = int32(0x00000001)
    .field public static literal  valuetype SaryoTool.ItemState Skip = int32(0x00000002)
    .field public static literal  valuetype SaryoTool.ItemState Done = int32(0x00000003)
    .field public static literal  valuetype SaryoTool.ItemState Fail = int32(0x00000004)

  } // end of class SaryoTool.ItemState
}

.namespace SaryoTool
{
  .class public auto ansi beforefieldinit PlanItem
  	extends [mscorlib]System.Object
  {
    .field  public  string Src
    .field  public  string Dst
    .field  public  bool IsDir
    .field  public  valuetype SaryoTool.ItemState State
    .field  public  string Note
    .field  public  string ShowSrc
    .field  public  string ShowDst

    // method line 1
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x2050
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld string [mscorlib]System.String::Empty
	IL_0006:  stfld string SaryoTool.PlanItem::Note
	IL_000b:  ldarg.0 
	IL_000c:  call instance void object::'.ctor'()
	IL_0011:  ret 
    } // end of method PlanItem::.ctor

  } // end of class SaryoTool.PlanItem
}

.namespace SaryoTool
{
  .class public auto ansi beforefieldinit Plan
  	extends [mscorlib]System.Object
  {
    .field  public  string Root
    .field  public  string Title
    .field  public  bool InPlaceRename
    .field  public  class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> Items
    .field  public  class [mscorlib]System.Collections.Generic.List`1<string> Warnings

    // method line 2
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x2063
	// Code size 29 (0x1d)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_000b:  ldarg.0 
	IL_000c:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0011:  stfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_0016:  ldarg.0 
	IL_0017:  call instance void object::'.ctor'()
	IL_001c:  ret 
    } // end of method Plan::.ctor

    // method line 3
    .method public hidebysig 
           instance default int32 Count (valuetype SaryoTool.ItemState s)  cil managed 
    {
        // Method begins at RVA 0x2084
	// Code size 37 (0x25)
	.maxstack 3
	.locals init (
		class SaryoTool.Plan/'<Count>c__AnonStorey0'	V_0)
	IL_0000:  newobj instance void class SaryoTool.Plan/'<Count>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld valuetype SaryoTool.ItemState SaryoTool.Plan/'<Count>c__AnonStorey0'::s
	IL_000d:  ldarg.0 
	IL_000e:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_0013:  ldloc.0 
	IL_0014:  ldftn instance bool class SaryoTool.Plan/'<Count>c__AnonStorey0'::'<>m__0'(class SaryoTool.PlanItem)
	IL_001a:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, bool>::'.ctor'(object, native int)
	IL_001f:  call int32 class [System.Core]System.Linq.Enumerable::Count<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0024:  ret 
    } // end of method Plan::Count

  .class nested private auto ansi sealed beforefieldinit '<Count>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  valuetype SaryoTool.ItemState s

    // method line 208
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x20b5
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Count>c__AnonStorey0::.ctor

    // method line 209
    .method assembly hidebysig 
           instance default bool '<>m__0' (class SaryoTool.PlanItem i)  cil managed 
    {
        // Method begins at RVA 0x20bd
	// Code size 15 (0xf)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	IL_0006:  ldarg.0 
	IL_0007:  ldfld valuetype SaryoTool.ItemState SaryoTool.Plan/'<Count>c__AnonStorey0'::s
	IL_000c:  ceq 
	IL_000e:  ret 
    } // end of method <Count>c__AnonStorey0::<>m__0

  } // end of class <Count>c__AnonStorey0

  } // end of class SaryoTool.Plan
}

.namespace SaryoTool
{
  .class public auto ansi beforefieldinit Move
  	extends [mscorlib]System.Object
  {
    .field  public  string From
    .field  public  string To
    .field  public  bool IsDir

    // method line 4
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x20cd
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method Move::.ctor

  } // end of class SaryoTool.Move
}

.namespace SaryoTool
{
  .class public auto ansi beforefieldinit Journal
  	extends [mscorlib]System.Object
  {
    .field  public  string Title
    .field  public  valuetype [mscorlib]System.DateTime When
    .field  public  class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> Groups
    .field  public  class [mscorlib]System.Collections.Generic.List`1<string> CreatedDirs
    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>,int32> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 5
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x20d5
	// Code size 51 (0x33)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld string [mscorlib]System.String::Empty
	IL_0006:  stfld string SaryoTool.Journal::Title
	IL_000b:  ldarg.0 
	IL_000c:  call valuetype [mscorlib]System.DateTime valuetype [mscorlib]System.DateTime::get_Now()
	IL_0011:  stfld valuetype [mscorlib]System.DateTime SaryoTool.Journal::When
	IL_0016:  ldarg.0 
	IL_0017:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::'.ctor'()
	IL_001c:  stfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	IL_0021:  ldarg.0 
	IL_0022:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0027:  stfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Journal::CreatedDirs
	IL_002c:  ldarg.0 
	IL_002d:  call instance void object::'.ctor'()
	IL_0032:  ret 
    } // end of method Journal::.ctor

    // method line 6
    .method public hidebysig specialname 
           instance default int32 get_MoveCount ()  cil managed 
    {
        // Method begins at RVA 0x2109
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	IL_0006:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>,int32> SaryoTool.Journal::'<>f__am$cache0'
	IL_000b:  brtrue.s IL_001e

	IL_000d:  ldnull 
	IL_000e:  ldftn int32 class SaryoTool.Journal::'<get_MoveCount>m__0'(class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>)
	IL_0014:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>, int32>::'.ctor'(object, native int)
	IL_0019:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>,int32> SaryoTool.Journal::'<>f__am$cache0'
	IL_001e:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>,int32> SaryoTool.Journal::'<>f__am$cache0'
	IL_0023:  call int32 class [System.Core]System.Linq.Enumerable::Sum<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	IL_0028:  ret 
    } // end of method Journal::get_MoveCount

    // method line 7
    .method private static hidebysig 
           default int32 '<get_MoveCount>m__0' (class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move> g)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x2133
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_0006:  ret 
    } // end of method Journal::<get_MoveCount>m__0

	.property instance int32 MoveCount ()
	{
		.get instance default int32 SaryoTool.Journal::get_MoveCount () 
	}
  } // end of class SaryoTool.Journal
}

.namespace SaryoTool
{
  .class public auto ansi abstract sealed beforefieldinit Util
  	extends [mscorlib]System.Object
  {
    .field  public static initonly  class [mscorlib]System.StringComparer IC
    .field  private static initonly  class [System.Core]System.Collections.Generic.HashSet`1<string> SkipNames
    .field  private static initonly  class [System.Core]System.Collections.Generic.HashSet`1<string> SkipExt
    .field  public static  string SelfPath
    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,bool> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,bool> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,string> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<char,bool> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 8
    .method public static hidebysig 
           default bool SkipFile (class [mscorlib]System.IO.FileInfo f)  cil managed 
    {
        // Method begins at RVA 0x213c
	// Code size 149 (0x95)
	.maxstack 3
	IL_0000:  ldsfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Util::SkipNames
	IL_0005:  ldarg.0 
	IL_0006:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_000b:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	IL_0010:  brtrue IL_002a

	IL_0015:  ldsfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Util::SkipExt
	IL_001a:  ldarg.0 
	IL_001b:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Extension()
	IL_0020:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	IL_0025:  brfalse IL_002c

	IL_002a:  ldc.i4.1 
	IL_002b:  ret 
	IL_002c:  ldarg.0 
	IL_002d:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0032:  ldstr "~$"
	IL_0037:  callvirt instance bool string::StartsWith(string)
	IL_003c:  brtrue IL_0056

	IL_0041:  ldarg.0 
	IL_0042:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0047:  ldstr ".__tmp_"
	IL_004c:  callvirt instance bool string::StartsWith(string)
	IL_0051:  brfalse IL_0058

	IL_0056:  ldc.i4.1 
	IL_0057:  ret 
	IL_0058:  ldarg.0 
	IL_0059:  callvirt instance valuetype [mscorlib]System.IO.FileAttributes class [mscorlib]System.IO.FileSystemInfo::get_Attributes()
	IL_005e:  ldc.i4.6 
	IL_005f:  and 
	IL_0060:  brfalse IL_0067

	IL_0065:  ldc.i4.1 
	IL_0066:  ret 
	IL_0067:  ldsfld string SaryoTool.Util::SelfPath
	IL_006c:  callvirt instance int32 string::get_Length()
	IL_0071:  ldc.i4.0 
	IL_0072:  ble IL_0093

	IL_0077:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_007c:  ldarg.0 
	IL_007d:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	IL_0082:  ldsfld string SaryoTool.Util::SelfPath
	IL_0087:  callvirt instance bool class [mscorlib]System.StringComparer::Equals(string, string)
	IL_008c:  brfalse IL_0093

	IL_0091:  ldc.i4.1 
	IL_0092:  ret 
	IL_0093:  ldc.i4.0 
	IL_0094:  ret 
    } // end of method Util::SkipFile

    // method line 9
    .method public static hidebysig 
           default bool SkipDir (class [mscorlib]System.IO.DirectoryInfo d)  cil managed 
    {
        // Method begins at RVA 0x21dd
	// Code size 61 (0x3d)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance valuetype [mscorlib]System.IO.FileAttributes class [mscorlib]System.IO.FileSystemInfo::get_Attributes()
	IL_0006:  ldc.i4.6 
	IL_0007:  and 
	IL_0008:  brfalse IL_000f

	IL_000d:  ldc.i4.1 
	IL_000e:  ret 
	IL_000f:  ldarg.0 
	IL_0010:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0015:  ldstr "$"
	IL_001a:  callvirt instance bool string::StartsWith(string)
	IL_001f:  brtrue IL_0039

	IL_0024:  ldarg.0 
	IL_0025:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_002a:  ldstr ".__tmp_"
	IL_002f:  callvirt instance bool string::StartsWith(string)
	IL_0034:  brfalse IL_003b

	IL_0039:  ldc.i4.1 
	IL_003a:  ret 
	IL_003b:  ldc.i4.0 
	IL_003c:  ret 
    } // end of method Util::SkipDir

    // method line 10
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileInfo> Files (class [mscorlib]System.IO.DirectoryInfo d)  cil managed 
    {
        // Method begins at RVA 0x221b
	// Code size 46 (0x2e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance class [mscorlib]System.IO.FileInfo[] class [mscorlib]System.IO.DirectoryInfo::GetFiles()
	IL_0006:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,bool> SaryoTool.Util::'<>f__am$cache0'
	IL_000b:  brtrue.s IL_001e

	IL_000d:  ldnull 
	IL_000e:  ldftn bool class SaryoTool.Util::'<Files>m__0'(class [mscorlib]System.IO.FileInfo)
	IL_0014:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo, bool>::'.ctor'(object, native int)
	IL_0019:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,bool> SaryoTool.Util::'<>f__am$cache0'
	IL_001e:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,bool> SaryoTool.Util::'<>f__am$cache0'
	IL_0023:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class [mscorlib]System.IO.FileInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0028:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class [mscorlib]System.IO.FileInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_002d:  ret 
    } // end of method Util::Files

    // method line 11
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo> Dirs (class [mscorlib]System.IO.DirectoryInfo d)  cil managed 
    {
        // Method begins at RVA 0x224c
	// Code size 85 (0x55)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance class [mscorlib]System.IO.DirectoryInfo[] class [mscorlib]System.IO.DirectoryInfo::GetDirectories()
	IL_0006:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,bool> SaryoTool.Util::'<>f__am$cache1'
	IL_000b:  brtrue.s IL_001e

	IL_000d:  ldnull 
	IL_000e:  ldftn bool class SaryoTool.Util::'<Dirs>m__1'(class [mscorlib]System.IO.DirectoryInfo)
	IL_0014:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo, bool>::'.ctor'(object, native int)
	IL_0019:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,bool> SaryoTool.Util::'<>f__am$cache1'
	IL_001e:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,bool> SaryoTool.Util::'<>f__am$cache1'
	IL_0023:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class [mscorlib]System.IO.DirectoryInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0028:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,string> SaryoTool.Util::'<>f__am$cache2'
	IL_002d:  brtrue.s IL_0040

	IL_002f:  ldnull 
	IL_0030:  ldftn string class SaryoTool.Util::'<Dirs>m__2'(class [mscorlib]System.IO.DirectoryInfo)
	IL_0036:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo, string>::'.ctor'(object, native int)
	IL_003b:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,string> SaryoTool.Util::'<>f__am$cache2'
	IL_0040:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.DirectoryInfo,string> SaryoTool.Util::'<>f__am$cache2'
	IL_0045:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	IL_004a:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class [mscorlib]System.IO.DirectoryInfo, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	IL_004f:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class [mscorlib]System.IO.DirectoryInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0054:  ret 
    } // end of method Util::Dirs

    // method line 12
    .method public static hidebysig 
           default string Rel (string root, string path)  cil managed 
    {
        // Method begins at RVA 0x22b0
	// Code size 106 (0x6a)
	.maxstack 5
	.locals init (
		string	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  call bool string::IsNullOrEmpty(string)
	IL_0006:  brfalse IL_0011

	IL_000b:  ldsfld string [mscorlib]System.String::Empty
	IL_0010:  ret 
	IL_0011:  ldarg.0 
	IL_0012:  ldc.i4.2 
	IL_0013:  newarr [mscorlib]System.Char
	IL_0018:  dup 
	IL_0019:  ldc.i4.0 
	IL_001a:  ldc.i4.s 0x5c
	IL_001c:  stelem.i2 
	IL_001d:  dup 
	IL_001e:  ldc.i4.1 
	IL_001f:  ldc.i4.s 0x2f
	IL_0021:  stelem.i2 
	IL_0022:  callvirt instance string string::TrimEnd(char[])
	IL_0027:  stloc.0 
	IL_0028:  ldarg.1 
	IL_0029:  callvirt instance int32 string::get_Length()
	IL_002e:  ldloc.0 
	IL_002f:  callvirt instance int32 string::get_Length()
	IL_0034:  ble IL_0068

	IL_0039:  ldarg.1 
	IL_003a:  ldloc.0 
	IL_003b:  ldc.i4.5 
	IL_003c:  callvirt instance bool string::StartsWith(string, valuetype [mscorlib]System.StringComparison)
	IL_0041:  brfalse IL_0068

	IL_0046:  ldarg.1 
	IL_0047:  ldloc.0 
	IL_0048:  callvirt instance int32 string::get_Length()
	IL_004d:  callvirt instance string string::Substring(int32)
	IL_0052:  ldc.i4.2 
	IL_0053:  newarr [mscorlib]System.Char
	IL_0058:  dup 
	IL_0059:  ldc.i4.0 
	IL_005a:  ldc.i4.s 0x5c
	IL_005c:  stelem.i2 
	IL_005d:  dup 
	IL_005e:  ldc.i4.1 
	IL_005f:  ldc.i4.s 0x2f
	IL_0061:  stelem.i2 
	IL_0062:  callvirt instance string string::TrimStart(char[])
	IL_0067:  ret 
	IL_0068:  ldarg.1 
	IL_0069:  ret 
    } // end of method Util::Rel

    // method line 13
    .method public static hidebysig 
           default string BadNameReason (string n)  cil managed 
    {
        // Method begins at RVA 0x2328
	// Code size 110 (0x6e)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  call bool string::IsNullOrWhiteSpace(string)
	IL_0006:  brfalse IL_0011

	IL_000b:  ldstr bytearray (
	48 be 20 00 74 c7 84 b9 01 )                     // H. .t....
	
	IL_0010:  ret 
	IL_0011:  ldarg.0 
	IL_0012:  call char[] class [mscorlib]System.IO.Path::GetInvalidFileNameChars()
	IL_0017:  callvirt instance int32 string::IndexOfAny(char[])
	IL_001c:  ldc.i4.0 
	IL_001d:  bge IL_0040

	IL_0022:  ldarg.0 
	IL_0023:  ldc.i4.s 0x09
	IL_0025:  newarr [mscorlib]System.Char
	IL_002a:  dup 
	IL_002b:  ldtoken field valuetype '<PrivateImplementationDetails>'/'$ArrayType=20' '<PrivateImplementationDetails>'::'$field-7C0594637179C6375A1BCC143A19703A061463E2'
	IL_0030:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_0035:  callvirt instance int32 string::IndexOfAny(char[])
	IL_003a:  ldc.i4.0 
	IL_003b:  blt IL_0046

	IL_0040:  ldstr bytearray (
	74 c7 84 b9 d0 c5 20 00 f8 c4 20 00 18 c2 20 00  // t..... ... ... .
	c6 c5 94 b2 20 00 00 ae 90 c7 01 )               // .... ......
	
	IL_0045:  ret 
	IL_0046:  ldarg.0 
	IL_0047:  ldstr " "
	IL_004c:  callvirt instance bool string::EndsWith(string)
	IL_0051:  brtrue IL_0066

	IL_0056:  ldarg.0 
	IL_0057:  ldstr "."
	IL_005c:  callvirt instance bool string::EndsWith(string)
	IL_0061:  brfalse IL_006c

	IL_0066:  ldstr bytearray (
	74 c7 84 b9 20 00 5d b0 74 c7 20 00 f5 ac 31 bc  // t... .].t. ...1.
	74 c7 98 b0 20 00 10 c8 01 )                     // t... ....
	
	IL_006b:  ret 
	IL_006c:  ldnull 
	IL_006d:  ret 
    } // end of method Util::BadNameReason

    // method line 14
    .method public static hidebysig 
           default int32 Segments (string s)  cil managed 
    {
        // Method begins at RVA 0x23a2
	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  newarr [mscorlib]System.Char
	IL_0007:  dup 
	IL_0008:  ldc.i4.0 
	IL_0009:  ldc.i4.s 0x5f
	IL_000b:  stelem.i2 
	IL_000c:  callvirt instance string[] string::Split(char[])
	IL_0011:  ldlen 
	IL_0012:  conv.i4 
	IL_0013:  ret 
    } // end of method Util::Segments

    // method line 15
    .method public static hidebysig 
           default int32 Depth (string path)  cil managed 
    {
        // Method begins at RVA 0x23b7
	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.Util::'<>f__am$cache3'
	IL_0006:  brtrue.s IL_0019

	IL_0008:  ldnull 
	IL_0009:  ldftn bool class SaryoTool.Util::'<Depth>m__3'(char)
	IL_000f:  newobj instance void class [mscorlib]System.Func`2<char, bool>::'.ctor'(object, native int)
	IL_0014:  stsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.Util::'<>f__am$cache3'
	IL_0019:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.Util::'<>f__am$cache3'
	IL_001e:  call int32 class [System.Core]System.Linq.Enumerable::Count<char> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0023:  ret 
    } // end of method Util::Depth

    // method line 16
    .method public static hidebysig 
           default bool Exists (string p)  cil managed 
    {
        // Method begins at RVA 0x23dc
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call bool class [mscorlib]System.IO.File::Exists(string)
	IL_0006:  brtrue IL_0013

	IL_000b:  ldarg.0 
	IL_000c:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	IL_0011:  br.s IL_0014

	IL_0013:  ldc.i4.1 
	IL_0014:  ret 
    } // end of method Util::Exists

    // method line 17
    .method public static hidebysig 
           default bool MatchesId (string name, string id, bool exactOnly)  cil managed 
    {
        // Method begins at RVA 0x23f4
	// Code size 75 (0x4b)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldc.i4.5 
	IL_0003:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	IL_0008:  brfalse IL_000f

	IL_000d:  ldc.i4.1 
	IL_000e:  ret 
	IL_000f:  ldarg.2 
	IL_0010:  brfalse IL_0017

	IL_0015:  ldc.i4.0 
	IL_0016:  ret 
	IL_0017:  ldarg.0 
	IL_0018:  callvirt instance int32 string::get_Length()
	IL_001d:  ldarg.1 
	IL_001e:  callvirt instance int32 string::get_Length()
	IL_0023:  ldc.i4.1 
	IL_0024:  add 
	IL_0025:  ble IL_0049

	IL_002a:  ldarg.0 
	IL_002b:  ldarg.1 
	IL_002c:  ldc.i4.5 
	IL_002d:  callvirt instance bool string::StartsWith(string, valuetype [mscorlib]System.StringComparison)
	IL_0032:  brfalse IL_0049

	IL_0037:  ldarg.0 
	IL_0038:  ldarg.1 
	IL_0039:  callvirt instance int32 string::get_Length()
	IL_003e:  callvirt instance char string::get_Chars(int32)
	IL_0043:  ldc.i4.s 0x5f
	IL_0045:  ceq 
	IL_0047:  br.s IL_004a

	IL_0049:  ldc.i4.0 
	IL_004a:  ret 
    } // end of method Util::MatchesId

    // method line 18
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x244c
	// Code size 187 (0xbb)
	.maxstack 2
	.locals init (
		class [System.Core]System.Collections.Generic.HashSet`1<string>	V_0)
	IL_0000:  call class [mscorlib]System.StringComparer class [mscorlib]System.StringComparer::get_OrdinalIgnoreCase()
	IL_0005:  stsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_000a:  call class [mscorlib]System.StringComparer class [mscorlib]System.StringComparer::get_OrdinalIgnoreCase()
	IL_000f:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0014:  stloc.0 
	IL_0015:  ldloc.0 
	IL_0016:  ldstr "desktop.ini"
	IL_001b:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0020:  pop 
	IL_0021:  ldloc.0 
	IL_0022:  ldstr "thumbs.db"
	IL_0027:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_002c:  pop 
	IL_002d:  ldloc.0 
	IL_002e:  ldstr ".ds_store"
	IL_0033:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0038:  pop 
	IL_0039:  ldloc.0 
	IL_003a:  ldstr "ehthumbs.db"
	IL_003f:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0044:  pop 
	IL_0045:  ldloc.0 
	IL_0046:  stsfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Util::SkipNames
	IL_004b:  call class [mscorlib]System.StringComparer class [mscorlib]System.StringComparer::get_OrdinalIgnoreCase()
	IL_0050:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0055:  stloc.0 
	IL_0056:  ldloc.0 
	IL_0057:  ldstr ".exe"
	IL_005c:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0061:  pop 
	IL_0062:  ldloc.0 
	IL_0063:  ldstr ".bat"
	IL_0068:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_006d:  pop 
	IL_006e:  ldloc.0 
	IL_006f:  ldstr ".cmd"
	IL_0074:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0079:  pop 
	IL_007a:  ldloc.0 
	IL_007b:  ldstr ".ps1"
	IL_0080:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0085:  pop 
	IL_0086:  ldloc.0 
	IL_0087:  ldstr ".lnk"
	IL_008c:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0091:  pop 
	IL_0092:  ldloc.0 
	IL_0093:  ldstr ".tmp"
	IL_0098:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_009d:  pop 
	IL_009e:  ldloc.0 
	IL_009f:  ldstr ".dll"
	IL_00a4:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_00a9:  pop 
	IL_00aa:  ldloc.0 
	IL_00ab:  stsfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Util::SkipExt
	IL_00b0:  ldsfld string [mscorlib]System.String::Empty
	IL_00b5:  stsfld string SaryoTool.Util::SelfPath
	IL_00ba:  ret 
    } // end of method Util::.cctor

    // method line 19
    .method private static hidebysig 
           default bool '<Files>m__0' (class [mscorlib]System.IO.FileInfo f)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x2513
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call bool class SaryoTool.Util::SkipFile(class [mscorlib]System.IO.FileInfo)
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method Util::<Files>m__0

    // method line 20
    .method private static hidebysig 
           default bool '<Dirs>m__1' (class [mscorlib]System.IO.DirectoryInfo x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x251e
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call bool class SaryoTool.Util::SkipDir(class [mscorlib]System.IO.DirectoryInfo)
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method Util::<Dirs>m__1

    // method line 21
    .method private static hidebysig 
           default string '<Dirs>m__2' (class [mscorlib]System.IO.DirectoryInfo x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x2529
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0006:  ret 
    } // end of method Util::<Dirs>m__2

    // method line 22
    .method private static hidebysig 
           default bool '<Depth>m__3' (char c)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x2531
	// Code size 17 (0x11)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.s 0x5c
	IL_0003:  beq IL_000f

	IL_0008:  ldarg.0 
	IL_0009:  ldc.i4.s 0x2f
	IL_000b:  ceq 
	IL_000d:  br.s IL_0010

	IL_000f:  ldc.i4.1 
	IL_0010:  ret 
    } // end of method Util::<Depth>m__3

  } // end of class SaryoTool.Util
}

.namespace SaryoTool
{
  .class public auto ansi beforefieldinit NaturalComparer
  	extends [mscorlib]System.Object
  	implements class [mscorlib]System.Collections.Generic.IComparer`1<string>  {
    .field  public static initonly  class SaryoTool.NaturalComparer Instance

    // method line 23
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x2543
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method NaturalComparer::.ctor

    // method line 24
    .method public final virtual hidebysig newslot 
           instance default int32 Compare (string a, string b)  cil managed 
    {
        // Method begins at RVA 0x254c
	// Code size 425 (0x1a9)
	.maxstack 5
	.locals init (
		int32	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		string	V_4,
		string	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8,
		char	V_9,
		char	V_10,
		int32	V_11,
		int32	V_12)
	IL_0000:  ldarg.1 
	IL_0001:  brfalse IL_000c

	IL_0006:  ldarg.2 
	IL_0007:  brtrue IL_0015

	IL_000c:  ldarg.1 
	IL_000d:  ldarg.2 
	IL_000e:  ldc.i4.4 
	IL_000f:  call int32 string::Compare(string, string, valuetype [mscorlib]System.StringComparison)
	IL_0014:  ret 
	IL_0015:  ldc.i4.0 
	IL_0016:  stloc.0 
	IL_0017:  ldc.i4.0 
	IL_0018:  stloc.1 
	IL_0019:  br IL_0160

	IL_001e:  ldarg.1 
	IL_001f:  ldloc.0 
	IL_0020:  callvirt instance char string::get_Chars(int32)
	IL_0025:  call bool char::IsDigit(char)
	IL_002a:  brfalse IL_0129

	IL_002f:  ldarg.2 
	IL_0030:  ldloc.1 
	IL_0031:  callvirt instance char string::get_Chars(int32)
	IL_0036:  call bool char::IsDigit(char)
	IL_003b:  brfalse IL_0129

	IL_0040:  ldloc.0 
	IL_0041:  stloc.2 
	IL_0042:  ldloc.1 
	IL_0043:  stloc.3 
	IL_0044:  br IL_004d

	IL_0049:  ldloc.0 
	IL_004a:  ldc.i4.1 
	IL_004b:  add 
	IL_004c:  stloc.0 
	IL_004d:  ldloc.0 
	IL_004e:  ldarg.1 
	IL_004f:  callvirt instance int32 string::get_Length()
	IL_0054:  bge IL_006a

	IL_0059:  ldarg.1 
	IL_005a:  ldloc.0 
	IL_005b:  callvirt instance char string::get_Chars(int32)
	IL_0060:  call bool char::IsDigit(char)
	IL_0065:  brtrue IL_0049

	IL_006a:  br IL_0073

	IL_006f:  ldloc.1 
	IL_0070:  ldc.i4.1 
	IL_0071:  add 
	IL_0072:  stloc.1 
	IL_0073:  ldloc.1 
	IL_0074:  ldarg.2 
	IL_0075:  callvirt instance int32 string::get_Length()
	IL_007a:  bge IL_0090

	IL_007f:  ldarg.2 
	IL_0080:  ldloc.1 
	IL_0081:  callvirt instance char string::get_Chars(int32)
	IL_0086:  call bool char::IsDigit(char)
	IL_008b:  brtrue IL_006f

	IL_0090:  ldarg.1 
	IL_0091:  ldloc.2 
	IL_0092:  ldloc.0 
	IL_0093:  ldloc.2 
	IL_0094:  sub 
	IL_0095:  callvirt instance string string::Substring(int32, int32)
	IL_009a:  ldc.i4.1 
	IL_009b:  newarr [mscorlib]System.Char
	IL_00a0:  dup 
	IL_00a1:  ldc.i4.0 
	IL_00a2:  ldc.i4.s 0x30
	IL_00a4:  stelem.i2 
	IL_00a5:  callvirt instance string string::TrimStart(char[])
	IL_00aa:  stloc.s 4
	IL_00ac:  ldarg.2 
	IL_00ad:  ldloc.3 
	IL_00ae:  ldloc.1 
	IL_00af:  ldloc.3 
	IL_00b0:  sub 
	IL_00b1:  callvirt instance string string::Substring(int32, int32)
	IL_00b6:  ldc.i4.1 
	IL_00b7:  newarr [mscorlib]System.Char
	IL_00bc:  dup 
	IL_00bd:  ldc.i4.0 
	IL_00be:  ldc.i4.s 0x30
	IL_00c0:  stelem.i2 
	IL_00c1:  callvirt instance string string::TrimStart(char[])
	IL_00c6:  stloc.s 5
	IL_00c8:  ldloc.s 4
	IL_00ca:  callvirt instance int32 string::get_Length()
	IL_00cf:  ldloc.s 5
	IL_00d1:  callvirt instance int32 string::get_Length()
	IL_00d6:  beq IL_00f3

	IL_00db:  ldloc.s 4
	IL_00dd:  callvirt instance int32 string::get_Length()
	IL_00e2:  stloc.s 6
	IL_00e4:  ldloca.s 6
	IL_00e6:  ldloc.s 5
	IL_00e8:  callvirt instance int32 string::get_Length()
	IL_00ed:  call instance int32 int32::CompareTo(int32)
	IL_00f2:  ret 
	IL_00f3:  ldloc.s 4
	IL_00f5:  ldloc.s 5
	IL_00f7:  call int32 string::CompareOrdinal(string, string)
	IL_00fc:  stloc.s 7
	IL_00fe:  ldloc.s 7
	IL_0100:  brfalse IL_0108

	IL_0105:  ldloc.s 7
	IL_0107:  ret 
	IL_0108:  ldloc.0 
	IL_0109:  ldloc.2 
	IL_010a:  sub 
	IL_010b:  stloc.s 8
	IL_010d:  ldloca.s 8
	IL_010f:  ldloc.1 
	IL_0110:  ldloc.3 
	IL_0111:  sub 
	IL_0112:  call instance int32 int32::CompareTo(int32)
	IL_0117:  stloc.s 7
	IL_0119:  ldloc.s 7
	IL_011b:  brfalse IL_0124

	IL_0120:  ldloc.s 7
	IL_0122:  neg 
	IL_0123:  ret 
	IL_0124:  br IL_0160

	IL_0129:  ldarg.1 
	IL_012a:  ldloc.0 
	IL_012b:  callvirt instance char string::get_Chars(int32)
	IL_0130:  call char char::ToUpperInvariant(char)
	IL_0135:  stloc.s 9
	IL_0137:  ldarg.2 
	IL_0138:  ldloc.1 
	IL_0139:  callvirt instance char string::get_Chars(int32)
	IL_013e:  call char char::ToUpperInvariant(char)
	IL_0143:  stloc.s 10
	IL_0145:  ldloc.s 9
	IL_0147:  ldloc.s 10
	IL_0149:  beq IL_0158

	IL_014e:  ldloca.s 9
	IL_0150:  ldloc.s 10
	IL_0152:  call instance int32 char::CompareTo(char)
	IL_0157:  ret 
	IL_0158:  ldloc.0 
	IL_0159:  ldc.i4.1 
	IL_015a:  add 
	IL_015b:  stloc.0 
	IL_015c:  ldloc.1 
	IL_015d:  ldc.i4.1 
	IL_015e:  add 
	IL_015f:  stloc.1 
	IL_0160:  ldloc.0 
	IL_0161:  ldarg.1 
	IL_0162:  callvirt instance int32 string::get_Length()
	IL_0167:  bge IL_0178

	IL_016c:  ldloc.1 
	IL_016d:  ldarg.2 
	IL_016e:  callvirt instance int32 string::get_Length()
	IL_0173:  blt IL_001e

	IL_0178:  ldarg.1 
	IL_0179:  callvirt instance int32 string::get_Length()
	IL_017e:  ldloc.0 
	IL_017f:  sub 
	IL_0180:  stloc.s 12
	IL_0182:  ldloca.s 12
	IL_0184:  ldarg.2 
	IL_0185:  callvirt instance int32 string::get_Length()
	IL_018a:  ldloc.1 
	IL_018b:  sub 
	IL_018c:  call instance int32 int32::CompareTo(int32)
	IL_0191:  stloc.s 11
	IL_0193:  ldloc.s 11
	IL_0195:  brfalse IL_01a1

	IL_019a:  ldloc.s 11
	IL_019c:  br IL_01a8

	IL_01a1:  ldarg.1 
	IL_01a2:  ldarg.2 
	IL_01a3:  call int32 string::CompareOrdinal(string, string)
	IL_01a8:  ret 
    } // end of method NaturalComparer::Compare

    // method line 25
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x2701
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class SaryoTool.NaturalComparer::'.ctor'()
	IL_0005:  stsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	IL_000a:  ret 
    } // end of method NaturalComparer::.cctor

  } // end of class SaryoTool.NaturalComparer
}

.namespace SaryoTool
{
  .class public auto ansi abstract sealed beforefieldinit Planner
  	extends [mscorlib]System.Object
  {
    .field  private static  class [mscorlib]System.Func`2<string,int32> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache4'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cache5'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,int32> '<>f__am$cache6'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> '<>f__am$cache7'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> '<>f__am$cache8'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> '<>f__am$cache9'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> '<>f__am$cacheA'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 26
    .method public static hidebysig 
           default class SaryoTool.Plan Rename (string root, class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>> pairs, bool recursive, int32 target, bool exactOnly)  cil managed 
    {
        // Method begins at RVA 0x2710
	// Code size 938 (0x3aa)
	.maxstack 7
	.locals init (
		class SaryoTool.Planner/'<Rename>c__AnonStorey1'	V_0,
		class SaryoTool.Plan	V_1,
		class SaryoTool.Plan	V_2,
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_3,
		int32	V_4,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>	V_5,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>	V_6,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_7,
		class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>	V_8,
		class [mscorlib]System.IO.FileSystemInfo	V_9,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileSystemInfo>	V_10,
		class SaryoTool.Planner/'<Rename>c__AnonStorey0'	V_11,
		bool	V_12,
		string	V_13,
		string	V_14,
		string	V_15,
		string	V_16,
		class SaryoTool.PlanItem	V_17,
		class SaryoTool.PlanItem	V_18,
		string	V_19,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_20)
	IL_0000:  newobj instance void class SaryoTool.Planner/'<Rename>c__AnonStorey1'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.s 4
	IL_0009:  stfld bool SaryoTool.Planner/'<Rename>c__AnonStorey1'::exactOnly
	IL_000e:  newobj instance void class SaryoTool.Plan::'.ctor'()
	IL_0013:  stloc.2 
	IL_0014:  ldloc.2 
	IL_0015:  ldarg.0 
	IL_0016:  stfld string SaryoTool.Plan::Root
	IL_001b:  ldloc.2 
	IL_001c:  ldstr bytearray (
	5c d4 5c b8 20 00 74 c7 84 b9 20 00 14 bc b8 af  // \.\. .t... .....
	30 ae 01 )                                       // 0..
	
	IL_0021:  stfld string SaryoTool.Plan::Title
	IL_0026:  ldloc.2 
	IL_0027:  ldc.i4.1 
	IL_0028:  stfld bool SaryoTool.Plan::InPlaceRename
	IL_002d:  ldloc.2 
	IL_002e:  stloc.1 
	IL_002f:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_0034:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0039:  stloc.3 
	IL_003a:  ldc.i4.0 
	IL_003b:  stloc.s 4
	IL_003d:  ldarg.1 
	IL_003e:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::GetEnumerator()
	IL_0043:  stloc.s 6
	.try { // 0
	  IL_0045:  br IL_00a3

	  IL_004a:  ldloca.s 6
	  IL_004c:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::get_Current()
	  IL_0051:  stloc.s 5
	  IL_0053:  ldloc.3 
	  IL_0054:  ldloca.s 5
	  IL_0056:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Key()
	  IL_005b:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::ContainsKey(!0)
	  IL_0060:  brfalse IL_008f

	  IL_0065:  ldloc.3 
	  IL_0066:  ldloca.s 5
	  IL_0068:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Key()
	  IL_006d:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::get_Item(!0)
	  IL_0072:  ldloca.s 5
	  IL_0074:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Value()
	  IL_0079:  ldc.i4.4 
	  IL_007a:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	  IL_007f:  brtrue IL_008a

	  IL_0084:  ldloc.s 4
	  IL_0086:  ldc.i4.1 
	  IL_0087:  add 
	  IL_0088:  stloc.s 4
	  IL_008a:  leave IL_00a3

	  IL_008f:  ldloc.3 
	  IL_0090:  ldloca.s 5
	  IL_0092:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Key()
	  IL_0097:  ldloca.s 5
	  IL_0099:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Value()
	  IL_009e:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::set_Item(!0, !1)
	  IL_00a3:  ldloca.s 6
	  IL_00a5:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::MoveNext()
	  IL_00aa:  brtrue IL_004a

	  IL_00af:  leave IL_00c2

	} // end .try 0
	finally  { // 0
	  IL_00b4:  ldloca.s 6
	  IL_00b6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>>
	  IL_00bc:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00c1:  endfinally 
	} // end handler 0
	IL_00c2:  ldloc.s 4
	IL_00c4:  ldc.i4.0 
	IL_00c5:  ble IL_00eb

	IL_00ca:  ldloc.1 
	IL_00cb:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_00d0:  ldstr bytearray (
	5c d4 d0 c5 1c c1 20 00 19 ac 40 c7 20 00 74 c7  // \..... ...@. .t.
	84 b9 74 c7 20 00 1c c1 5c b8 20 00 e4 b2 78 b9  // ..t. ...\. ...x.
	20 00 c8 c0 20 00 74 c7 84 b9 3c c7 5c b8 20 00  //  ... .t...<.\. .
	01 )                                             // .
	
	IL_00d5:  ldloc.s 4
	IL_00d7:  box [mscorlib]System.Int32
	IL_00dc:  ldstr bytearray (
	88 bc 20 00 54 b3 20 00 98 b0 35 c6 c8 b2 e4 b2  // .. .T. ...5.....
	20 00 28 00 ab cc 20 00 04 c9 cc b9 20 00 ac c0  //  .(... ..... ...
	a9 c6 29 00 01 )                                 // ..)..
	
	IL_00e1:  call string string::Concat(object, object, object)
	IL_00e6:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_00eb:  ldloc.3 
	IL_00ec:  callvirt instance class [mscorlib]System.Collections.Generic.Dictionary`2/KeyCollection<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::get_Keys()
	IL_00f1:  ldsfld class [mscorlib]System.Func`2<string,int32> SaryoTool.Planner::'<>f__am$cache0'
	IL_00f6:  brtrue.s IL_0109

	IL_00f8:  ldnull 
	IL_00f9:  ldftn int32 class SaryoTool.Planner::'<Rename>m__0'(string)
	IL_00ff:  newobj instance void class [mscorlib]System.Func`2<string, int32>::'.ctor'(object, native int)
	IL_0104:  stsfld class [mscorlib]System.Func`2<string,int32> SaryoTool.Planner::'<>f__am$cache0'
	IL_0109:  ldsfld class [mscorlib]System.Func`2<string,int32> SaryoTool.Planner::'<>f__am$cache0'
	IL_010e:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderByDescending<string, int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0113:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0118:  stloc.s 7
	IL_011a:  ldloc.0 
	IL_011b:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_0120:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0125:  stfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Planner/'<Rename>c__AnonStorey1'::used
	IL_012a:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>::'.ctor'()
	IL_012f:  stloc.s 8
	IL_0131:  ldarg.0 
	IL_0132:  newobj instance void class [mscorlib]System.IO.DirectoryInfo::'.ctor'(string)
	IL_0137:  ldarg.2 
	IL_0138:  ldloc.s 8
	IL_013a:  call void class SaryoTool.Planner::Collect(class [mscorlib]System.IO.DirectoryInfo, bool, class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>)
	IL_013f:  ldloc.s 8
	IL_0141:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>::GetEnumerator()
	IL_0146:  stloc.s 10
	.try { // 1
	  IL_0148:  br IL_02c6

	  IL_014d:  ldloca.s 10
	  IL_014f:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileSystemInfo>::get_Current()
	  IL_0154:  stloc.s 9
	  IL_0156:  newobj instance void class SaryoTool.Planner/'<Rename>c__AnonStorey0'::'.ctor'()
	  IL_015b:  stloc.s 11
	  IL_015d:  ldloc.s 11
	  IL_015f:  ldloc.0 
	  IL_0160:  stfld class SaryoTool.Planner/'<Rename>c__AnonStorey1' SaryoTool.Planner/'<Rename>c__AnonStorey0'::'<>f__ref$1'
	  IL_0165:  ldloc.s 9
	  IL_0167:  isinst [mscorlib]System.IO.DirectoryInfo
	  IL_016c:  ldnull 
	  IL_016d:  cgt.un 
	  IL_016f:  stloc.s 12
	  IL_0171:  ldarg.3 
	  IL_0172:  ldc.i4.1 
	  IL_0173:  bne.un IL_0184

	  IL_0178:  ldloc.s 12
	  IL_017a:  brfalse IL_0184

	  IL_017f:  leave IL_02c6

	  IL_0184:  ldarg.3 
	  IL_0185:  ldc.i4.2 
	  IL_0186:  bne.un IL_0197

	  IL_018b:  ldloc.s 12
	  IL_018d:  brtrue IL_0197

	  IL_0192:  leave IL_02c6

	  IL_0197:  ldloc.s 11
	  IL_0199:  ldloc.s 12
	  IL_019b:  brfalse IL_01ac

	  IL_01a0:  ldloc.s 9
	  IL_01a2:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_01a7:  br IL_01b8

	  IL_01ac:  ldloc.s 9
	  IL_01ae:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_01b3:  call string class [mscorlib]System.IO.Path::GetFileNameWithoutExtension(string)
	  IL_01b8:  stfld string SaryoTool.Planner/'<Rename>c__AnonStorey0'::name
	  IL_01bd:  ldloc.s 12
	  IL_01bf:  brfalse IL_01ce

	  IL_01c4:  ldsfld string [mscorlib]System.String::Empty
	  IL_01c9:  br IL_01d5

	  IL_01ce:  ldloc.s 9
	  IL_01d0:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Extension()
	  IL_01d5:  stloc.s 13
	  IL_01d7:  ldloc.s 7
	  IL_01d9:  ldloc.s 11
	  IL_01db:  ldftn instance bool class SaryoTool.Planner/'<Rename>c__AnonStorey0'::'<>m__0'(string)
	  IL_01e1:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	  IL_01e6:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_01eb:  stloc.s 14
	  IL_01ed:  ldloc.s 14
	  IL_01ef:  brtrue IL_01f9

	  IL_01f4:  leave IL_02c6

	  IL_01f9:  ldloc.0 
	  IL_01fa:  ldfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Planner/'<Rename>c__AnonStorey1'::used
	  IL_01ff:  ldloc.s 14
	  IL_0201:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	  IL_0206:  pop 
	  IL_0207:  ldloc.3 
	  IL_0208:  ldloc.s 14
	  IL_020a:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::get_Item(!0)
	  IL_020f:  ldloc.s 11
	  IL_0211:  ldfld string SaryoTool.Planner/'<Rename>c__AnonStorey0'::name
	  IL_0216:  ldloc.s 14
	  IL_0218:  callvirt instance int32 string::get_Length()
	  IL_021d:  callvirt instance string string::Substring(int32)
	  IL_0222:  ldloc.s 13
	  IL_0224:  call string string::Concat(string, string, string)
	  IL_0229:  stloc.s 15
	  IL_022b:  ldloc.s 9
	  IL_022d:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	  IL_0232:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	  IL_0237:  stloc.s 16
	  IL_0239:  newobj instance void class SaryoTool.PlanItem::'.ctor'()
	  IL_023e:  stloc.s 18
	  IL_0240:  ldloc.s 18
	  IL_0242:  ldloc.s 9
	  IL_0244:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	  IL_0249:  stfld string SaryoTool.PlanItem::Src
	  IL_024e:  ldloc.s 18
	  IL_0250:  ldloc.s 16
	  IL_0252:  ldloc.s 15
	  IL_0254:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_0259:  stfld string SaryoTool.PlanItem::Dst
	  IL_025e:  ldloc.s 18
	  IL_0260:  ldloc.s 12
	  IL_0262:  stfld bool SaryoTool.PlanItem::IsDir
	  IL_0267:  ldloc.s 18
	  IL_0269:  stloc.s 17
	  IL_026b:  ldloc.s 15
	  IL_026d:  ldloc.s 9
	  IL_026f:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_0274:  ldc.i4.4 
	  IL_0275:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	  IL_027a:  brfalse IL_0298

	  IL_027f:  ldloc.s 17
	  IL_0281:  ldc.i4.1 
	  IL_0282:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0287:  ldloc.s 17
	  IL_0289:  ldstr bytearray (
	74 c7 f8 bb 20 00 19 ac 40 c7 20 00 74 c7 84 b9  // t... ...@. .t...
	01 )                                             // .
	
	  IL_028e:  stfld string SaryoTool.PlanItem::Note
	  IL_0293:  br IL_02b9

	  IL_0298:  ldloc.s 15
	  IL_029a:  call string class SaryoTool.Util::BadNameReason(string)
	  IL_029f:  stloc.s 19
	  IL_02a1:  ldloc.s 19
	  IL_02a3:  brfalse IL_02b9

	  IL_02a8:  ldloc.s 17
	  IL_02aa:  ldc.i4.2 
	  IL_02ab:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_02b0:  ldloc.s 17
	  IL_02b2:  ldloc.s 19
	  IL_02b4:  stfld string SaryoTool.PlanItem::Note
	  IL_02b9:  ldloc.1 
	  IL_02ba:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	  IL_02bf:  ldloc.s 17
	  IL_02c1:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::Add(!0)
	  IL_02c6:  ldloca.s 10
	  IL_02c8:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileSystemInfo>::MoveNext()
	  IL_02cd:  brtrue IL_014d

	  IL_02d2:  leave IL_02e5

	} // end .try 1
	finally  { // 1
	  IL_02d7:  ldloca.s 10
	  IL_02d9:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileSystemInfo>
	  IL_02df:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_02e4:  endfinally 
	} // end handler 1
	IL_02e5:  ldloc.s 7
	IL_02e7:  ldloc.0 
	IL_02e8:  ldftn instance bool class SaryoTool.Planner/'<Rename>c__AnonStorey1'::'<>m__0'(string)
	IL_02ee:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_02f3:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_02f8:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner::'<>f__am$cache1'
	IL_02fd:  brtrue.s IL_0310

	IL_02ff:  ldnull 
	IL_0300:  ldftn string class SaryoTool.Planner::'<Rename>m__1'(string)
	IL_0306:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_030b:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner::'<>f__am$cache1'
	IL_0310:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner::'<>f__am$cache1'
	IL_0315:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	IL_031a:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<string, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	IL_031f:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0324:  stloc.s 20
	IL_0326:  ldloc.s 20
	IL_0328:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_032d:  ldc.i4.0 
	IL_032e:  ble IL_039c

	IL_0333:  ldloc.1 
	IL_0334:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_0339:  ldc.i4.5 
	IL_033a:  newarr [mscorlib]System.Object
	IL_033f:  dup 
	IL_0340:  ldc.i4.0 
	IL_0341:  ldstr bytearray (
	5c d4 d0 c5 94 b2 20 00 88 c7 c0 c9 cc b9 20 00  // \..... ....... .
	f4 d3 54 b3 d0 c5 1c c1 20 00 bb ba 20 00 3e cc  // ..T..... ... .>.
	40 c7 20 00 74 c7 84 b9 20 00 01 )               // @. .t... ..
	
	IL_0346:  stelem.ref 
	IL_0347:  dup 
	IL_0348:  ldc.i4.1 
	IL_0349:  ldloc.s 20
	IL_034b:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0350:  box [mscorlib]System.Int32
	IL_0355:  stelem.ref 
	IL_0356:  dup 
	IL_0357:  ldc.i4.2 
	IL_0358:  ldstr bytearray (
	1c ac 3a 00 20 00 01 )                           // ..:. ..
	
	IL_035d:  stelem.ref 
	IL_035e:  dup 
	IL_035f:  ldc.i4.3 
	IL_0360:  ldstr ", "
	IL_0365:  ldloc.s 20
	IL_0367:  ldc.i4.5 
	IL_0368:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Take<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, int32)
	IL_036d:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_0372:  stelem.ref 
	IL_0373:  dup 
	IL_0374:  ldc.i4.4 
	IL_0375:  ldloc.s 20
	IL_0377:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_037c:  ldc.i4.5 
	IL_037d:  ble IL_038c

	IL_0382:  ldstr bytearray (
	20 00 26 20 01 )                                 //  .& .
	
	IL_0387:  br IL_0391

	IL_038c:  ldsfld string [mscorlib]System.String::Empty
	IL_0391:  stelem.ref 
	IL_0392:  call string string::Concat(object[])
	IL_0397:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_039c:  ldloc.1 
	IL_039d:  call void class SaryoTool.Planner::ResolveRenames(class SaryoTool.Plan)
	IL_03a2:  ldloc.1 
	IL_03a3:  call void class SaryoTool.Planner::Finish(class SaryoTool.Plan)
	IL_03a8:  ldloc.1 
	IL_03a9:  ret 
    } // end of method Planner::Rename

    // method line 27
    .method private static hidebysig 
           default void Collect (class [mscorlib]System.IO.DirectoryInfo d, bool recursive, class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo> list)  cil managed 
    {
        // Method begins at RVA 0x2afc
	// Code size 177 (0xb1)
	.maxstack 3
	.locals init (
		class [mscorlib]System.IO.DirectoryInfo	V_0,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>	V_1,
		class [mscorlib]System.IO.FileInfo	V_2,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class [mscorlib]System.IO.FileInfo>	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  call class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo> class SaryoTool.Util::Dirs(class [mscorlib]System.IO.DirectoryInfo)
	IL_0006:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::GetEnumerator()
	IL_000b:  stloc.1 
	.try { // 0
	  IL_000c:  br IL_002e

	  IL_0011:  ldloca.s 1
	  IL_0013:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::get_Current()
	  IL_0018:  stloc.0 
	  IL_0019:  ldarg.2 
	  IL_001a:  ldloc.0 
	  IL_001b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>::Add(!0)
	  IL_0020:  ldarg.1 
	  IL_0021:  brfalse IL_002e

	  IL_0026:  ldloc.0 
	  IL_0027:  ldc.i4.1 
	  IL_0028:  ldarg.2 
	  IL_0029:  call void class SaryoTool.Planner::Collect(class [mscorlib]System.IO.DirectoryInfo, bool, class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>)
	  IL_002e:  ldloca.s 1
	  IL_0030:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::MoveNext()
	  IL_0035:  brtrue IL_0011

	  IL_003a:  leave IL_004d

	} // end .try 0
	finally  { // 0
	  IL_003f:  ldloca.s 1
	  IL_0041:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>
	  IL_0047:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004c:  endfinally 
	} // end handler 0
	IL_004d:  ldarg.0 
	IL_004e:  call class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileInfo> class SaryoTool.Util::Files(class [mscorlib]System.IO.DirectoryInfo)
	IL_0053:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache2'
	IL_0058:  brtrue.s IL_006b

	IL_005a:  ldnull 
	IL_005b:  ldftn string class SaryoTool.Planner::'<Collect>m__2'(class [mscorlib]System.IO.FileInfo)
	IL_0061:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo, string>::'.ctor'(object, native int)
	IL_0066:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache2'
	IL_006b:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache2'
	IL_0070:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	IL_0075:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class [mscorlib]System.IO.FileInfo, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	IL_007a:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class [mscorlib]System.IO.FileInfo>::GetEnumerator()
	IL_007f:  stloc.3 
	.try { // 1
	  IL_0080:  br IL_0093

	  IL_0085:  ldloc.3 
	  IL_0086:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [mscorlib]System.IO.FileInfo>::get_Current()
	  IL_008b:  stloc.2 
	  IL_008c:  ldarg.2 
	  IL_008d:  ldloc.2 
	  IL_008e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileSystemInfo>::Add(!0)
	  IL_0093:  ldloc.3 
	  IL_0094:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_0099:  brtrue IL_0085

	  IL_009e:  leave IL_00b0

	} // end .try 1
	finally  { // 1
	  IL_00a3:  ldloc.3 
	  IL_00a4:  brfalse IL_00af

	  IL_00a9:  ldloc.3 
	  IL_00aa:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00af:  endfinally 
	} // end handler 1
	IL_00b0:  ret 
    } // end of method Planner::Collect

    // method line 28
    .method public static hidebysig 
           default class SaryoTool.Plan Number (string root, int32 digits, int32 start, bool allLevels, bool includeRoot)  cil managed 
    {
        // Method begins at RVA 0x2bd8
	// Code size 484 (0x1e4)
	.maxstack 4
	.locals init (
		class SaryoTool.Plan	V_0,
		class SaryoTool.Plan	V_1,
		class [mscorlib]System.IO.DirectoryInfo	V_2,
		class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>	V_3,
		string	V_4,
		bool	V_5,
		class [mscorlib]System.IO.DirectoryInfo	V_6,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>	V_7,
		class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileInfo>	V_8,
		int32	V_9,
		class [mscorlib]System.IO.FileInfo	V_10,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileInfo>	V_11,
		string	V_12,
		string	V_13,
		class SaryoTool.PlanItem	V_14,
		class SaryoTool.PlanItem	V_15)
	IL_0000:  newobj instance void class SaryoTool.Plan::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldarg.0 
	IL_0008:  stfld string SaryoTool.Plan::Root
	IL_000d:  ldloc.1 
	IL_000e:  ldstr bytearray (
	f4 d3 54 b3 20 00 74 c7 84 b9 3c c7 5c b8 20 00  // ..T. .t...<.\. .
	0c d3 7c c7 20 00 74 c7 84 b9 20 00 c0 bc bd ac  // ..|. .t... .....
	01 )                                             // .
	
	IL_0013:  stfld string SaryoTool.Plan::Title
	IL_0018:  ldloc.1 
	IL_0019:  ldc.i4.1 
	IL_001a:  stfld bool SaryoTool.Plan::InPlaceRename
	IL_001f:  ldloc.1 
	IL_0020:  stloc.0 
	IL_0021:  ldarg.0 
	IL_0022:  newobj instance void class [mscorlib]System.IO.DirectoryInfo::'.ctor'(string)
	IL_0027:  stloc.2 
	IL_0028:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::'.ctor'()
	IL_002d:  stloc.3 
	IL_002e:  ldarg.s 4
	IL_0030:  brfalse IL_003c

	IL_0035:  ldloc.3 
	IL_0036:  ldloc.2 
	IL_0037:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::Add(!0)
	IL_003c:  ldloc.2 
	IL_003d:  ldarg.3 
	IL_003e:  ldloc.3 
	IL_003f:  call void class SaryoTool.Planner::AddFolders(class [mscorlib]System.IO.DirectoryInfo, bool, class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>)
	IL_0044:  ldloc.3 
	IL_0045:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::get_Count()
	IL_004a:  brtrue IL_005f

	IL_004f:  ldloc.0 
	IL_0050:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_0055:  ldstr bytearray (
	91 c7 c5 c5 20 00 f4 d3 54 b3 20 00 48 c5 d0 c5  // .... ...T. .H...
	20 00 58 d5 04 c7 20 00 f4 d3 54 b3 00 ac 20 00  //  .X... ...T... .
	c6 c5 b5 c2 c8 b2 e4 b2 01 )                     // .........
	
	IL_005a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_005f:  ldc.i4.s 0x30
	IL_0061:  ldarg.1 
	IL_0062:  newobj instance void string::'.ctor'(char, int32)
	IL_0067:  stloc.s 4
	IL_0069:  ldc.i4.0 
	IL_006a:  stloc.s 5
	IL_006c:  ldloc.3 
	IL_006d:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::GetEnumerator()
	IL_0072:  stloc.s 7
	.try { // 1
	  IL_0074:  br IL_0190

	  IL_0079:  ldloca.s 7
	  IL_007b:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::get_Current()
	  IL_0080:  stloc.s 6
	  IL_0082:  ldloc.s 6
	  IL_0084:  call class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileInfo> class SaryoTool.Util::Files(class [mscorlib]System.IO.DirectoryInfo)
	  IL_0089:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache3'
	  IL_008e:  brtrue.s IL_00a1

	  IL_0090:  ldnull 
	  IL_0091:  ldftn string class SaryoTool.Planner::'<Number>m__3'(class [mscorlib]System.IO.FileInfo)
	  IL_0097:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo, string>::'.ctor'(object, native int)
	  IL_009c:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache3'
	  IL_00a1:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache3'
	  IL_00a6:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	  IL_00ab:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class [mscorlib]System.IO.FileInfo, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	  IL_00b0:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class [mscorlib]System.IO.FileInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_00b5:  stloc.s 8
	  IL_00b7:  ldarg.2 
	  IL_00b8:  stloc.s 9
	  IL_00ba:  ldloc.s 8
	  IL_00bc:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileInfo>::GetEnumerator()
	  IL_00c1:  stloc.s 11
	  .try { // 0
	    IL_00c3:  br IL_0171

	    IL_00c8:  ldloca.s 11
	    IL_00ca:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileInfo>::get_Current()
	    IL_00cf:  stloc.s 10
	    IL_00d1:  ldloca.s 9
	    IL_00d3:  ldloc.s 4
	    IL_00d5:  call instance string int32::ToString(string)
	    IL_00da:  stloc.s 12
	    IL_00dc:  ldloc.s 12
	    IL_00de:  callvirt instance int32 string::get_Length()
	    IL_00e3:  ldarg.1 
	    IL_00e4:  ble IL_00ec

	    IL_00e9:  ldc.i4.1 
	    IL_00ea:  stloc.s 5
	    IL_00ec:  ldloc.s 6
	    IL_00ee:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	    IL_00f3:  ldstr "_"
	    IL_00f8:  ldloc.s 12
	    IL_00fa:  ldloc.s 10
	    IL_00fc:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Extension()
	    IL_0101:  call string string::Concat(string, string, string, string)
	    IL_0106:  stloc.s 13
	    IL_0108:  newobj instance void class SaryoTool.PlanItem::'.ctor'()
	    IL_010d:  stloc.s 15
	    IL_010f:  ldloc.s 15
	    IL_0111:  ldloc.s 10
	    IL_0113:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	    IL_0118:  stfld string SaryoTool.PlanItem::Src
	    IL_011d:  ldloc.s 15
	    IL_011f:  ldloc.s 6
	    IL_0121:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	    IL_0126:  ldloc.s 13
	    IL_0128:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	    IL_012d:  stfld string SaryoTool.PlanItem::Dst
	    IL_0132:  ldloc.s 15
	    IL_0134:  stloc.s 14
	    IL_0136:  ldloc.s 13
	    IL_0138:  ldloc.s 10
	    IL_013a:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	    IL_013f:  ldc.i4.4 
	    IL_0140:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	    IL_0145:  brfalse IL_015e

	    IL_014a:  ldloc.s 14
	    IL_014c:  ldc.i4.1 
	    IL_014d:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	    IL_0152:  ldloc.s 14
	    IL_0154:  ldstr bytearray (
	74 c7 f8 bb 20 00 19 ac 40 c7 20 00 74 c7 84 b9  // t... ...@. .t...
	01 )                                             // .
	
	    IL_0159:  stfld string SaryoTool.PlanItem::Note
	    IL_015e:  ldloc.0 
	    IL_015f:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	    IL_0164:  ldloc.s 14
	    IL_0166:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::Add(!0)
	    IL_016b:  ldloc.s 9
	    IL_016d:  ldc.i4.1 
	    IL_016e:  add 
	    IL_016f:  stloc.s 9
	    IL_0171:  ldloca.s 11
	    IL_0173:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileInfo>::MoveNext()
	    IL_0178:  brtrue IL_00c8

	    IL_017d:  leave IL_0190

	  } // end .try 0
	  finally  { // 0
	    IL_0182:  ldloca.s 11
	    IL_0184:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.FileInfo>
	    IL_018a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_018f:  endfinally 
	  } // end handler 0
	  IL_0190:  ldloca.s 7
	  IL_0192:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::MoveNext()
	  IL_0197:  brtrue IL_0079

	  IL_019c:  leave IL_01af

	} // end .try 1
	finally  { // 1
	  IL_01a1:  ldloca.s 7
	  IL_01a3:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>
	  IL_01a9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01ae:  endfinally 
	} // end handler 1
	IL_01af:  ldloc.s 5
	IL_01b1:  brfalse IL_01d6

	IL_01b6:  ldloc.0 
	IL_01b7:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_01bc:  ldstr bytearray (
	0c d3 7c c7 20 00 18 c2 00 ac 20 00 01 )         // ..|. ..... ..
	
	IL_01c1:  ldarg.1 
	IL_01c2:  box [mscorlib]System.Int32
	IL_01c7:  ldstr bytearray (
	90 c7 ac b9 7c b9 20 00 18 b1 94 b2 20 00 f4 d3  // ....|. ..... ...
	54 b3 00 ac 20 00 88 c7 b5 c2 c8 b2 e4 b2 20 00  // T... ......... .
	28 00 88 bc 38 d6 00 ac 20 00 54 b3 20 00 38 ae  // (...8... .T. .8.
	b4 c5 d0 c9 29 00 01 )                           // ....)..
	
	IL_01cc:  call string string::Concat(object, object, object)
	IL_01d1:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_01d6:  ldloc.0 
	IL_01d7:  call void class SaryoTool.Planner::ResolveRenames(class SaryoTool.Plan)
	IL_01dc:  ldloc.0 
	IL_01dd:  call void class SaryoTool.Planner::Finish(class SaryoTool.Plan)
	IL_01e2:  ldloc.0 
	IL_01e3:  ret 
    } // end of method Planner::Number

    // method line 29
    .method private static hidebysig 
           default void AddFolders (class [mscorlib]System.IO.DirectoryInfo d, bool allLevels, class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo> list)  cil managed 
    {
        // Method begins at RVA 0x2dfc
	// Code size 78 (0x4e)
	.maxstack 3
	.locals init (
		class [mscorlib]System.IO.DirectoryInfo	V_0,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  call class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo> class SaryoTool.Util::Dirs(class [mscorlib]System.IO.DirectoryInfo)
	IL_0006:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::GetEnumerator()
	IL_000b:  stloc.1 
	.try { // 0
	  IL_000c:  br IL_002e

	  IL_0011:  ldloca.s 1
	  IL_0013:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::get_Current()
	  IL_0018:  stloc.0 
	  IL_0019:  ldarg.2 
	  IL_001a:  ldloc.0 
	  IL_001b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::Add(!0)
	  IL_0020:  ldarg.1 
	  IL_0021:  brfalse IL_002e

	  IL_0026:  ldloc.0 
	  IL_0027:  ldc.i4.1 
	  IL_0028:  ldarg.2 
	  IL_0029:  call void class SaryoTool.Planner::AddFolders(class [mscorlib]System.IO.DirectoryInfo, bool, class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>)
	  IL_002e:  ldloca.s 1
	  IL_0030:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::MoveNext()
	  IL_0035:  brtrue IL_0011

	  IL_003a:  leave IL_004d

	} // end .try 0
	finally  { // 0
	  IL_003f:  ldloca.s 1
	  IL_0041:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>
	  IL_0047:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004c:  endfinally 
	} // end handler 0
	IL_004d:  ret 
    } // end of method Planner::AddFolders

    // method line 30
    .method public static hidebysig 
           default class SaryoTool.Plan Folderize (string root, int32 rule, int32 digits, int32 minSeg, class [mscorlib]System.Collections.Generic.List`1<string> ids, bool nest)  cil managed 
    {
        // Method begins at RVA 0x2e68
	// Code size 1275 (0x4fb)
	.maxstack 4
	.locals init (
		class SaryoTool.Planner/'<Folderize>c__AnonStorey2'	V_0,
		class SaryoTool.Plan	V_1,
		class SaryoTool.Plan	V_2,
		class [mscorlib]System.IO.DirectoryInfo	V_3,
		class [System]System.Text.RegularExpressions.Regex	V_4,
		class [mscorlib]System.Func`2<string, string>	V_5,
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_6,
		class [System.Core]System.Collections.Generic.HashSet`1<string>	V_7,
		class [mscorlib]System.IO.DirectoryInfo	V_8,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>	V_9,
		string	V_10,
		class SaryoTool.PlanItem	V_11,
		class SaryoTool.PlanItem	V_12,
		int32	V_13,
		class [mscorlib]System.IO.FileInfo	V_14,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class [mscorlib]System.IO.FileInfo>	V_15,
		class SaryoTool.Planner/'<Folderize>c__AnonStorey4'	V_16,
		string	V_17,
		class [System]System.Text.RegularExpressions.Match	V_18,
		class SaryoTool.PlanItem	V_19,
		string	V_20,
		string	V_21)
	IL_0000:  newobj instance void class SaryoTool.Planner/'<Folderize>c__AnonStorey2'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.3 
	IL_000f:  stfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::minSeg
	IL_0014:  ldloc.0 
	IL_0015:  ldarg.s 5
	IL_0017:  stfld bool SaryoTool.Planner/'<Folderize>c__AnonStorey2'::nest
	IL_001c:  newobj instance void class SaryoTool.Plan::'.ctor'()
	IL_0021:  stloc.2 
	IL_0022:  ldloc.2 
	IL_0023:  ldarg.0 
	IL_0024:  stfld string SaryoTool.Plan::Root
	IL_0029:  ldloc.2 
	IL_002a:  ldstr bytearray (
	0c d3 7c c7 44 c7 20 00 f4 d3 54 b3 d0 c5 20 00  // ..|.D. ...T... .
	23 b1 30 ae 01 )                                 // #.0..
	
	IL_002f:  stfld string SaryoTool.Plan::Title
	IL_0034:  ldloc.2 
	IL_0035:  ldc.i4.0 
	IL_0036:  stfld bool SaryoTool.Plan::InPlaceRename
	IL_003b:  ldloc.2 
	IL_003c:  stloc.1 
	IL_003d:  ldarg.0 
	IL_003e:  newobj instance void class [mscorlib]System.IO.DirectoryInfo::'.ctor'(string)
	IL_0043:  stloc.3 
	IL_0044:  ldloc.0 
	IL_0045:  ldarg.s 4
	IL_0047:  dup 
	IL_0048:  brtrue IL_0053

	IL_004d:  pop 
	IL_004e:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0053:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.Planner::'<>f__am$cache4'
	IL_0058:  brtrue.s IL_006b

	IL_005a:  ldnull 
	IL_005b:  ldftn bool class SaryoTool.Planner::'<Folderize>m__4'(string)
	IL_0061:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0066:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.Planner::'<>f__am$cache4'
	IL_006b:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.Planner::'<>f__am$cache4'
	IL_0070:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0075:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner::'<>f__am$cache5'
	IL_007a:  brtrue.s IL_008d

	IL_007c:  ldnull 
	IL_007d:  ldftn string class SaryoTool.Planner::'<Folderize>m__5'(string)
	IL_0083:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_0088:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner::'<>f__am$cache5'
	IL_008d:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner::'<>f__am$cache5'
	IL_0092:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0097:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_009c:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Distinct<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!!0>)
	IL_00a1:  ldsfld class [mscorlib]System.Func`2<string,int32> SaryoTool.Planner::'<>f__am$cache6'
	IL_00a6:  brtrue.s IL_00b9

	IL_00a8:  ldnull 
	IL_00a9:  ldftn int32 class SaryoTool.Planner::'<Folderize>m__6'(string)
	IL_00af:  newobj instance void class [mscorlib]System.Func`2<string, int32>::'.ctor'(object, native int)
	IL_00b4:  stsfld class [mscorlib]System.Func`2<string,int32> SaryoTool.Planner::'<>f__am$cache6'
	IL_00b9:  ldsfld class [mscorlib]System.Func`2<string,int32> SaryoTool.Planner::'<>f__am$cache6'
	IL_00be:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderByDescending<string, int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_00c3:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_00c8:  stfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::idList
	IL_00cd:  ldloc.0 
	IL_00ce:  ldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule
	IL_00d3:  ldc.i4.1 
	IL_00d4:  bne.un IL_00fb

	IL_00d9:  ldloc.0 
	IL_00da:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::idList
	IL_00df:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_00e4:  brtrue IL_00fb

	IL_00e9:  ldloc.1 
	IL_00ea:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_00ef:  ldstr bytearray (
	30 ae 00 c9 20 00 a9 ba 5d b8 74 c7 20 00 44 be  // 0... ...].t. .D.
	b4 c5 20 00 88 c7 b5 c2 c8 b2 e4 b2 01 )         // .. ..........
	
	IL_00f4:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_00f9:  ldloc.1 
	IL_00fa:  ret 
	IL_00fb:  ldstr "^(.+)_[0-9]{"
	IL_0100:  ldarg.2 
	IL_0101:  box [mscorlib]System.Int32
	IL_0106:  ldstr "}$"
	IL_010b:  call string string::Concat(object, object, object)
	IL_0110:  newobj instance void class [System]System.Text.RegularExpressions.Regex::'.ctor'(string)
	IL_0115:  stloc.s 4
	IL_0117:  ldloc.0 
	IL_0118:  ldloc.0 
	IL_0119:  ldftn instance string class SaryoTool.Planner/'<Folderize>c__AnonStorey2'::'<>m__0'(string)
	IL_011f:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_0124:  stfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::parentOf
	IL_0129:  ldloc.0 
	IL_012a:  ldftn instance string class SaryoTool.Planner/'<Folderize>c__AnonStorey2'::'<>m__1'(string)
	IL_0130:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_0135:  stloc.s 5
	IL_0137:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_013c:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0141:  stloc.s 6
	IL_0143:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_0148:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_014d:  stloc.s 7
	IL_014f:  ldloc.0 
	IL_0150:  ldfld bool SaryoTool.Planner/'<Folderize>c__AnonStorey2'::nest
	IL_0155:  brfalse IL_0254

	IL_015a:  ldloc.3 
	IL_015b:  call class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo> class SaryoTool.Util::Dirs(class [mscorlib]System.IO.DirectoryInfo)
	IL_0160:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.DirectoryInfo>::GetEnumerator()
	IL_0165:  stloc.s 9
	.try { // 0
	  IL_0167:  br IL_0235

	  IL_016c:  ldloca.s 9
	  IL_016e:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::get_Current()
	  IL_0173:  stloc.s 8
	  IL_0175:  ldloc.s 5
	  IL_0177:  ldloc.s 8
	  IL_0179:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_017e:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_0183:  stloc.s 10
	  IL_0185:  ldloc.s 10
	  IL_0187:  ldloc.s 8
	  IL_0189:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_018e:  ldc.i4.5 
	  IL_018f:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	  IL_0194:  brfalse IL_019e

	  IL_0199:  leave IL_0235

	  IL_019e:  newobj instance void class SaryoTool.PlanItem::'.ctor'()
	  IL_01a3:  stloc.s 12
	  IL_01a5:  ldloc.s 12
	  IL_01a7:  ldloc.s 8
	  IL_01a9:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	  IL_01ae:  stfld string SaryoTool.PlanItem::Src
	  IL_01b3:  ldloc.s 12
	  IL_01b5:  ldarg.0 
	  IL_01b6:  ldloc.s 10
	  IL_01b8:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_01bd:  stfld string SaryoTool.PlanItem::Dst
	  IL_01c2:  ldloc.s 12
	  IL_01c4:  ldc.i4.1 
	  IL_01c5:  stfld bool SaryoTool.PlanItem::IsDir
	  IL_01ca:  ldloc.s 12
	  IL_01cc:  ldstr bytearray (
	74 ac 20 00 f4 d3 54 b3 7c b9 20 00 a0 cc 20 00  // t. ...T.|. ... .
	f4 d3 54 b3 20 00 48 c5 3c c7 5c b8 01 )         // ..T. .H.<.\..
	
	  IL_01d1:  stfld string SaryoTool.PlanItem::Note
	  IL_01d6:  ldloc.s 12
	  IL_01d8:  stloc.s 11
	  IL_01da:  ldloc.s 11
	  IL_01dc:  ldfld string SaryoTool.PlanItem::Dst
	  IL_01e1:  call bool class SaryoTool.Util::Exists(string)
	  IL_01e6:  brfalse IL_0204

	  IL_01eb:  ldloc.s 11
	  IL_01ed:  ldc.i4.2 
	  IL_01ee:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_01f3:  ldloc.s 11
	  IL_01f5:  ldstr bytearray (
	2e c6 38 ae 20 00 f3 ac d0 c5 20 00 19 ac 40 c7  // ..8. ..... ...@.
	20 00 74 c7 84 b9 74 c7 20 00 74 c7 f8 bb 20 00  //  .t...t. .t... .
	88 c7 4c c7 01 )                                 // ..L..
	
	  IL_01fa:  stfld string SaryoTool.PlanItem::Note
	  IL_01ff:  br IL_0228

	  IL_0204:  ldloc.s 6
	  IL_0206:  ldloc.s 11
	  IL_0208:  ldfld string SaryoTool.PlanItem::Dst
	  IL_020d:  ldloc.s 11
	  IL_020f:  ldfld string SaryoTool.PlanItem::Src
	  IL_0214:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::set_Item(!0, !1)
	  IL_0219:  ldloc.s 7
	  IL_021b:  ldloc.s 11
	  IL_021d:  ldfld string SaryoTool.PlanItem::Dst
	  IL_0222:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	  IL_0227:  pop 
	  IL_0228:  ldloc.1 
	  IL_0229:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	  IL_022e:  ldloc.s 11
	  IL_0230:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::Add(!0)
	  IL_0235:  ldloca.s 9
	  IL_0237:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>::MoveNext()
	  IL_023c:  brtrue IL_016c

	  IL_0241:  leave IL_0254

	} // end .try 0
	finally  { // 0
	  IL_0246:  ldloca.s 9
	  IL_0248:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.IO.DirectoryInfo>
	  IL_024e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0253:  endfinally 
	} // end handler 0
	IL_0254:  ldc.i4.0 
	IL_0255:  stloc.s 13
	IL_0257:  ldloc.3 
	IL_0258:  call class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.IO.FileInfo> class SaryoTool.Util::Files(class [mscorlib]System.IO.DirectoryInfo)
	IL_025d:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache7'
	IL_0262:  brtrue.s IL_0275

	IL_0264:  ldnull 
	IL_0265:  ldftn string class SaryoTool.Planner::'<Folderize>m__7'(class [mscorlib]System.IO.FileInfo)
	IL_026b:  newobj instance void class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo, string>::'.ctor'(object, native int)
	IL_0270:  stsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache7'
	IL_0275:  ldsfld class [mscorlib]System.Func`2<class [mscorlib]System.IO.FileInfo,string> SaryoTool.Planner::'<>f__am$cache7'
	IL_027a:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	IL_027f:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class [mscorlib]System.IO.FileInfo, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	IL_0284:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class [mscorlib]System.IO.FileInfo>::GetEnumerator()
	IL_0289:  stloc.s 15
	.try { // 1
	  IL_028b:  br IL_04aa

	  IL_0290:  ldloc.s 15
	  IL_0292:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [mscorlib]System.IO.FileInfo>::get_Current()
	  IL_0297:  stloc.s 14
	  IL_0299:  newobj instance void class SaryoTool.Planner/'<Folderize>c__AnonStorey4'::'.ctor'()
	  IL_029e:  stloc.s 16
	  IL_02a0:  ldloc.s 16
	  IL_02a2:  ldloc.s 14
	  IL_02a4:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_02a9:  call string class [mscorlib]System.IO.Path::GetFileNameWithoutExtension(string)
	  IL_02ae:  stfld string SaryoTool.Planner/'<Folderize>c__AnonStorey4'::b
	  IL_02b3:  ldnull 
	  IL_02b4:  stloc.s 17
	  IL_02b6:  ldloc.0 
	  IL_02b7:  ldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule
	  IL_02bc:  ldc.i4.2 
	  IL_02bd:  bne.un IL_02d0

	  IL_02c2:  ldloc.s 16
	  IL_02c4:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey4'::b
	  IL_02c9:  stloc.s 17
	  IL_02cb:  br IL_0358

	  IL_02d0:  ldloc.0 
	  IL_02d1:  ldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule
	  IL_02d6:  brtrue IL_033e

	  IL_02db:  ldloc.s 4
	  IL_02dd:  ldloc.s 16
	  IL_02df:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey4'::b
	  IL_02e4:  callvirt instance class [System]System.Text.RegularExpressions.Match class [System]System.Text.RegularExpressions.Regex::Match(string)
	  IL_02e9:  stloc.s 18
	  IL_02eb:  ldloc.s 18
	  IL_02ed:  callvirt instance bool class [System]System.Text.RegularExpressions.Group::get_Success()
	  IL_02f2:  brfalse IL_0330

	  IL_02f7:  ldloc.s 18
	  IL_02f9:  callvirt instance class [System]System.Text.RegularExpressions.GroupCollection class [System]System.Text.RegularExpressions.Match::get_Groups()
	  IL_02fe:  ldc.i4.1 
	  IL_02ff:  callvirt instance class [System]System.Text.RegularExpressions.Group class [System]System.Text.RegularExpressions.GroupCollection::get_Item(int32)
	  IL_0304:  callvirt instance string class [System]System.Text.RegularExpressions.Capture::get_Value()
	  IL_0309:  call int32 class SaryoTool.Util::Segments(string)
	  IL_030e:  ldloc.0 
	  IL_030f:  ldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::minSeg
	  IL_0314:  blt IL_0330

	  IL_0319:  ldloc.s 18
	  IL_031b:  callvirt instance class [System]System.Text.RegularExpressions.GroupCollection class [System]System.Text.RegularExpressions.Match::get_Groups()
	  IL_0320:  ldc.i4.1 
	  IL_0321:  callvirt instance class [System]System.Text.RegularExpressions.Group class [System]System.Text.RegularExpressions.GroupCollection::get_Item(int32)
	  IL_0326:  callvirt instance string class [System]System.Text.RegularExpressions.Capture::get_Value()
	  IL_032b:  br IL_0337

	  IL_0330:  ldloc.s 16
	  IL_0332:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey4'::b
	  IL_0337:  stloc.s 17
	  IL_0339:  br IL_0358

	  IL_033e:  ldloc.0 
	  IL_033f:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::idList
	  IL_0344:  ldloc.s 16
	  IL_0346:  ldftn instance bool class SaryoTool.Planner/'<Folderize>c__AnonStorey4'::'<>m__0'(string)
	  IL_034c:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	  IL_0351:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0356:  stloc.s 17
	  IL_0358:  newobj instance void class SaryoTool.PlanItem::'.ctor'()
	  IL_035d:  stloc.s 12
	  IL_035f:  ldloc.s 12
	  IL_0361:  ldloc.s 14
	  IL_0363:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_FullName()
	  IL_0368:  stfld string SaryoTool.PlanItem::Src
	  IL_036d:  ldloc.s 12
	  IL_036f:  stloc.s 19
	  IL_0371:  ldloc.s 17
	  IL_0373:  brtrue IL_03a4

	  IL_0378:  ldloc.s 19
	  IL_037a:  ldc.i4.2 
	  IL_037b:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0380:  ldloc.s 19
	  IL_0382:  ldstr bytearray (
	30 ae 00 c9 20 00 a9 ba 5d b8 d0 c5 20 00 de b9  // 0... ...]... ...
	94 b2 20 00 88 bc 38 d6 20 00 c6 c5 4c c7 01 )   // .. ...8. ...L..
	
	  IL_0387:  stfld string SaryoTool.PlanItem::Note
	  IL_038c:  ldloc.s 13
	  IL_038e:  ldc.i4.1 
	  IL_038f:  add 
	  IL_0390:  stloc.s 13
	  IL_0392:  ldloc.1 
	  IL_0393:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	  IL_0398:  ldloc.s 19
	  IL_039a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::Add(!0)
	  IL_039f:  leave IL_04aa

	  IL_03a4:  ldloc.s 17
	  IL_03a6:  call string class SaryoTool.Util::BadNameReason(string)
	  IL_03ab:  stloc.s 20
	  IL_03ad:  ldloc.s 20
	  IL_03af:  brfalse IL_03d7

	  IL_03b4:  ldloc.s 19
	  IL_03b6:  ldc.i4.2 
	  IL_03b7:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_03bc:  ldloc.s 19
	  IL_03be:  ldloc.s 20
	  IL_03c0:  stfld string SaryoTool.PlanItem::Note
	  IL_03c5:  ldloc.1 
	  IL_03c6:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	  IL_03cb:  ldloc.s 19
	  IL_03cd:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::Add(!0)
	  IL_03d2:  leave IL_04aa

	  IL_03d7:  ldarg.0 
	  IL_03d8:  ldloc.s 5
	  IL_03da:  ldloc.s 17
	  IL_03dc:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_03e1:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_03e6:  stloc.s 21
	  IL_03e8:  ldloc.s 19
	  IL_03ea:  ldloc.s 21
	  IL_03ec:  ldloc.s 14
	  IL_03ee:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	  IL_03f3:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_03f8:  stfld string SaryoTool.PlanItem::Dst
	  IL_03fd:  ldloc.s 21
	  IL_03ff:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_0404:  brtrue IL_041d

	  IL_0409:  ldarg.0 
	  IL_040a:  ldloc.s 5
	  IL_040c:  ldloc.s 17
	  IL_040e:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_0413:  call bool class SaryoTool.Planner::BlockingFileOnChain(string, string)
	  IL_0418:  brfalse IL_0436

	  IL_041d:  ldloc.s 19
	  IL_041f:  ldc.i4.2 
	  IL_0420:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0425:  ldloc.s 19
	  IL_0427:  ldstr bytearray (
	f4 d3 54 b3 40 c6 20 00 19 ac 40 c7 20 00 74 c7  // ..T.@. ...@. .t.
	84 b9 58 c7 20 00 0c d3 7c c7 74 c7 20 00 88 c7  // ..X. ...|.t. ...
	b4 c5 20 00 f4 d3 54 b3 7c b9 20 00 cc b9 e4 b4  // .. ...T.|. .....
	20 00 18 c2 20 00 c6 c5 4c c7 01 )               //  ... ...L..
	
	  IL_042c:  stfld string SaryoTool.PlanItem::Note
	  IL_0431:  br IL_049d

	  IL_0436:  ldloc.s 7
	  IL_0438:  ldloc.s 19
	  IL_043a:  ldfld string SaryoTool.PlanItem::Dst
	  IL_043f:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	  IL_0444:  brfalse IL_0462

	  IL_0449:  ldloc.s 19
	  IL_044b:  ldc.i4.2 
	  IL_044c:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0451:  ldloc.s 19
	  IL_0453:  ldstr bytearray (
	e4 b2 78 b9 20 00 0c d3 7c c7 fc ac 20 00 b9 ac  // ..x. ...|... ...
	68 ce 01 )                                       // h..
	
	  IL_0458:  stfld string SaryoTool.PlanItem::Note
	  IL_045d:  br IL_049d

	  IL_0462:  ldloc.s 19
	  IL_0464:  ldfld string SaryoTool.PlanItem::Dst
	  IL_0469:  ldloc.s 6
	  IL_046b:  call bool class SaryoTool.Planner::ExistsAfterMoves(string, class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>)
	  IL_0470:  brfalse IL_048e

	  IL_0475:  ldloc.s 19
	  IL_0477:  ldc.i4.2 
	  IL_0478:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_047d:  ldloc.s 19
	  IL_047f:  ldstr bytearray (
	f4 d3 54 b3 20 00 48 c5 d0 c5 20 00 19 ac 40 c7  // ..T. .H... ...@.
	20 00 0c d3 7c c7 74 c7 20 00 74 c7 f8 bb 20 00  //  ...|.t. .t... .
	88 c7 4c c7 01 )                                 // ..L..
	
	  IL_0484:  stfld string SaryoTool.PlanItem::Note
	  IL_0489:  br IL_049d

	  IL_048e:  ldloc.s 7
	  IL_0490:  ldloc.s 19
	  IL_0492:  ldfld string SaryoTool.PlanItem::Dst
	  IL_0497:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	  IL_049c:  pop 
	  IL_049d:  ldloc.1 
	  IL_049e:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	  IL_04a3:  ldloc.s 19
	  IL_04a5:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::Add(!0)
	  IL_04aa:  ldloc.s 15
	  IL_04ac:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_04b1:  brtrue IL_0290

	  IL_04b6:  leave IL_04ca

	} // end .try 1
	finally  { // 1
	  IL_04bb:  ldloc.s 15
	  IL_04bd:  brfalse IL_04c9

	  IL_04c2:  ldloc.s 15
	  IL_04c4:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_04c9:  endfinally 
	} // end handler 1
	IL_04ca:  ldloc.s 13
	IL_04cc:  ldc.i4.0 
	IL_04cd:  ble IL_04f3

	IL_04d2:  ldloc.1 
	IL_04d3:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_04d8:  ldstr bytearray (
	30 ae 00 c9 20 00 a9 ba 5d b8 d0 c5 20 00 c6 c5  // 0... ...]... ...
	94 b2 20 00 0c d3 7c c7 20 00 01 )               // .. ...|. ..
	
	IL_04dd:  ldloc.s 13
	IL_04df:  box [mscorlib]System.Int32
	IL_04e4:  ldstr bytearray (
	1c ac 94 b2 20 00 f8 ad 00 b3 5c b8 20 00 61 b4  // .... .....\. .a.
	c8 b2 e4 b2 01 )                                 // .....
	
	IL_04e9:  call string string::Concat(object, object, object)
	IL_04ee:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_04f3:  ldloc.1 
	IL_04f4:  call void class SaryoTool.Planner::Finish(class SaryoTool.Plan)
	IL_04f9:  ldloc.1 
	IL_04fa:  ret 
    } // end of method Planner::Folderize

    // method line 31
    .method private static hidebysig 
           default bool BlockingFileOnChain (string root, string chain)  cil managed 
    {
        // Method begins at RVA 0x33a4
	// Code size 70 (0x46)
	.maxstack 5
	.locals init (
		string	V_0,
		string	V_1,
		string[]	V_2,
		int32	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  stloc.0 
	IL_0002:  ldarg.1 
	IL_0003:  ldc.i4.1 
	IL_0004:  newarr [mscorlib]System.Char
	IL_0009:  dup 
	IL_000a:  ldc.i4.0 
	IL_000b:  ldsfld char [mscorlib]System.IO.Path::DirectorySeparatorChar
	IL_0010:  stelem.i2 
	IL_0011:  callvirt instance string[] string::Split(char[])
	IL_0016:  stloc.2 
	IL_0017:  ldc.i4.0 
	IL_0018:  stloc.3 
	IL_0019:  br IL_003b

	IL_001e:  ldloc.2 
	IL_001f:  ldloc.3 
	IL_0020:  ldelem.ref 
	IL_0021:  stloc.1 
	IL_0022:  ldloc.0 
	IL_0023:  ldloc.1 
	IL_0024:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0029:  stloc.0 
	IL_002a:  ldloc.0 
	IL_002b:  call bool class [mscorlib]System.IO.File::Exists(string)
	IL_0030:  brfalse IL_0037

	IL_0035:  ldc.i4.1 
	IL_0036:  ret 
	IL_0037:  ldloc.3 
	IL_0038:  ldc.i4.1 
	IL_0039:  add 
	IL_003a:  stloc.3 
	IL_003b:  ldloc.3 
	IL_003c:  ldloc.2 
	IL_003d:  ldlen 
	IL_003e:  conv.i4 
	IL_003f:  blt IL_001e

	IL_0044:  ldc.i4.0 
	IL_0045:  ret 
    } // end of method Planner::BlockingFileOnChain

    // method line 32
    .method private static hidebysig 
           default bool ExistsAfterMoves (string path, class [mscorlib]System.Collections.Generic.Dictionary`2<string, string> dirMoves)  cil managed 
    {
        // Method begins at RVA 0x33f8
	// Code size 139 (0x8b)
	.maxstack 3
	.locals init (
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>	V_0,
		valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string, string>	V_1,
		string	V_2,
		bool	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  call bool class SaryoTool.Util::Exists(string)
	IL_0006:  brfalse IL_000d

	IL_000b:  ldc.i4.1 
	IL_000c:  ret 
	IL_000d:  ldarg.1 
	IL_000e:  callvirt instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::GetEnumerator()
	IL_0013:  stloc.1 
	.try { // 0
	  IL_0014:  br IL_0068

	  IL_0019:  ldloca.s 1
	  IL_001b:  call instance valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<!0,!1> valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string, string>::get_Current()
	  IL_0020:  stloc.0 
	  IL_0021:  ldloca.s 0
	  IL_0023:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Key()
	  IL_0028:  ldsfld char [mscorlib]System.IO.Path::DirectorySeparatorChar
	  IL_002d:  box [mscorlib]System.Char
	  IL_0032:  call string string::Concat(object, object)
	  IL_0037:  stloc.2 
	  IL_0038:  ldarg.0 
	  IL_0039:  ldloc.2 
	  IL_003a:  ldc.i4.5 
	  IL_003b:  callvirt instance bool string::StartsWith(string, valuetype [mscorlib]System.StringComparison)
	  IL_0040:  brfalse IL_0068

	  IL_0045:  ldloca.s 0
	  IL_0047:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Value()
	  IL_004c:  ldarg.0 
	  IL_004d:  ldloc.2 
	  IL_004e:  callvirt instance int32 string::get_Length()
	  IL_0053:  callvirt instance string string::Substring(int32)
	  IL_0058:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_005d:  call bool class SaryoTool.Util::Exists(string)
	  IL_0062:  stloc.3 
	  IL_0063:  leave IL_0089

	  IL_0068:  ldloca.s 1
	  IL_006a:  call instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string, string>::MoveNext()
	  IL_006f:  brtrue IL_0019

	  IL_0074:  leave IL_0087

	} // end .try 0
	finally  { // 0
	  IL_0079:  ldloca.s 1
	  IL_007b:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,string>
	  IL_0081:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0086:  endfinally 
	} // end handler 0
	IL_0087:  ldc.i4.0 
	IL_0088:  ret 
	IL_0089:  ldloc.3 
	IL_008a:  ret 
    } // end of method Planner::ExistsAfterMoves

    // method line 33
    .method private static hidebysig 
           default void ResolveRenames (class SaryoTool.Plan plan)  cil managed 
    {
        // Method begins at RVA 0x34a0
	// Code size 317 (0x13d)
	.maxstack 3
	.locals init (
		bool	V_0,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>	V_1,
		class [System.Core]System.Collections.Generic.HashSet`1<string>	V_2,
		class [System.Core]System.Collections.Generic.HashSet`1<string>	V_3,
		class SaryoTool.PlanItem	V_4,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>	V_5,
		string	V_6)
	IL_0000:  ldc.i4.1 
	IL_0001:  stloc.0 
	IL_0002:  br IL_0136

	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.0 
	IL_0009:  ldarg.0 
	IL_000a:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_000f:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Planner::'<>f__am$cache8'
	IL_0014:  brtrue.s IL_0027

	IL_0016:  ldnull 
	IL_0017:  ldftn bool class SaryoTool.Planner::'<ResolveRenames>m__8'(class SaryoTool.PlanItem)
	IL_001d:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, bool>::'.ctor'(object, native int)
	IL_0022:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Planner::'<>f__am$cache8'
	IL_0027:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Planner::'<>f__am$cache8'
	IL_002c:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0031:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0036:  stloc.1 
	IL_0037:  ldloc.1 
	IL_0038:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.Planner::'<>f__am$cache9'
	IL_003d:  brtrue.s IL_0050

	IL_003f:  ldnull 
	IL_0040:  ldftn string class SaryoTool.Planner::'<ResolveRenames>m__9'(class SaryoTool.PlanItem)
	IL_0046:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, string>::'.ctor'(object, native int)
	IL_004b:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.Planner::'<>f__am$cache9'
	IL_0050:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.Planner::'<>f__am$cache9'
	IL_0055:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<class SaryoTool.PlanItem, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_005a:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_005f:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>, class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0064:  stloc.2 
	IL_0065:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_006a:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_006f:  stloc.3 
	IL_0070:  ldloc.1 
	IL_0071:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::GetEnumerator()
	IL_0076:  stloc.s 5
	.try { // 0
	  IL_0078:  br IL_0117

	  IL_007d:  ldloca.s 5
	  IL_007f:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>::get_Current()
	  IL_0084:  stloc.s 4
	  IL_0086:  ldnull 
	  IL_0087:  stloc.s 6
	  IL_0089:  ldloc.3 
	  IL_008a:  ldloc.s 4
	  IL_008c:  ldfld string SaryoTool.PlanItem::Dst
	  IL_0091:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	  IL_0096:  brfalse IL_00a7

	  IL_009b:  ldstr bytearray (
	e4 b2 78 b9 20 00 6d d5 a9 ba fc ac 20 00 c8 c0  // ..x. .m..... ...
	20 00 74 c7 84 b9 74 c7 20 00 b9 ac 68 ce 01 )   //  .t...t. ...h..
	
	  IL_00a0:  stloc.s 6
	  IL_00a2:  br IL_00ea

	  IL_00a7:  ldloc.s 4
	  IL_00a9:  ldfld string SaryoTool.PlanItem::Dst
	  IL_00ae:  ldloc.s 4
	  IL_00b0:  ldfld string SaryoTool.PlanItem::Src
	  IL_00b5:  ldc.i4.5 
	  IL_00b6:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	  IL_00bb:  brtrue IL_00ea

	  IL_00c0:  ldloc.s 4
	  IL_00c2:  ldfld string SaryoTool.PlanItem::Dst
	  IL_00c7:  call bool class SaryoTool.Util::Exists(string)
	  IL_00cc:  brfalse IL_00ea

	  IL_00d1:  ldloc.2 
	  IL_00d2:  ldloc.s 4
	  IL_00d4:  ldfld string SaryoTool.PlanItem::Dst
	  IL_00d9:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	  IL_00de:  brtrue IL_00ea

	  IL_00e3:  ldstr bytearray (
	19 ac 40 c7 20 00 74 c7 84 b9 74 c7 20 00 74 c7  // ..@. .t...t. .t.
	f8 bb 20 00 88 c7 4c c7 01 )                     // .. ...L..
	
	  IL_00e8:  stloc.s 6
	  IL_00ea:  ldloc.s 6
	  IL_00ec:  brfalse IL_0109

	  IL_00f1:  ldloc.s 4
	  IL_00f3:  ldc.i4.2 
	  IL_00f4:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_00f9:  ldloc.s 4
	  IL_00fb:  ldloc.s 6
	  IL_00fd:  stfld string SaryoTool.PlanItem::Note
	  IL_0102:  ldc.i4.1 
	  IL_0103:  stloc.0 
	  IL_0104:  leave IL_0123

	  IL_0109:  ldloc.3 
	  IL_010a:  ldloc.s 4
	  IL_010c:  ldfld string SaryoTool.PlanItem::Dst
	  IL_0111:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	  IL_0116:  pop 
	  IL_0117:  ldloca.s 5
	  IL_0119:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>::MoveNext()
	  IL_011e:  brtrue IL_007d

	  IL_0123:  leave IL_0136

	} // end .try 0
	finally  { // 0
	  IL_0128:  ldloca.s 5
	  IL_012a:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>
	  IL_0130:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0135:  endfinally 
	} // end handler 0
	IL_0136:  ldloc.0 
	IL_0137:  brtrue IL_0007

	IL_013c:  ret 
    } // end of method Planner::ResolveRenames

    // method line 34
    .method private static hidebysig 
           default void Finish (class SaryoTool.Plan plan)  cil managed 
    {
        // Method begins at RVA 0x35fc
	// Code size 487 (0x1e7)
	.maxstack 5
	.locals init (
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_0,
		class SaryoTool.PlanItem	V_1,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>	V_2,
		class SaryoTool.PlanItem	V_3,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>	V_4,
		string	V_5,
		string[]	V_6,
		string	V_7,
		string	V_8,
		int32	V_9,
		string	V_10)
	IL_0000:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_0005:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_000a:  stloc.0 
	IL_000b:  ldarg.0 
	IL_000c:  ldfld bool SaryoTool.Plan::InPlaceRename
	IL_0011:  brfalse IL_0084

	IL_0016:  ldarg.0 
	IL_0017:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_001c:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Planner::'<>f__am$cacheA'
	IL_0021:  brtrue.s IL_0034

	IL_0023:  ldnull 
	IL_0024:  ldftn bool class SaryoTool.Planner::'<Finish>m__A'(class SaryoTool.PlanItem)
	IL_002a:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, bool>::'.ctor'(object, native int)
	IL_002f:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Planner::'<>f__am$cacheA'
	IL_0034:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Planner::'<>f__am$cacheA'
	IL_0039:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_003e:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem>::GetEnumerator()
	IL_0043:  stloc.2 
	.try { // 0
	  IL_0044:  br IL_0067

	  IL_0049:  ldloc.2 
	  IL_004a:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>::get_Current()
	  IL_004f:  stloc.1 
	  IL_0050:  ldloc.0 
	  IL_0051:  ldloc.1 
	  IL_0052:  ldfld string SaryoTool.PlanItem::Src
	  IL_0057:  ldloc.1 
	  IL_0058:  ldfld string SaryoTool.PlanItem::Dst
	  IL_005d:  call string class [mscorlib]System.IO.Path::GetFileName(string)
	  IL_0062:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::set_Item(!0, !1)
	  IL_0067:  ldloc.2 
	  IL_0068:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_006d:  brtrue IL_0049

	  IL_0072:  leave IL_0084

	} // end .try 0
	finally  { // 0
	  IL_0077:  ldloc.2 
	  IL_0078:  brfalse IL_0083

	  IL_007d:  ldloc.2 
	  IL_007e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0083:  endfinally 
	} // end handler 0
	IL_0084:  ldarg.0 
	IL_0085:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_008a:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::GetEnumerator()
	IL_008f:  stloc.s 4
	.try { // 1
	  IL_0091:  br IL_01c7

	  IL_0096:  ldloca.s 4
	  IL_0098:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>::get_Current()
	  IL_009d:  stloc.3 
	  IL_009e:  ldloc.3 
	  IL_009f:  ldarg.0 
	  IL_00a0:  ldfld string SaryoTool.Plan::Root
	  IL_00a5:  ldloc.3 
	  IL_00a6:  ldfld string SaryoTool.PlanItem::Src
	  IL_00ab:  call string class SaryoTool.Util::Rel(string, string)
	  IL_00b0:  stfld string SaryoTool.PlanItem::ShowSrc
	  IL_00b5:  ldloc.3 
	  IL_00b6:  ldfld string SaryoTool.PlanItem::Dst
	  IL_00bb:  stloc.s 5
	  IL_00bd:  ldloc.s 5
	  IL_00bf:  brfalse IL_0163

	  IL_00c4:  ldloc.0 
	  IL_00c5:  callvirt instance int32 class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::get_Count()
	  IL_00ca:  ldc.i4.0 
	  IL_00cb:  ble IL_0163

	  IL_00d0:  ldarg.0 
	  IL_00d1:  ldfld string SaryoTool.Plan::Root
	  IL_00d6:  ldloc.s 5
	  IL_00d8:  call string class SaryoTool.Util::Rel(string, string)
	  IL_00dd:  ldc.i4.2 
	  IL_00de:  newarr [mscorlib]System.Char
	  IL_00e3:  dup 
	  IL_00e4:  ldc.i4.0 
	  IL_00e5:  ldc.i4.s 0x5c
	  IL_00e7:  stelem.i2 
	  IL_00e8:  dup 
	  IL_00e9:  ldc.i4.1 
	  IL_00ea:  ldc.i4.s 0x2f
	  IL_00ec:  stelem.i2 
	  IL_00ed:  callvirt instance string[] string::Split(char[])
	  IL_00f2:  stloc.s 6
	  IL_00f4:  ldarg.0 
	  IL_00f5:  ldfld string SaryoTool.Plan::Root
	  IL_00fa:  stloc.s 7
	  IL_00fc:  ldarg.0 
	  IL_00fd:  ldfld string SaryoTool.Plan::Root
	  IL_0102:  stloc.s 8
	  IL_0104:  ldc.i4.0 
	  IL_0105:  stloc.s 9
	  IL_0107:  br IL_0144

	  IL_010c:  ldloc.s 7
	  IL_010e:  ldloc.s 6
	  IL_0110:  ldloc.s 9
	  IL_0112:  ldelem.ref 
	  IL_0113:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_0118:  stloc.s 7
	  IL_011a:  ldloc.s 8
	  IL_011c:  ldloc.0 
	  IL_011d:  ldloc.s 7
	  IL_011f:  ldloca.s 10
	  IL_0121:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::TryGetValue(!0, [out] !1&)
	  IL_0126:  brfalse IL_0132

	  IL_012b:  ldloc.s 10
	  IL_012d:  br IL_0137

	  IL_0132:  ldloc.s 6
	  IL_0134:  ldloc.s 9
	  IL_0136:  ldelem.ref 
	  IL_0137:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_013c:  stloc.s 8
	  IL_013e:  ldloc.s 9
	  IL_0140:  ldc.i4.1 
	  IL_0141:  add 
	  IL_0142:  stloc.s 9
	  IL_0144:  ldloc.s 9
	  IL_0146:  ldloc.s 6
	  IL_0148:  ldlen 
	  IL_0149:  conv.i4 
	  IL_014a:  ldc.i4.1 
	  IL_014b:  sub 
	  IL_014c:  blt IL_010c

	  IL_0151:  ldloc.s 8
	  IL_0153:  ldloc.s 6
	  IL_0155:  ldloc.s 6
	  IL_0157:  ldlen 
	  IL_0158:  conv.i4 
	  IL_0159:  ldc.i4.1 
	  IL_015a:  sub 
	  IL_015b:  ldelem.ref 
	  IL_015c:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_0161:  stloc.s 5
	  IL_0163:  ldloc.3 
	  IL_0164:  ldloc.s 5
	  IL_0166:  brtrue IL_0175

	  IL_016b:  ldsfld string [mscorlib]System.String::Empty
	  IL_0170:  br IL_0182

	  IL_0175:  ldarg.0 
	  IL_0176:  ldfld string SaryoTool.Plan::Root
	  IL_017b:  ldloc.s 5
	  IL_017d:  call string class SaryoTool.Util::Rel(string, string)
	  IL_0182:  stfld string SaryoTool.PlanItem::ShowDst
	  IL_0187:  ldloc.3 
	  IL_0188:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_018d:  brtrue IL_01c7

	  IL_0192:  ldloc.3 
	  IL_0193:  ldfld string SaryoTool.PlanItem::Note
	  IL_0198:  ldsfld string [mscorlib]System.String::Empty
	  IL_019d:  call bool string::op_Equality(string, string)
	  IL_01a2:  brfalse IL_01c7

	  IL_01a7:  ldloc.3 
	  IL_01a8:  ldarg.0 
	  IL_01a9:  ldfld bool SaryoTool.Plan::InPlaceRename
	  IL_01ae:  brfalse IL_01bd

	  IL_01b3:  ldstr bytearray (
	14 bc c0 af 20 00 08 c6 15 c8 01 )               // .... ......
	
	  IL_01b8:  br IL_01c2

	  IL_01bd:  ldstr bytearray (
	2e c6 38 ae 20 00 08 c6 15 c8 01 )               // ..8. ......
	
	  IL_01c2:  stfld string SaryoTool.PlanItem::Note
	  IL_01c7:  ldloca.s 4
	  IL_01c9:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>::MoveNext()
	  IL_01ce:  brtrue IL_0096

	  IL_01d3:  leave IL_01e6

	} // end .try 1
	finally  { // 1
	  IL_01d8:  ldloca.s 4
	  IL_01da:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>
	  IL_01e0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01e5:  endfinally 
	} // end handler 1
	IL_01e6:  ret 
    } // end of method Planner::Finish

    // method line 35
    .method private static hidebysig 
           default int32 '<Rename>m__0' (string k)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x3824
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 string::get_Length()
	IL_0006:  ret 
    } // end of method Planner::<Rename>m__0

    // method line 36
    .method private static hidebysig 
           default string '<Rename>m__1' (string k)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x382c
	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ret 
    } // end of method Planner::<Rename>m__1

    // method line 37
    .method private static hidebysig 
           default string '<Collect>m__2' (class [mscorlib]System.IO.FileInfo f)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x382f
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0006:  ret 
    } // end of method Planner::<Collect>m__2

    // method line 38
    .method private static hidebysig 
           default string '<Number>m__3' (class [mscorlib]System.IO.FileInfo f)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x3837
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0006:  ret 
    } // end of method Planner::<Number>m__3

    // method line 39
    .method private static hidebysig 
           default bool '<Folderize>m__4' (string s)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x383f
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call bool string::IsNullOrWhiteSpace(string)
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method Planner::<Folderize>m__4

    // method line 40
    .method private static hidebysig 
           default string '<Folderize>m__5' (string s)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x384a
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string string::Trim()
	IL_0006:  ret 
    } // end of method Planner::<Folderize>m__5

    // method line 41
    .method private static hidebysig 
           default int32 '<Folderize>m__6' (string s)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x3852
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 string::get_Length()
	IL_0006:  ret 
    } // end of method Planner::<Folderize>m__6

    // method line 42
    .method private static hidebysig 
           default string '<Folderize>m__7' (class [mscorlib]System.IO.FileInfo x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x385a
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string class [mscorlib]System.IO.FileSystemInfo::get_Name()
	IL_0006:  ret 
    } // end of method Planner::<Folderize>m__7

    // method line 43
    .method private static hidebysig 
           default bool '<ResolveRenames>m__8' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x3862
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method Planner::<ResolveRenames>m__8

    // method line 44
    .method private static hidebysig 
           default string '<ResolveRenames>m__9' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x386d
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoTool.PlanItem::Src
	IL_0006:  ret 
    } // end of method Planner::<ResolveRenames>m__9

    // method line 45
    .method private static hidebysig 
           default bool '<Finish>m__A' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x3875
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SaryoTool.PlanItem::IsDir
	IL_0006:  brfalse IL_0016

	IL_000b:  ldarg.0 
	IL_000c:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	IL_0011:  ldc.i4.0 
	IL_0012:  ceq 
	IL_0014:  br.s IL_0017

	IL_0016:  ldc.i4.0 
	IL_0017:  ret 
    } // end of method Planner::<Finish>m__A

  .class nested private auto ansi sealed beforefieldinit '<Rename>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  bool exactOnly
    .field  assembly  class [System.Core]System.Collections.Generic.HashSet`1<string> used

    // method line 210
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x388e
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Rename>c__AnonStorey1::.ctor

    // method line 211
    .method assembly hidebysig 
           instance default bool '<>m__0' (string k)  cil managed 
    {
        // Method begins at RVA 0x3896
	// Code size 16 (0x10)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.Planner/'<Rename>c__AnonStorey1'::used
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	IL_000c:  ldc.i4.0 
	IL_000d:  ceq 
	IL_000f:  ret 
    } // end of method <Rename>c__AnonStorey1::<>m__0

  } // end of class <Rename>c__AnonStorey1

  .class nested private auto ansi sealed beforefieldinit '<Rename>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  string name
    .field  assembly  class SaryoTool.Planner/'<Rename>c__AnonStorey1' '<>f__ref$1'

    // method line 212
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x38a7
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Rename>c__AnonStorey0::.ctor

    // method line 213
    .method assembly hidebysig 
           instance default bool '<>m__0' (string k)  cil managed 
    {
        // Method begins at RVA 0x38af
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoTool.Planner/'<Rename>c__AnonStorey0'::name
	IL_0006:  ldarg.1 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld class SaryoTool.Planner/'<Rename>c__AnonStorey1' SaryoTool.Planner/'<Rename>c__AnonStorey0'::'<>f__ref$1'
	IL_000d:  ldfld bool SaryoTool.Planner/'<Rename>c__AnonStorey1'::exactOnly
	IL_0012:  call bool class SaryoTool.Util::MatchesId(string, string, bool)
	IL_0017:  ret 
    } // end of method <Rename>c__AnonStorey0::<>m__0

  } // end of class <Rename>c__AnonStorey0

  .class nested private auto ansi sealed beforefieldinit '<Folderize>c__AnonStorey2'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  int32 rule
    .field  assembly  class [mscorlib]System.Collections.Generic.List`1<string> idList
    .field  assembly  int32 minSeg
    .field  assembly  bool nest
    .field  assembly  class [mscorlib]System.Func`2<string,string> parentOf

    // method line 214
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x38c8
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Folderize>c__AnonStorey2::.ctor

    // method line 215
    .method assembly hidebysig 
           instance default string '<>m__0' (string f)  cil managed 
    {
        // Method begins at RVA 0x38d0
	// Code size 106 (0x6a)
	.maxstack 4
	.locals init (
		class SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'	V_0)
	IL_0000:  newobj instance void class SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoTool.Planner/'<Folderize>c__AnonStorey2' SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::'<>f__ref$2'
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld string SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::f
	IL_0014:  ldarg.0 
	IL_0015:  ldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::rule
	IL_001a:  ldc.i4.1 
	IL_001b:  bne.un IL_0038

	IL_0020:  ldarg.0 
	IL_0021:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::idList
	IL_0026:  ldloc.0 
	IL_0027:  ldftn instance bool class SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::'<>m__0'(string)
	IL_002d:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0032:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0037:  ret 
	IL_0038:  ldloc.0 
	IL_0039:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::f
	IL_003e:  call int32 class SaryoTool.Util::Segments(string)
	IL_0043:  ldarg.0 
	IL_0044:  ldfld int32 SaryoTool.Planner/'<Folderize>c__AnonStorey2'::minSeg
	IL_0049:  ble IL_0068

	IL_004e:  ldloc.0 
	IL_004f:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::f
	IL_0054:  ldc.i4.0 
	IL_0055:  ldloc.0 
	IL_0056:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::f
	IL_005b:  ldc.i4.s 0x5f
	IL_005d:  callvirt instance int32 string::LastIndexOf(char)
	IL_0062:  callvirt instance string string::Substring(int32, int32)
	IL_0067:  ret 
	IL_0068:  ldnull 
	IL_0069:  ret 
    } // end of method <Folderize>c__AnonStorey2::<>m__0

    // method line 216
    .method assembly hidebysig 
           instance default string '<>m__1' (string f)  cil managed 
    {
        // Method begins at RVA 0x3948
	// Code size 112 (0x70)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_1,
		string	V_2,
		int32	V_3,
		char	V_4)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_000d:  ldloc.1 
	IL_000e:  stloc.0 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld bool SaryoTool.Planner/'<Folderize>c__AnonStorey2'::nest
	IL_0015:  brfalse IL_0055

	IL_001a:  ldarg.0 
	IL_001b:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::parentOf
	IL_0020:  ldarg.1 
	IL_0021:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	IL_0026:  stloc.2 
	IL_0027:  ldc.i4.0 
	IL_0028:  stloc.3 
	IL_0029:  br IL_0043

	IL_002e:  ldloc.0 
	IL_002f:  ldc.i4.0 
	IL_0030:  ldloc.2 
	IL_0031:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Insert(int32, !0)
	IL_0036:  ldarg.0 
	IL_0037:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.Planner/'<Folderize>c__AnonStorey2'::parentOf
	IL_003c:  ldloc.2 
	IL_003d:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	IL_0042:  stloc.2 
	IL_0043:  ldloc.2 
	IL_0044:  brfalse IL_0055

	IL_0049:  ldloc.3 
	IL_004a:  dup 
	IL_004b:  ldc.i4.1 
	IL_004c:  add 
	IL_004d:  stloc.3 
	IL_004e:  ldc.i4.s 0x0a
	IL_0050:  blt IL_002e

	IL_0055:  ldsfld char [mscorlib]System.IO.Path::DirectorySeparatorChar
	IL_005a:  stloc.s 4
	IL_005c:  ldloca.s 4
	IL_005e:  constrained. [mscorlib]System.Char
	IL_0064:  callvirt instance string object::ToString()
	IL_0069:  ldloc.0 
	IL_006a:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_006f:  ret 
    } // end of method <Folderize>c__AnonStorey2::<>m__1

  .class nested private auto ansi sealed beforefieldinit '<Folderize>c__AnonStorey3'
  	extends [mscorlib]System.Object
  {
    .field  assembly  string f
    .field  assembly  class SaryoTool.Planner/'<Folderize>c__AnonStorey2' '<>f__ref$2'

    // method line 219
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x39c4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Folderize>c__AnonStorey3::.ctor

    // method line 220
    .method assembly hidebysig 
           instance default bool '<>m__0' (string id)  cil managed 
    {
        // Method begins at RVA 0x39cc
	// Code size 35 (0x23)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldarg.0 
	IL_0002:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::f
	IL_0007:  ldc.i4.5 
	IL_0008:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	IL_000d:  brtrue IL_0021

	IL_0012:  ldarg.0 
	IL_0013:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey2'/'<Folderize>c__AnonStorey3'::f
	IL_0018:  ldarg.1 
	IL_0019:  ldc.i4.0 
	IL_001a:  call bool class SaryoTool.Util::MatchesId(string, string, bool)
	IL_001f:  br.s IL_0022

	IL_0021:  ldc.i4.0 
	IL_0022:  ret 
    } // end of method <Folderize>c__AnonStorey3::<>m__0

  } // end of class <Folderize>c__AnonStorey3

  } // end of class <Folderize>c__AnonStorey2

  .class nested private auto ansi sealed beforefieldinit '<Folderize>c__AnonStorey4'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  string b

    // method line 217
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x39f0
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Folderize>c__AnonStorey4::.ctor

    // method line 218
    .method assembly hidebysig 
           instance default bool '<>m__0' (string id)  cil managed 
    {
        // Method begins at RVA 0x39f8
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoTool.Planner/'<Folderize>c__AnonStorey4'::b
	IL_0006:  ldarg.1 
	IL_0007:  ldc.i4.0 
	IL_0008:  call bool class SaryoTool.Util::MatchesId(string, string, bool)
	IL_000d:  ret 
    } // end of method <Folderize>c__AnonStorey4::<>m__0

  } // end of class <Folderize>c__AnonStorey4

  } // end of class SaryoTool.Planner
}

.namespace SaryoTool
{
  .class public auto ansi abstract sealed beforefieldinit Executor
  	extends [mscorlib]System.Object
  {
    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,int32> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,string> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,class SaryoTool.Move> '<>f__am$cache4'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> '<>f__am$cache5'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> '<>f__am$cache6'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 46
    .method public static hidebysig 
           default class SaryoTool.Journal Run (class SaryoTool.Plan plan, class [mscorlib]System.Action`2<int32, int32> progress)  cil managed 
    {
        // Method begins at RVA 0x3a08
	// Code size 748 (0x2ec)
	.maxstack 4
	.locals init (
		class SaryoTool.Journal	V_0,
		class SaryoTool.Journal	V_1,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>	V_2,
		int32	V_3,
		int32	V_4,
		class [System.Core]System.Linq.IOrderedEnumerable`1<class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>>	V_5,
		class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>	V_6,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>>	V_7,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_8,
		class SaryoTool.PlanItem	V_9,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>	V_10,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_11,
		class SaryoTool.Move	V_12,
		class [mscorlib]System.Exception	V_13)
	IL_0000:  newobj instance void class SaryoTool.Journal::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld string SaryoTool.Plan::Title
	IL_000d:  stfld string SaryoTool.Journal::Title
	IL_0012:  ldloc.1 
	IL_0013:  stloc.0 
	IL_0014:  ldarg.0 
	IL_0015:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_001a:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Executor::'<>f__am$cache0'
	IL_001f:  brtrue.s IL_0032

	IL_0021:  ldnull 
	IL_0022:  ldftn bool class SaryoTool.Executor::'<Run>m__0'(class SaryoTool.PlanItem)
	IL_0028:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, bool>::'.ctor'(object, native int)
	IL_002d:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Executor::'<>f__am$cache0'
	IL_0032:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,bool> SaryoTool.Executor::'<>f__am$cache0'
	IL_0037:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_003c:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0041:  stloc.2 
	IL_0042:  ldc.i4.0 
	IL_0043:  stloc.3 
	IL_0044:  ldloc.2 
	IL_0045:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Count()
	IL_004a:  stloc.s 4
	IL_004c:  ldarg.0 
	IL_004d:  ldfld bool SaryoTool.Plan::InPlaceRename
	IL_0052:  brfalse IL_0170

	IL_0057:  ldloc.2 
	IL_0058:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.Executor::'<>f__am$cache1'
	IL_005d:  brtrue.s IL_0070

	IL_005f:  ldnull 
	IL_0060:  ldftn string class SaryoTool.Executor::'<Run>m__1'(class SaryoTool.PlanItem)
	IL_0066:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, string>::'.ctor'(object, native int)
	IL_006b:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.Executor::'<>f__am$cache1'
	IL_0070:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.Executor::'<>f__am$cache1'
	IL_0075:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_007a:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<class [System.Core]System.Linq.IGrouping`2<!!1,!!0>> class [System.Core]System.Linq.Enumerable::GroupBy<class SaryoTool.PlanItem, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!!1>)
	IL_007f:  ldsfld class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,int32> SaryoTool.Executor::'<>f__am$cache2'
	IL_0084:  brtrue.s IL_0097

	IL_0086:  ldnull 
	IL_0087:  ldftn int32 class SaryoTool.Executor::'<Run>m__2'(class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>)
	IL_008d:  newobj instance void class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>, int32>::'.ctor'(object, native int)
	IL_0092:  stsfld class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,int32> SaryoTool.Executor::'<>f__am$cache2'
	IL_0097:  ldsfld class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,int32> SaryoTool.Executor::'<>f__am$cache2'
	IL_009c:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderByDescending<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>, int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_00a1:  ldsfld class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,string> SaryoTool.Executor::'<>f__am$cache3'
	IL_00a6:  brtrue.s IL_00b9

	IL_00a8:  ldnull 
	IL_00a9:  ldftn string class SaryoTool.Executor::'<Run>m__3'(class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>)
	IL_00af:  newobj instance void class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>, string>::'.ctor'(object, native int)
	IL_00b4:  stsfld class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,string> SaryoTool.Executor::'<>f__am$cache3'
	IL_00b9:  ldsfld class [mscorlib]System.Func`2<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>,string> SaryoTool.Executor::'<>f__am$cache3'
	IL_00be:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_00c3:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::ThenBy<class [System.Core]System.Linq.IGrouping`2<string,class SaryoTool.PlanItem>, string> (class [System.Core]System.Linq.IOrderedEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	IL_00c8:  stloc.s 5
	IL_00ca:  ldloc.s 5
	IL_00cc:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>>::GetEnumerator()
	IL_00d1:  stloc.s 7
	.try { // 0
	  IL_00d3:  br IL_014b

	  IL_00d8:  ldloc.s 7
	  IL_00da:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>>::get_Current()
	  IL_00df:  stloc.s 6
	  IL_00e1:  ldloc.s 6
	  IL_00e3:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,class SaryoTool.Move> SaryoTool.Executor::'<>f__am$cache4'
	  IL_00e8:  brtrue.s IL_00fb

	  IL_00ea:  ldnull 
	  IL_00eb:  ldftn class SaryoTool.Move class SaryoTool.Executor::'<Run>m__4'(class SaryoTool.PlanItem)
	  IL_00f1:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, class SaryoTool.Move>::'.ctor'(object, native int)
	  IL_00f6:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,class SaryoTool.Move> SaryoTool.Executor::'<>f__am$cache4'
	  IL_00fb:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,class SaryoTool.Move> SaryoTool.Executor::'<>f__am$cache4'
	  IL_0100:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<class SaryoTool.PlanItem, class SaryoTool.Move> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	  IL_0105:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SaryoTool.Move> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_010a:  ldloc.s 6
	  IL_010c:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_0111:  call class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move> class SaryoTool.Executor::TwoPhase(class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>, class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>)
	  IL_0116:  stloc.s 8
	  IL_0118:  ldloc.s 8
	  IL_011a:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	  IL_011f:  ldc.i4.0 
	  IL_0120:  ble IL_0132

	  IL_0125:  ldloc.0 
	  IL_0126:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	  IL_012b:  ldloc.s 8
	  IL_012d:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::Add(!0)
	  IL_0132:  ldloc.3 
	  IL_0133:  ldloc.s 6
	  IL_0135:  call int32 class [System.Core]System.Linq.Enumerable::Count<class SaryoTool.PlanItem> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_013a:  add 
	  IL_013b:  stloc.3 
	  IL_013c:  ldarg.1 
	  IL_013d:  brfalse IL_014b

	  IL_0142:  ldarg.1 
	  IL_0143:  ldloc.3 
	  IL_0144:  ldloc.s 4
	  IL_0146:  callvirt instance void class [mscorlib]System.Action`2<int32, int32>::Invoke(!0, !1)
	  IL_014b:  ldloc.s 7
	  IL_014d:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_0152:  brtrue IL_00d8

	  IL_0157:  leave IL_016b

	} // end .try 0
	finally  { // 0
	  IL_015c:  ldloc.s 7
	  IL_015e:  brfalse IL_016a

	  IL_0163:  ldloc.s 7
	  IL_0165:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_016a:  endfinally 
	} // end handler 0
	IL_016b:  br IL_02ea

	IL_0170:  ldloc.2 
	IL_0171:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.Executor::'<>f__am$cache5'
	IL_0176:  brtrue.s IL_0189

	IL_0178:  ldnull 
	IL_0179:  ldftn int32 class SaryoTool.Executor::'<Run>m__5'(class SaryoTool.PlanItem)
	IL_017f:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, int32>::'.ctor'(object, native int)
	IL_0184:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.Executor::'<>f__am$cache5'
	IL_0189:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.Executor::'<>f__am$cache5'
	IL_018e:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class SaryoTool.PlanItem, int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0193:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.Executor::'<>f__am$cache6'
	IL_0198:  brtrue.s IL_01ab

	IL_019a:  ldnull 
	IL_019b:  ldftn int32 class SaryoTool.Executor::'<Run>m__6'(class SaryoTool.PlanItem)
	IL_01a1:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, int32>::'.ctor'(object, native int)
	IL_01a6:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.Executor::'<>f__am$cache6'
	IL_01ab:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.Executor::'<>f__am$cache6'
	IL_01b0:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::ThenBy<class SaryoTool.PlanItem, int32> (class [System.Core]System.Linq.IOrderedEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_01b5:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem>::GetEnumerator()
	IL_01ba:  stloc.s 10
	.try { // 2
	  IL_01bc:  br IL_02ca

	  IL_01c1:  ldloc.s 10
	  IL_01c3:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>::get_Current()
	  IL_01c8:  stloc.s 9
	  .try { // 1
	    IL_01ca:  ldloc.s 9
	    IL_01cc:  ldfld string SaryoTool.PlanItem::Dst
	    IL_01d1:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	    IL_01d6:  ldloc.0 
	    IL_01d7:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Journal::CreatedDirs
	    IL_01dc:  call void class SaryoTool.Executor::EnsureDir(string, class [mscorlib]System.Collections.Generic.List`1<string>)
	    IL_01e1:  ldloc.s 9
	    IL_01e3:  ldfld bool SaryoTool.PlanItem::IsDir
	    IL_01e8:  brfalse IL_0205

	    IL_01ed:  ldloc.s 9
	    IL_01ef:  ldfld string SaryoTool.PlanItem::Src
	    IL_01f4:  ldloc.s 9
	    IL_01f6:  ldfld string SaryoTool.PlanItem::Dst
	    IL_01fb:  call void class [mscorlib]System.IO.Directory::Move(string, string)
	    IL_0200:  br IL_0218

	    IL_0205:  ldloc.s 9
	    IL_0207:  ldfld string SaryoTool.PlanItem::Src
	    IL_020c:  ldloc.s 9
	    IL_020e:  ldfld string SaryoTool.PlanItem::Dst
	    IL_0213:  call void class [mscorlib]System.IO.File::Move(string, string)
	    IL_0218:  ldloc.s 9
	    IL_021a:  ldc.i4.3 
	    IL_021b:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	    IL_0220:  ldloc.s 9
	    IL_0222:  ldstr bytearray (
	44 c6 cc b8 01 )                                 // D....
	
	    IL_0227:  stfld string SaryoTool.PlanItem::Note
	    IL_022c:  ldloc.0 
	    IL_022d:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	    IL_0232:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::'.ctor'()
	    IL_0237:  stloc.s 11
	    IL_0239:  ldloc.s 11
	    IL_023b:  newobj instance void class SaryoTool.Move::'.ctor'()
	    IL_0240:  stloc.s 12
	    IL_0242:  ldloc.s 12
	    IL_0244:  ldloc.s 9
	    IL_0246:  ldfld string SaryoTool.PlanItem::Src
	    IL_024b:  stfld string SaryoTool.Move::From
	    IL_0250:  ldloc.s 12
	    IL_0252:  ldloc.s 9
	    IL_0254:  ldfld string SaryoTool.PlanItem::Dst
	    IL_0259:  stfld string SaryoTool.Move::To
	    IL_025e:  ldloc.s 12
	    IL_0260:  ldloc.s 9
	    IL_0262:  ldfld bool SaryoTool.PlanItem::IsDir
	    IL_0267:  stfld bool SaryoTool.Move::IsDir
	    IL_026c:  ldloc.s 12
	    IL_026e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::Add(!0)
	    IL_0273:  ldloc.s 11
	    IL_0275:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::Add(!0)
	    IL_027a:  leave IL_02a6

	  } // end .try 1
	  catch class [mscorlib]System.Exception { // 1
	    IL_027f:  stloc.s 13
	    IL_0281:  ldloc.s 9
	    IL_0283:  ldc.i4.4 
	    IL_0284:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	    IL_0289:  ldloc.s 9
	    IL_028b:  ldstr bytearray (
	e4 c2 28 d3 3a 00 20 00 01 )                     // ..(.:. ..
	
	    IL_0290:  ldloc.s 13
	    IL_0292:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	    IL_0297:  call string string::Concat(string, string)
	    IL_029c:  stfld string SaryoTool.PlanItem::Note
	    IL_02a1:  leave IL_02a6

	  } // end handler 1
	  IL_02a6:  ldloc.3 
	  IL_02a7:  ldc.i4.1 
	  IL_02a8:  add 
	  IL_02a9:  stloc.3 
	  IL_02aa:  ldarg.1 
	  IL_02ab:  brfalse IL_02ca

	  IL_02b0:  ldloc.3 
	  IL_02b1:  ldc.i4.s 0x14
	  IL_02b3:  rem 
	  IL_02b4:  brfalse IL_02c1

	  IL_02b9:  ldloc.3 
	  IL_02ba:  ldloc.s 4
	  IL_02bc:  bne.un IL_02ca

	  IL_02c1:  ldarg.1 
	  IL_02c2:  ldloc.3 
	  IL_02c3:  ldloc.s 4
	  IL_02c5:  callvirt instance void class [mscorlib]System.Action`2<int32, int32>::Invoke(!0, !1)
	  IL_02ca:  ldloc.s 10
	  IL_02cc:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_02d1:  brtrue IL_01c1

	  IL_02d6:  leave IL_02ea

	} // end .try 2
	finally  { // 2
	  IL_02db:  ldloc.s 10
	  IL_02dd:  brfalse IL_02e9

	  IL_02e2:  ldloc.s 10
	  IL_02e4:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_02e9:  endfinally 
	} // end handler 2
	IL_02ea:  ldloc.0 
	IL_02eb:  ret 
    } // end of method Executor::Run

    // method line 47
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move> TwoPhase (class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move> moves, class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> items)  cil managed 
    {
        // Method begins at RVA 0x3d4c
	// Code size 430 (0x1ae)
	.maxstack 4
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_0,
		string[]	V_1,
		int32	V_2,
		class SaryoTool.Move	V_3,
		string	V_4,
		valuetype [mscorlib]System.Guid	V_5,
		class [mscorlib]System.Exception	V_6,
		int32	V_7,
		class SaryoTool.Move	V_8,
		class [mscorlib]System.Exception	V_9)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_000c:  newarr [mscorlib]System.String
	IL_0011:  stloc.1 
	IL_0012:  ldc.i4.0 
	IL_0013:  stloc.2 
	IL_0014:  br IL_00c8

	IL_0019:  ldarg.0 
	IL_001a:  ldloc.2 
	IL_001b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Item(int32)
	IL_0020:  stloc.3 
	IL_0021:  ldloc.3 
	IL_0022:  ldfld string SaryoTool.Move::From
	IL_0027:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_002c:  ldstr ".__tmp_"
	IL_0031:  call valuetype [mscorlib]System.Guid valuetype [mscorlib]System.Guid::NewGuid()
	IL_0036:  stloc.s 5
	IL_0038:  ldloca.s 5
	IL_003a:  ldstr "N"
	IL_003f:  call instance string valuetype [mscorlib]System.Guid::ToString(string)
	IL_0044:  ldloc.3 
	IL_0045:  ldfld bool SaryoTool.Move::IsDir
	IL_004a:  brfalse IL_0059

	IL_004f:  ldsfld string [mscorlib]System.String::Empty
	IL_0054:  br IL_0064

	IL_0059:  ldloc.3 
	IL_005a:  ldfld string SaryoTool.Move::From
	IL_005f:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0064:  call string string::Concat(string, string, string)
	IL_0069:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_006e:  stloc.s 4
	.try { // 0
	  IL_0070:  ldloc.3 
	  IL_0071:  ldfld string SaryoTool.Move::From
	  IL_0076:  ldloc.s 4
	  IL_0078:  ldloc.3 
	  IL_0079:  ldfld bool SaryoTool.Move::IsDir
	  IL_007e:  call void class SaryoTool.Executor::DoMove(string, string, bool)
	  IL_0083:  ldloc.1 
	  IL_0084:  ldloc.2 
	  IL_0085:  ldloc.s 4
	  IL_0087:  stelem.ref 
	  IL_0088:  leave IL_00c4

	} // end .try 0
	catch class [mscorlib]System.Exception { // 0
	  IL_008d:  stloc.s 6
	  IL_008f:  ldarg.1 
	  IL_0090:  brfalse IL_00bf

	  IL_0095:  ldarg.1 
	  IL_0096:  ldloc.2 
	  IL_0097:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Item(int32)
	  IL_009c:  ldc.i4.4 
	  IL_009d:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_00a2:  ldarg.1 
	  IL_00a3:  ldloc.2 
	  IL_00a4:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Item(int32)
	  IL_00a9:  ldstr bytearray (
	e4 c2 28 d3 3a 00 20 00 01 )                     // ..(.:. ..
	
	  IL_00ae:  ldloc.s 6
	  IL_00b0:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_00b5:  call string string::Concat(string, string)
	  IL_00ba:  stfld string SaryoTool.PlanItem::Note
	  IL_00bf:  leave IL_00c4

	} // end handler 0
	IL_00c4:  ldloc.2 
	IL_00c5:  ldc.i4.1 
	IL_00c6:  add 
	IL_00c7:  stloc.2 
	IL_00c8:  ldloc.2 
	IL_00c9:  ldarg.0 
	IL_00ca:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_00cf:  blt IL_0019

	IL_00d4:  ldc.i4.0 
	IL_00d5:  stloc.s 7
	IL_00d7:  br IL_019f

	IL_00dc:  ldloc.1 
	IL_00dd:  ldloc.s 7
	IL_00df:  ldelem.ref 
	IL_00e0:  brtrue IL_00ea

	IL_00e5:  br IL_0199

	IL_00ea:  ldarg.0 
	IL_00eb:  ldloc.s 7
	IL_00ed:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Item(int32)
	IL_00f2:  stloc.s 8
	.try { // 2
	  IL_00f4:  ldloc.1 
	  IL_00f5:  ldloc.s 7
	  IL_00f7:  ldelem.ref 
	  IL_00f8:  ldloc.s 8
	  IL_00fa:  ldfld string SaryoTool.Move::To
	  IL_00ff:  ldloc.s 8
	  IL_0101:  ldfld bool SaryoTool.Move::IsDir
	  IL_0106:  call void class SaryoTool.Executor::DoMove(string, string, bool)
	  IL_010b:  ldloc.0 
	  IL_010c:  ldloc.s 8
	  IL_010e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::Add(!0)
	  IL_0113:  ldarg.1 
	  IL_0114:  brfalse IL_0139

	  IL_0119:  ldarg.1 
	  IL_011a:  ldloc.s 7
	  IL_011c:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Item(int32)
	  IL_0121:  ldc.i4.3 
	  IL_0122:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0127:  ldarg.1 
	  IL_0128:  ldloc.s 7
	  IL_012a:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Item(int32)
	  IL_012f:  ldstr bytearray (
	44 c6 cc b8 01 )                                 // D....
	
	  IL_0134:  stfld string SaryoTool.PlanItem::Note
	  IL_0139:  leave IL_0199

	} // end .try 2
	catch class [mscorlib]System.Exception { // 2
	  IL_013e:  stloc.s 9
	  .try { // 1
	    IL_0140:  ldloc.1 
	    IL_0141:  ldloc.s 7
	    IL_0143:  ldelem.ref 
	    IL_0144:  ldloc.s 8
	    IL_0146:  ldfld string SaryoTool.Move::From
	    IL_014b:  ldloc.s 8
	    IL_014d:  ldfld bool SaryoTool.Move::IsDir
	    IL_0152:  call void class SaryoTool.Executor::DoMove(string, string, bool)
	    IL_0157:  leave IL_0162

	  } // end .try 1
	  catch class [mscorlib]System.Object { // 1
	    IL_015c:  pop 
	    IL_015d:  leave IL_0162

	  } // end handler 1
	  IL_0162:  ldarg.1 
	  IL_0163:  brfalse IL_0194

	  IL_0168:  ldarg.1 
	  IL_0169:  ldloc.s 7
	  IL_016b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Item(int32)
	  IL_0170:  ldc.i4.4 
	  IL_0171:  stfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0176:  ldarg.1 
	  IL_0177:  ldloc.s 7
	  IL_0179:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Item(int32)
	  IL_017e:  ldstr bytearray (
	e4 c2 28 d3 3a 00 20 00 01 )                     // ..(.:. ..
	
	  IL_0183:  ldloc.s 9
	  IL_0185:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_018a:  call string string::Concat(string, string)
	  IL_018f:  stfld string SaryoTool.PlanItem::Note
	  IL_0194:  leave IL_0199

	} // end handler 2
	IL_0199:  ldloc.s 7
	IL_019b:  ldc.i4.1 
	IL_019c:  add 
	IL_019d:  stloc.s 7
	IL_019f:  ldloc.s 7
	IL_01a1:  ldarg.0 
	IL_01a2:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_01a7:  blt IL_00dc

	IL_01ac:  ldloc.0 
	IL_01ad:  ret 
    } // end of method Executor::TwoPhase

    // method line 48
    .method private static hidebysig 
           default void DoMove (string a, string b, bool isDir)  cil managed 
    {
        // Method begins at RVA 0x3f30
	// Code size 26 (0x1a)
	.maxstack 8
	IL_0000:  ldarg.2 
	IL_0001:  brfalse IL_0012

	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  call void class [mscorlib]System.IO.Directory::Move(string, string)
	IL_000d:  br IL_0019

	IL_0012:  ldarg.0 
	IL_0013:  ldarg.1 
	IL_0014:  call void class [mscorlib]System.IO.File::Move(string, string)
	IL_0019:  ret 
    } // end of method Executor::DoMove

    // method line 49
    .method private static hidebysig 
           default void EnsureDir (string dir, class [mscorlib]System.Collections.Generic.List`1<string> created)  cil managed 
    {
        // Method begins at RVA 0x3f4b
	// Code size 39 (0x27)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	IL_0006:  brfalse IL_000c

	IL_000b:  ret 
	IL_000c:  ldarg.0 
	IL_000d:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_0012:  ldarg.1 
	IL_0013:  call void class SaryoTool.Executor::EnsureDir(string, class [mscorlib]System.Collections.Generic.List`1<string>)
	IL_0018:  ldarg.0 
	IL_0019:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	IL_001e:  pop 
	IL_001f:  ldarg.1 
	IL_0020:  ldarg.0 
	IL_0021:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_0026:  ret 
    } // end of method Executor::EnsureDir

    // method line 50
    .method public static hidebysig 
           default class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>> Undo (class SaryoTool.Journal j)  cil managed 
    {
        // Method begins at RVA 0x3f74
	// Code size 531 (0x213)
	.maxstack 3
	.locals init (
		int32	V_0,
		int32	V_1,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_2,
		int32	V_3,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_4,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>	V_5,
		class SaryoTool.Executor/'<Undo>c__AnonStorey0'	V_6,
		bool	V_7,
		class SaryoTool.Move	V_8,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_9,
		int32	V_10,
		string	V_11)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  ldc.i4.0 
	IL_0003:  stloc.1 
	IL_0004:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0009:  stloc.2 
	IL_000a:  ldarg.0 
	IL_000b:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	IL_0010:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::get_Count()
	IL_0015:  ldc.i4.1 
	IL_0016:  sub 
	IL_0017:  stloc.3 
	IL_0018:  br IL_01a3

	IL_001d:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::'.ctor'()
	IL_0022:  stloc.s 4
	IL_0024:  ldarg.0 
	IL_0025:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	IL_002a:  ldloc.3 
	IL_002b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::get_Item(int32)
	IL_0030:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::GetEnumerator()
	IL_0035:  stloc.s 5
	.try { // 0
	  IL_0037:  br IL_015a

	  IL_003c:  newobj instance void class SaryoTool.Executor/'<Undo>c__AnonStorey0'::'.ctor'()
	  IL_0041:  stloc.s 6
	  IL_0043:  ldloc.s 6
	  IL_0045:  ldloca.s 5
	  IL_0047:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>::get_Current()
	  IL_004c:  stfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0051:  ldloc.s 6
	  IL_0053:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0058:  ldfld string SaryoTool.Move::From
	  IL_005d:  ldloc.s 6
	  IL_005f:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0064:  ldfld string SaryoTool.Move::To
	  IL_0069:  ldc.i4.5 
	  IL_006a:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	  IL_006f:  stloc.s 7
	  IL_0071:  ldloc.s 6
	  IL_0073:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0078:  ldfld string SaryoTool.Move::To
	  IL_007d:  call bool class SaryoTool.Util::Exists(string)
	  IL_0082:  brtrue IL_00ac

	  IL_0087:  ldloc.1 
	  IL_0088:  ldc.i4.1 
	  IL_0089:  add 
	  IL_008a:  stloc.1 
	  IL_008b:  ldloc.2 
	  IL_008c:  ldstr bytearray (
	c6 c5 b4 c5 1c c1 20 00 bb ba 20 00 18 b4 cc b3  // ...... ... .....
	bc b9 3a 00 20 00 01 )                           // ..:. ..
	
	  IL_0091:  ldloc.s 6
	  IL_0093:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0098:  ldfld string SaryoTool.Move::To
	  IL_009d:  call string string::Concat(string, string)
	  IL_00a2:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_00a7:  leave IL_015a

	  IL_00ac:  ldloc.s 7
	  IL_00ae:  brtrue IL_0111

	  IL_00b3:  ldloc.s 6
	  IL_00b5:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_00ba:  ldfld string SaryoTool.Move::From
	  IL_00bf:  call bool class SaryoTool.Util::Exists(string)
	  IL_00c4:  brfalse IL_0111

	  IL_00c9:  ldarg.0 
	  IL_00ca:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	  IL_00cf:  ldloc.3 
	  IL_00d0:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::get_Item(int32)
	  IL_00d5:  ldloc.s 6
	  IL_00d7:  ldftn instance bool class SaryoTool.Executor/'<Undo>c__AnonStorey0'::'<>m__0'(class SaryoTool.Move)
	  IL_00dd:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.Move, bool>::'.ctor'(object, native int)
	  IL_00e2:  call bool class [System.Core]System.Linq.Enumerable::Any<class SaryoTool.Move> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_00e7:  brtrue IL_0111

	  IL_00ec:  ldloc.1 
	  IL_00ed:  ldc.i4.1 
	  IL_00ee:  add 
	  IL_00ef:  stloc.1 
	  IL_00f0:  ldloc.2 
	  IL_00f1:  ldstr bytearray (
	d0 c6 98 b7 20 00 90 c7 ac b9 d0 c5 20 00 e4 b2  // .... ....... ...
	78 b9 20 00 83 ac 74 c7 20 00 88 c7 b4 c5 20 00  // x. ...t. ..... .
	bb ba 20 00 18 b4 cc b3 bc b9 3a 00 20 00 01 )   // .. .......:. ..
	
	  IL_00f6:  ldloc.s 6
	  IL_00f8:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_00fd:  ldfld string SaryoTool.Move::From
	  IL_0102:  call string string::Concat(string, string)
	  IL_0107:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_010c:  leave IL_015a

	  IL_0111:  ldloc.s 4
	  IL_0113:  newobj instance void class SaryoTool.Move::'.ctor'()
	  IL_0118:  stloc.s 8
	  IL_011a:  ldloc.s 8
	  IL_011c:  ldloc.s 6
	  IL_011e:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0123:  ldfld string SaryoTool.Move::To
	  IL_0128:  stfld string SaryoTool.Move::From
	  IL_012d:  ldloc.s 8
	  IL_012f:  ldloc.s 6
	  IL_0131:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0136:  ldfld string SaryoTool.Move::From
	  IL_013b:  stfld string SaryoTool.Move::To
	  IL_0140:  ldloc.s 8
	  IL_0142:  ldloc.s 6
	  IL_0144:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	  IL_0149:  ldfld bool SaryoTool.Move::IsDir
	  IL_014e:  stfld bool SaryoTool.Move::IsDir
	  IL_0153:  ldloc.s 8
	  IL_0155:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::Add(!0)
	  IL_015a:  ldloca.s 5
	  IL_015c:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>::MoveNext()
	  IL_0161:  brtrue IL_003c

	  IL_0166:  leave IL_0179

	} // end .try 0
	finally  { // 0
	  IL_016b:  ldloca.s 5
	  IL_016d:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>
	  IL_0173:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0178:  endfinally 
	} // end handler 0
	IL_0179:  ldloc.s 4
	IL_017b:  ldnull 
	IL_017c:  call class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move> class SaryoTool.Executor::TwoPhase(class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>, class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>)
	IL_0181:  stloc.s 9
	IL_0183:  ldloc.0 
	IL_0184:  ldloc.s 9
	IL_0186:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_018b:  add 
	IL_018c:  stloc.0 
	IL_018d:  ldloc.1 
	IL_018e:  ldloc.s 4
	IL_0190:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_0195:  ldloc.s 9
	IL_0197:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::get_Count()
	IL_019c:  sub 
	IL_019d:  add 
	IL_019e:  stloc.1 
	IL_019f:  ldloc.3 
	IL_01a0:  ldc.i4.1 
	IL_01a1:  sub 
	IL_01a2:  stloc.3 
	IL_01a3:  ldloc.3 
	IL_01a4:  ldc.i4.0 
	IL_01a5:  bge IL_001d

	IL_01aa:  ldarg.0 
	IL_01ab:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Journal::CreatedDirs
	IL_01b0:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_01b5:  ldc.i4.1 
	IL_01b6:  sub 
	IL_01b7:  stloc.s 10
	IL_01b9:  br IL_0202

	.try { // 1
	  IL_01be:  ldarg.0 
	  IL_01bf:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Journal::CreatedDirs
	  IL_01c4:  ldloc.s 10
	  IL_01c6:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<string>::get_Item(int32)
	  IL_01cb:  stloc.s 11
	  IL_01cd:  ldloc.s 11
	  IL_01cf:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	  IL_01d4:  brfalse IL_01f1

	  IL_01d9:  ldloc.s 11
	  IL_01db:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<string> class [mscorlib]System.IO.Directory::EnumerateFileSystemEntries(string)
	  IL_01e0:  call bool class [System.Core]System.Linq.Enumerable::Any<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_01e5:  brtrue IL_01f1

	  IL_01ea:  ldloc.s 11
	  IL_01ec:  call void class [mscorlib]System.IO.Directory::Delete(string)
	  IL_01f1:  leave IL_01fc

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_01f6:  pop 
	  IL_01f7:  leave IL_01fc

	} // end handler 1
	IL_01fc:  ldloc.s 10
	IL_01fe:  ldc.i4.1 
	IL_01ff:  sub 
	IL_0200:  stloc.s 10
	IL_0202:  ldloc.s 10
	IL_0204:  ldc.i4.0 
	IL_0205:  bge IL_01be

	IL_020a:  ldloc.0 
	IL_020b:  ldloc.1 
	IL_020c:  ldloc.2 
	IL_020d:  call class [mscorlib]System.Tuple`3<!!0,!!1,!!2> class [mscorlib]System.Tuple::Create<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>> (!!0, !!1, !!2)
	IL_0212:  ret 
    } // end of method Executor::Undo

    // method line 51
    .method public static hidebysig specialname 
           default string get_JournalPath ()  cil managed 
    {
        // Method begins at RVA 0x41c8
	// Code size 37 (0x25)
	.maxstack 2
	.locals init (
		string	V_0)
	IL_0000:  ldc.i4.s 0x1a
	IL_0002:  call string class [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
	IL_0007:  ldstr "SaryoFileTool"
	IL_000c:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0011:  stloc.0 
	IL_0012:  ldloc.0 
	IL_0013:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	IL_0018:  pop 
	IL_0019:  ldloc.0 
	IL_001a:  ldstr "last_undo.txt"
	IL_001f:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0024:  ret 
    } // end of method Executor::get_JournalPath

    // method line 52
    .method public static hidebysig 
           default void SaveJournal (class SaryoTool.Journal j)  cil managed 
    {
        // Method begins at RVA 0x41fc
	// Code size 325 (0x145)
	.maxstack 6
	.locals init (
		class [mscorlib]System.Text.StringBuilder	V_0,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_1,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>	V_2,
		class SaryoTool.Move	V_3,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>	V_4,
		string	V_5,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>	V_6)
	IL_0000:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldstr "T\t"
	IL_000c:  ldarg.0 
	IL_000d:  ldfld string SaryoTool.Journal::Title
	IL_0012:  ldstr "\t"
	IL_0017:  ldarg.0 
	IL_0018:  ldflda valuetype [mscorlib]System.DateTime SaryoTool.Journal::When
	IL_001d:  ldstr "yyyy-MM-dd HH:mm:ss"
	IL_0022:  call instance string valuetype [mscorlib]System.DateTime::ToString(string)
	IL_0027:  call string string::Concat(string, string, string, string)
	IL_002c:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	IL_0031:  pop 
	IL_0032:  ldarg.0 
	IL_0033:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	IL_0038:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::GetEnumerator()
	IL_003d:  stloc.2 
	.try { // 1
	  IL_003e:  br IL_00c2

	  IL_0043:  ldloca.s 2
	  IL_0045:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::get_Current()
	  IL_004a:  stloc.1 
	  IL_004b:  ldloc.0 
	  IL_004c:  ldstr "G"
	  IL_0051:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_0056:  pop 
	  IL_0057:  ldloc.1 
	  IL_0058:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::GetEnumerator()
	  IL_005d:  stloc.s 4
	  .try { // 0
	    IL_005f:  br IL_00a3

	    IL_0064:  ldloca.s 4
	    IL_0066:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>::get_Current()
	    IL_006b:  stloc.3 
	    IL_006c:  ldloc.0 
	    IL_006d:  ldloc.3 
	    IL_006e:  ldfld bool SaryoTool.Move::IsDir
	    IL_0073:  brfalse IL_0082

	    IL_0078:  ldstr "MD\t"
	    IL_007d:  br IL_0087

	    IL_0082:  ldstr "MF\t"
	    IL_0087:  ldloc.3 
	    IL_0088:  ldfld string SaryoTool.Move::From
	    IL_008d:  ldstr "\t"
	    IL_0092:  ldloc.3 
	    IL_0093:  ldfld string SaryoTool.Move::To
	    IL_0098:  call string string::Concat(string, string, string, string)
	    IL_009d:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	    IL_00a2:  pop 
	    IL_00a3:  ldloca.s 4
	    IL_00a5:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>::MoveNext()
	    IL_00aa:  brtrue IL_0064

	    IL_00af:  leave IL_00c2

	  } // end .try 0
	  finally  { // 0
	    IL_00b4:  ldloca.s 4
	    IL_00b6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.Move>
	    IL_00bc:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00c1:  endfinally 
	  } // end handler 0
	  IL_00c2:  ldloca.s 2
	  IL_00c4:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::MoveNext()
	  IL_00c9:  brtrue IL_0043

	  IL_00ce:  leave IL_00e1

	} // end .try 1
	finally  { // 1
	  IL_00d3:  ldloca.s 2
	  IL_00d5:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>
	  IL_00db:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00e0:  endfinally 
	} // end handler 1
	IL_00e1:  ldarg.0 
	IL_00e2:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Journal::CreatedDirs
	IL_00e7:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
	IL_00ec:  stloc.s 6
	.try { // 2
	  IL_00ee:  br IL_010f

	  IL_00f3:  ldloca.s 6
	  IL_00f5:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
	  IL_00fa:  stloc.s 5
	  IL_00fc:  ldloc.0 
	  IL_00fd:  ldstr "C\t"
	  IL_0102:  ldloc.s 5
	  IL_0104:  call string string::Concat(string, string)
	  IL_0109:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_010e:  pop 
	  IL_010f:  ldloca.s 6
	  IL_0111:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
	  IL_0116:  brtrue IL_00f3

	  IL_011b:  leave IL_012e

	} // end .try 2
	finally  { // 2
	  IL_0120:  ldloca.s 6
	  IL_0122:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
	  IL_0128:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_012d:  endfinally 
	} // end handler 2
	IL_012e:  call string class SaryoTool.Executor::get_JournalPath()
	IL_0133:  ldloc.0 
	IL_0134:  callvirt instance string object::ToString()
	IL_0139:  ldc.i4.1 
	IL_013a:  newobj instance void class [mscorlib]System.Text.UTF8Encoding::'.ctor'(bool)
	IL_013f:  call void class [mscorlib]System.IO.File::WriteAllText(string, string, class [mscorlib]System.Text.Encoding)
	IL_0144:  ret 
    } // end of method Executor::SaveJournal

    // method line 53
    .method public static hidebysig 
           default class SaryoTool.Journal LoadJournal ()  cil managed 
    {
        // Method begins at RVA 0x4378
	// Code size 380 (0x17c)
	.maxstack 5
	.locals init (
		class SaryoTool.Journal	V_0,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>	V_1,
		string	V_2,
		string[]	V_3,
		int32	V_4,
		string[]	V_5,
		valuetype [mscorlib]System.DateTime	V_6,
		class SaryoTool.Move	V_7)
	IL_0000:  call string class SaryoTool.Executor::get_JournalPath()
	IL_0005:  call bool class [mscorlib]System.IO.File::Exists(string)
	IL_000a:  brtrue IL_0011

	IL_000f:  ldnull 
	IL_0010:  ret 
	IL_0011:  newobj instance void class SaryoTool.Journal::'.ctor'()
	IL_0016:  stloc.0 
	IL_0017:  ldnull 
	IL_0018:  stloc.1 
	IL_0019:  call string class SaryoTool.Executor::get_JournalPath()
	IL_001e:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_UTF8()
	IL_0023:  call string[] class [mscorlib]System.IO.File::ReadAllLines(string, class [mscorlib]System.Text.Encoding)
	IL_0028:  stloc.3 
	IL_0029:  ldc.i4.0 
	IL_002a:  stloc.s 4
	IL_002c:  br IL_015e

	IL_0031:  ldloc.3 
	IL_0032:  ldloc.s 4
	IL_0034:  ldelem.ref 
	IL_0035:  stloc.2 
	IL_0036:  ldloc.2 
	IL_0037:  ldc.i4.1 
	IL_0038:  newarr [mscorlib]System.Char
	IL_003d:  dup 
	IL_003e:  ldc.i4.0 
	IL_003f:  ldc.i4.s 0x09
	IL_0041:  stelem.i2 
	IL_0042:  callvirt instance string[] string::Split(char[])
	IL_0047:  stloc.s 5
	IL_0049:  ldloc.s 5
	IL_004b:  ldc.i4.0 
	IL_004c:  ldelem.ref 
	IL_004d:  ldstr "T"
	IL_0052:  call bool string::op_Equality(string, string)
	IL_0057:  brfalse IL_008d

	IL_005c:  ldloc.s 5
	IL_005e:  ldlen 
	IL_005f:  conv.i4 
	IL_0060:  ldc.i4.3 
	IL_0061:  blt IL_008d

	IL_0066:  ldloc.0 
	IL_0067:  ldloc.s 5
	IL_0069:  ldc.i4.1 
	IL_006a:  ldelem.ref 
	IL_006b:  stfld string SaryoTool.Journal::Title
	IL_0070:  ldloc.s 5
	IL_0072:  ldc.i4.2 
	IL_0073:  ldelem.ref 
	IL_0074:  ldloca.s 6
	IL_0076:  call bool valuetype [mscorlib]System.DateTime::TryParse(string, [out] valuetype [mscorlib]System.DateTime&)
	IL_007b:  brfalse IL_0088

	IL_0080:  ldloc.0 
	IL_0081:  ldloc.s 6
	IL_0083:  stfld valuetype [mscorlib]System.DateTime SaryoTool.Journal::When
	IL_0088:  br IL_0158

	IL_008d:  ldloc.s 5
	IL_008f:  ldc.i4.0 
	IL_0090:  ldelem.ref 
	IL_0091:  ldstr "G"
	IL_0096:  call bool string::op_Equality(string, string)
	IL_009b:  brfalse IL_00b7

	IL_00a0:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::'.ctor'()
	IL_00a5:  stloc.1 
	IL_00a6:  ldloc.0 
	IL_00a7:  ldfld class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>> SaryoTool.Journal::Groups
	IL_00ac:  ldloc.1 
	IL_00ad:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>>::Add(!0)
	IL_00b2:  br IL_0158

	IL_00b7:  ldloc.s 5
	IL_00b9:  ldc.i4.0 
	IL_00ba:  ldelem.ref 
	IL_00bb:  ldstr "MF"
	IL_00c0:  call bool string::op_Equality(string, string)
	IL_00c5:  brtrue IL_00dd

	IL_00ca:  ldloc.s 5
	IL_00cc:  ldc.i4.0 
	IL_00cd:  ldelem.ref 
	IL_00ce:  ldstr "MD"
	IL_00d3:  call bool string::op_Equality(string, string)
	IL_00d8:  brfalse IL_012c

	IL_00dd:  ldloc.s 5
	IL_00df:  ldlen 
	IL_00e0:  conv.i4 
	IL_00e1:  ldc.i4.3 
	IL_00e2:  blt IL_012c

	IL_00e7:  ldloc.1 
	IL_00e8:  brfalse IL_012c

	IL_00ed:  ldloc.1 
	IL_00ee:  newobj instance void class SaryoTool.Move::'.ctor'()
	IL_00f3:  stloc.s 7
	IL_00f5:  ldloc.s 7
	IL_00f7:  ldloc.s 5
	IL_00f9:  ldc.i4.1 
	IL_00fa:  ldelem.ref 
	IL_00fb:  stfld string SaryoTool.Move::From
	IL_0100:  ldloc.s 7
	IL_0102:  ldloc.s 5
	IL_0104:  ldc.i4.2 
	IL_0105:  ldelem.ref 
	IL_0106:  stfld string SaryoTool.Move::To
	IL_010b:  ldloc.s 7
	IL_010d:  ldloc.s 5
	IL_010f:  ldc.i4.0 
	IL_0110:  ldelem.ref 
	IL_0111:  ldstr "MD"
	IL_0116:  call bool string::op_Equality(string, string)
	IL_011b:  stfld bool SaryoTool.Move::IsDir
	IL_0120:  ldloc.s 7
	IL_0122:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.Move>::Add(!0)
	IL_0127:  br IL_0158

	IL_012c:  ldloc.s 5
	IL_012e:  ldc.i4.0 
	IL_012f:  ldelem.ref 
	IL_0130:  ldstr "C"
	IL_0135:  call bool string::op_Equality(string, string)
	IL_013a:  brfalse IL_0158

	IL_013f:  ldloc.s 5
	IL_0141:  ldlen 
	IL_0142:  conv.i4 
	IL_0143:  ldc.i4.2 
	IL_0144:  blt IL_0158

	IL_0149:  ldloc.0 
	IL_014a:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Journal::CreatedDirs
	IL_014f:  ldloc.s 5
	IL_0151:  ldc.i4.1 
	IL_0152:  ldelem.ref 
	IL_0153:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_0158:  ldloc.s 4
	IL_015a:  ldc.i4.1 
	IL_015b:  add 
	IL_015c:  stloc.s 4
	IL_015e:  ldloc.s 4
	IL_0160:  ldloc.3 
	IL_0161:  ldlen 
	IL_0162:  conv.i4 
	IL_0163:  blt IL_0031

	IL_0168:  ldloc.0 
	IL_0169:  callvirt instance int32 class SaryoTool.Journal::get_MoveCount()
	IL_016e:  ldc.i4.0 
	IL_016f:  ble IL_017a

	IL_0174:  ldloc.0 
	IL_0175:  br IL_017b

	IL_017a:  ldnull 
	IL_017b:  ret 
    } // end of method Executor::LoadJournal

    // method line 54
    .method public static hidebysig 
           default void ClearJournal ()  cil managed 
    {
        // Method begins at RVA 0x4500
	// Code size 22 (0x16)
	.maxstack 1
	.try { // 0
	  IL_0000:  call string class SaryoTool.Executor::get_JournalPath()
	  IL_0005:  call void class [mscorlib]System.IO.File::Delete(string)
	  IL_000a:  leave IL_0015

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_000f:  pop 
	  IL_0010:  leave IL_0015

	} // end handler 0
	IL_0015:  ret 
    } // end of method Executor::ClearJournal

    // method line 55
    .method private static hidebysig 
           default bool '<Run>m__0' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x4534
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method Executor::<Run>m__0

    // method line 56
    .method private static hidebysig 
           default string '<Run>m__1' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x453f
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoTool.PlanItem::Src
	IL_0006:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_000b:  ret 
    } // end of method Executor::<Run>m__1

    // method line 57
    .method private static hidebysig 
           default int32 '<Run>m__2' (class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem> g)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x454c
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance !0 class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>::get_Key()
	IL_0006:  call int32 class SaryoTool.Util::Depth(string)
	IL_000b:  ret 
    } // end of method Executor::<Run>m__2

    // method line 58
    .method private static hidebysig 
           default string '<Run>m__3' (class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem> g)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x4559
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance !0 class [System.Core]System.Linq.IGrouping`2<string, class SaryoTool.PlanItem>::get_Key()
	IL_0006:  ret 
    } // end of method Executor::<Run>m__3

    // method line 59
    .method private static hidebysig 
           default class SaryoTool.Move '<Run>m__4' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x4564
	// Code size 44 (0x2c)
	.maxstack 2
	.locals init (
		class SaryoTool.Move	V_0)
	IL_0000:  newobj instance void class SaryoTool.Move::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld string SaryoTool.PlanItem::Src
	IL_000d:  stfld string SaryoTool.Move::From
	IL_0012:  ldloc.0 
	IL_0013:  ldarg.0 
	IL_0014:  ldfld string SaryoTool.PlanItem::Dst
	IL_0019:  stfld string SaryoTool.Move::To
	IL_001e:  ldloc.0 
	IL_001f:  ldarg.0 
	IL_0020:  ldfld bool SaryoTool.PlanItem::IsDir
	IL_0025:  stfld bool SaryoTool.Move::IsDir
	IL_002a:  ldloc.0 
	IL_002b:  ret 
    } // end of method Executor::<Run>m__4

    // method line 60
    .method private static hidebysig 
           default int32 '<Run>m__5' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x459c
	// Code size 19 (0x13)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SaryoTool.PlanItem::IsDir
	IL_0006:  brfalse IL_0011

	IL_000b:  ldc.i4.0 
	IL_000c:  br IL_0012

	IL_0011:  ldc.i4.1 
	IL_0012:  ret 
    } // end of method Executor::<Run>m__5

    // method line 61
    .method private static hidebysig 
           default int32 '<Run>m__6' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x45b0
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoTool.PlanItem::Dst
	IL_0006:  call int32 class SaryoTool.Util::Depth(string)
	IL_000b:  ret 
    } // end of method Executor::<Run>m__6

	.property string JournalPath ()
	{
		.get default string SaryoTool.Executor::get_JournalPath () 
	}
  .class nested private auto ansi sealed beforefieldinit '<Undo>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class SaryoTool.Move m

    // method line 221
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x45bd
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Undo>c__AnonStorey0::.ctor

    // method line 222
    .method assembly hidebysig 
           instance default bool '<>m__0' (class SaryoTool.Move o)  cil managed 
    {
        // Method begins at RVA 0x45c5
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld string SaryoTool.Move::To
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class SaryoTool.Move SaryoTool.Executor/'<Undo>c__AnonStorey0'::m
	IL_000c:  ldfld string SaryoTool.Move::From
	IL_0011:  ldc.i4.5 
	IL_0012:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	IL_0017:  ret 
    } // end of method <Undo>c__AnonStorey0::<>m__0

  } // end of class <Undo>c__AnonStorey0

  } // end of class SaryoTool.Executor
}

.namespace SaryoTool
{
  .class public auto ansi abstract sealed beforefieldinit TableReader
  	extends [mscorlib]System.Object
  {
    .field private static literal  string Ns = "http://schemas.openxmlformats.org/spreadsheetml/2006/main"
    .field  private static  class [mscorlib]System.Func`2<string[],bool> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string[],string[]> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,bool> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,string> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache4'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<char,bool> '<>f__mg$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache5'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache6'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<char,bool> '<>f__mg$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<char,bool> '<>f__mg$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache7'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cache8'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 62
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<string[]> Read (string path)  cil managed 
    {
        // Method begins at RVA 0x45e0
	// Code size 101 (0x65)
	.maxstack 2
	.locals init (
		string	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  callvirt instance string string::ToLowerInvariant()
	IL_000b:  stloc.0 
	IL_000c:  ldloc.0 
	IL_000d:  ldstr ".xls"
	IL_0012:  call bool string::op_Equality(string, string)
	IL_0017:  brfalse IL_0027

	IL_001c:  ldstr bytearray (
	08 c6 04 c8 20 00 d1 c5 40 c1 20 00 15 d6 dd c2  // .... ...@. .....
	28 00 2e 00 78 00 6c 00 73 00 29 00 40 c7 20 00  // (...x.l.s.).@. .
	7d c7 44 c7 20 00 18 c2 20 00 c6 c5 b5 c2 c8 b2  // }.D. ... .......
	e4 b2 2e 00 0a 00 d1 c5 40 c1 d0 c5 1c c1 20 00  // ........@..... .
	27 00 e4 b2 78 b9 20 00 74 c7 84 b9 3c c7 5c b8  // '...x. .t...<.\.
	20 00 00 c8 a5 c7 20 00 92 21 20 00 45 00 78 00  //  ..... ..! .E.x.
	63 00 65 00 6c 00 20 00 b5 d1 69 d5 20 00 38 bb  // c.e.l. ...i. .8.
	1c c1 28 00 2e 00 78 00 6c 00 73 00 78 00 29 00  // ..(...x.l.s.x.).
	27 00 5c b8 20 00 00 c8 a5 c7 58 d5 70 ac 98 b0  // '.\. .....X.p...
	2c 00 0a 00 5c d4 7c b9 20 00 f5 bc ac c0 5c d5  // ,...\.|. .....\.
	20 00 a4 b4 20 00 5b 00 99 bd ec c5 23 b1 30 ae  //  ... .[.....#.0.
	5d 00 7c b9 20 00 0c b2 ec b7 20 00 fc c8 38 c1  // ].|. ..... ...8.
	94 c6 2e 00 01 )                                 // .....
	
	IL_0021:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	IL_0026:  throw 
	IL_0027:  ldloc.0 
	IL_0028:  ldstr ".csv"
	IL_002d:  call bool string::op_Equality(string, string)
	IL_0032:  brtrue IL_0057

	IL_0037:  ldloc.0 
	IL_0038:  ldstr ".txt"
	IL_003d:  call bool string::op_Equality(string, string)
	IL_0042:  brtrue IL_0057

	IL_0047:  ldloc.0 
	IL_0048:  ldstr ".tsv"
	IL_004d:  call bool string::op_Equality(string, string)
	IL_0052:  brfalse IL_005e

	IL_0057:  ldarg.0 
	IL_0058:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::ReadText(string)
	IL_005d:  ret 
	IL_005e:  ldarg.0 
	IL_005f:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::ReadXlsx(string)
	IL_0064:  ret 
    } // end of method TableReader::Read

    // method line 63
    .method private static hidebysig 
           default unsigned int8[] ReadAllShared (string path)  cil managed 
    {
        // Method begins at RVA 0x4654
	// Code size 63 (0x3f)
	.maxstack 4
	.locals init (
		class [mscorlib]System.IO.FileStream	V_0,
		class [mscorlib]System.IO.MemoryStream	V_1,
		unsigned int8[]	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.3 
	IL_0002:  ldc.i4.1 
	IL_0003:  ldc.i4.7 
	IL_0004:  newobj instance void class [mscorlib]System.IO.FileStream::'.ctor'(string, valuetype [mscorlib]System.IO.FileMode, valuetype [mscorlib]System.IO.FileAccess, valuetype [mscorlib]System.IO.FileShare)
	IL_0009:  stloc.0 
	.try { // 1
	  IL_000a:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	  IL_000f:  stloc.1 
	  .try { // 0
	    IL_0010:  ldloc.0 
	    IL_0011:  ldloc.1 
	    IL_0012:  callvirt instance void class [mscorlib]System.IO.Stream::CopyTo(class [mscorlib]System.IO.Stream)
	    IL_0017:  ldloc.1 
	    IL_0018:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	    IL_001d:  stloc.2 
	    IL_001e:  leave IL_003d

	  } // end .try 0
	  finally  { // 0
	    IL_0023:  ldloc.1 
	    IL_0024:  brfalse IL_002f

	    IL_0029:  ldloc.1 
	    IL_002a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_002f:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_0030:  ldloc.0 
	  IL_0031:  brfalse IL_003c

	  IL_0036:  ldloc.0 
	  IL_0037:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_003c:  endfinally 
	} // end handler 1
	IL_003d:  ldloc.2 
	IL_003e:  ret 
    } // end of method TableReader::ReadAllShared

    // method line 64
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<string[]> ReadText (string path)  cil managed 
    {
        // Method begins at RVA 0x46bc
	// Code size 104 (0x68)
	.maxstack 5
	.locals init (
		unsigned int8[]	V_0,
		string	V_1,
		char	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  call unsigned int8[] class SaryoTool.TableReader::ReadAllShared(string)
	IL_0006:  stloc.0 
	.try { // 0
	  IL_0007:  ldc.i4.0 
	  IL_0008:  ldc.i4.1 
	  IL_0009:  newobj instance void class [mscorlib]System.Text.UTF8Encoding::'.ctor'(bool, bool)
	  IL_000e:  ldloc.0 
	  IL_000f:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	  IL_0014:  stloc.1 
	  IL_0015:  leave IL_0031

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_001a:  pop 
	  IL_001b:  ldc.i4 949
	  IL_0020:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::GetEncoding(int32)
	  IL_0025:  ldloc.0 
	  IL_0026:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	  IL_002b:  stloc.1 
	  IL_002c:  leave IL_0031

	} // end handler 0
	IL_0031:  ldloc.1 
	IL_0032:  ldc.i4.1 
	IL_0033:  newarr [mscorlib]System.Char
	IL_0038:  dup 
	IL_0039:  ldc.i4.0 
	IL_003a:  ldc.i4 65279
	IL_003f:  stelem.i2 
	IL_0040:  callvirt instance string string::TrimStart(char[])
	IL_0045:  stloc.1 
	IL_0046:  ldloc.1 
	IL_0047:  ldstr "\t"
	IL_004c:  callvirt instance bool string::Contains(string)
	IL_0051:  brfalse IL_005d

	IL_0056:  ldc.i4.s 0x09
	IL_0058:  br IL_005f

	IL_005d:  ldc.i4.s 0x2c
	IL_005f:  stloc.2 
	IL_0060:  ldloc.1 
	IL_0061:  ldloc.2 
	IL_0062:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::ParseDelimited(string, char)
	IL_0067:  ret 
    } // end of method TableReader::ReadText

    // method line 65
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<string[]> ParseDelimited (string text, char sep)  cil managed 
    {
        // Method begins at RVA 0x4740
	// Code size 401 (0x191)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string[]>	V_0,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_1,
		class [mscorlib]System.Text.StringBuilder	V_2,
		bool	V_3,
		int32	V_4,
		char	V_5)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_000b:  stloc.1 
	IL_000c:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	IL_0011:  stloc.2 
	IL_0012:  ldc.i4.0 
	IL_0013:  stloc.3 
	IL_0014:  ldc.i4.0 
	IL_0015:  stloc.s 4
	IL_0017:  br IL_0109

	IL_001c:  ldarg.0 
	IL_001d:  ldloc.s 4
	IL_001f:  callvirt instance char string::get_Chars(int32)
	IL_0024:  stloc.s 5
	IL_0026:  ldloc.3 
	IL_0027:  brfalse IL_007e

	IL_002c:  ldloc.s 5
	IL_002e:  ldc.i4.s 0x22
	IL_0030:  bne.un IL_0070

	IL_0035:  ldloc.s 4
	IL_0037:  ldc.i4.1 
	IL_0038:  add 
	IL_0039:  ldarg.0 
	IL_003a:  callvirt instance int32 string::get_Length()
	IL_003f:  bge IL_0069

	IL_0044:  ldarg.0 
	IL_0045:  ldloc.s 4
	IL_0047:  ldc.i4.1 
	IL_0048:  add 
	IL_0049:  callvirt instance char string::get_Chars(int32)
	IL_004e:  ldc.i4.s 0x22
	IL_0050:  bne.un IL_0069

	IL_0055:  ldloc.2 
	IL_0056:  ldc.i4.s 0x22
	IL_0058:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_005d:  pop 
	IL_005e:  ldloc.s 4
	IL_0060:  ldc.i4.1 
	IL_0061:  add 
	IL_0062:  stloc.s 4
	IL_0064:  br IL_006b

	IL_0069:  ldc.i4.0 
	IL_006a:  stloc.3 
	IL_006b:  br IL_0079

	IL_0070:  ldloc.2 
	IL_0071:  ldloc.s 5
	IL_0073:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_0078:  pop 
	IL_0079:  br IL_0103

	IL_007e:  ldloc.s 5
	IL_0080:  ldc.i4.s 0x22
	IL_0082:  bne.un IL_0099

	IL_0087:  ldloc.2 
	IL_0088:  callvirt instance int32 class [mscorlib]System.Text.StringBuilder::get_Length()
	IL_008d:  brtrue IL_0099

	IL_0092:  ldc.i4.1 
	IL_0093:  stloc.3 
	IL_0094:  br IL_0103

	IL_0099:  ldloc.s 5
	IL_009b:  ldarg.1 
	IL_009c:  bne.un IL_00b9

	IL_00a1:  ldloc.1 
	IL_00a2:  ldloc.2 
	IL_00a3:  callvirt instance string object::ToString()
	IL_00a8:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_00ad:  ldloc.2 
	IL_00ae:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Clear()
	IL_00b3:  pop 
	IL_00b4:  br IL_0103

	IL_00b9:  ldloc.s 5
	IL_00bb:  ldc.i4.s 0x0d
	IL_00bd:  bne.un IL_00c7

	IL_00c2:  br IL_0103

	IL_00c7:  ldloc.s 5
	IL_00c9:  ldc.i4.s 0x0a
	IL_00cb:  bne.un IL_00fa

	IL_00d0:  ldloc.1 
	IL_00d1:  ldloc.2 
	IL_00d2:  callvirt instance string object::ToString()
	IL_00d7:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_00dc:  ldloc.2 
	IL_00dd:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Clear()
	IL_00e2:  pop 
	IL_00e3:  ldloc.0 
	IL_00e4:  ldloc.1 
	IL_00e5:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<string>::ToArray()
	IL_00ea:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::Add(!0)
	IL_00ef:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_00f4:  stloc.1 
	IL_00f5:  br IL_0103

	IL_00fa:  ldloc.2 
	IL_00fb:  ldloc.s 5
	IL_00fd:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_0102:  pop 
	IL_0103:  ldloc.s 4
	IL_0105:  ldc.i4.1 
	IL_0106:  add 
	IL_0107:  stloc.s 4
	IL_0109:  ldloc.s 4
	IL_010b:  ldarg.0 
	IL_010c:  callvirt instance int32 string::get_Length()
	IL_0111:  blt IL_001c

	IL_0116:  ldloc.2 
	IL_0117:  callvirt instance int32 class [mscorlib]System.Text.StringBuilder::get_Length()
	IL_011c:  ldc.i4.0 
	IL_011d:  bgt IL_012e

	IL_0122:  ldloc.1 
	IL_0123:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0128:  ldc.i4.0 
	IL_0129:  ble IL_0146

	IL_012e:  ldloc.1 
	IL_012f:  ldloc.2 
	IL_0130:  callvirt instance string object::ToString()
	IL_0135:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_013a:  ldloc.0 
	IL_013b:  ldloc.1 
	IL_013c:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<string>::ToArray()
	IL_0141:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::Add(!0)
	IL_0146:  ldloc.0 
	IL_0147:  ldsfld class [mscorlib]System.Func`2<string[],bool> SaryoTool.TableReader::'<>f__am$cache0'
	IL_014c:  brtrue.s IL_015f

	IL_014e:  ldnull 
	IL_014f:  ldftn bool class SaryoTool.TableReader::'<ParseDelimited>m__0'(string[])
	IL_0155:  newobj instance void class [mscorlib]System.Func`2<string[], bool>::'.ctor'(object, native int)
	IL_015a:  stsfld class [mscorlib]System.Func`2<string[],bool> SaryoTool.TableReader::'<>f__am$cache0'
	IL_015f:  ldsfld class [mscorlib]System.Func`2<string[],bool> SaryoTool.TableReader::'<>f__am$cache0'
	IL_0164:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0169:  ldsfld class [mscorlib]System.Func`2<string[],string[]> SaryoTool.TableReader::'<>f__am$cache1'
	IL_016e:  brtrue.s IL_0181

	IL_0170:  ldnull 
	IL_0171:  ldftn string[] class SaryoTool.TableReader::'<ParseDelimited>m__1'(string[])
	IL_0177:  newobj instance void class [mscorlib]System.Func`2<string[], string[]>::'.ctor'(object, native int)
	IL_017c:  stsfld class [mscorlib]System.Func`2<string[],string[]> SaryoTool.TableReader::'<>f__am$cache1'
	IL_0181:  ldsfld class [mscorlib]System.Func`2<string[],string[]> SaryoTool.TableReader::'<>f__am$cache1'
	IL_0186:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string[], string[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_018b:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0190:  ret 
    } // end of method TableReader::ParseDelimited

    // method line 66
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<string[]> ReadXlsx (string path)  cil managed 
    {
        // Method begins at RVA 0x48e0
	// Code size 1047 (0x417)
	.maxstack 4
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		class [System.IO.Compression]System.IO.Compression.ZipArchive	V_1,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_2,
		class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry	V_3,
		class [System.Xml]System.Xml.XmlDocument	V_4,
		class [System.Xml]System.Xml.XmlNode	V_5,
		class [mscorlib]System.Collections.IEnumerator	V_6,
		class [mscorlib]System.Text.StringBuilder	V_7,
		class [mscorlib]System.IDisposable	V_8,
		string	V_9,
		class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry	V_10,
		class [System.Xml]System.Xml.XmlDocument	V_11,
		class [mscorlib]System.Collections.Generic.List`1<string[]>	V_12,
		class [System.Xml]System.Xml.XmlNode	V_13,
		class [mscorlib]System.Collections.IEnumerator	V_14,
		class [System]System.Collections.Generic.SortedDictionary`2<int32, string>	V_15,
		int32	V_16,
		class [System.Xml]System.Xml.XmlNode	V_17,
		class [mscorlib]System.Collections.IEnumerator	V_18,
		class [System.Xml]System.Xml.XmlAttribute	V_19,
		int32	V_20,
		string	V_21,
		string	V_22,
		class [mscorlib]System.Text.StringBuilder	V_23,
		class [System.Xml]System.Xml.XmlNode	V_24,
		class [System.Xml]System.Xml.XmlNode	V_25,
		class [mscorlib]System.Collections.IEnumerator	V_26,
		class [mscorlib]System.IDisposable	V_27,
		int32	V_28,
		class [mscorlib]System.IDisposable	V_29,
		int32	V_30,
		string[]	V_31,
		int32	V_32,
		class [mscorlib]System.IDisposable	V_33,
		class [mscorlib]System.Collections.Generic.List`1<string[]>	V_34)
	IL_0000:  ldarg.0 
	IL_0001:  call unsigned int8[] class SaryoTool.TableReader::ReadAllShared(string)
	IL_0006:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[])
	IL_000b:  stloc.0 
	.try { // 5
	  IL_000c:  ldloc.0 
	  IL_000d:  ldc.i4.0 
	  IL_000e:  newobj instance void class [System.IO.Compression]System.IO.Compression.ZipArchive::'.ctor'(class [mscorlib]System.IO.Stream, valuetype [System.IO.Compression]System.IO.Compression.ZipArchiveMode)
	  IL_0013:  stloc.1 
	  .try { // 4
	    IL_0014:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	    IL_0019:  stloc.2 
	    IL_001a:  ldloc.1 
	    IL_001b:  ldstr "xl/sharedStrings.xml"
	    IL_0020:  callvirt instance class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry class [System.IO.Compression]System.IO.Compression.ZipArchive::GetEntry(string)
	    IL_0025:  stloc.3 
	    IL_0026:  ldloc.3 
	    IL_0027:  brfalse IL_00a4

	    IL_002c:  ldloc.3 
	    IL_002d:  call class [System.Xml]System.Xml.XmlDocument class SaryoTool.TableReader::Load(class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry)
	    IL_0032:  stloc.s 4
	    IL_0034:  ldloc.s 4
	    IL_0036:  ldstr "si"
	    IL_003b:  ldstr "http://schemas.openxmlformats.org/spreadsheetml/2006/main"
	    IL_0040:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlDocument::GetElementsByTagName(string, string)
	    IL_0045:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNodeList::GetEnumerator()
	    IL_004a:  stloc.s 6
	    .try { // 0
	      IL_004c:  br IL_007c

	      IL_0051:  ldloc.s 6
	      IL_0053:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	      IL_0058:  castclass [System.Xml]System.Xml.XmlNode
	      IL_005d:  stloc.s 5
	      IL_005f:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	      IL_0064:  stloc.s 7
	      IL_0066:  ldloc.s 5
	      IL_0068:  ldloc.s 7
	      IL_006a:  call void class SaryoTool.TableReader::CollectText(class [System.Xml]System.Xml.XmlNode, class [mscorlib]System.Text.StringBuilder)
	      IL_006f:  ldloc.2 
	      IL_0070:  ldloc.s 7
	      IL_0072:  callvirt instance string object::ToString()
	      IL_0077:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	      IL_007c:  ldloc.s 6
	      IL_007e:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	      IL_0083:  brtrue IL_0051

	      IL_0088:  leave IL_00a4

	    } // end .try 0
	    finally  { // 0
	      IL_008d:  ldloc.s 6
	      IL_008f:  isinst [mscorlib]System.IDisposable
	      IL_0094:  dup 
	      IL_0095:  stloc.s 8
	      IL_0097:  brfalse IL_00a3

	      IL_009c:  ldloc.s 8
	      IL_009e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_00a3:  endfinally 
	    } // end handler 0
	    IL_00a4:  ldloc.1 
	    IL_00a5:  call string class SaryoTool.TableReader::FirstSheetPath(class [System.IO.Compression]System.IO.Compression.ZipArchive)
	    IL_00aa:  stloc.s 9
	    IL_00ac:  ldloc.1 
	    IL_00ad:  ldloc.s 9
	    IL_00af:  callvirt instance class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry class [System.IO.Compression]System.IO.Compression.ZipArchive::GetEntry(string)
	    IL_00b4:  dup 
	    IL_00b5:  brtrue IL_010f

	    IL_00ba:  pop 
	    IL_00bb:  ldloc.1 
	    IL_00bc:  callvirt instance class [mscorlib]System.Collections.ObjectModel.ReadOnlyCollection`1<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry> class [System.IO.Compression]System.IO.Compression.ZipArchive::get_Entries()
	    IL_00c1:  ldsfld class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,bool> SaryoTool.TableReader::'<>f__am$cache2'
	    IL_00c6:  brtrue.s IL_00d9

	    IL_00c8:  ldnull 
	    IL_00c9:  ldftn bool class SaryoTool.TableReader::'<ReadXlsx>m__2'(class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry)
	    IL_00cf:  newobj instance void class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry, bool>::'.ctor'(object, native int)
	    IL_00d4:  stsfld class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,bool> SaryoTool.TableReader::'<>f__am$cache2'
	    IL_00d9:  ldsfld class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,bool> SaryoTool.TableReader::'<>f__am$cache2'
	    IL_00de:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	    IL_00e3:  ldsfld class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,string> SaryoTool.TableReader::'<>f__am$cache3'
	    IL_00e8:  brtrue.s IL_00fb

	    IL_00ea:  ldnull 
	    IL_00eb:  ldftn string class SaryoTool.TableReader::'<ReadXlsx>m__3'(class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry)
	    IL_00f1:  newobj instance void class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry, string>::'.ctor'(object, native int)
	    IL_00f6:  stsfld class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,string> SaryoTool.TableReader::'<>f__am$cache3'
	    IL_00fb:  ldsfld class [mscorlib]System.Func`2<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry,string> SaryoTool.TableReader::'<>f__am$cache3'
	    IL_0100:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	    IL_0105:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	    IL_010a:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	    IL_010f:  stloc.s 10
	    IL_0111:  ldloc.s 10
	    IL_0113:  brtrue IL_0123

	    IL_0118:  ldstr bytearray (
	d1 c5 40 c1 20 00 0c d3 7c c7 d0 c5 1c c1 20 00  // ..@. ...|..... .
	dc c2 b8 d2 7c b9 20 00 3e cc c0 c9 20 00 bb ba  // ....|. .>... ...
	88 d5 b5 c2 c8 b2 e4 b2 2e 00 01 )               // ...........
	
	    IL_011d:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	    IL_0122:  throw 
	    IL_0123:  ldloc.s 10
	    IL_0125:  call class [System.Xml]System.Xml.XmlDocument class SaryoTool.TableReader::Load(class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry)
	    IL_012a:  stloc.s 11
	    IL_012c:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::'.ctor'()
	    IL_0131:  stloc.s 12
	    IL_0133:  ldloc.s 11
	    IL_0135:  ldstr "row"
	    IL_013a:  ldstr "http://schemas.openxmlformats.org/spreadsheetml/2006/main"
	    IL_013f:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlDocument::GetElementsByTagName(string, string)
	    IL_0144:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNodeList::GetEnumerator()
	    IL_0149:  stloc.s 14
	    .try { // 3
	      IL_014b:  br IL_03c9

	      IL_0150:  ldloc.s 14
	      IL_0152:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	      IL_0157:  castclass [System.Xml]System.Xml.XmlNode
	      IL_015c:  stloc.s 13
	      IL_015e:  newobj instance void class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::'.ctor'()
	      IL_0163:  stloc.s 15
	      IL_0165:  ldc.i4.0 
	      IL_0166:  stloc.s 16
	      IL_0168:  ldloc.s 13
	      IL_016a:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlNode::get_ChildNodes()
	      IL_016f:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNodeList::GetEnumerator()
	      IL_0174:  stloc.s 18
	      .try { // 2
	        IL_0176:  br IL_0303

	        IL_017b:  ldloc.s 18
	        IL_017d:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	        IL_0182:  castclass [System.Xml]System.Xml.XmlNode
	        IL_0187:  stloc.s 17
	        IL_0189:  ldloc.s 17
	        IL_018b:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_LocalName()
	        IL_0190:  ldstr "c"
	        IL_0195:  call bool string::op_Inequality(string, string)
	        IL_019a:  brfalse IL_01a4

	        IL_019f:  leave IL_0303

	        IL_01a4:  ldloc.s 17
	        IL_01a6:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	        IL_01ab:  ldstr "r"
	        IL_01b0:  callvirt instance class [System.Xml]System.Xml.XmlAttribute class [System.Xml]System.Xml.XmlAttributeCollection::get_ItemOf(string)
	        IL_01b5:  stloc.s 19
	        IL_01b7:  ldloc.s 19
	        IL_01b9:  brfalse IL_01cf

	        IL_01be:  ldloc.s 19
	        IL_01c0:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_Value()
	        IL_01c5:  call int32 class SaryoTool.TableReader::ColIndex(string)
	        IL_01ca:  br IL_01d1

	        IL_01cf:  ldloc.s 16
	        IL_01d1:  stloc.s 20
	        IL_01d3:  ldloc.s 20
	        IL_01d5:  ldc.i4.1 
	        IL_01d6:  add 
	        IL_01d7:  stloc.s 16
	        IL_01d9:  ldloc.s 17
	        IL_01db:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	        IL_01e0:  ldstr "t"
	        IL_01e5:  callvirt instance class [System.Xml]System.Xml.XmlAttribute class [System.Xml]System.Xml.XmlAttributeCollection::get_ItemOf(string)
	        IL_01ea:  brfalse IL_020a

	        IL_01ef:  ldloc.s 17
	        IL_01f1:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	        IL_01f6:  ldstr "t"
	        IL_01fb:  callvirt instance class [System.Xml]System.Xml.XmlAttribute class [System.Xml]System.Xml.XmlAttributeCollection::get_ItemOf(string)
	        IL_0200:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_Value()
	        IL_0205:  br IL_020f

	        IL_020a:  ldsfld string [mscorlib]System.String::Empty
	        IL_020f:  stloc.s 21
	        IL_0211:  ldsfld string [mscorlib]System.String::Empty
	        IL_0216:  stloc.s 22
	        IL_0218:  ldloc.s 21
	        IL_021a:  ldstr "inlineStr"
	        IL_021f:  call bool string::op_Equality(string, string)
	        IL_0224:  brfalse IL_0247

	        IL_0229:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	        IL_022e:  stloc.s 23
	        IL_0230:  ldloc.s 17
	        IL_0232:  ldloc.s 23
	        IL_0234:  call void class SaryoTool.TableReader::CollectText(class [System.Xml]System.Xml.XmlNode, class [mscorlib]System.Text.StringBuilder)
	        IL_0239:  ldloc.s 23
	        IL_023b:  callvirt instance string object::ToString()
	        IL_0240:  stloc.s 22
	        IL_0242:  br IL_02f3

	        IL_0247:  ldnull 
	        IL_0248:  stloc.s 24
	        IL_024a:  ldloc.s 17
	        IL_024c:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlNode::get_ChildNodes()
	        IL_0251:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNodeList::GetEnumerator()
	        IL_0256:  stloc.s 26
	        .try { // 1
	          IL_0258:  br IL_0285

	          IL_025d:  ldloc.s 26
	          IL_025f:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	          IL_0264:  castclass [System.Xml]System.Xml.XmlNode
	          IL_0269:  stloc.s 25
	          IL_026b:  ldloc.s 25
	          IL_026d:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_LocalName()
	          IL_0272:  ldstr "v"
	          IL_0277:  call bool string::op_Equality(string, string)
	          IL_027c:  brfalse IL_0285

	          IL_0281:  ldloc.s 25
	          IL_0283:  stloc.s 24
	          IL_0285:  ldloc.s 26
	          IL_0287:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	          IL_028c:  brtrue IL_025d

	          IL_0291:  leave IL_02ad

	        } // end .try 1
	        finally  { // 1
	          IL_0296:  ldloc.s 26
	          IL_0298:  isinst [mscorlib]System.IDisposable
	          IL_029d:  dup 
	          IL_029e:  stloc.s 27
	          IL_02a0:  brfalse IL_02ac

	          IL_02a5:  ldloc.s 27
	          IL_02a7:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	          IL_02ac:  endfinally 
	        } // end handler 1
	        IL_02ad:  ldloc.s 24
	        IL_02af:  brfalse IL_02f3

	        IL_02b4:  ldloc.s 24
	        IL_02b6:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_InnerText()
	        IL_02bb:  stloc.s 22
	        IL_02bd:  ldloc.s 21
	        IL_02bf:  ldstr "s"
	        IL_02c4:  call bool string::op_Equality(string, string)
	        IL_02c9:  brfalse IL_02f3

	        IL_02ce:  ldloc.s 22
	        IL_02d0:  ldloca.s 28
	        IL_02d2:  call bool int32::TryParse(string, [out] int32&)
	        IL_02d7:  brfalse IL_02f3

	        IL_02dc:  ldloc.s 28
	        IL_02de:  ldloc.2 
	        IL_02df:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	        IL_02e4:  bge IL_02f3

	        IL_02e9:  ldloc.2 
	        IL_02ea:  ldloc.s 28
	        IL_02ec:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<string>::get_Item(int32)
	        IL_02f1:  stloc.s 22
	        IL_02f3:  ldloc.s 15
	        IL_02f5:  ldloc.s 20
	        IL_02f7:  ldloc.s 22
	        IL_02f9:  callvirt instance string string::Trim()
	        IL_02fe:  callvirt instance void class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::set_Item(!0, !1)
	        IL_0303:  ldloc.s 18
	        IL_0305:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	        IL_030a:  brtrue IL_017b

	        IL_030f:  leave IL_032b

	      } // end .try 2
	      finally  { // 2
	        IL_0314:  ldloc.s 18
	        IL_0316:  isinst [mscorlib]System.IDisposable
	        IL_031b:  dup 
	        IL_031c:  stloc.s 29
	        IL_031e:  brfalse IL_032a

	        IL_0323:  ldloc.s 29
	        IL_0325:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	        IL_032a:  endfinally 
	      } // end handler 2
	      IL_032b:  ldloc.s 15
	      IL_032d:  callvirt instance int32 class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::get_Count()
	      IL_0332:  brfalse IL_0365

	      IL_0337:  ldloc.s 15
	      IL_0339:  callvirt instance class [System]System.Collections.Generic.SortedDictionary`2/ValueCollection<!0,!1> class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::get_Values()
	      IL_033e:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache4'
	      IL_0343:  brtrue.s IL_0356

	      IL_0345:  ldnull 
	      IL_0346:  ldftn bool class SaryoTool.TableReader::'<ReadXlsx>m__4'(string)
	      IL_034c:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	      IL_0351:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache4'
	      IL_0356:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache4'
	      IL_035b:  call bool class [System.Core]System.Linq.Enumerable::All<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	      IL_0360:  brfalse IL_036a

	      IL_0365:  leave IL_03c9

	      IL_036a:  ldloc.s 15
	      IL_036c:  callvirt instance class [System]System.Collections.Generic.SortedDictionary`2/KeyCollection<!0,!1> class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::get_Keys()
	      IL_0371:  call int32 class [System.Core]System.Linq.Enumerable::Max(class [mscorlib]System.Collections.Generic.IEnumerable`1<int32>)
	      IL_0376:  stloc.s 30
	      IL_0378:  ldloc.s 30
	      IL_037a:  ldc.i4.1 
	      IL_037b:  add 
	      IL_037c:  newarr [mscorlib]System.String
	      IL_0381:  stloc.s 31
	      IL_0383:  ldc.i4.0 
	      IL_0384:  stloc.s 32
	      IL_0386:  br IL_03b7

	      IL_038b:  ldloc.s 31
	      IL_038d:  ldloc.s 32
	      IL_038f:  ldloc.s 15
	      IL_0391:  ldloc.s 32
	      IL_0393:  callvirt instance bool class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::ContainsKey(!0)
	      IL_0398:  brfalse IL_03ab

	      IL_039d:  ldloc.s 15
	      IL_039f:  ldloc.s 32
	      IL_03a1:  callvirt instance !1 class [System]System.Collections.Generic.SortedDictionary`2<int32, string>::get_Item(!0)
	      IL_03a6:  br IL_03b0

	      IL_03ab:  ldsfld string [mscorlib]System.String::Empty
	      IL_03b0:  stelem.ref 
	      IL_03b1:  ldloc.s 32
	      IL_03b3:  ldc.i4.1 
	      IL_03b4:  add 
	      IL_03b5:  stloc.s 32
	      IL_03b7:  ldloc.s 32
	      IL_03b9:  ldloc.s 30
	      IL_03bb:  ble IL_038b

	      IL_03c0:  ldloc.s 12
	      IL_03c2:  ldloc.s 31
	      IL_03c4:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::Add(!0)
	      IL_03c9:  ldloc.s 14
	      IL_03cb:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	      IL_03d0:  brtrue IL_0150

	      IL_03d5:  leave IL_03f1

	    } // end .try 3
	    finally  { // 3
	      IL_03da:  ldloc.s 14
	      IL_03dc:  isinst [mscorlib]System.IDisposable
	      IL_03e1:  dup 
	      IL_03e2:  stloc.s 33
	      IL_03e4:  brfalse IL_03f0

	      IL_03e9:  ldloc.s 33
	      IL_03eb:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_03f0:  endfinally 
	    } // end handler 3
	    IL_03f1:  ldloc.s 12
	    IL_03f3:  stloc.s 34
	    IL_03f5:  leave IL_0414

	  } // end .try 4
	  finally  { // 4
	    IL_03fa:  ldloc.1 
	    IL_03fb:  brfalse IL_0406

	    IL_0400:  ldloc.1 
	    IL_0401:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0406:  endfinally 
	  } // end handler 4
	} // end .try 5
	finally  { // 5
	  IL_0407:  ldloc.0 
	  IL_0408:  brfalse IL_0413

	  IL_040d:  ldloc.0 
	  IL_040e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0413:  endfinally 
	} // end handler 5
	IL_0414:  ldloc.s 34
	IL_0416:  ret 
    } // end of method TableReader::ReadXlsx

    // method line 67
    .method private static hidebysig 
           default class [System.Xml]System.Xml.XmlDocument Load (class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry e)  cil managed 
    {
        // Method begins at RVA 0x4d98
	// Code size 49 (0x31)
	.maxstack 2
	.locals init (
		class [System.Xml]System.Xml.XmlDocument	V_0,
		class [System.Xml]System.Xml.XmlDocument	V_1,
		class [mscorlib]System.IO.Stream	V_2)
	IL_0000:  newobj instance void class [System.Xml]System.Xml.XmlDocument::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldnull 
	IL_0008:  callvirt instance void class [System.Xml]System.Xml.XmlDocument::set_XmlResolver(class [System.Xml]System.Xml.XmlResolver)
	IL_000d:  ldloc.1 
	IL_000e:  stloc.0 
	IL_000f:  ldarg.0 
	IL_0010:  callvirt instance class [mscorlib]System.IO.Stream class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry::Open()
	IL_0015:  stloc.2 
	.try { // 0
	  IL_0016:  ldloc.0 
	  IL_0017:  ldloc.2 
	  IL_0018:  callvirt instance void class [System.Xml]System.Xml.XmlDocument::Load(class [mscorlib]System.IO.Stream)
	  IL_001d:  leave IL_002f

	} // end .try 0
	finally  { // 0
	  IL_0022:  ldloc.2 
	  IL_0023:  brfalse IL_002e

	  IL_0028:  ldloc.2 
	  IL_0029:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_002e:  endfinally 
	} // end handler 0
	IL_002f:  ldloc.0 
	IL_0030:  ret 
    } // end of method TableReader::Load

    // method line 68
    .method private static hidebysig 
           default void CollectText (class [System.Xml]System.Xml.XmlNode n, class [mscorlib]System.Text.StringBuilder sb)  cil managed 
    {
        // Method begins at RVA 0x4de8
	// Code size 170 (0xaa)
	.maxstack 2
	.locals init (
		class [System.Xml]System.Xml.XmlNode	V_0,
		class [mscorlib]System.Collections.IEnumerator	V_1,
		class [mscorlib]System.IDisposable	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlNode::get_ChildNodes()
	IL_0006:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNodeList::GetEnumerator()
	IL_000b:  stloc.1 
	.try { // 0
	  IL_000c:  br IL_0085

	  IL_0011:  ldloc.1 
	  IL_0012:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_0017:  castclass [System.Xml]System.Xml.XmlNode
	  IL_001c:  stloc.0 
	  IL_001d:  ldloc.0 
	  IL_001e:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_LocalName()
	  IL_0023:  ldstr "rPh"
	  IL_0028:  call bool string::op_Equality(string, string)
	  IL_002d:  brtrue IL_0047

	  IL_0032:  ldloc.0 
	  IL_0033:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_LocalName()
	  IL_0038:  ldstr "phoneticPr"
	  IL_003d:  call bool string::op_Equality(string, string)
	  IL_0042:  brfalse IL_004c

	  IL_0047:  leave IL_0085

	  IL_004c:  ldloc.0 
	  IL_004d:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_LocalName()
	  IL_0052:  ldstr "t"
	  IL_0057:  call bool string::op_Equality(string, string)
	  IL_005c:  brfalse IL_0073

	  IL_0061:  ldarg.1 
	  IL_0062:  ldloc.0 
	  IL_0063:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_InnerText()
	  IL_0068:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	  IL_006d:  pop 
	  IL_006e:  br IL_0085

	  IL_0073:  ldloc.0 
	  IL_0074:  callvirt instance bool class [System.Xml]System.Xml.XmlNode::get_HasChildNodes()
	  IL_0079:  brfalse IL_0085

	  IL_007e:  ldloc.0 
	  IL_007f:  ldarg.1 
	  IL_0080:  call void class SaryoTool.TableReader::CollectText(class [System.Xml]System.Xml.XmlNode, class [mscorlib]System.Text.StringBuilder)
	  IL_0085:  ldloc.1 
	  IL_0086:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_008b:  brtrue IL_0011

	  IL_0090:  leave IL_00a9

	} // end .try 0
	finally  { // 0
	  IL_0095:  ldloc.1 
	  IL_0096:  isinst [mscorlib]System.IDisposable
	  IL_009b:  dup 
	  IL_009c:  stloc.2 
	  IL_009d:  brfalse IL_00a8

	  IL_00a2:  ldloc.2 
	  IL_00a3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00a8:  endfinally 
	} // end handler 0
	IL_00a9:  ret 
    } // end of method TableReader::CollectText

    // method line 69
    .method private static hidebysig 
           default string FirstSheetPath (class [System.IO.Compression]System.IO.Compression.ZipArchive zip)  cil managed 
    {
        // Method begins at RVA 0x4eb0
	// Code size 431 (0x1af)
	.maxstack 5
	.locals init (
		class [System.Xml]System.Xml.XmlDocument	V_0,
		class [System.Xml]System.Xml.XmlNode	V_1,
		string	V_2,
		string	V_3,
		class [System.Xml]System.Xml.XmlAttribute	V_4,
		class [mscorlib]System.Collections.IEnumerator	V_5,
		class [mscorlib]System.IDisposable	V_6,
		class [System.Xml]System.Xml.XmlDocument	V_7,
		class [System.Xml]System.Xml.XmlNode	V_8,
		class [mscorlib]System.Collections.IEnumerator	V_9,
		string	V_10,
		class [mscorlib]System.IDisposable	V_11)
	.try { // 2
	  IL_0000:  ldarg.0 
	  IL_0001:  ldstr "xl/workbook.xml"
	  IL_0006:  callvirt instance class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry class [System.IO.Compression]System.IO.Compression.ZipArchive::GetEntry(string)
	  IL_000b:  call class [System.Xml]System.Xml.XmlDocument class SaryoTool.TableReader::Load(class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry)
	  IL_0010:  stloc.0 
	  IL_0011:  ldloc.0 
	  IL_0012:  ldstr "sheet"
	  IL_0017:  ldstr "http://schemas.openxmlformats.org/spreadsheetml/2006/main"
	  IL_001c:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlDocument::GetElementsByTagName(string, string)
	  IL_0021:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Cast<class [System.Xml]System.Xml.XmlNode> (class [mscorlib]System.Collections.IEnumerable)
	  IL_0026:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<class [System.Xml]System.Xml.XmlNode> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_002b:  stloc.1 
	  IL_002c:  ldloc.1 
	  IL_002d:  brtrue IL_003d

	  IL_0032:  ldsfld string [mscorlib]System.String::Empty
	  IL_0037:  stloc.2 
	  IL_0038:  leave IL_01ad

	  IL_003d:  ldnull 
	  IL_003e:  stloc.3 
	  IL_003f:  ldloc.1 
	  IL_0040:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	  IL_0045:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNamedNodeMap::GetEnumerator()
	  IL_004a:  stloc.s 5
	  .try { // 0
	    IL_004c:  br IL_007d

	    IL_0051:  ldloc.s 5
	    IL_0053:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	    IL_0058:  castclass [System.Xml]System.Xml.XmlAttribute
	    IL_005d:  stloc.s 4
	    IL_005f:  ldloc.s 4
	    IL_0061:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_LocalName()
	    IL_0066:  ldstr "id"
	    IL_006b:  call bool string::op_Equality(string, string)
	    IL_0070:  brfalse IL_007d

	    IL_0075:  ldloc.s 4
	    IL_0077:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_Value()
	    IL_007c:  stloc.3 
	    IL_007d:  ldloc.s 5
	    IL_007f:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	    IL_0084:  brtrue IL_0051

	    IL_0089:  leave IL_00a5

	  } // end .try 0
	  finally  { // 0
	    IL_008e:  ldloc.s 5
	    IL_0090:  isinst [mscorlib]System.IDisposable
	    IL_0095:  dup 
	    IL_0096:  stloc.s 6
	    IL_0098:  brfalse IL_00a4

	    IL_009d:  ldloc.s 6
	    IL_009f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00a4:  endfinally 
	  } // end handler 0
	  IL_00a5:  ldarg.0 
	  IL_00a6:  ldstr "xl/_rels/workbook.xml.rels"
	  IL_00ab:  callvirt instance class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry class [System.IO.Compression]System.IO.Compression.ZipArchive::GetEntry(string)
	  IL_00b0:  call class [System.Xml]System.Xml.XmlDocument class SaryoTool.TableReader::Load(class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry)
	  IL_00b5:  stloc.s 7
	  IL_00b7:  ldloc.s 7
	  IL_00b9:  ldstr "Relationship"
	  IL_00be:  ldstr "http://schemas.openxmlformats.org/package/2006/relationships"
	  IL_00c3:  callvirt instance class [System.Xml]System.Xml.XmlNodeList class [System.Xml]System.Xml.XmlDocument::GetElementsByTagName(string, string)
	  IL_00c8:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Xml]System.Xml.XmlNodeList::GetEnumerator()
	  IL_00cd:  stloc.s 9
	  .try { // 1
	    IL_00cf:  br IL_0174

	    IL_00d4:  ldloc.s 9
	    IL_00d6:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	    IL_00db:  castclass [System.Xml]System.Xml.XmlNode
	    IL_00e0:  stloc.s 8
	    IL_00e2:  ldloc.s 8
	    IL_00e4:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	    IL_00e9:  ldstr "Id"
	    IL_00ee:  callvirt instance class [System.Xml]System.Xml.XmlAttribute class [System.Xml]System.Xml.XmlAttributeCollection::get_ItemOf(string)
	    IL_00f3:  brfalse IL_0174

	    IL_00f8:  ldloc.s 8
	    IL_00fa:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	    IL_00ff:  ldstr "Id"
	    IL_0104:  callvirt instance class [System.Xml]System.Xml.XmlAttribute class [System.Xml]System.Xml.XmlAttributeCollection::get_ItemOf(string)
	    IL_0109:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_Value()
	    IL_010e:  ldloc.3 
	    IL_010f:  call bool string::op_Equality(string, string)
	    IL_0114:  brfalse IL_0174

	    IL_0119:  ldloc.s 8
	    IL_011b:  callvirt instance class [System.Xml]System.Xml.XmlAttributeCollection class [System.Xml]System.Xml.XmlNode::get_Attributes()
	    IL_0120:  ldstr "Target"
	    IL_0125:  callvirt instance class [System.Xml]System.Xml.XmlAttribute class [System.Xml]System.Xml.XmlAttributeCollection::get_ItemOf(string)
	    IL_012a:  callvirt instance string class [System.Xml]System.Xml.XmlNode::get_Value()
	    IL_012f:  ldc.i4.s 0x5c
	    IL_0131:  ldc.i4.s 0x2f
	    IL_0133:  callvirt instance string string::Replace(char, char)
	    IL_0138:  stloc.s 10
	    IL_013a:  ldloc.s 10
	    IL_013c:  ldstr "/"
	    IL_0141:  callvirt instance bool string::StartsWith(string)
	    IL_0146:  brfalse IL_0162

	    IL_014b:  ldloc.s 10
	    IL_014d:  ldc.i4.1 
	    IL_014e:  newarr [mscorlib]System.Char
	    IL_0153:  dup 
	    IL_0154:  ldc.i4.0 
	    IL_0155:  ldc.i4.s 0x2f
	    IL_0157:  stelem.i2 
	    IL_0158:  callvirt instance string string::TrimStart(char[])
	    IL_015d:  br IL_016e

	    IL_0162:  ldstr "xl/"
	    IL_0167:  ldloc.s 10
	    IL_0169:  call string string::Concat(string, string)
	    IL_016e:  stloc.2 
	    IL_016f:  leave IL_01ad

	    IL_0174:  ldloc.s 9
	    IL_0176:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	    IL_017b:  brtrue IL_00d4

	    IL_0180:  leave IL_019c

	  } // end .try 1
	  finally  { // 1
	    IL_0185:  ldloc.s 9
	    IL_0187:  isinst [mscorlib]System.IDisposable
	    IL_018c:  dup 
	    IL_018d:  stloc.s 11
	    IL_018f:  brfalse IL_019b

	    IL_0194:  ldloc.s 11
	    IL_0196:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_019b:  endfinally 
	  } // end handler 1
	  IL_019c:  leave IL_01a7

	} // end .try 2
	catch class [mscorlib]System.Object { // 2
	  IL_01a1:  pop 
	  IL_01a2:  leave IL_01a7

	} // end handler 2
	IL_01a7:  ldsfld string [mscorlib]System.String::Empty
	IL_01ac:  ret 
	IL_01ad:  ldloc.2 
	IL_01ae:  ret 
    } // end of method TableReader::FirstSheetPath

    // method line 70
    .method private static hidebysig 
           default int32 ColIndex (string cellRef)  cil managed 
    {
        // Method begins at RVA 0x50b8
	// Code size 116 (0x74)
	.maxstack 3
	.locals init (
		int32	V_0,
		char	V_1,
		string	V_2,
		int32	V_3)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  ldarg.0 
	IL_0003:  stloc.2 
	IL_0004:  ldc.i4.0 
	IL_0005:  stloc.3 
	IL_0006:  br IL_005e

	IL_000b:  ldloc.2 
	IL_000c:  ldloc.3 
	IL_000d:  callvirt instance char string::get_Chars(int32)
	IL_0012:  stloc.1 
	IL_0013:  ldloc.1 
	IL_0014:  ldc.i4.s 0x41
	IL_0016:  blt IL_0034

	IL_001b:  ldloc.1 
	IL_001c:  ldc.i4.s 0x5a
	IL_001e:  bgt IL_0034

	IL_0023:  ldloc.0 
	IL_0024:  ldc.i4.s 0x1a
	IL_0026:  mul 
	IL_0027:  ldloc.1 
	IL_0028:  ldc.i4.s 0x41
	IL_002a:  sub 
	IL_002b:  ldc.i4.1 
	IL_002c:  add 
	IL_002d:  add 
	IL_002e:  stloc.0 
	IL_002f:  br IL_005a

	IL_0034:  ldloc.1 
	IL_0035:  ldc.i4.s 0x61
	IL_0037:  blt IL_0055

	IL_003c:  ldloc.1 
	IL_003d:  ldc.i4.s 0x7a
	IL_003f:  bgt IL_0055

	IL_0044:  ldloc.0 
	IL_0045:  ldc.i4.s 0x1a
	IL_0047:  mul 
	IL_0048:  ldloc.1 
	IL_0049:  ldc.i4.s 0x61
	IL_004b:  sub 
	IL_004c:  ldc.i4.1 
	IL_004d:  add 
	IL_004e:  add 
	IL_004f:  stloc.0 
	IL_0050:  br IL_005a

	IL_0055:  br IL_006a

	IL_005a:  ldloc.3 
	IL_005b:  ldc.i4.1 
	IL_005c:  add 
	IL_005d:  stloc.3 
	IL_005e:  ldloc.3 
	IL_005f:  ldloc.2 
	IL_0060:  callvirt instance int32 string::get_Length()
	IL_0065:  blt IL_000b

	IL_006a:  ldc.i4.0 
	IL_006b:  ldloc.0 
	IL_006c:  ldc.i4.1 
	IL_006d:  sub 
	IL_006e:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0073:  ret 
    } // end of method TableReader::ColIndex

    // method line 71
    .method public static hidebysig 
           default bool LooksLikeHeader (string[] row)  cil managed 
    {
        // Method begins at RVA 0x5138
	// Code size 90 (0x5a)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache5'
	IL_0006:  brtrue.s IL_0019

	IL_0008:  ldnull 
	IL_0009:  ldftn bool class SaryoTool.TableReader::'<LooksLikeHeader>m__5'(string)
	IL_000f:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0014:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache5'
	IL_0019:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache5'
	IL_001e:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0023:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0028:  stloc.0 
	IL_0029:  ldloc.0 
	IL_002a:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_002f:  brtrue IL_0036

	IL_0034:  ldc.i4.0 
	IL_0035:  ret 
	IL_0036:  ldloc.0 
	IL_0037:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache6'
	IL_003c:  brtrue.s IL_004f

	IL_003e:  ldnull 
	IL_003f:  ldftn bool class SaryoTool.TableReader::'<LooksLikeHeader>m__6'(string)
	IL_0045:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_004a:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache6'
	IL_004f:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache6'
	IL_0054:  call bool class [System.Core]System.Linq.Enumerable::All<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0059:  ret 
    } // end of method TableReader::LooksLikeHeader

    // method line 72
    .method public static hidebysig 
           default bool LooksLikeId (string v)  cil managed 
    {
        // Method begins at RVA 0x51a0
	// Code size 125 (0x7d)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  dup 
	IL_0002:  brtrue IL_000d

	IL_0007:  pop 
	IL_0008:  ldsfld string [mscorlib]System.String::Empty
	IL_000d:  callvirt instance string string::Trim()
	IL_0012:  starg.s 0
	IL_0014:  ldarg.0 
	IL_0015:  callvirt instance int32 string::get_Length()
	IL_001a:  ldc.i4.0 
	IL_001b:  ble IL_007b

	IL_0020:  ldarg.0 
	IL_0021:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache1'
	IL_0026:  brtrue.s IL_0039

	IL_0028:  ldnull 
	IL_0029:  ldftn bool char::IsWhiteSpace(char)
	IL_002f:  newobj instance void class [mscorlib]System.Func`2<char, bool>::'.ctor'(object, native int)
	IL_0034:  stsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache1'
	IL_0039:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache1'
	IL_003e:  call bool class [System.Core]System.Linq.Enumerable::Any<char> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0043:  brtrue IL_007b

	IL_0048:  ldarg.0 
	IL_0049:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache2'
	IL_004e:  brtrue.s IL_0061

	IL_0050:  ldnull 
	IL_0051:  ldftn bool char::IsDigit(char)
	IL_0057:  newobj instance void class [mscorlib]System.Func`2<char, bool>::'.ctor'(object, native int)
	IL_005c:  stsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache2'
	IL_0061:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache2'
	IL_0066:  call bool class [System.Core]System.Linq.Enumerable::Any<char> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_006b:  brfalse IL_007b

	IL_0070:  ldarg.0 
	IL_0071:  call string class SaryoTool.Util::BadNameReason(string)
	IL_0076:  ldnull 
	IL_0077:  ceq 
	IL_0079:  br.s IL_007c

	IL_007b:  ldc.i4.0 
	IL_007c:  ret 
    } // end of method TableReader::LooksLikeId

    // method line 73
    .method public static hidebysig 
           default string ColName (int32 i)  cil managed 
    {
        // Method begins at RVA 0x522c
	// Code size 57 (0x39)
	.maxstack 2
	.locals init (
		string	V_0,
		int32	V_1)
	IL_0000:  ldsfld string [mscorlib]System.String::Empty
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4.1 
	IL_0008:  add 
	IL_0009:  starg.s 0
	IL_000b:  br IL_0030

	IL_0010:  ldarg.0 
	IL_0011:  ldc.i4.1 
	IL_0012:  sub 
	IL_0013:  ldc.i4.s 0x1a
	IL_0015:  rem 
	IL_0016:  stloc.1 
	IL_0017:  ldc.i4.s 0x41
	IL_0019:  ldloc.1 
	IL_001a:  add 
	IL_001b:  conv.u2 
	IL_001c:  box [mscorlib]System.Char
	IL_0021:  ldloc.0 
	IL_0022:  call string string::Concat(object, object)
	IL_0027:  stloc.0 
	IL_0028:  ldarg.0 
	IL_0029:  ldc.i4.1 
	IL_002a:  sub 
	IL_002b:  ldc.i4.s 0x1a
	IL_002d:  div 
	IL_002e:  starg.s 0
	IL_0030:  ldarg.0 
	IL_0031:  ldc.i4.0 
	IL_0032:  bgt IL_0010

	IL_0037:  ldloc.0 
	IL_0038:  ret 
    } // end of method TableReader::ColName

    // method line 74
    .method private static hidebysig 
           default bool '<ParseDelimited>m__0' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x5271
	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache7'
	IL_0006:  brtrue.s IL_0019

	IL_0008:  ldnull 
	IL_0009:  ldftn bool class SaryoTool.TableReader::'<ParseDelimited>m__7'(string)
	IL_000f:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0014:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache7'
	IL_0019:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.TableReader::'<>f__am$cache7'
	IL_001e:  call bool class [System.Core]System.Linq.Enumerable::Any<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0023:  ret 
    } // end of method TableReader::<ParseDelimited>m__0

    // method line 75
    .method private static hidebysig 
           default string[] '<ParseDelimited>m__1' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x5296
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.TableReader::'<>f__am$cache8'
	IL_0006:  brtrue.s IL_0019

	IL_0008:  ldnull 
	IL_0009:  ldftn string class SaryoTool.TableReader::'<ParseDelimited>m__8'(string)
	IL_000f:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_0014:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.TableReader::'<>f__am$cache8'
	IL_0019:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.TableReader::'<>f__am$cache8'
	IL_001e:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0023:  call !!0[] class [System.Core]System.Linq.Enumerable::ToArray<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0028:  ret 
    } // end of method TableReader::<ParseDelimited>m__1

    // method line 76
    .method private static hidebysig 
           default bool '<ReadXlsx>m__2' (class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x52c0
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry::get_FullName()
	IL_0006:  ldstr "xl/worksheets/sheet"
	IL_000b:  callvirt instance bool string::StartsWith(string)
	IL_0010:  brfalse IL_0027

	IL_0015:  ldarg.0 
	IL_0016:  callvirt instance string class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry::get_FullName()
	IL_001b:  ldstr ".xml"
	IL_0020:  callvirt instance bool string::EndsWith(string)
	IL_0025:  br.s IL_0028

	IL_0027:  ldc.i4.0 
	IL_0028:  ret 
    } // end of method TableReader::<ReadXlsx>m__2

    // method line 77
    .method private static hidebysig 
           default string '<ReadXlsx>m__3' (class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x52ea
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string class [System.IO.Compression]System.IO.Compression.ZipArchiveEntry::get_FullName()
	IL_0006:  ret 
    } // end of method TableReader::<ReadXlsx>m__3

    // method line 78
    .method private static hidebysig 
           default bool '<ReadXlsx>m__4' (string x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x52f2
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 string::get_Length()
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method TableReader::<ReadXlsx>m__4

    // method line 79
    .method private static hidebysig 
           default bool '<LooksLikeHeader>m__5' (string x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x52fd
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call bool string::IsNullOrWhiteSpace(string)
	IL_0006:  ldc.i4.0 
	IL_0007:  ceq 
	IL_0009:  ret 
    } // end of method TableReader::<LooksLikeHeader>m__5

    // method line 80
    .method private static hidebysig 
           default bool '<LooksLikeHeader>m__6' (string v)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x5308
	// Code size 58 (0x3a)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldstr "_"
	IL_0006:  callvirt instance bool string::Contains(string)
	IL_000b:  brtrue IL_0038

	IL_0010:  ldarg.0 
	IL_0011:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache0'
	IL_0016:  brtrue.s IL_0029

	IL_0018:  ldnull 
	IL_0019:  ldftn bool char::IsDigit(char)
	IL_001f:  newobj instance void class [mscorlib]System.Func`2<char, bool>::'.ctor'(object, native int)
	IL_0024:  stsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache0'
	IL_0029:  ldsfld class [mscorlib]System.Func`2<char,bool> SaryoTool.TableReader::'<>f__mg$cache0'
	IL_002e:  call bool class [System.Core]System.Linq.Enumerable::Any<char> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0033:  ldc.i4.0 
	IL_0034:  ceq 
	IL_0036:  br.s IL_0039

	IL_0038:  ldc.i4.0 
	IL_0039:  ret 
    } // end of method TableReader::<LooksLikeHeader>m__6

    // method line 81
    .method private static hidebysig 
           default bool '<ParseDelimited>m__7' (string x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x5343
	// Code size 15 (0xf)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string string::Trim()
	IL_0006:  callvirt instance int32 string::get_Length()
	IL_000b:  ldc.i4.0 
	IL_000c:  cgt 
	IL_000e:  ret 
    } // end of method TableReader::<ParseDelimited>m__7

    // method line 82
    .method private static hidebysig 
           default string '<ParseDelimited>m__8' (string x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x5353
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string string::Trim()
	IL_0006:  ret 
    } // end of method TableReader::<ParseDelimited>m__8

  } // end of class SaryoTool.TableReader
}

.namespace SaryoTool
{
  .class private auto ansi abstract sealed beforefieldinit Program
  	extends [mscorlib]System.Object
  {
    .field public static literal  string AppName = bytearray (
	ac c0 cc b8 20 00 0c d3 7c c7 20 00 15 c8 ac b9  // .... ...|. .....
	20 00 04 d5 5c b8 f8 ad a8 b7 )                  //  ...\.....
	
    .field public static literal  string Version = "1.2"
    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__mg$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string[],bool> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string[],valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 83
    .method private static hidebysig pinvokeimpl ("user32.dll" as "SetProcessDPIAware" winapi )
           default bool SetProcessDPIAware ()  cil managed preservesig 
    {
        // Method begins at RVA 0x0
    } // end of method Program::SetProcessDPIAware

    // method line 84
    .method private static hidebysig 
           default int32 Main (string[] args)  cil managed 
    {
        .custom instance void class [mscorlib]System.STAThreadAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x535c
	.entrypoint
	// Code size 220 (0xdc)
	.maxstack 5
	.locals init (
		string	V_0)
	.try { // 0
	  IL_0000:  call class [mscorlib]System.Reflection.Assembly class [mscorlib]System.Reflection.Assembly::GetExecutingAssembly()
	  IL_0005:  callvirt instance string class [mscorlib]System.Reflection.Assembly::get_Location()
	  IL_000a:  call string class [mscorlib]System.IO.Path::GetFullPath(string)
	  IL_000f:  stsfld string SaryoTool.Util::SelfPath
	  IL_0014:  leave IL_001f

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0019:  pop 
	  IL_001a:  leave IL_001f

	} // end handler 0
	IL_001f:  ldarg.0 
	IL_0020:  ldlen 
	IL_0021:  conv.i4 
	IL_0022:  ldc.i4.0 
	IL_0023:  ble IL_004c

	IL_0028:  ldarg.0 
	IL_0029:  ldc.i4.0 
	IL_002a:  ldelem.ref 
	IL_002b:  ldstr "--cli"
	IL_0030:  call bool string::op_Equality(string, string)
	IL_0035:  brfalse IL_004c

	IL_003a:  ldarg.0 
	IL_003b:  ldc.i4.1 
	IL_003c:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Skip<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, int32)
	IL_0041:  call !!0[] class [System.Core]System.Linq.Enumerable::ToArray<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0046:  call int32 class SaryoTool.Program::Cli(string[])
	IL_004b:  ret 
	.try { // 1
	  IL_004c:  call class [mscorlib]System.OperatingSystem class [mscorlib]System.Environment::get_OSVersion()
	  IL_0051:  callvirt instance class [mscorlib]System.Version class [mscorlib]System.OperatingSystem::get_Version()
	  IL_0056:  callvirt instance int32 class [mscorlib]System.Version::get_Major()
	  IL_005b:  ldc.i4.6 
	  IL_005c:  blt IL_0067

	  IL_0061:  call bool class SaryoTool.Program::SetProcessDPIAware()
	  IL_0066:  pop 
	  IL_0067:  leave IL_0072

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_006c:  pop 
	  IL_006d:  leave IL_0072

	} // end handler 1
	IL_0072:  ldc.i4.s 0x6e
	IL_0074:  ldc.i4 166
	IL_0079:  ldc.i4.s 0x7a
	IL_007b:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0080:  ldc.i4.s 0x42
	IL_0082:  ldc.i4.s 0x74
	IL_0084:  ldc.i4.s 0x4e
	IL_0086:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_008b:  ldc.i4 230
	IL_0090:  ldc.i4 243
	IL_0095:  ldc.i4 228
	IL_009a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_009f:  call void class Themed.Th::Init(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color)
	IL_00a4:  call void class [System.Windows.Forms]System.Windows.Forms.Application::EnableVisualStyles()
	IL_00a9:  ldc.i4.0 
	IL_00aa:  call void class [System.Windows.Forms]System.Windows.Forms.Application::SetCompatibleTextRenderingDefault(bool)
	IL_00af:  ldarg.0 
	IL_00b0:  ldlen 
	IL_00b1:  conv.i4 
	IL_00b2:  ldc.i4.0 
	IL_00b3:  ble IL_00cd

	IL_00b8:  ldarg.0 
	IL_00b9:  ldc.i4.0 
	IL_00ba:  ldelem.ref 
	IL_00bb:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	IL_00c0:  brfalse IL_00cd

	IL_00c5:  ldarg.0 
	IL_00c6:  ldc.i4.0 
	IL_00c7:  ldelem.ref 
	IL_00c8:  br IL_00ce

	IL_00cd:  ldnull 
	IL_00ce:  stloc.0 
	IL_00cf:  ldloc.0 
	IL_00d0:  newobj instance void class SaryoTool.MainForm::'.ctor'(string)
	IL_00d5:  call void class [System.Windows.Forms]System.Windows.Forms.Application::Run(class [System.Windows.Forms]System.Windows.Forms.Form)
	IL_00da:  ldc.i4.0 
	IL_00db:  ret 
    } // end of method Program::Main

    // method line 85
    .method private static hidebysig 
           default int32 Cli (string[] a)  cil managed 
    {
        // Method begins at RVA 0x5460
	// Code size 1290 (0x50a)
	.maxstack 7
	.locals init (
		class SaryoTool.Program/'<Cli>c__AnonStorey0'	V_0,
		class SaryoTool.Plan	V_1,
		bool	V_2,
		class [mscorlib]System.Func`3<string, string, string>	V_3,
		string	V_4,
		class [mscorlib]System.Collections.Generic.List`1<string[]>	V_5,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>	V_6,
		int32	V_7,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_8,
		string	V_9,
		class SaryoTool.Journal	V_10,
		class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>	V_11,
		string	V_12,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>	V_13,
		string	V_14,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>	V_15,
		class SaryoTool.Journal	V_16,
		class SaryoTool.PlanItem	V_17,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>	V_18)
	IL_0000:  newobj instance void class SaryoTool.Program/'<Cli>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_000d:  ldnull 
	IL_000e:  stloc.1 
	IL_000f:  ldloc.0 
	IL_0010:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0015:  ldstr "dry"
	IL_001a:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_001f:  stloc.2 
	IL_0020:  ldloc.0 
	IL_0021:  ldftn instance string class SaryoTool.Program/'<Cli>c__AnonStorey0'::'<>m__0'(string, string)
	IL_0027:  newobj instance void class [mscorlib]System.Func`3<string, string, string>::'.ctor'(object, native int)
	IL_002c:  stloc.3 
	IL_002d:  ldloc.0 
	IL_002e:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0033:  ldc.i4.0 
	IL_0034:  ldelem.ref 
	IL_0035:  stloc.s 4
	IL_0037:  ldloc.s 4
	IL_0039:  brfalse IL_0397

	IL_003e:  ldloc.s 4
	IL_0040:  ldstr "rename"
	IL_0045:  call bool string::op_Equality(string, string)
	IL_004a:  brtrue IL_0087

	IL_004f:  ldloc.s 4
	IL_0051:  ldstr "number"
	IL_0056:  call bool string::op_Equality(string, string)
	IL_005b:  brtrue IL_01b6

	IL_0060:  ldloc.s 4
	IL_0062:  ldstr "folder"
	IL_0067:  call bool string::op_Equality(string, string)
	IL_006c:  brtrue IL_01ff

	IL_0071:  ldloc.s 4
	IL_0073:  ldstr "undo"
	IL_0078:  call bool string::op_Equality(string, string)
	IL_007d:  brtrue IL_02e3

	IL_0082:  br IL_0397

	IL_0087:  ldloc.0 
	IL_0088:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_008d:  ldc.i4.2 
	IL_008e:  ldelem.ref 
	IL_008f:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::Read(string)
	IL_0094:  stloc.s 5
	IL_0096:  ldloc.s 5
	IL_0098:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string[]>::get_Count()
	IL_009d:  ldc.i4.0 
	IL_009e:  ble IL_00bd

	IL_00a3:  ldloc.s 5
	IL_00a5:  ldc.i4.0 
	IL_00a6:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<string[]>::get_Item(int32)
	IL_00ab:  call bool class SaryoTool.TableReader::LooksLikeHeader(string[])
	IL_00b0:  brfalse IL_00bd

	IL_00b5:  ldloc.s 5
	IL_00b7:  ldc.i4.0 
	IL_00b8:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::RemoveAt(int32)
	IL_00bd:  ldloc.s 5
	IL_00bf:  ldsfld class [mscorlib]System.Func`2<string[],bool> SaryoTool.Program::'<>f__am$cache0'
	IL_00c4:  brtrue.s IL_00d7

	IL_00c6:  ldnull 
	IL_00c7:  ldftn bool class SaryoTool.Program::'<Cli>m__0'(string[])
	IL_00cd:  newobj instance void class [mscorlib]System.Func`2<string[], bool>::'.ctor'(object, native int)
	IL_00d2:  stsfld class [mscorlib]System.Func`2<string[],bool> SaryoTool.Program::'<>f__am$cache0'
	IL_00d7:  ldsfld class [mscorlib]System.Func`2<string[],bool> SaryoTool.Program::'<>f__am$cache0'
	IL_00dc:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_00e1:  ldsfld class [mscorlib]System.Func`2<string[],valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.Program::'<>f__am$cache1'
	IL_00e6:  brtrue.s IL_00f9

	IL_00e8:  ldnull 
	IL_00e9:  ldftn valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string> class SaryoTool.Program::'<Cli>m__1'(string[])
	IL_00ef:  newobj instance void class [mscorlib]System.Func`2<string[], valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::'.ctor'(object, native int)
	IL_00f4:  stsfld class [mscorlib]System.Func`2<string[],valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.Program::'<>f__am$cache1'
	IL_00f9:  ldsfld class [mscorlib]System.Func`2<string[],valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.Program::'<>f__am$cache1'
	IL_00fe:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string[], valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0103:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0108:  stloc.s 6
	IL_010a:  ldloc.0 
	IL_010b:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0110:  ldstr "swap"
	IL_0115:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_011a:  brfalse IL_014a

	IL_011f:  ldloc.s 6
	IL_0121:  ldsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.Program::'<>f__am$cache2'
	IL_0126:  brtrue.s IL_0139

	IL_0128:  ldnull 
	IL_0129:  ldftn valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string> class SaryoTool.Program::'<Cli>m__2'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>)
	IL_012f:  newobj instance void class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>, valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::'.ctor'(object, native int)
	IL_0134:  stsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.Program::'<>f__am$cache2'
	IL_0139:  ldsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.Program::'<>f__am$cache2'
	IL_013e:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>, valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0143:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0148:  stloc.s 6
	IL_014a:  ldloc.0 
	IL_014b:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0150:  ldc.i4.1 
	IL_0151:  ldelem.ref 
	IL_0152:  ldloc.s 6
	IL_0154:  ldloc.0 
	IL_0155:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_015a:  ldstr "r"
	IL_015f:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_0164:  ldloc.0 
	IL_0165:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_016a:  ldstr "files"
	IL_016f:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_0174:  brfalse IL_017f

	IL_0179:  ldc.i4.1 
	IL_017a:  br IL_019b

	IL_017f:  ldloc.0 
	IL_0180:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0185:  ldstr "dirs"
	IL_018a:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_018f:  brfalse IL_019a

	IL_0194:  ldc.i4.2 
	IL_0195:  br IL_019b

	IL_019a:  ldc.i4.0 
	IL_019b:  ldloc.0 
	IL_019c:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_01a1:  ldstr "exact"
	IL_01a6:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_01ab:  call class SaryoTool.Plan class SaryoTool.Planner::Rename(string, class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>>, bool, int32, bool)
	IL_01b0:  stloc.1 
	IL_01b1:  br IL_0397

	IL_01b6:  ldloc.0 
	IL_01b7:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_01bc:  ldc.i4.1 
	IL_01bd:  ldelem.ref 
	IL_01be:  ldloc.3 
	IL_01bf:  ldstr "d"
	IL_01c4:  ldstr "4"
	IL_01c9:  callvirt instance !2 class [mscorlib]System.Func`3<string, string, string>::Invoke(!0, !1)
	IL_01ce:  call int32 int32::Parse(string)
	IL_01d3:  ldc.i4.1 
	IL_01d4:  ldloc.0 
	IL_01d5:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_01da:  ldstr "all"
	IL_01df:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_01e4:  ldloc.0 
	IL_01e5:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_01ea:  ldstr "self"
	IL_01ef:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_01f4:  call class SaryoTool.Plan class SaryoTool.Planner::Number(string, int32, int32, bool, bool)
	IL_01f9:  stloc.1 
	IL_01fa:  br IL_0397

	IL_01ff:  ldloc.0 
	IL_0200:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0205:  ldc.i4.2 
	IL_0206:  ldelem.ref 
	IL_0207:  ldstr "list"
	IL_020c:  call bool string::op_Equality(string, string)
	IL_0211:  brfalse IL_021c

	IL_0216:  ldc.i4.1 
	IL_0217:  br IL_023a

	IL_021c:  ldloc.0 
	IL_021d:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_0222:  ldc.i4.2 
	IL_0223:  ldelem.ref 
	IL_0224:  ldstr "same"
	IL_0229:  call bool string::op_Equality(string, string)
	IL_022e:  brfalse IL_0239

	IL_0233:  ldc.i4.2 
	IL_0234:  br IL_023a

	IL_0239:  ldc.i4.0 
	IL_023a:  stloc.s 7
	IL_023c:  ldnull 
	IL_023d:  stloc.s 8
	IL_023f:  ldloc.3 
	IL_0240:  ldstr "ids"
	IL_0245:  ldnull 
	IL_0246:  callvirt instance !2 class [mscorlib]System.Func`3<string, string, string>::Invoke(!0, !1)
	IL_024b:  stloc.s 9
	IL_024d:  ldloc.s 9
	IL_024f:  brfalse IL_02a6

	IL_0254:  ldloc.s 9
	IL_0256:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::Read(string)
	IL_025b:  ldsfld class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> SaryoTool.Program::'<>f__am$cache3'
	IL_0260:  brtrue.s IL_0273

	IL_0262:  ldnull 
	IL_0263:  ldftn class [mscorlib]System.Collections.Generic.IEnumerable`1<string> class SaryoTool.Program::'<Cli>m__3'(string[])
	IL_0269:  newobj instance void class [mscorlib]System.Func`2<string[], class [mscorlib]System.Collections.Generic.IEnumerable`1<string>>::'.ctor'(object, native int)
	IL_026e:  stsfld class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> SaryoTool.Program::'<>f__am$cache3'
	IL_0273:  ldsfld class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> SaryoTool.Program::'<>f__am$cache3'
	IL_0278:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::SelectMany<string[], string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1>>)
	IL_027d:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.Program::'<>f__mg$cache0'
	IL_0282:  brtrue.s IL_0295

	IL_0284:  ldnull 
	IL_0285:  ldftn bool class SaryoTool.TableReader::LooksLikeId(string)
	IL_028b:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0290:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.Program::'<>f__mg$cache0'
	IL_0295:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.Program::'<>f__mg$cache0'
	IL_029a:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_029f:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_02a4:  stloc.s 8
	IL_02a6:  ldloc.0 
	IL_02a7:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_02ac:  ldc.i4.1 
	IL_02ad:  ldelem.ref 
	IL_02ae:  ldloc.s 7
	IL_02b0:  ldc.i4.4 
	IL_02b1:  ldloc.3 
	IL_02b2:  ldstr "seg"
	IL_02b7:  ldstr "3"
	IL_02bc:  callvirt instance !2 class [mscorlib]System.Func`3<string, string, string>::Invoke(!0, !1)
	IL_02c1:  call int32 int32::Parse(string)
	IL_02c6:  ldloc.s 8
	IL_02c8:  ldloc.0 
	IL_02c9:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_02ce:  ldstr "nest"
	IL_02d3:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_02d8:  call class SaryoTool.Plan class SaryoTool.Planner::Folderize(string, int32, int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>, bool)
	IL_02dd:  stloc.1 
	IL_02de:  br IL_0397

	IL_02e3:  call class SaryoTool.Journal class SaryoTool.Executor::LoadJournal()
	IL_02e8:  stloc.s 10
	IL_02ea:  ldloc.s 10
	IL_02ec:  brtrue IL_02fd

	IL_02f1:  ldstr "NO JOURNAL"
	IL_02f6:  call void class [mscorlib]System.Console::WriteLine(string)
	IL_02fb:  ldc.i4.1 
	IL_02fc:  ret 
	IL_02fd:  ldloc.s 10
	IL_02ff:  call class [mscorlib]System.Tuple`3<int32,int32,class [mscorlib]System.Collections.Generic.List`1<string>> class SaryoTool.Executor::Undo(class SaryoTool.Journal)
	IL_0304:  stloc.s 11
	IL_0306:  call void class SaryoTool.Executor::ClearJournal()
	IL_030b:  ldc.i4.4 
	IL_030c:  newarr [mscorlib]System.Object
	IL_0311:  dup 
	IL_0312:  ldc.i4.0 
	IL_0313:  ldstr "UNDO ok="
	IL_0318:  stelem.ref 
	IL_0319:  dup 
	IL_031a:  ldc.i4.1 
	IL_031b:  ldloc.s 11
	IL_031d:  callvirt instance !0 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item1()
	IL_0322:  box [mscorlib]System.Int32
	IL_0327:  stelem.ref 
	IL_0328:  dup 
	IL_0329:  ldc.i4.2 
	IL_032a:  ldstr " fail="
	IL_032f:  stelem.ref 
	IL_0330:  dup 
	IL_0331:  ldc.i4.3 
	IL_0332:  ldloc.s 11
	IL_0334:  callvirt instance !1 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item2()
	IL_0339:  box [mscorlib]System.Int32
	IL_033e:  stelem.ref 
	IL_033f:  call string string::Concat(object[])
	IL_0344:  call void class [mscorlib]System.Console::WriteLine(string)
	IL_0349:  ldloc.s 11
	IL_034b:  callvirt instance !2 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item3()
	IL_0350:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
	IL_0355:  stloc.s 13
	.try { // 0
	  IL_0357:  br IL_0376

	  IL_035c:  ldloca.s 13
	  IL_035e:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
	  IL_0363:  stloc.s 12
	  IL_0365:  ldstr "  "
	  IL_036a:  ldloc.s 12
	  IL_036c:  call string string::Concat(string, string)
	  IL_0371:  call void class [mscorlib]System.Console::WriteLine(string)
	  IL_0376:  ldloca.s 13
	  IL_0378:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
	  IL_037d:  brtrue IL_035c

	  IL_0382:  leave IL_0395

	} // end .try 0
	finally  { // 0
	  IL_0387:  ldloca.s 13
	  IL_0389:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
	  IL_038f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0394:  endfinally 
	} // end handler 0
	IL_0395:  ldc.i4.0 
	IL_0396:  ret 
	IL_0397:  ldloc.1 
	IL_0398:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_039d:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
	IL_03a2:  stloc.s 15
	.try { // 1
	  IL_03a4:  br IL_03c3

	  IL_03a9:  ldloca.s 15
	  IL_03ab:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
	  IL_03b0:  stloc.s 14
	  IL_03b2:  ldstr "WARN "
	  IL_03b7:  ldloc.s 14
	  IL_03b9:  call string string::Concat(string, string)
	  IL_03be:  call void class [mscorlib]System.Console::WriteLine(string)
	  IL_03c3:  ldloca.s 15
	  IL_03c5:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
	  IL_03ca:  brtrue IL_03a9

	  IL_03cf:  leave IL_03e2

	} // end .try 1
	finally  { // 1
	  IL_03d4:  ldloca.s 15
	  IL_03d6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
	  IL_03dc:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_03e1:  endfinally 
	} // end handler 1
	IL_03e2:  ldloc.2 
	IL_03e3:  brtrue IL_0405

	IL_03e8:  ldloc.1 
	IL_03e9:  ldnull 
	IL_03ea:  call class SaryoTool.Journal class SaryoTool.Executor::Run(class SaryoTool.Plan, class [mscorlib]System.Action`2<int32,int32>)
	IL_03ef:  stloc.s 16
	IL_03f1:  ldloc.s 16
	IL_03f3:  callvirt instance int32 class SaryoTool.Journal::get_MoveCount()
	IL_03f8:  ldc.i4.0 
	IL_03f9:  ble IL_0405

	IL_03fe:  ldloc.s 16
	IL_0400:  call void class SaryoTool.Executor::SaveJournal(class SaryoTool.Journal)
	IL_0405:  ldloc.1 
	IL_0406:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_040b:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::GetEnumerator()
	IL_0410:  stloc.s 18
	.try { // 2
	  IL_0412:  br IL_0475

	  IL_0417:  ldloca.s 18
	  IL_0419:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>::get_Current()
	  IL_041e:  stloc.s 17
	  IL_0420:  ldc.i4.7 
	  IL_0421:  newarr [mscorlib]System.Object
	  IL_0426:  dup 
	  IL_0427:  ldc.i4.0 
	  IL_0428:  ldloc.s 17
	  IL_042a:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_042f:  box SaryoTool.ItemState
	  IL_0434:  stelem.ref 
	  IL_0435:  dup 
	  IL_0436:  ldc.i4.1 
	  IL_0437:  ldstr "\t"
	  IL_043c:  stelem.ref 
	  IL_043d:  dup 
	  IL_043e:  ldc.i4.2 
	  IL_043f:  ldloc.s 17
	  IL_0441:  ldfld string SaryoTool.PlanItem::ShowSrc
	  IL_0446:  stelem.ref 
	  IL_0447:  dup 
	  IL_0448:  ldc.i4.3 
	  IL_0449:  ldstr "\t-> "
	  IL_044e:  stelem.ref 
	  IL_044f:  dup 
	  IL_0450:  ldc.i4.4 
	  IL_0451:  ldloc.s 17
	  IL_0453:  ldfld string SaryoTool.PlanItem::ShowDst
	  IL_0458:  stelem.ref 
	  IL_0459:  dup 
	  IL_045a:  ldc.i4.5 
	  IL_045b:  ldstr "\t"
	  IL_0460:  stelem.ref 
	  IL_0461:  dup 
	  IL_0462:  ldc.i4.6 
	  IL_0463:  ldloc.s 17
	  IL_0465:  ldfld string SaryoTool.PlanItem::Note
	  IL_046a:  stelem.ref 
	  IL_046b:  call string string::Concat(object[])
	  IL_0470:  call void class [mscorlib]System.Console::WriteLine(string)
	  IL_0475:  ldloca.s 18
	  IL_0477:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>::MoveNext()
	  IL_047c:  brtrue IL_0417

	  IL_0481:  leave IL_0494

	} // end .try 2
	finally  { // 2
	  IL_0486:  ldloca.s 18
	  IL_0488:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoTool.PlanItem>
	  IL_048e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0493:  endfinally 
	} // end handler 2
	IL_0494:  ldc.i4.8 
	IL_0495:  newarr [mscorlib]System.Object
	IL_049a:  dup 
	IL_049b:  ldc.i4.0 
	IL_049c:  ldstr "SUMMARY ready/done="
	IL_04a1:  stelem.ref 
	IL_04a2:  dup 
	IL_04a3:  ldc.i4.1 
	IL_04a4:  ldloc.1 
	IL_04a5:  ldc.i4.0 
	IL_04a6:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_04ab:  ldloc.1 
	IL_04ac:  ldc.i4.3 
	IL_04ad:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_04b2:  add 
	IL_04b3:  box [mscorlib]System.Int32
	IL_04b8:  stelem.ref 
	IL_04b9:  dup 
	IL_04ba:  ldc.i4.2 
	IL_04bb:  ldstr " same="
	IL_04c0:  stelem.ref 
	IL_04c1:  dup 
	IL_04c2:  ldc.i4.3 
	IL_04c3:  ldloc.1 
	IL_04c4:  ldc.i4.1 
	IL_04c5:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_04ca:  box [mscorlib]System.Int32
	IL_04cf:  stelem.ref 
	IL_04d0:  dup 
	IL_04d1:  ldc.i4.4 
	IL_04d2:  ldstr " skip="
	IL_04d7:  stelem.ref 
	IL_04d8:  dup 
	IL_04d9:  ldc.i4.5 
	IL_04da:  ldloc.1 
	IL_04db:  ldc.i4.2 
	IL_04dc:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_04e1:  box [mscorlib]System.Int32
	IL_04e6:  stelem.ref 
	IL_04e7:  dup 
	IL_04e8:  ldc.i4.6 
	IL_04e9:  ldstr " fail="
	IL_04ee:  stelem.ref 
	IL_04ef:  dup 
	IL_04f0:  ldc.i4.7 
	IL_04f1:  ldloc.1 
	IL_04f2:  ldc.i4.4 
	IL_04f3:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_04f8:  box [mscorlib]System.Int32
	IL_04fd:  stelem.ref 
	IL_04fe:  call string string::Concat(object[])
	IL_0503:  call void class [mscorlib]System.Console::WriteLine(string)
	IL_0508:  ldc.i4.0 
	IL_0509:  ret 
    } // end of method Program::Cli

    // method line 86
    .method private static hidebysig 
           default bool '<Cli>m__0' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x59a0
	// Code size 44 (0x2c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ldc.i4.2 
	IL_0004:  blt IL_002a

	IL_0009:  ldarg.0 
	IL_000a:  ldc.i4.0 
	IL_000b:  ldelem.ref 
	IL_000c:  ldsfld string [mscorlib]System.String::Empty
	IL_0011:  call bool string::op_Inequality(string, string)
	IL_0016:  brfalse IL_002a

	IL_001b:  ldarg.0 
	IL_001c:  ldc.i4.1 
	IL_001d:  ldelem.ref 
	IL_001e:  ldsfld string [mscorlib]System.String::Empty
	IL_0023:  call bool string::op_Inequality(string, string)
	IL_0028:  br.s IL_002b

	IL_002a:  ldc.i4.0 
	IL_002b:  ret 
    } // end of method Program::<Cli>m__0

    // method line 87
    .method private static hidebysig 
           default valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string> '<Cli>m__1' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x59cd
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  ldelem.ref 
	IL_0003:  ldarg.0 
	IL_0004:  ldc.i4.1 
	IL_0005:  ldelem.ref 
	IL_0006:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::'.ctor'(!0, !1)
	IL_000b:  ret 
    } // end of method Program::<Cli>m__1

    // method line 88
    .method private static hidebysig 
           default valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string> '<Cli>m__2' (valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string> p)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x59da
	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarga.s 0
	IL_0002:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Value()
	IL_0007:  ldarga.s 0
	IL_0009:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Key()
	IL_000e:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::'.ctor'(!0, !1)
	IL_0013:  ret 
    } // end of method Program::<Cli>m__2

    // method line 89
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.IEnumerable`1<string> '<Cli>m__3' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x59ef
	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ret 
    } // end of method Program::<Cli>m__3

  .class nested private auto ansi sealed beforefieldinit '<Cli>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  string[] a

    // method line 223
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x59f2
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Cli>c__AnonStorey0::.ctor

    // method line 224
    .method assembly hidebysig 
           instance default string '<>m__0' (string k, string d)  cil managed 
    {
        // Method begins at RVA 0x59fc
	// Code size 76 (0x4c)
	.maxstack 3
	.locals init (
		class SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'	V_0,
		string	V_1)
	IL_0000:  newobj instance void class SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoTool.Program/'<Cli>c__AnonStorey0' SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'::'<>f__ref$0'
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld string SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'::k
	IL_0014:  ldarg.0 
	IL_0015:  ldfld string[] SaryoTool.Program/'<Cli>c__AnonStorey0'::a
	IL_001a:  ldloc.0 
	IL_001b:  ldftn instance bool class SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'::'<>m__0'(string)
	IL_0021:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0026:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_002b:  stloc.1 
	IL_002c:  ldloc.1 
	IL_002d:  brtrue IL_0038

	IL_0032:  ldarg.2 
	IL_0033:  br IL_004b

	IL_0038:  ldloc.1 
	IL_0039:  ldloc.0 
	IL_003a:  ldfld string SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'::k
	IL_003f:  callvirt instance int32 string::get_Length()
	IL_0044:  ldc.i4.1 
	IL_0045:  add 
	IL_0046:  callvirt instance string string::Substring(int32)
	IL_004b:  ret 
    } // end of method <Cli>c__AnonStorey0::<>m__0

  .class nested private auto ansi sealed beforefieldinit '<Cli>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .field  assembly  string k
    .field  assembly  class SaryoTool.Program/'<Cli>c__AnonStorey0' '<>f__ref$0'

    // method line 225
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5a54
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Cli>c__AnonStorey1::.ctor

    // method line 226
    .method assembly hidebysig 
           instance default bool '<>m__0' (string s)  cil managed 
    {
        // Method begins at RVA 0x5a5c
	// Code size 23 (0x17)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldarg.0 
	IL_0002:  ldfld string SaryoTool.Program/'<Cli>c__AnonStorey0'/'<Cli>c__AnonStorey1'::k
	IL_0007:  ldstr "="
	IL_000c:  call string string::Concat(string, string)
	IL_0011:  callvirt instance bool string::StartsWith(string)
	IL_0016:  ret 
    } // end of method <Cli>c__AnonStorey1::<>m__0

  } // end of class <Cli>c__AnonStorey1

  } // end of class <Cli>c__AnonStorey0

  } // end of class SaryoTool.Program
}

.namespace SaryoTool
{
  .class public auto ansi beforefieldinit MainForm
  	extends [System.Windows.Forms]System.Windows.Forms.Form
  {
    .field  private static initonly  valuetype [System.Drawing]System.Drawing.Color CReady
    .field  private static initonly  valuetype [System.Drawing]System.Drawing.Color CSame
    .field  private static initonly  valuetype [System.Drawing]System.Drawing.Color CSkip
    .field  private static initonly  valuetype [System.Drawing]System.Drawing.Color CDone
    .field  private static initonly  valuetype [System.Drawing]System.Drawing.Color CFail
    .field  private  class [System.Windows.Forms]System.Windows.Forms.TextBox txtRoot
    .field  private  class Themed.PageHost tabs
    .field  private  class [System.Windows.Forms]System.Windows.Forms.ListView lv
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Label lblSummary
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Label lblWarn
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Button btnPreview
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Button btnRun
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Button btnUndo
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Button btnSave
    .field  private  class Themed.ThinBar prog
    .field  private  class [System.Windows.Forms]System.Windows.Forms.ToolTip tip
    .field  private  class [System.Windows.Forms]System.Windows.Forms.DataGridView grid
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Label lblMapCount
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbBoth
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbFiles
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbDirs
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbPrefix
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbExact
    .field  private  class [System.Windows.Forms]System.Windows.Forms.CheckBox chkRec1
    .field  private  class [System.Windows.Forms]System.Windows.Forms.NumericUpDown numDigits2
    .field  private  class [System.Windows.Forms]System.Windows.Forms.NumericUpDown numStart2
    .field  private  class [System.Windows.Forms]System.Windows.Forms.CheckBox chkAll2
    .field  private  class [System.Windows.Forms]System.Windows.Forms.CheckBox chkSelf2
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbStrip
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbList
    .field  private  class [System.Windows.Forms]System.Windows.Forms.RadioButton rbSame
    .field  private  class [System.Windows.Forms]System.Windows.Forms.NumericUpDown numDigits3
    .field  private  class [System.Windows.Forms]System.Windows.Forms.NumericUpDown numSeg3
    .field  private  class [System.Windows.Forms]System.Windows.Forms.CheckBox chkNest
    .field  private  class [System.Windows.Forms]System.Windows.Forms.TextBox txtIds
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Label lblIdCount
    .field  private  class [System.Windows.Forms]System.Windows.Forms.Control idPanel
    .field  private  class Themed.Page pageRename
    .field  private  class Themed.Page pageNumber
    .field  private  class Themed.Page pageFolder
    .field  private  class SaryoTool.Plan shown
    .field  private  bool busy
    .field  private static  class [mscorlib]System.Func`2<string[],int32> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__mg$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> '<>f__am$cache4'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> '<>f__am$cache5'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> '<>f__am$cache6'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cache7'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [System.Windows.Forms]System.Windows.Forms.DragEventHandler '<>f__am$cache8'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> '<>f__am$cache9'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cacheA'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cacheB'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [mscorlib]System.Func`2<string,string> '<>f__am$cacheC'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 90
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (string startFolder)  cil managed 
    {
        // Method begins at RVA 0x5a74
	// Code size 259 (0x103)
	.maxstack 3
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.ToolTip	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::'.ctor'()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldc.i4 20000
	IL_000d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::set_AutoPopDelay(int32)
	IL_0012:  ldloc.0 
	IL_0013:  stfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_0018:  ldarg.0 
	IL_0019:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::'.ctor'()
	IL_001e:  ldarg.0 
	IL_001f:  ldstr bytearray (
	ac c0 cc b8 20 00 0c d3 7c c7 20 00 15 c8 ac b9  // .... ...|. .....
	20 00 04 d5 5c b8 f8 ad a8 b7 20 00 31 00 2e 00  //  ...\..... .1...
	32 00 01 )                                       // 2..
	
	IL_0024:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0029:  ldarg.0 
	IL_002a:  ldstr bytearray (
	d1 b9 40 c7 20 00 e0 ac 15 b5 01 )               // ..@. ......
	
	IL_002f:  ldc.r4 9.
	IL_0034:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32)
	IL_0039:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_003e:  ldarg.0 
	IL_003f:  ldc.i4.2 
	IL_0040:  call instance void class [System.Windows.Forms]System.Windows.Forms.ContainerControl::set_AutoScaleMode(valuetype [System.Windows.Forms]System.Windows.Forms.AutoScaleMode)
	IL_0045:  ldarg.0 
	IL_0046:  ldc.i4.1 
	IL_0047:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_StartPosition(valuetype [System.Windows.Forms]System.Windows.Forms.FormStartPosition)
	IL_004c:  ldarg.0 
	IL_004d:  ldc.i4 1080
	IL_0052:  ldc.i4 800
	IL_0057:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_005c:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Size(valuetype [System.Drawing]System.Drawing.Size)
	IL_0061:  ldarg.0 
	IL_0062:  ldc.i4 900
	IL_0067:  ldc.i4 680
	IL_006c:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_0071:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_MinimumSize(valuetype [System.Drawing]System.Drawing.Size)
	IL_0076:  ldarg.0 
	IL_0077:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_007c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	.try { // 0
	  IL_0081:  ldarg.0 
	  IL_0082:  call string class [System.Windows.Forms]System.Windows.Forms.Application::get_ExecutablePath()
	  IL_0087:  call class [System.Drawing]System.Drawing.Icon class [System.Drawing]System.Drawing.Icon::ExtractAssociatedIcon(string)
	  IL_008c:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Icon(class [System.Drawing]System.Drawing.Icon)
	  IL_0091:  leave IL_009c

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0096:  pop 
	  IL_0097:  leave IL_009c

	} // end handler 0
	IL_009c:  ldarg.0 
	IL_009d:  call instance void class SaryoTool.MainForm::BuildUi()
	IL_00a2:  ldarg.0 
	IL_00a3:  call instance void class SaryoTool.MainForm::LoadSettings()
	IL_00a8:  ldarg.1 
	IL_00a9:  brfalse IL_00ba

	IL_00ae:  ldarg.0 
	IL_00af:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_00b4:  ldarg.1 
	IL_00b5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00ba:  ldarg.0 
	IL_00bb:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_00c0:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_00c5:  call bool string::IsNullOrEmpty(string)
	IL_00ca:  brfalse IL_00e4

	IL_00cf:  ldarg.0 
	IL_00d0:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_00d5:  call string class [System.Windows.Forms]System.Windows.Forms.Application::get_ExecutablePath()
	IL_00da:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_00df:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00e4:  ldarg.0 
	IL_00e5:  call instance void class SaryoTool.MainForm::UpdateUndoButton()
	IL_00ea:  ldarg.0 
	IL_00eb:  call instance void class SaryoTool.MainForm::UpdateIdPanel()
	IL_00f0:  ldarg.0 
	IL_00f1:  ldarg.0 
	IL_00f2:  ldftn instance void class SaryoTool.MainForm::'<MainForm>m__0'(object, class [System.Windows.Forms]System.Windows.Forms.FormClosingEventArgs)
	IL_00f8:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FormClosingEventHandler::'.ctor'(object, native int)
	IL_00fd:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::add_FormClosing(class [System.Windows.Forms]System.Windows.Forms.FormClosingEventHandler)
	IL_0102:  ret 
    } // end of method MainForm::.ctor

    // method line 91
    .method private static hidebysig specialname 
           default valuetype [System.Drawing]System.Drawing.Color get_Navy ()  cil managed 
    {
        // Method begins at RVA 0x5b94
	// Code size 6 (0x6)
	.maxstack 8
	IL_0000:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_0005:  ret 
    } // end of method MainForm::get_Navy

    // method line 92
    .method private static hidebysig specialname 
           default valuetype [System.Drawing]System.Drawing.Color get_Gray ()  cil managed 
    {
        // Method begins at RVA 0x5b9b
	// Code size 6 (0x6)
	.maxstack 8
	IL_0000:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sub
	IL_0005:  ret 
    } // end of method MainForm::get_Gray

    // method line 93
    .method private hidebysig 
           instance default void BuildUi ()  cil managed 
    {
        // Method begins at RVA 0x5ba4
	// Code size 2111 (0x83f)
	.maxstack 6
	.locals init (
		class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'	V_0,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_1,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_2,
		class Themed.HeaderPanel	V_3,
		class Themed.HeaderPanel	V_4,
		class [System.Windows.Forms]System.Windows.Forms.Panel	V_5,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_6,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_7,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_8,
		class [System.Windows.Forms]System.Windows.Forms.TextBox	V_9,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_10,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_11,
		class Themed.PageHost	V_12,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_13,
		class Themed.TabStrip	V_14,
		class Themed.TabStrip	V_15,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_16,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_17,
		class [System.Windows.Forms]System.Windows.Forms.ListView	V_18,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_19,
		class Themed.ThinBar	V_20)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_000d:  ldarg.0 
	IL_000e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SuspendLayout()
	IL_0013:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_0018:  stloc.2 
	IL_0019:  ldloc.2 
	IL_001a:  ldc.i4.5 
	IL_001b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0020:  ldloc.2 
	IL_0021:  ldc.i4.1 
	IL_0022:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_ColumnCount(int32)
	IL_0027:  ldloc.2 
	IL_0028:  ldc.i4.6 
	IL_0029:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_RowCount(int32)
	IL_002e:  ldloc.2 
	IL_002f:  ldc.i4.s 0x0c
	IL_0031:  ldc.i4.4 
	IL_0032:  ldc.i4.s 0x0c
	IL_0034:  ldc.i4.6 
	IL_0035:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_003a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_003f:  ldloc.2 
	IL_0040:  stloc.1 
	IL_0041:  ldloc.1 
	IL_0042:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_0047:  ldc.i4.1 
	IL_0048:  ldc.r4 4.
	IL_004d:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0052:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_0057:  pop 
	IL_0058:  ldloc.1 
	IL_0059:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_005e:  ldc.i4.1 
	IL_005f:  ldc.r4 40.
	IL_0064:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0069:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_006e:  pop 
	IL_006f:  ldloc.1 
	IL_0070:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_0075:  ldc.i4.1 
	IL_0076:  ldc.r4 336.
	IL_007b:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0080:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_0085:  pop 
	IL_0086:  ldloc.1 
	IL_0087:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_008c:  ldc.i4.1 
	IL_008d:  ldc.r4 46.
	IL_0092:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0097:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_009c:  pop 
	IL_009d:  ldloc.1 
	IL_009e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_00a3:  ldc.i4.2 
	IL_00a4:  ldc.r4 100.
	IL_00a9:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_00ae:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_00b3:  pop 
	IL_00b4:  ldloc.1 
	IL_00b5:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_00ba:  ldc.i4.1 
	IL_00bb:  ldc.r4 44.
	IL_00c0:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_00c5:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_00ca:  pop 
	IL_00cb:  ldarg.0 
	IL_00cc:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_00d1:  ldloc.1 
	IL_00d2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_00d7:  ldstr "badge.png"
	IL_00dc:  call class [System.Drawing]System.Drawing.Image class Themed.Th::Resource(string)
	IL_00e1:  ldstr bytearray (
	ac c0 cc b8 20 00 0c d3 7c c7 20 00 15 c8 ac b9  // .... ...|. .....
	20 00 04 d5 5c b8 f8 ad a8 b7 01 )               //  ...\......
	
	IL_00e6:  ldstr bytearray (
	6d ad ac c0 b8 d3 2c cc 04 c7 d0 c6 8c d6 20 00  // m.....,....... .
	ac c0 cc b8 70 c8 ac c0 e4 c2 20 00 b7 00 20 00  // ....p..... ... .
	ac c0 cc b8 20 00 0c d3 7c c7 20 00 74 c7 84 b9  // .... ...|. .t...
	20 00 14 bc b8 af 30 ae 40 c6 20 00 f4 d3 54 b3  //  .....0.@. ...T.
	20 00 15 c8 ac b9 01 )                           //  ......
	
	IL_00eb:  ldstr bytearray (
	76 00 31 00 2e 00 32 00 20 00 b7 00 20 00 cc b9  // v.1...2. ... ...
	e0 b4 74 c7 20 00 42 00 59 00 43 00 01 )         // ..t. .B.Y.C..
	
	IL_00f0:  newobj instance void class Themed.HeaderPanel::'.ctor'(class [System.Drawing]System.Drawing.Image, string, string, string)
	IL_00f5:  stloc.s 4
	IL_00f7:  ldloc.s 4
	IL_00f9:  ldc.i4.1 
	IL_00fa:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_00ff:  ldloc.s 4
	IL_0101:  ldc.i4.s 0x42
	IL_0103:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	IL_0108:  ldloc.s 4
	IL_010a:  ldarg.0 
	IL_010b:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0110:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_0115:  ldloc.s 4
	IL_0117:  stloc.3 
	IL_0118:  ldarg.0 
	IL_0119:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_011e:  ldloc.3 
	IL_011f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0124:  ldloc.1 
	IL_0125:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_012a:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_012f:  stloc.s 5
	IL_0131:  ldloc.s 5
	IL_0133:  ldc.i4.5 
	IL_0134:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0139:  ldloc.s 5
	IL_013b:  ldc.i4.0 
	IL_013c:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0141:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0146:  ldloc.s 5
	IL_0148:  ldc.i4.0 
	IL_0149:  ldc.i4.0 
	IL_014a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_014f:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_0154:  stloc.2 
	IL_0155:  ldloc.2 
	IL_0156:  ldc.i4.5 
	IL_0157:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_015c:  ldloc.2 
	IL_015d:  ldc.i4.4 
	IL_015e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_ColumnCount(int32)
	IL_0163:  ldloc.2 
	IL_0164:  ldc.i4.0 
	IL_0165:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_016a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_016f:  ldloc.2 
	IL_0170:  stloc.s 6
	IL_0172:  ldloc.s 6
	IL_0174:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_0179:  ldc.i4.0 
	IL_017a:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType)
	IL_017f:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_0184:  pop 
	IL_0185:  ldloc.s 6
	IL_0187:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_018c:  ldc.i4.2 
	IL_018d:  ldc.r4 100.
	IL_0192:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0197:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_019c:  pop 
	IL_019d:  ldloc.s 6
	IL_019f:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_01a4:  ldc.i4.0 
	IL_01a5:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType)
	IL_01aa:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_01af:  pop 
	IL_01b0:  ldloc.s 6
	IL_01b2:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_01b7:  ldc.i4.0 
	IL_01b8:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType)
	IL_01bd:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_01c2:  pop 
	IL_01c3:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_01c8:  stloc.s 8
	IL_01ca:  ldloc.s 8
	IL_01cc:  ldstr bytearray (
	91 c7 c5 c5 20 00 f4 d3 54 b3 01 )               // .... ...T..
	
	IL_01d1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_01d6:  ldloc.s 8
	IL_01d8:  ldc.i4.1 
	IL_01d9:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_01de:  ldloc.s 8
	IL_01e0:  ldc.i4.4 
	IL_01e1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Anchor(valuetype [System.Windows.Forms]System.Windows.Forms.AnchorStyles)
	IL_01e6:  ldloc.s 8
	IL_01e8:  ldarg.0 
	IL_01e9:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_01ee:  ldc.i4.1 
	IL_01ef:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_01f4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_01f9:  ldloc.s 8
	IL_01fb:  ldc.i4.0 
	IL_01fc:  ldc.i4.0 
	IL_01fd:  ldc.i4.6 
	IL_01fe:  ldc.i4.0 
	IL_01ff:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0204:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0209:  ldloc.s 8
	IL_020b:  stloc.s 7
	IL_020d:  ldarg.0 
	IL_020e:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TextBox::'.ctor'()
	IL_0213:  stloc.s 9
	IL_0215:  ldloc.s 9
	IL_0217:  ldc.i4.5 
	IL_0218:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_021d:  ldloc.s 9
	IL_021f:  ldc.i4.0 
	IL_0220:  ldc.i4.7 
	IL_0221:  ldc.i4.6 
	IL_0222:  ldc.i4.0 
	IL_0223:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0228:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_022d:  ldloc.s 9
	IL_022f:  stfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_0234:  ldarg.0 
	IL_0235:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_023a:  ldloc.0 
	IL_023b:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__0'(object, class [mscorlib]System.EventArgs)
	IL_0241:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0246:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_TextChanged(class [mscorlib]System.EventHandler)
	IL_024b:  ldarg.0 
	IL_024c:  ldstr bytearray (
	3e cc 44 c5 f4 bc 30 ae 26 20 01 )               // >.D...0.& .
	
	IL_0251:  ldc.i4.s 0x5a
	IL_0253:  ldc.i4.0 
	IL_0254:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0259:  stloc.s 10
	IL_025b:  ldloc.s 10
	IL_025d:  ldloc.0 
	IL_025e:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__1'(object, class [mscorlib]System.EventArgs)
	IL_0264:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0269:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_026e:  ldarg.0 
	IL_026f:  ldstr bytearray (
	d0 d0 c9 c0 30 ae 5c b8 20 00 f4 c5 30 ae 01 )   // ....0.\. ...0..
	
	IL_0274:  ldc.i4.s 0x64
	IL_0276:  ldc.i4.0 
	IL_0277:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_027c:  stloc.s 11
	IL_027e:  ldloc.s 11
	IL_0280:  ldloc.0 
	IL_0281:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__2'(object, class [mscorlib]System.EventArgs)
	IL_0287:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_028c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0291:  ldloc.s 6
	IL_0293:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0298:  ldloc.s 7
	IL_029a:  ldc.i4.0 
	IL_029b:  ldc.i4.0 
	IL_029c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_02a1:  ldloc.s 6
	IL_02a3:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_02a8:  ldarg.0 
	IL_02a9:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_02ae:  ldc.i4.1 
	IL_02af:  ldc.i4.0 
	IL_02b0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_02b5:  ldloc.s 6
	IL_02b7:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_02bc:  ldloc.s 10
	IL_02be:  ldc.i4.2 
	IL_02bf:  ldc.i4.0 
	IL_02c0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_02c5:  ldloc.s 6
	IL_02c7:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_02cc:  ldloc.s 11
	IL_02ce:  ldc.i4.3 
	IL_02cf:  ldc.i4.0 
	IL_02d0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_02d5:  ldarg.0 
	IL_02d6:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_02db:  ldarg.0 
	IL_02dc:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_02e1:  ldstr bytearray (
	15 c8 ac b9 60 d5 20 00 0c d3 7c c7 fc ac 20 00  // ....`. ...|... .
	f4 d3 54 b3 00 ac 20 00 e4 b4 b4 c5 20 00 88 c7  // ..T... ..... ...
	94 b2 20 00 f4 d3 54 b3 85 c7 c8 b2 e4 b2 2e 00  // .. ...T.........
	20 00 f4 d3 54 b3 7c b9 20 00 3d cc 3c c7 5c b8  //  ...T.|. .=.<.\.
	20 00 4c b0 b4 c5 e4 b2 20 00 93 b1 44 c5 c4 b3  //  .L..... ...D...
	20 00 29 b4 c8 b2 e4 b2 2e 00 01 )               //  .)........
	
	IL_02e6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_02eb:  ldloc.1 
	IL_02ec:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_02f1:  ldloc.s 6
	IL_02f3:  ldc.i4.0 
	IL_02f4:  ldc.i4.1 
	IL_02f5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_02fa:  ldarg.0 
	IL_02fb:  newobj instance void class Themed.PageHost::'.ctor'()
	IL_0300:  stloc.s 12
	IL_0302:  ldloc.s 12
	IL_0304:  ldc.i4.5 
	IL_0305:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_030a:  ldloc.s 12
	IL_030c:  stfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_0311:  ldarg.0 
	IL_0312:  ldarg.0 
	IL_0313:  call instance class Themed.Page class SaryoTool.MainForm::BuildTab1()
	IL_0318:  stfld class Themed.Page SaryoTool.MainForm::pageRename
	IL_031d:  ldarg.0 
	IL_031e:  ldarg.0 
	IL_031f:  call instance class Themed.Page class SaryoTool.MainForm::BuildTab2()
	IL_0324:  stfld class Themed.Page SaryoTool.MainForm::pageNumber
	IL_0329:  ldarg.0 
	IL_032a:  ldarg.0 
	IL_032b:  call instance class Themed.Page class SaryoTool.MainForm::BuildTab3()
	IL_0330:  stfld class Themed.Page SaryoTool.MainForm::pageFolder
	IL_0335:  ldarg.0 
	IL_0336:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_033b:  ldarg.0 
	IL_033c:  ldfld class Themed.Page SaryoTool.MainForm::pageFolder
	IL_0341:  callvirt instance void class Themed.PageHost::AddPage(class Themed.Page)
	IL_0346:  ldarg.0 
	IL_0347:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_034c:  ldarg.0 
	IL_034d:  ldfld class Themed.Page SaryoTool.MainForm::pageNumber
	IL_0352:  callvirt instance void class Themed.PageHost::AddPage(class Themed.Page)
	IL_0357:  ldarg.0 
	IL_0358:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_035d:  ldarg.0 
	IL_035e:  ldfld class Themed.Page SaryoTool.MainForm::pageRename
	IL_0363:  callvirt instance void class Themed.PageHost::AddPage(class Themed.Page)
	IL_0368:  ldarg.0 
	IL_0369:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_036e:  ldloc.0 
	IL_036f:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__3'(object, class [mscorlib]System.EventArgs)
	IL_0375:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_037a:  callvirt instance void class Themed.PageHost::add_SelectedIndexChanged(class [mscorlib]System.EventHandler)
	IL_037f:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_0384:  stloc.2 
	IL_0385:  ldloc.2 
	IL_0386:  ldc.i4.5 
	IL_0387:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_038c:  ldloc.2 
	IL_038d:  ldc.i4.2 
	IL_038e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_RowCount(int32)
	IL_0393:  ldloc.2 
	IL_0394:  ldc.i4.0 
	IL_0395:  ldc.i4.4 
	IL_0396:  ldc.i4.0 
	IL_0397:  ldc.i4.0 
	IL_0398:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_039d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_03a2:  ldloc.2 
	IL_03a3:  stloc.s 13
	IL_03a5:  ldloc.s 13
	IL_03a7:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_03ac:  ldc.i4.1 
	IL_03ad:  ldc.r4 38.
	IL_03b2:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_03b7:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_03bc:  pop 
	IL_03bd:  ldloc.s 13
	IL_03bf:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_03c4:  ldc.i4.2 
	IL_03c5:  ldc.r4 100.
	IL_03ca:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_03cf:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_03d4:  pop 
	IL_03d5:  ldarg.0 
	IL_03d6:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_03db:  newobj instance void class Themed.TabStrip::'.ctor'(class Themed.PageHost)
	IL_03e0:  stloc.s 15
	IL_03e2:  ldloc.s 15
	IL_03e4:  ldc.i4.5 
	IL_03e5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_03ea:  ldloc.s 15
	IL_03ec:  ldarg.0 
	IL_03ed:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_03f2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_03f7:  ldloc.s 15
	IL_03f9:  ldc.i4.0 
	IL_03fa:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_03ff:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0404:  ldloc.s 15
	IL_0406:  stloc.s 14
	IL_0408:  ldloc.0 
	IL_0409:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_040e:  stloc.s 5
	IL_0410:  ldloc.s 5
	IL_0412:  ldc.i4.5 
	IL_0413:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0418:  ldloc.s 5
	IL_041a:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Panel
	IL_041f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0424:  ldloc.s 5
	IL_0426:  ldc.i4.2 
	IL_0427:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_042c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0431:  ldloc.s 5
	IL_0433:  ldc.i4.0 
	IL_0434:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0439:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_043e:  ldloc.s 5
	IL_0440:  stfld class [System.Windows.Forms]System.Windows.Forms.Panel SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::card
	IL_0445:  ldloc.0 
	IL_0446:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::card
	IL_044b:  ldloc.0 
	IL_044c:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__4'(object, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs)
	IL_0452:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.PaintEventHandler::'.ctor'(object, native int)
	IL_0457:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Paint(class [System.Windows.Forms]System.Windows.Forms.PaintEventHandler)
	IL_045c:  ldarg.0 
	IL_045d:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_0462:  ldc.i4.0 
	IL_0463:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0468:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_046d:  ldloc.0 
	IL_046e:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::card
	IL_0473:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0478:  ldarg.0 
	IL_0479:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_047e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0483:  ldloc.s 13
	IL_0485:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_048a:  ldloc.s 14
	IL_048c:  ldc.i4.0 
	IL_048d:  ldc.i4.0 
	IL_048e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0493:  ldloc.s 13
	IL_0495:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_049a:  ldloc.0 
	IL_049b:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::card
	IL_04a0:  ldc.i4.0 
	IL_04a1:  ldc.i4.1 
	IL_04a2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_04a7:  ldloc.1 
	IL_04a8:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_04ad:  ldloc.s 13
	IL_04af:  ldc.i4.0 
	IL_04b0:  ldc.i4.2 
	IL_04b1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_04b6:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_04bb:  stloc.s 17
	IL_04bd:  ldloc.s 17
	IL_04bf:  ldc.i4.5 
	IL_04c0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_04c5:  ldloc.s 17
	IL_04c7:  ldc.i4.0 
	IL_04c8:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_04cd:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_04d2:  ldloc.s 17
	IL_04d4:  ldc.i4.0 
	IL_04d5:  ldc.i4.6 
	IL_04d6:  ldc.i4.0 
	IL_04d7:  ldc.i4.0 
	IL_04d8:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_04dd:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_04e2:  ldloc.s 17
	IL_04e4:  ldc.i4.0 
	IL_04e5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_04ea:  ldloc.s 17
	IL_04ec:  stloc.s 16
	IL_04ee:  ldarg.0 
	IL_04ef:  ldarg.0 
	IL_04f0:  ldstr bytearray (
	f8 bb ac b9 f4 bc 30 ae 01 )                     // ......0..
	
	IL_04f5:  ldc.i4.s 0x6e
	IL_04f7:  ldc.i4.1 
	IL_04f8:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_04fd:  stfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnPreview
	IL_0502:  ldarg.0 
	IL_0503:  ldarg.0 
	IL_0504:  ldstr bytearray (
	e4 c2 89 d5 01 )                                 // .....
	
	IL_0509:  ldc.i4.s 0x64
	IL_050b:  ldc.i4.1 
	IL_050c:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0511:  stfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnRun
	IL_0516:  ldarg.0 
	IL_0517:  ldarg.0 
	IL_0518:  ldstr bytearray (
	18 b4 cc b3 ac b9 30 ae 01 )                     // ......0..
	
	IL_051d:  ldc.i4.s 0x64
	IL_051f:  ldc.i4.0 
	IL_0520:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0525:  stfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_052a:  ldarg.0 
	IL_052b:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnPreview
	IL_0530:  ldloc.0 
	IL_0531:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__5'(object, class [mscorlib]System.EventArgs)
	IL_0537:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_053c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0541:  ldarg.0 
	IL_0542:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnRun
	IL_0547:  ldloc.0 
	IL_0548:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__6'(object, class [mscorlib]System.EventArgs)
	IL_054e:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0553:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0558:  ldarg.0 
	IL_0559:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_055e:  ldloc.0 
	IL_055f:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__7'(object, class [mscorlib]System.EventArgs)
	IL_0565:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_056a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_056f:  ldarg.0 
	IL_0570:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnPreview
	IL_0575:  castclass Themed.RButton
	IL_057a:  ldc.i4.2 
	IL_057b:  callvirt instance void class Themed.RButton::set_Kind(valuetype Themed.RButton/Kinds)
	IL_0580:  ldarg.0 
	IL_0581:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnRun
	IL_0586:  castclass Themed.RButton
	IL_058b:  ldc.i4.1 
	IL_058c:  callvirt instance void class Themed.RButton::set_Kind(valuetype Themed.RButton/Kinds)
	IL_0591:  ldarg.0 
	IL_0592:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0597:  stloc.s 8
	IL_0599:  ldloc.s 8
	IL_059b:  ldc.i4.1 
	IL_059c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_05a1:  ldloc.s 8
	IL_05a3:  ldc.i4.s 0x0e
	IL_05a5:  ldc.i4.s 0x09
	IL_05a7:  ldc.i4.0 
	IL_05a8:  ldc.i4.0 
	IL_05a9:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_05ae:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_05b3:  ldloc.s 8
	IL_05b5:  ldarg.0 
	IL_05b6:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_05bb:  ldc.i4.1 
	IL_05bc:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_05c1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_05c6:  ldloc.s 8
	IL_05c8:  stfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_05cd:  ldloc.s 16
	IL_05cf:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_05d4:  ldc.i4.4 
	IL_05d5:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_05da:  dup 
	IL_05db:  ldc.i4.0 
	IL_05dc:  ldarg.0 
	IL_05dd:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnPreview
	IL_05e2:  stelem.ref 
	IL_05e3:  dup 
	IL_05e4:  ldc.i4.1 
	IL_05e5:  ldarg.0 
	IL_05e6:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnRun
	IL_05eb:  stelem.ref 
	IL_05ec:  dup 
	IL_05ed:  ldc.i4.2 
	IL_05ee:  ldarg.0 
	IL_05ef:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_05f4:  stelem.ref 
	IL_05f5:  dup 
	IL_05f6:  ldc.i4.3 
	IL_05f7:  ldarg.0 
	IL_05f8:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_05fd:  stelem.ref 
	IL_05fe:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_0603:  ldarg.0 
	IL_0604:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_0609:  ldarg.0 
	IL_060a:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnPreview
	IL_060f:  ldstr bytearray (
	e4 c2 1c c8 5c b8 20 00 14 bc b8 af c0 c9 20 00  // ....\. ....... .
	4a c5 e0 ac 2c 00 20 00 b4 c5 bb b5 8c ac 20 00  // J...,. ....... .
	14 bc 14 b0 c0 c9 20 00 44 c5 98 b7 20 00 a9 ba  // ...... .D... ...
	5d b8 d0 c5 20 00 f4 bc ec c5 20 00 0d c9 c8 b2  // ]... ..... .....
	e4 b2 2e 00 01 )                                 // .....
	
	IL_0614:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_0619:  ldarg.0 
	IL_061a:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_061f:  ldarg.0 
	IL_0620:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnRun
	IL_0625:  ldstr bytearray (
	f8 bb ac b9 f4 bc 30 ae d0 c5 1c c1 20 00 f8 bc  // ......0..... ...
	20 00 00 b3 5c b8 20 00 e4 c2 1c c8 5c b8 20 00  //  ...\. .....\. .
	14 bc c9 af c8 b2 e4 b2 2e 00 20 00 e4 c2 89 d5  // .......... .....
	20 00 04 c8 d0 c5 20 00 5c d5 20 00 88 bc 20 00  //  ..... .\. ... .
	54 b3 20 00 3b bb b5 c2 c8 b2 e4 b2 2e 00 01 )   // T. .;..........
	
	IL_062a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_062f:  ldarg.0 
	IL_0630:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_0635:  ldarg.0 
	IL_0636:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_063b:  ldstr bytearray (
	c8 b9 c0 c9 c9 b9 3c c7 5c b8 20 00 e4 c2 89 d5  // ......<.\. .....
	5c d5 20 00 91 c7 c5 c5 44 c7 20 00 d0 c6 98 b7  // \. .....D. .....
	00 b3 5c b8 20 00 18 b4 cc b3 bd b9 c8 b2 e4 b2  // ..\. ...........
	2e 00 20 00 04 d5 5c b8 f8 ad a8 b7 44 c7 20 00  // .. ...\.....D. .
	d0 ae e4 b2 20 00 1c cf c4 b3 20 00 29 b4 c8 b2  // .... ..... .)...
	e4 b2 2e 00 01 )                                 // .....
	
	IL_0640:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_0645:  ldloc.1 
	IL_0646:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_064b:  ldloc.s 16
	IL_064d:  ldc.i4.0 
	IL_064e:  ldc.i4.3 
	IL_064f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0654:  ldarg.0 
	IL_0655:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ListView::'.ctor'()
	IL_065a:  stloc.s 18
	IL_065c:  ldloc.s 18
	IL_065e:  ldc.i4.5 
	IL_065f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0664:  ldloc.s 18
	IL_0666:  ldc.i4.1 
	IL_0667:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::set_View(valuetype [System.Windows.Forms]System.Windows.Forms.View)
	IL_066c:  ldloc.s 18
	IL_066e:  ldc.i4.1 
	IL_066f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::set_FullRowSelect(bool)
	IL_0674:  ldloc.s 18
	IL_0676:  ldc.i4.0 
	IL_0677:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::set_HideSelection(bool)
	IL_067c:  ldloc.s 18
	IL_067e:  stfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_0683:  ldarg.0 
	IL_0684:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_0689:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListView/ColumnHeaderCollection class [System.Windows.Forms]System.Windows.Forms.ListView::get_Columns()
	IL_068e:  ldstr bytearray (
	d0 c6 98 b7 20 00 04 c7 58 ce 01 )               // .... ...X..
	
	IL_0693:  ldc.i4 380
	IL_0698:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ColumnHeader class [System.Windows.Forms]System.Windows.Forms.ListView/ColumnHeaderCollection::Add(string, int32)
	IL_069d:  pop 
	IL_069e:  ldarg.0 
	IL_069f:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_06a4:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListView/ColumnHeaderCollection class [System.Windows.Forms]System.Windows.Forms.ListView::get_Columns()
	IL_06a9:  ldstr bytearray (
	14 bc 10 b0 20 00 b0 ac fc ac 01 )               // .... ......
	
	IL_06ae:  ldc.i4 400
	IL_06b3:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ColumnHeader class [System.Windows.Forms]System.Windows.Forms.ListView/ColumnHeaderCollection::Add(string, int32)
	IL_06b8:  pop 
	IL_06b9:  ldarg.0 
	IL_06ba:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_06bf:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListView/ColumnHeaderCollection class [System.Windows.Forms]System.Windows.Forms.ListView::get_Columns()
	IL_06c4:  ldstr bytearray (
	c1 c0 dc d0 01 )                                 // .....
	
	IL_06c9:  ldc.i4 230
	IL_06ce:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ColumnHeader class [System.Windows.Forms]System.Windows.Forms.ListView/ColumnHeaderCollection::Add(string, int32)
	IL_06d3:  pop 
	IL_06d4:  ldloc.1 
	IL_06d5:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_06da:  ldarg.0 
	IL_06db:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_06e0:  ldc.i4.0 
	IL_06e1:  ldc.i4.4 
	IL_06e2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_06e7:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_06ec:  stloc.2 
	IL_06ed:  ldloc.2 
	IL_06ee:  ldc.i4.5 
	IL_06ef:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_06f4:  ldloc.2 
	IL_06f5:  ldc.i4.3 
	IL_06f6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_ColumnCount(int32)
	IL_06fb:  ldloc.2 
	IL_06fc:  ldc.i4.0 
	IL_06fd:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0702:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0707:  ldloc.2 
	IL_0708:  stloc.s 19
	IL_070a:  ldloc.s 19
	IL_070c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_0711:  ldc.i4.2 
	IL_0712:  ldc.r4 100.
	IL_0717:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_071c:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_0721:  pop 
	IL_0722:  ldloc.s 19
	IL_0724:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_0729:  ldc.i4.1 
	IL_072a:  ldc.r4 180.
	IL_072f:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0734:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_0739:  pop 
	IL_073a:  ldloc.s 19
	IL_073c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_0741:  ldc.i4.0 
	IL_0742:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType)
	IL_0747:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_074c:  pop 
	IL_074d:  ldarg.0 
	IL_074e:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0753:  stloc.s 8
	IL_0755:  ldloc.s 8
	IL_0757:  ldc.i4.5 
	IL_0758:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_075d:  ldloc.s 8
	IL_075f:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CSkip
	IL_0764:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0769:  ldloc.s 8
	IL_076b:  ldc.i4.1 
	IL_076c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Label::set_AutoEllipsis(bool)
	IL_0771:  ldloc.s 8
	IL_0773:  ldc.i4.s 0x10
	IL_0775:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Label::set_TextAlign(valuetype [System.Drawing]System.Drawing.ContentAlignment)
	IL_077a:  ldloc.s 8
	IL_077c:  stfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblWarn
	IL_0781:  ldarg.0 
	IL_0782:  newobj instance void class Themed.ThinBar::'.ctor'()
	IL_0787:  stloc.s 20
	IL_0789:  ldloc.s 20
	IL_078b:  ldc.i4.5 
	IL_078c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0791:  ldloc.s 20
	IL_0793:  ldc.i4.6 
	IL_0794:  ldc.i4.s 0x0c
	IL_0796:  ldc.i4.6 
	IL_0797:  ldc.i4.s 0x0c
	IL_0799:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_079e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_07a3:  ldloc.s 20
	IL_07a5:  ldc.i4.0 
	IL_07a6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Visible(bool)
	IL_07ab:  ldloc.s 20
	IL_07ad:  stfld class Themed.ThinBar SaryoTool.MainForm::prog
	IL_07b2:  ldarg.0 
	IL_07b3:  ldarg.0 
	IL_07b4:  ldstr bytearray (
	a9 ba 5d b8 44 c7 20 00 d1 c5 40 c1 28 00 43 00  // ..].D. ...@.(.C.
	53 00 56 00 29 00 5c b8 20 00 00 c8 a5 c7 01 )   // S.V.).\. ......
	
	IL_07b9:  ldc.i4 170
	IL_07be:  ldc.i4.0 
	IL_07bf:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_07c4:  stfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnSave
	IL_07c9:  ldarg.0 
	IL_07ca:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnSave
	IL_07cf:  ldloc.0 
	IL_07d0:  ldftn instance void class SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::'<>m__8'(object, class [mscorlib]System.EventArgs)
	IL_07d6:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_07db:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_07e0:  ldloc.s 19
	IL_07e2:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_07e7:  ldarg.0 
	IL_07e8:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblWarn
	IL_07ed:  ldc.i4.0 
	IL_07ee:  ldc.i4.0 
	IL_07ef:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_07f4:  ldloc.s 19
	IL_07f6:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_07fb:  ldarg.0 
	IL_07fc:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	IL_0801:  ldc.i4.1 
	IL_0802:  ldc.i4.0 
	IL_0803:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0808:  ldloc.s 19
	IL_080a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_080f:  ldarg.0 
	IL_0810:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnSave
	IL_0815:  ldc.i4.2 
	IL_0816:  ldc.i4.0 
	IL_0817:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_081c:  ldloc.1 
	IL_081d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0822:  ldloc.s 19
	IL_0824:  ldc.i4.0 
	IL_0825:  ldc.i4.5 
	IL_0826:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_082b:  ldarg.0 
	IL_082c:  call void class Themed.Th::Style(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0831:  ldarg.0 
	IL_0832:  ldarg.0 
	IL_0833:  call instance void class SaryoTool.MainForm::EnableDrop(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0838:  ldarg.0 
	IL_0839:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::ResumeLayout()
	IL_083e:  ret 
    } // end of method MainForm::BuildUi

    // method line 94
    .method private hidebysig 
           instance default class Themed.Page BuildTab1 ()  cil managed 
    {
        // Method begins at RVA 0x63f0
	// Code size 1344 (0x540)
	.maxstack 6
	.locals init (
		class Themed.Page	V_0,
		class Themed.Page	V_1,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_2,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_3,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_4,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_5,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_6,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_7,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_8,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_9,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_10,
		class [System.Windows.Forms]System.Windows.Forms.DataGridView	V_11,
		class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn	V_12,
		class [mscorlib]System.Collections.IEnumerator	V_13,
		class [mscorlib]System.IDisposable	V_14,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_15,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_16,
		class [System.Windows.Forms]System.Windows.Forms.GroupBox	V_17,
		class [System.Windows.Forms]System.Windows.Forms.GroupBox	V_18,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_19,
		class [System.Windows.Forms]System.Windows.Forms.CheckBox	V_20,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_21)
	IL_0000:  ldstr bytearray (
	62 24 20 00 d1 c5 40 c1 20 00 5c d4 5c b8 20 00  // b$ ...@. .\.\. .
	74 c7 84 b9 20 00 14 bc b8 af 30 ae 01 )         // t... .....0..
	
	IL_0005:  newobj instance void class Themed.Page::'.ctor'(string)
	IL_000a:  stloc.1 
	IL_000b:  ldloc.1 
	IL_000c:  ldc.i4.8 
	IL_000d:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0012:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0017:  ldloc.1 
	IL_0018:  stloc.0 
	IL_0019:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_001e:  stloc.3 
	IL_001f:  ldloc.3 
	IL_0020:  ldc.i4.5 
	IL_0021:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0026:  ldloc.3 
	IL_0027:  ldc.i4.2 
	IL_0028:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_ColumnCount(int32)
	IL_002d:  ldloc.3 
	IL_002e:  stloc.2 
	IL_002f:  ldloc.2 
	IL_0030:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_0035:  ldc.i4.2 
	IL_0036:  ldc.r4 55.
	IL_003b:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0040:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_0045:  pop 
	IL_0046:  ldloc.2 
	IL_0047:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_004c:  ldc.i4.2 
	IL_004d:  ldc.r4 45.
	IL_0052:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0057:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_005c:  pop 
	IL_005d:  ldloc.0 
	IL_005e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0063:  ldloc.2 
	IL_0064:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0069:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_006e:  stloc.3 
	IL_006f:  ldloc.3 
	IL_0070:  ldc.i4.5 
	IL_0071:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0076:  ldloc.3 
	IL_0077:  ldc.i4.3 
	IL_0078:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_RowCount(int32)
	IL_007d:  ldloc.3 
	IL_007e:  ldc.i4.0 
	IL_007f:  ldc.i4.0 
	IL_0080:  ldc.i4.8 
	IL_0081:  ldc.i4.0 
	IL_0082:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0087:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_008c:  ldloc.3 
	IL_008d:  stloc.s 4
	IL_008f:  ldloc.s 4
	IL_0091:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_0096:  ldc.i4.1 
	IL_0097:  ldc.r4 34.
	IL_009c:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_00a1:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_00a6:  pop 
	IL_00a7:  ldloc.s 4
	IL_00a9:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_00ae:  ldc.i4.2 
	IL_00af:  ldc.r4 100.
	IL_00b4:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_00b9:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_00be:  pop 
	IL_00bf:  ldloc.s 4
	IL_00c1:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_00c6:  ldc.i4.1 
	IL_00c7:  ldc.r4 20.
	IL_00cc:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_00d1:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_00d6:  pop 
	IL_00d7:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_00dc:  stloc.s 6
	IL_00de:  ldloc.s 6
	IL_00e0:  ldc.i4.5 
	IL_00e1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_00e6:  ldloc.s 6
	IL_00e8:  ldc.i4.0 
	IL_00e9:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_00ee:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_00f3:  ldloc.s 6
	IL_00f5:  ldc.i4.0 
	IL_00f6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_00fb:  ldloc.s 6
	IL_00fd:  stloc.s 5
	IL_00ff:  ldarg.0 
	IL_0100:  ldstr bytearray (
	d1 c5 40 c1 b7 00 43 00 53 00 56 00 20 00 88 bd  // ..@...C.S.V. ...
	ec b7 24 c6 30 ae 26 20 01 )                     // ..$.0.& .
	
	IL_0105:  ldc.i4 140
	IL_010a:  ldc.i4.0 
	IL_010b:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0110:  stloc.s 7
	IL_0112:  ldloc.s 7
	IL_0114:  ldarg.0 
	IL_0115:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__1'(object, class [mscorlib]System.EventArgs)
	IL_011b:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0120:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0125:  ldarg.0 
	IL_0126:  ldstr bytearray (
	99 bd ec c5 23 b1 30 ae 01 )                     // ....#.0..
	
	IL_012b:  ldc.i4.s 0x50
	IL_012d:  ldc.i4.0 
	IL_012e:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0133:  stloc.s 8
	IL_0135:  ldloc.s 8
	IL_0137:  ldarg.0 
	IL_0138:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__2'(object, class [mscorlib]System.EventArgs)
	IL_013e:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0143:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0148:  ldarg.0 
	IL_0149:  ldstr bytearray (
	c4 21 20 00 5e c5 a4 b4 20 00 14 bc b8 af 30 ae  // .! .^... .....0.
	01 )                                             // .
	
	IL_014e:  ldc.i4.s 0x69
	IL_0150:  ldc.i4.0 
	IL_0151:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0156:  stloc.s 9
	IL_0158:  ldloc.s 9
	IL_015a:  ldarg.0 
	IL_015b:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__3'(object, class [mscorlib]System.EventArgs)
	IL_0161:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0166:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_016b:  ldarg.0 
	IL_016c:  ldstr bytearray (
	44 be b0 c6 30 ae 01 )                           // D...0..
	
	IL_0171:  ldc.i4.s 0x40
	IL_0173:  ldc.i4.0 
	IL_0174:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0179:  stloc.s 10
	IL_017b:  ldloc.s 10
	IL_017d:  ldarg.0 
	IL_017e:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__4'(object, class [mscorlib]System.EventArgs)
	IL_0184:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0189:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_018e:  ldloc.s 5
	IL_0190:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0195:  ldc.i4.4 
	IL_0196:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_019b:  dup 
	IL_019c:  ldc.i4.0 
	IL_019d:  ldloc.s 7
	IL_019f:  stelem.ref 
	IL_01a0:  dup 
	IL_01a1:  ldc.i4.1 
	IL_01a2:  ldloc.s 8
	IL_01a4:  stelem.ref 
	IL_01a5:  dup 
	IL_01a6:  ldc.i4.2 
	IL_01a7:  ldloc.s 9
	IL_01a9:  stelem.ref 
	IL_01aa:  dup 
	IL_01ab:  ldc.i4.3 
	IL_01ac:  ldloc.s 10
	IL_01ae:  stelem.ref 
	IL_01af:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_01b4:  ldarg.0 
	IL_01b5:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_01ba:  ldloc.s 8
	IL_01bc:  ldstr bytearray (
	d1 c5 40 c1 d0 c5 1c c1 20 00 50 b4 20 00 f4 c5  // ..@..... .P. ...
	44 c7 20 00 f5 bc ac c0 28 00 43 00 74 00 72 00  // D. .....(.C.t.r.
	6c 00 2b 00 43 00 29 00 5c d5 20 00 a4 b4 20 00  // l.+.C.).\. ... .
	04 b2 74 b9 38 c1 94 c6 2e 00 20 00 5c d4 7c b9  // ..t.8..... .\.|.
	20 00 74 d0 ad b9 58 d5 e0 ac 20 00 43 00 74 00  //  .t...X... .C.t.
	72 00 6c 00 2b 00 56 00 20 00 74 d5 c4 b3 20 00  // r.l.+.V. .t... .
	29 b4 c8 b2 e4 b2 2e 00 01 )                     // )........
	
	IL_01c1:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_01c6:  ldarg.0 
	IL_01c7:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_01cc:  ldloc.s 9
	IL_01ce:  ldstr bytearray (
	7c c6 bd ca fc ac 20 00 24 c6 78 b9 bd ca 20 00  // |..... .$.x... .
	f4 c5 44 c7 20 00 de b9 14 bc c9 af c8 b2 e4 b2  // ..D. ...........
	2e 00 20 00 28 00 ac c0 cc b8 38 cc 70 c8 54 cf  // .. .(.....8.p.T.
	dc b4 20 00 92 21 20 00 18 c2 d1 c9 15 c8 ac b9  // .. ..! .........
	88 bc 38 d6 5c b8 20 00 18 b4 cc b3 b4 b9 20 00  // ..8.\. ....... .
	4c b5 29 00 01 )                                 // L.)..
	
	IL_01d3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_01d8:  ldarg.0 
	IL_01d9:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::'.ctor'()
	IL_01de:  stloc.s 11
	IL_01e0:  ldloc.s 11
	IL_01e2:  ldc.i4.5 
	IL_01e3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_01e8:  ldloc.s 11
	IL_01ea:  ldc.i4.1 
	IL_01eb:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_AllowUserToAddRows(bool)
	IL_01f0:  ldloc.s 11
	IL_01f2:  ldc.i4.0 
	IL_01f3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_AllowUserToResizeRows(bool)
	IL_01f8:  ldloc.s 11
	IL_01fa:  ldc.i4.s 0x10
	IL_01fc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_AutoSizeColumnsMode(valuetype [System.Windows.Forms]System.Windows.Forms.DataGridViewAutoSizeColumnsMode)
	IL_0201:  ldloc.s 11
	IL_0203:  ldc.i4.s 0x1c
	IL_0205:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_RowHeadersWidth(int32)
	IL_020a:  ldloc.s 11
	IL_020c:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0211:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_BackgroundColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0216:  ldloc.s 11
	IL_0218:  ldc.i4.0 
	IL_0219:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_SelectionMode(valuetype [System.Windows.Forms]System.Windows.Forms.DataGridViewSelectionMode)
	IL_021e:  ldloc.s 11
	IL_0220:  ldc.i4.1 
	IL_0221:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_ColumnHeadersHeightSizeMode(valuetype [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode)
	IL_0226:  ldloc.s 11
	IL_0228:  ldc.i4.s 0x1a
	IL_022a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_ColumnHeadersHeight(int32)
	IL_022f:  ldloc.s 11
	IL_0231:  stfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0236:  ldarg.0 
	IL_0237:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_023c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_RowTemplate()
	IL_0241:  ldc.i4.s 0x16
	IL_0243:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::set_Height(int32)
	IL_0248:  ldarg.0 
	IL_0249:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_024e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_0253:  ldstr "from"
	IL_0258:  ldstr bytearray (
	04 d6 ac c7 20 00 74 c7 84 b9 20 00 28 00 08 c6  // .... .t... .(...
	3a 00 20 00 18 c2 d1 c9 15 c8 ac b9 88 bc 38 d6  // :. ...........8.
	29 00 01 )                                       // )..
	
	IL_025d:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection::Add(string, string)
	IL_0262:  pop 
	IL_0263:  ldarg.0 
	IL_0264:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0269:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_026e:  ldstr "to"
	IL_0273:  ldstr bytearray (
	c8 c0 20 00 74 c7 84 b9 20 00 28 00 08 c6 3a 00  // .. .t... .(...:.
	20 00 ac c0 cc b8 38 cc 70 c8 54 cf dc b4 29 00  //  .....8.p.T...).
	01 )                                             // .
	
	IL_0278:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection::Add(string, string)
	IL_027d:  pop 
	IL_027e:  ldarg.0 
	IL_027f:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0284:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_0289:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Windows.Forms]System.Windows.Forms.BaseCollection::GetEnumerator()
	IL_028e:  stloc.s 13
	.try { // 0
	  IL_0290:  br IL_02ab

	  IL_0295:  ldloc.s 13
	  IL_0297:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_029c:  castclass [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn
	  IL_02a1:  stloc.s 12
	  IL_02a3:  ldloc.s 12
	  IL_02a5:  ldc.i4.0 
	  IL_02a6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn::set_SortMode(valuetype [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnSortMode)
	  IL_02ab:  ldloc.s 13
	  IL_02ad:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_02b2:  brtrue IL_0295

	  IL_02b7:  leave IL_02d3

	} // end .try 0
	finally  { // 0
	  IL_02bc:  ldloc.s 13
	  IL_02be:  isinst [mscorlib]System.IDisposable
	  IL_02c3:  dup 
	  IL_02c4:  stloc.s 14
	  IL_02c6:  brfalse IL_02d2

	  IL_02cb:  ldloc.s 14
	  IL_02cd:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_02d2:  endfinally 
	} // end handler 0
	IL_02d3:  ldarg.0 
	IL_02d4:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_02d9:  ldarg.0 
	IL_02da:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__5'(object, class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs)
	IL_02e0:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.KeyEventHandler::'.ctor'(object, native int)
	IL_02e5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_KeyDown(class [System.Windows.Forms]System.Windows.Forms.KeyEventHandler)
	IL_02ea:  ldarg.0 
	IL_02eb:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_02f0:  ldarg.0 
	IL_02f1:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__6'(object, class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellEventArgs)
	IL_02f7:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellEventHandler::'.ctor'(object, native int)
	IL_02fc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::add_CellValueChanged(class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellEventHandler)
	IL_0301:  ldarg.0 
	IL_0302:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0307:  ldarg.0 
	IL_0308:  ldftn instance void class SaryoTool.MainForm::'<BuildTab1>m__7'(object, class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowsRemovedEventArgs)
	IL_030e:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowsRemovedEventHandler::'.ctor'(object, native int)
	IL_0313:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::add_RowsRemoved(class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowsRemovedEventHandler)
	IL_0318:  ldarg.0 
	IL_0319:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_031e:  stloc.s 15
	IL_0320:  ldloc.s 15
	IL_0322:  ldc.i4.5 
	IL_0323:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0328:  ldloc.s 15
	IL_032a:  call valuetype [System.Drawing]System.Drawing.Color class SaryoTool.MainForm::get_Gray()
	IL_032f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0334:  ldloc.s 15
	IL_0336:  ldstr bytearray (
	5c d4 00 ac 20 00 44 be b4 c5 20 00 88 c7 b5 c2  // \... .D... .....
	c8 b2 e4 b2 01 )                                 // .....
	
	IL_033b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0340:  ldloc.s 15
	IL_0342:  stfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblMapCount
	IL_0347:  ldloc.s 4
	IL_0349:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_034e:  ldloc.s 5
	IL_0350:  ldc.i4.0 
	IL_0351:  ldc.i4.0 
	IL_0352:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0357:  ldloc.s 4
	IL_0359:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_035e:  ldarg.0 
	IL_035f:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0364:  ldc.i4.0 
	IL_0365:  ldc.i4.1 
	IL_0366:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_036b:  ldloc.s 4
	IL_036d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0372:  ldarg.0 
	IL_0373:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblMapCount
	IL_0378:  ldc.i4.0 
	IL_0379:  ldc.i4.2 
	IL_037a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_037f:  ldloc.2 
	IL_0380:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0385:  ldloc.s 4
	IL_0387:  ldc.i4.0 
	IL_0388:  ldc.i4.0 
	IL_0389:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_038e:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_0393:  stloc.s 6
	IL_0395:  ldloc.s 6
	IL_0397:  ldc.i4.5 
	IL_0398:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_039d:  ldloc.s 6
	IL_039f:  ldc.i4.1 
	IL_03a0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_FlowDirection(valuetype [System.Windows.Forms]System.Windows.Forms.FlowDirection)
	IL_03a5:  ldloc.s 6
	IL_03a7:  ldc.i4.0 
	IL_03a8:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_03ad:  ldloc.s 6
	IL_03af:  ldc.i4.0 
	IL_03b0:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_03b5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_03ba:  ldloc.s 6
	IL_03bc:  stloc.s 16
	IL_03be:  ldarg.0 
	IL_03bf:  ldstr bytearray (
	14 bc c0 af 20 00 00 b3 c1 c0 01 )               // .... ......
	
	IL_03c4:  ldc.i4 420
	IL_03c9:  ldc.i4.s 0x32
	IL_03cb:  call instance class [System.Windows.Forms]System.Windows.Forms.GroupBox class SaryoTool.MainForm::Group(string, int32, int32)
	IL_03d0:  stloc.s 17
	IL_03d2:  ldarg.0 
	IL_03d3:  ldarg.0 
	IL_03d4:  ldstr bytearray (
	0c d3 7c c7 fc ac 20 00 f4 d3 54 b3 01 )         // ..|... ...T..
	
	IL_03d9:  ldc.i4.1 
	IL_03da:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_03df:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbBoth
	IL_03e4:  ldarg.0 
	IL_03e5:  ldarg.0 
	IL_03e6:  ldstr bytearray (
	0c d3 7c c7 cc b9 01 )                           // ..|....
	
	IL_03eb:  ldc.i4.0 
	IL_03ec:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_03f1:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbFiles
	IL_03f6:  ldarg.0 
	IL_03f7:  ldarg.0 
	IL_03f8:  ldstr bytearray (
	f4 d3 54 b3 cc b9 01 )                           // ..T....
	
	IL_03fd:  ldc.i4.0 
	IL_03fe:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_0403:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbDirs
	IL_0408:  ldloc.s 17
	IL_040a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_040f:  ldc.i4.0 
	IL_0410:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::get_Item(int32)
	IL_0415:  castclass [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel
	IL_041a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_041f:  ldc.i4.3 
	IL_0420:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_0425:  dup 
	IL_0426:  ldc.i4.0 
	IL_0427:  ldarg.0 
	IL_0428:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbBoth
	IL_042d:  stelem.ref 
	IL_042e:  dup 
	IL_042f:  ldc.i4.1 
	IL_0430:  ldarg.0 
	IL_0431:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbFiles
	IL_0436:  stelem.ref 
	IL_0437:  dup 
	IL_0438:  ldc.i4.2 
	IL_0439:  ldarg.0 
	IL_043a:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbDirs
	IL_043f:  stelem.ref 
	IL_0440:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_0445:  ldarg.0 
	IL_0446:  ldstr bytearray (
	74 c7 84 b9 44 c7 20 00 de b9 94 cd 94 b2 20 00  // t...D. ....... .
	29 bc dd c2 01 )                                 // )....
	
	IL_044b:  ldc.i4 420
	IL_0450:  ldc.i4.s 0x48
	IL_0452:  call instance class [System.Windows.Forms]System.Windows.Forms.GroupBox class SaryoTool.MainForm::Group(string, int32, int32)
	IL_0457:  stloc.s 18
	IL_0459:  ldloc.s 18
	IL_045b:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0460:  ldc.i4.0 
	IL_0461:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::get_Item(int32)
	IL_0466:  castclass [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel
	IL_046b:  stloc.s 19
	IL_046d:  ldloc.s 19
	IL_046f:  ldc.i4.1 
	IL_0470:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_FlowDirection(valuetype [System.Windows.Forms]System.Windows.Forms.FlowDirection)
	IL_0475:  ldarg.0 
	IL_0476:  ldarg.0 
	IL_0477:  ldstr bytearray (
	5e c5 80 bd 84 bd 74 c7 20 00 19 ac 3c c7 74 ba  // ^.....t. ...<.t.
	20 00 14 bc b8 af 30 ae 20 00 28 00 a4 b4 d0 c5  //  .....0. .(.....
	20 00 99 bd 40 c7 20 00 5f 00 30 00 30 00 30 00  //  ...@. ._.0.0.0.
	31 00 20 00 19 ac 40 c7 20 00 88 bc 38 d6 94 b2  // 1. ...@. ...8...
	20 00 f8 ad 00 b3 5c b8 29 00 01 )               //  .....\.)..
	
	IL_047c:  ldc.i4.1 
	IL_047d:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_0482:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbPrefix
	IL_0487:  ldarg.0 
	IL_0488:  ldarg.0 
	IL_0489:  ldstr bytearray (
	74 c7 84 b9 20 00 04 c8 b4 cc 00 ac 20 00 11 b6  // t... ....... ...
	19 ac 44 c7 20 00 4c b5 cc b9 20 00 14 bc b8 af  // ..D. .L... .....
	30 ae 01 )                                       // 0..
	
	IL_048e:  ldc.i4.0 
	IL_048f:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_0494:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbExact
	IL_0499:  ldloc.s 19
	IL_049b:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_04a0:  ldc.i4.2 
	IL_04a1:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_04a6:  dup 
	IL_04a7:  ldc.i4.0 
	IL_04a8:  ldarg.0 
	IL_04a9:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbPrefix
	IL_04ae:  stelem.ref 
	IL_04af:  dup 
	IL_04b0:  ldc.i4.1 
	IL_04b1:  ldarg.0 
	IL_04b2:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbExact
	IL_04b7:  stelem.ref 
	IL_04b8:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_04bd:  ldarg.0 
	IL_04be:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::'.ctor'()
	IL_04c3:  stloc.s 20
	IL_04c5:  ldloc.s 20
	IL_04c7:  ldstr bytearray (
	58 d5 04 c7 20 00 f4 d3 54 b3 20 00 48 c5 58 c7  // X... ...T. .H.X.
	20 00 0c d3 7c c7 b7 00 f4 d3 54 b3 4c ae c0 c9  //  ...|.....T.L...
	20 00 a8 ba 50 b4 01 )                           //  ...P..
	
	IL_04cc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_04d1:  ldloc.s 20
	IL_04d3:  ldc.i4.1 
	IL_04d4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_04d9:  ldloc.s 20
	IL_04db:  ldc.i4.1 
	IL_04dc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::set_Checked(bool)
	IL_04e1:  ldloc.s 20
	IL_04e3:  ldc.i4.4 
	IL_04e4:  ldc.i4.6 
	IL_04e5:  ldc.i4.0 
	IL_04e6:  ldc.i4.2 
	IL_04e7:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_04ec:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_04f1:  ldloc.s 20
	IL_04f3:  stfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkRec1
	IL_04f8:  ldarg.0 
	IL_04f9:  ldstr bytearray (
	08 c6 29 00 20 00 5c d4 d0 c5 20 00 20 00 44 00  // ..). .\... . .D.
	32 00 30 00 32 00 36 00 5f 00 50 00 30 00 35 00  // 2.0.2.6._.P.0.5.
	5f 00 30 00 30 00 30 00 31 00 20 00 92 21 20 00  // _.0.0.0.1. ..! .
	44 00 4d 00 49 00 30 00 31 00 37 00 5f 00 30 00  // D.M.I.0.1.7._.0.
	37 00 5f 00 30 00 35 00 4b 00 30 00 30 00 30 00  // 7._.0.5.K.0.0.0.
	36 00 20 00 20 00 74 c7 20 00 88 c7 3c c7 74 ba  // 6. . .t. ...<.t.
	0a 00 20 00 20 00 20 00 20 00 20 00 20 00 f4 d3  // .. . . . . . ...
	54 b3 20 00 20 00 44 00 32 00 30 00 32 00 36 00  // T. . .D.2.0.2.6.
	5f 00 50 00 30 00 35 00 5f 00 30 00 30 00 30 00  // _.P.0.5._.0.0.0.
	31 00 20 00 20 00 92 21 20 00 20 00 44 00 4d 00  // 1. . ..! . .D.M.
	49 00 30 00 31 00 37 00 5f 00 30 00 37 00 5f 00  // I.0.1.7._.0.7._.
	30 00 35 00 4b 00 30 00 30 00 30 00 36 00 0a 00  // 0.5.K.0.0.0.6...
	20 00 20 00 20 00 20 00 20 00 20 00 0c d3 7c c7  //  . . . . . ...|.
	20 00 20 00 44 00 32 00 30 00 32 00 36 00 5f 00  //  . .D.2.0.2.6._.
	50 00 30 00 35 00 5f 00 30 00 30 00 30 00 31 00  // P.0.5._.0.0.0.1.
	5f 00 30 00 30 00 30 00 33 00 2e 00 6a 00 70 00  // _.0.0.0.3...j.p.
	67 00 20 00 20 00 92 21 20 00 20 00 44 00 4d 00  // g. . ..! . .D.M.
	49 00 30 00 31 00 37 00 5f 00 30 00 37 00 5f 00  // I.0.1.7._.0.7._.
	30 00 35 00 4b 00 30 00 30 00 30 00 36 00 5f 00  // 0.5.K.0.0.0.6._.
	30 00 30 00 30 00 33 00 2e 00 6a 00 70 00 67 00  // 0.0.0.3...j.p.g.
	0a 00 5c d4 d0 c5 20 00 a0 cc b7 00 74 ac 20 00  // ..\... .....t. .
	88 bc 38 d6 00 ac 20 00 68 d5 d8 ae 20 00 88 c7  // ..8... .h... ...
	3c c7 74 ba 20 00 54 b3 20 00 34 ae 28 00 90 c7  // <.t. .T. .4.(...
	38 c1 5c d5 29 00 20 00 88 bc 38 d6 7c b9 20 00  // 8.\.). ...8.|. .
	3c ba 00 c8 20 00 de b9 a5 cd c8 b2 e4 b2 2e 00  // <... ...........
	01 )                                             // .
	
	IL_04fe:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Help(string)
	IL_0503:  stloc.s 21
	IL_0505:  ldloc.s 16
	IL_0507:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_050c:  ldc.i4.4 
	IL_050d:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_0512:  dup 
	IL_0513:  ldc.i4.0 
	IL_0514:  ldloc.s 17
	IL_0516:  stelem.ref 
	IL_0517:  dup 
	IL_0518:  ldc.i4.1 
	IL_0519:  ldloc.s 18
	IL_051b:  stelem.ref 
	IL_051c:  dup 
	IL_051d:  ldc.i4.2 
	IL_051e:  ldarg.0 
	IL_051f:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkRec1
	IL_0524:  stelem.ref 
	IL_0525:  dup 
	IL_0526:  ldc.i4.3 
	IL_0527:  ldloc.s 21
	IL_0529:  stelem.ref 
	IL_052a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_052f:  ldloc.2 
	IL_0530:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0535:  ldloc.s 16
	IL_0537:  ldc.i4.1 
	IL_0538:  ldc.i4.0 
	IL_0539:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_053e:  ldloc.0 
	IL_053f:  ret 
    } // end of method MainForm::BuildTab1

    // method line 95
    .method private hidebysig 
           instance default class Themed.Page BuildTab2 ()  cil managed 
    {
        // Method begins at RVA 0x694c
	// Code size 404 (0x194)
	.maxstack 6
	.locals init (
		class Themed.Page	V_0,
		class Themed.Page	V_1,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_2,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_3,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_4,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_5,
		class [System.Windows.Forms]System.Windows.Forms.CheckBox	V_6,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_7)
	IL_0000:  ldstr bytearray (
	61 24 20 00 f4 d3 54 b3 20 00 74 c7 84 b9 3c c7  // a$ ...T. .t...<.
	5c b8 20 00 0c d3 7c c7 20 00 74 c7 84 b9 20 00  // \. ...|. .t... .
	c0 bc bd ac 01 )                                 // .....
	
	IL_0005:  newobj instance void class Themed.Page::'.ctor'(string)
	IL_000a:  stloc.1 
	IL_000b:  ldloc.1 
	IL_000c:  ldc.i4.s 0x0a
	IL_000e:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0013:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0018:  ldloc.1 
	IL_0019:  stloc.0 
	IL_001a:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_001f:  stloc.3 
	IL_0020:  ldloc.3 
	IL_0021:  ldc.i4.5 
	IL_0022:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0027:  ldloc.3 
	IL_0028:  ldc.i4.1 
	IL_0029:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_FlowDirection(valuetype [System.Windows.Forms]System.Windows.Forms.FlowDirection)
	IL_002e:  ldloc.3 
	IL_002f:  ldc.i4.0 
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_0035:  ldloc.3 
	IL_0036:  stloc.2 
	IL_0037:  ldarg.0 
	IL_0038:  ldstr bytearray (
	91 c7 c5 c5 20 00 f4 d3 54 b3 20 00 48 c5 58 c7  // .... ...T. .H.X.
	20 00 f4 d3 54 b3 c8 b9 e4 b2 2c 00 20 00 e4 b4  //  ...T.....,. ...
	b4 c5 20 00 88 c7 94 b2 20 00 0c d3 7c c7 20 00  // .. ..... ...|. .
	74 c7 84 b9 44 c7 20 00 f8 ad 20 00 f4 d3 54 b3  // t...D. ... ...T.
	20 00 74 c7 84 b9 3c c7 5c b8 20 00 14 bc c9 af  //  .t...<.\. .....
	c8 b2 e4 b2 2e 00 0a 00 88 bc 38 d6 94 b2 20 00  // ..........8... .
	d0 c6 98 b7 20 00 0c d3 7c c7 20 00 1c c2 1c c1  // .... ...|. .....
	28 00 74 c7 84 b9 20 00 1c c2 1c c1 3a 00 20 00  // (.t... .....:. .
	31 00 2c 00 20 00 32 00 2c 00 20 00 26 20 20 00  // 1.,. .2.,. .&  .
	31 00 30 00 29 00 7c b9 20 00 f8 ad 00 b3 5c b8  // 1.0.).|. .....\.
	20 00 30 b5 7c b7 20 00 5f 00 30 00 30 00 30 00  //  .0.|. ._.0.0.0.
	31 00 80 bd 30 d1 20 00 99 bd 85 c7 c8 b2 e4 b2  // 1...0. .........
	2e 00 0a 00 08 c6 29 00 20 00 20 00 44 00 4d 00  // ......). . .D.M.
	49 00 30 00 31 00 39 00 5f 00 30 00 31 00 5f 00  // I.0.1.9._.0.1._.
	30 00 33 00 4b 00 30 00 30 00 30 00 31 00 20 00  // 0.3.K.0.0.0.1. .
	f4 d3 54 b3 20 00 48 c5 20 00 92 21 20 00 20 00  // ..T. .H. ..! . .
	44 00 4d 00 49 00 30 00 31 00 39 00 5f 00 30 00  // D.M.I.0.1.9._.0.
	31 00 5f 00 30 00 33 00 4b 00 30 00 30 00 30 00  // 1._.0.3.K.0.0.0.
	31 00 5f 00 30 00 30 00 30 00 31 00 2e 00 6a 00  // 1._.0.0.0.1...j.
	70 00 67 00 2c 00 20 00 20 00 44 00 4d 00 49 00  // p.g.,. . .D.M.I.
	30 00 31 00 39 00 5f 00 30 00 31 00 5f 00 30 00  // 0.1.9._.0.1._.0.
	33 00 4b 00 30 00 30 00 30 00 31 00 5f 00 30 00  // 3.K.0.0.0.1._.0.
	30 00 30 00 32 00 2e 00 6a 00 70 00 67 00 20 00  // 0.0.2...j.p.g. .
	26 20 0a 00 20 00 20 00 20 00 20 00 20 00 20 00  // & .. . . . . . .
	44 00 4d 00 49 00 30 00 31 00 39 00 5f 00 30 00  // D.M.I.0.1.9._.0.
	31 00 5f 00 30 00 33 00 4b 00 30 00 30 00 30 00  // 1._.0.3.K.0.0.0.
	31 00 5f 00 30 00 30 00 39 00 20 00 f4 d3 54 b3  // 1._.0.0.9. ...T.
	20 00 48 c5 20 00 92 21 20 00 20 00 44 00 4d 00  //  .H. ..! . .D.M.
	49 00 30 00 31 00 39 00 5f 00 30 00 31 00 5f 00  // I.0.1.9._.0.1._.
	30 00 33 00 4b 00 30 00 30 00 30 00 31 00 5f 00  // 0.3.K.0.0.0.1._.
	30 00 30 00 39 00 5f 00 30 00 30 00 30 00 31 00  // 0.0.9._.0.0.0.1.
	2e 00 6a 00 70 00 67 00 20 00 26 20 01 )         // ..j.p.g. .& .
	
	IL_003d:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Help(string)
	IL_0042:  stloc.s 4
	IL_0044:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_0049:  stloc.3 
	IL_004a:  ldloc.3 
	IL_004b:  ldc.i4.1 
	IL_004c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0051:  ldloc.3 
	IL_0052:  ldc.i4.0 
	IL_0053:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_0058:  ldloc.3 
	IL_0059:  ldc.i4.0 
	IL_005a:  ldc.i4.s 0x0a
	IL_005c:  ldc.i4.0 
	IL_005d:  ldc.i4.4 
	IL_005e:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0063:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0068:  ldloc.3 
	IL_0069:  stloc.s 5
	IL_006b:  ldarg.0 
	IL_006c:  ldarg.0 
	IL_006d:  ldc.i4.1 
	IL_006e:  ldc.i4.6 
	IL_006f:  ldc.i4.4 
	IL_0070:  call instance class [System.Windows.Forms]System.Windows.Forms.NumericUpDown class SaryoTool.MainForm::Num(int32, int32, int32)
	IL_0075:  stfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits2
	IL_007a:  ldarg.0 
	IL_007b:  ldarg.0 
	IL_007c:  ldc.i4.0 
	IL_007d:  ldc.i4 99999
	IL_0082:  ldc.i4.1 
	IL_0083:  call instance class [System.Windows.Forms]System.Windows.Forms.NumericUpDown class SaryoTool.MainForm::Num(int32, int32, int32)
	IL_0088:  stfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numStart2
	IL_008d:  ldloc.s 5
	IL_008f:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0094:  ldc.i4.4 
	IL_0095:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_009a:  dup 
	IL_009b:  ldc.i4.0 
	IL_009c:  ldarg.0 
	IL_009d:  ldstr bytearray (
	88 bc 38 d6 20 00 90 c7 bf b9 18 c2 01 )         // ..8. ........
	
	IL_00a2:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Lbl(string)
	IL_00a7:  stelem.ref 
	IL_00a8:  dup 
	IL_00a9:  ldc.i4.1 
	IL_00aa:  ldarg.0 
	IL_00ab:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits2
	IL_00b0:  stelem.ref 
	IL_00b1:  dup 
	IL_00b2:  ldc.i4.2 
	IL_00b3:  ldarg.0 
	IL_00b4:  ldstr bytearray (
	20 00 20 00 20 00 20 00 dc c2 91 c7 20 00 88 bc  //  . . . ..... ...
	38 d6 01 )                                       // 8..
	
	IL_00b9:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Lbl(string)
	IL_00be:  stelem.ref 
	IL_00bf:  dup 
	IL_00c0:  ldc.i4.3 
	IL_00c1:  ldarg.0 
	IL_00c2:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numStart2
	IL_00c7:  stelem.ref 
	IL_00c8:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_00cd:  ldarg.0 
	IL_00ce:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::'.ctor'()
	IL_00d3:  stloc.s 6
	IL_00d5:  ldloc.s 6
	IL_00d7:  ldstr bytearray (
	f4 d3 54 b3 20 00 48 c5 58 c7 20 00 f4 d3 54 b3  // ..T. .H.X. ...T.
	4c ae c0 c9 20 00 a8 ba e0 b4 20 00 e8 b2 c4 ac  // L... ..... .....
	d0 c5 20 00 01 c8 a9 c6 20 00 28 00 a0 cc 20 00  // .. ..... .(... .
	f4 d3 54 b3 20 00 48 c5 58 c7 20 00 74 ac 20 00  // ..T. .H.X. .t. .
	f4 d3 54 b3 c4 b3 20 00 01 ac 01 ac 20 00 f8 ad  // ..T... ..... ...
	20 00 f4 d3 54 b3 20 00 74 c7 84 b9 3c c7 5c b8  //  ...T. .t...<.\.
	29 00 01 )                                       // )..
	
	IL_00dc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00e1:  ldloc.s 6
	IL_00e3:  ldc.i4.1 
	IL_00e4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_00e9:  ldloc.s 6
	IL_00eb:  ldc.i4.1 
	IL_00ec:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::set_Checked(bool)
	IL_00f1:  ldloc.s 6
	IL_00f3:  ldc.i4.3 
	IL_00f4:  ldc.i4.6 
	IL_00f5:  ldc.i4.0 
	IL_00f6:  ldc.i4.2 
	IL_00f7:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_00fc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0101:  ldloc.s 6
	IL_0103:  stfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkAll2
	IL_0108:  ldarg.0 
	IL_0109:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::'.ctor'()
	IL_010e:  stloc.s 6
	IL_0110:  ldloc.s 6
	IL_0112:  ldstr bytearray (
	91 c7 c5 c5 20 00 f4 d3 54 b3 20 00 90 c7 b4 cc  // .... ...T. .....
	d0 c5 20 00 e4 b4 b4 c5 20 00 88 c7 94 b2 20 00  // .. ..... ..... .
	0c d3 7c c7 c4 b3 20 00 91 c7 c5 c5 20 00 f4 d3  // ..|... ..... ...
	54 b3 20 00 74 c7 84 b9 3c c7 5c b8 20 00 14 bc  // T. .t...<.\. ...
	b8 af 30 ae 01 )                                 // ..0..
	
	IL_0117:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_011c:  ldloc.s 6
	IL_011e:  ldc.i4.1 
	IL_011f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0124:  ldloc.s 6
	IL_0126:  ldc.i4.3 
	IL_0127:  ldc.i4.4 
	IL_0128:  ldc.i4.0 
	IL_0129:  ldc.i4.2 
	IL_012a:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_012f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0134:  ldloc.s 6
	IL_0136:  stfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkSelf2
	IL_013b:  ldarg.0 
	IL_013c:  ldstr bytearray (
	0c d3 7c c7 20 00 1c c2 1c c1 94 b2 20 00 08 c7  // ..|. ....... ...
	c4 b3 b0 c6 20 00 d0 d0 c9 c0 30 ae 58 c7 20 00  // .... .....0.X. .
	27 00 74 c7 84 b9 27 00 20 00 15 c8 2c b8 fc ac  // '.t...'. ...,...
	20 00 19 ac b5 c2 c8 b2 e4 b2 2e 00 20 00 20 00  //  ........... . .
	64 00 65 00 73 00 6b 00 74 00 6f 00 70 00 2e 00  // d.e.s.k.t.o.p...
	69 00 6e 00 69 00 2c 00 20 00 54 00 68 00 75 00  // i.n.i.,. .T.h.u.
	6d 00 62 00 73 00 2e 00 64 00 62 00 2c 00 20 00  // m.b.s...d.b.,. .
	28 c2 40 ae 20 00 0c d3 7c c7 2c 00 20 00 65 00  // (.@. ...|.,. .e.
	78 00 65 00 b7 00 62 00 61 00 74 00 20 00 0c d3  // x.e...b.a.t. ...
	7c c7 40 c7 20 00 74 ac dc b4 ac b9 c0 c9 20 00  // |.@. .t....... .
	4a c5 b5 c2 c8 b2 e4 b2 2e 00 01 )               // J..........
	
	IL_0141:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Help(string)
	IL_0146:  stloc.s 7
	IL_0148:  ldloc.s 7
	IL_014a:  call valuetype [System.Drawing]System.Drawing.Color class SaryoTool.MainForm::get_Gray()
	IL_014f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0154:  ldloc.2 
	IL_0155:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_015a:  ldc.i4.5 
	IL_015b:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_0160:  dup 
	IL_0161:  ldc.i4.0 
	IL_0162:  ldloc.s 4
	IL_0164:  stelem.ref 
	IL_0165:  dup 
	IL_0166:  ldc.i4.1 
	IL_0167:  ldloc.s 5
	IL_0169:  stelem.ref 
	IL_016a:  dup 
	IL_016b:  ldc.i4.2 
	IL_016c:  ldarg.0 
	IL_016d:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkAll2
	IL_0172:  stelem.ref 
	IL_0173:  dup 
	IL_0174:  ldc.i4.3 
	IL_0175:  ldarg.0 
	IL_0176:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkSelf2
	IL_017b:  stelem.ref 
	IL_017c:  dup 
	IL_017d:  ldc.i4.4 
	IL_017e:  ldloc.s 7
	IL_0180:  stelem.ref 
	IL_0181:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_0186:  ldloc.0 
	IL_0187:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_018c:  ldloc.2 
	IL_018d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0192:  ldloc.0 
	IL_0193:  ret 
    } // end of method MainForm::BuildTab2

    // method line 96
    .method private hidebysig 
           instance default class Themed.Page BuildTab3 ()  cil managed 
    {
        // Method begins at RVA 0x6aec
	// Code size 1385 (0x569)
	.maxstack 6
	.locals init (
		class Themed.Page	V_0,
		class Themed.Page	V_1,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_2,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_3,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_4,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_5,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_6,
		class [System.Windows.Forms]System.Windows.Forms.RadioButton	V_7,
		class [System.Windows.Forms]System.Windows.Forms.RadioButton[]	V_8,
		int32	V_9,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_10,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_11,
		class [System.Windows.Forms]System.Windows.Forms.CheckBox	V_12,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_13,
		class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel	V_14,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_15,
		class [System.Windows.Forms]System.Windows.Forms.TextBox	V_16,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_17,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_18,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_19,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_20,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_21)
	IL_0000:  ldstr bytearray (
	60 24 20 00 0c d3 7c c7 44 c7 20 00 f4 d3 54 b3  // `$ ...|.D. ...T.
	d0 c5 20 00 23 b1 30 ae 01 )                     // .. .#.0..
	
	IL_0005:  newobj instance void class Themed.Page::'.ctor'(string)
	IL_000a:  stloc.1 
	IL_000b:  ldloc.1 
	IL_000c:  ldc.i4.8 
	IL_000d:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0012:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0017:  ldloc.1 
	IL_0018:  stloc.0 
	IL_0019:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_001e:  stloc.3 
	IL_001f:  ldloc.3 
	IL_0020:  ldc.i4.5 
	IL_0021:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0026:  ldloc.3 
	IL_0027:  ldc.i4.2 
	IL_0028:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_ColumnCount(int32)
	IL_002d:  ldloc.3 
	IL_002e:  stloc.2 
	IL_002f:  ldloc.2 
	IL_0030:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_0035:  ldc.i4.2 
	IL_0036:  ldc.r4 56.
	IL_003b:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0040:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_0045:  pop 
	IL_0046:  ldloc.2 
	IL_0047:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_ColumnStyles()
	IL_004c:  ldc.i4.2 
	IL_004d:  ldc.r4 44.
	IL_0052:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ColumnStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0057:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutColumnStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.ColumnStyle)
	IL_005c:  pop 
	IL_005d:  ldloc.0 
	IL_005e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0063:  ldloc.2 
	IL_0064:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0069:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_006e:  stloc.s 5
	IL_0070:  ldloc.s 5
	IL_0072:  ldc.i4.5 
	IL_0073:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0078:  ldloc.s 5
	IL_007a:  ldc.i4.1 
	IL_007b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_FlowDirection(valuetype [System.Windows.Forms]System.Windows.Forms.FlowDirection)
	IL_0080:  ldloc.s 5
	IL_0082:  ldc.i4.0 
	IL_0083:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_0088:  ldloc.s 5
	IL_008a:  ldc.i4.0 
	IL_008b:  ldc.i4.0 
	IL_008c:  ldc.i4.8 
	IL_008d:  ldc.i4.0 
	IL_008e:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0093:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0098:  ldloc.s 5
	IL_009a:  stloc.s 4
	IL_009c:  ldarg.0 
	IL_009d:  ldstr bytearray (
	f4 d3 54 b3 20 00 74 c7 84 b9 44 c7 20 00 15 c8  // ..T. .t...D. ...
	58 d5 94 b2 20 00 29 bc 95 bc 01 )               // X... .)....
	
	IL_00a2:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Lbl(string)
	IL_00a7:  stloc.s 6
	IL_00a9:  ldloc.s 6
	IL_00ab:  ldarg.0 
	IL_00ac:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_00b1:  ldc.i4.1 
	IL_00b2:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_00b7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_00bc:  ldloc.s 6
	IL_00be:  ldc.i4.3 
	IL_00bf:  ldc.i4.0 
	IL_00c0:  ldc.i4.0 
	IL_00c1:  ldc.i4.2 
	IL_00c2:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_00c7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_00cc:  ldarg.0 
	IL_00cd:  ldarg.0 
	IL_00ce:  ldstr bytearray (
	90 c7 d9 b3 3a 00 20 00 0c d3 7c c7 20 00 74 c7  // ....:. ...|. .t.
	84 b9 20 00 5d b0 58 c7 20 00 74 c7 f8 bb c0 c9  // .. .].X. .t.....
	20 00 88 bc 38 d6 28 00 5f 00 30 00 30 00 30 00  //  ...8.(._.0.0.0.
	31 00 29 00 7c b9 20 00 bc b5 b4 c5 20 00 f4 d3  // 1.).|. ..... ...
	54 b3 20 00 74 c7 84 b9 3c c7 5c b8 01 )         // T. .t...<.\..
	
	IL_00d3:  ldc.i4.1 
	IL_00d4:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_00d9:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbStrip
	IL_00de:  ldarg.0 
	IL_00df:  ldarg.0 
	IL_00e0:  ldstr bytearray (
	a9 ba 5d b8 20 00 c0 c9 15 c8 3a 00 20 00 24 c6  // ..]. .....:. .$.
	78 b9 bd ca 20 00 a9 ba 5d b8 58 c7 20 00 ac c0  // x... ...].X. ...
	cc b8 20 00 88 bc 38 d6 28 00 a0 cc b7 00 74 ac  // .. ...8.(.....t.
	29 00 d0 c5 20 00 de b9 b0 cd 20 00 23 b1 30 ae  // )... ..... .#.0.
	01 )                                             // .
	
	IL_00e5:  ldc.i4.0 
	IL_00e6:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_00eb:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	IL_00f0:  ldarg.0 
	IL_00f1:  ldarg.0 
	IL_00f2:  ldstr bytearray (
	0c d3 7c c7 20 00 74 c7 84 b9 20 00 f8 ad 00 b3  // ..|. .t... .....
	5c b8 20 00 f4 d3 54 b3 20 00 cc b9 e4 b4 30 ae  // \. ...T. .....0.
	20 00 28 00 0c d3 7c c7 20 00 58 d5 98 b0 d0 c5  //  .(...|. .X.....
	20 00 f4 d3 54 b3 20 00 58 d5 98 b0 29 00 01 )   //  ...T. .X...)..
	
	IL_00f7:  ldc.i4.0 
	IL_00f8:  call instance class [System.Windows.Forms]System.Windows.Forms.RadioButton class SaryoTool.MainForm::Radio(string, bool)
	IL_00fd:  stfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbSame
	IL_0102:  ldc.i4.3 
	IL_0103:  newarr [System.Windows.Forms]System.Windows.Forms.RadioButton
	IL_0108:  dup 
	IL_0109:  ldc.i4.0 
	IL_010a:  ldarg.0 
	IL_010b:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbStrip
	IL_0110:  stelem.ref 
	IL_0111:  dup 
	IL_0112:  ldc.i4.1 
	IL_0113:  ldarg.0 
	IL_0114:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	IL_0119:  stelem.ref 
	IL_011a:  dup 
	IL_011b:  ldc.i4.2 
	IL_011c:  ldarg.0 
	IL_011d:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbSame
	IL_0122:  stelem.ref 
	IL_0123:  stloc.s 8
	IL_0125:  ldc.i4.0 
	IL_0126:  stloc.s 9
	IL_0128:  br IL_015d

	IL_012d:  ldloc.s 8
	IL_012f:  ldloc.s 9
	IL_0131:  ldelem.ref 
	IL_0132:  stloc.s 7
	IL_0134:  ldloc.s 7
	IL_0136:  ldc.i4.6 
	IL_0137:  ldc.i4.3 
	IL_0138:  ldc.i4.0 
	IL_0139:  ldc.i4.1 
	IL_013a:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_013f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0144:  ldloc.s 7
	IL_0146:  ldarg.0 
	IL_0147:  ldftn instance void class SaryoTool.MainForm::'<BuildTab3>m__8'(object, class [mscorlib]System.EventArgs)
	IL_014d:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0152:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::add_CheckedChanged(class [mscorlib]System.EventHandler)
	IL_0157:  ldloc.s 9
	IL_0159:  ldc.i4.1 
	IL_015a:  add 
	IL_015b:  stloc.s 9
	IL_015d:  ldloc.s 9
	IL_015f:  ldloc.s 8
	IL_0161:  ldlen 
	IL_0162:  conv.i4 
	IL_0163:  blt IL_012d

	IL_0168:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_016d:  stloc.s 5
	IL_016f:  ldloc.s 5
	IL_0171:  ldc.i4.1 
	IL_0172:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0177:  ldloc.s 5
	IL_0179:  ldc.i4.0 
	IL_017a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_017f:  ldloc.s 5
	IL_0181:  ldc.i4.s 0x16
	IL_0183:  ldc.i4.4 
	IL_0184:  ldc.i4.0 
	IL_0185:  ldc.i4.0 
	IL_0186:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_018b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0190:  ldloc.s 5
	IL_0192:  stloc.s 10
	IL_0194:  ldarg.0 
	IL_0195:  ldarg.0 
	IL_0196:  ldc.i4.1 
	IL_0197:  ldc.i4.6 
	IL_0198:  ldc.i4.4 
	IL_0199:  call instance class [System.Windows.Forms]System.Windows.Forms.NumericUpDown class SaryoTool.MainForm::Num(int32, int32, int32)
	IL_019e:  stfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits3
	IL_01a3:  ldarg.0 
	IL_01a4:  ldarg.0 
	IL_01a5:  ldc.i4.1 
	IL_01a6:  ldc.i4.s 0x09
	IL_01a8:  ldc.i4.3 
	IL_01a9:  call instance class [System.Windows.Forms]System.Windows.Forms.NumericUpDown class SaryoTool.MainForm::Num(int32, int32, int32)
	IL_01ae:  stfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	IL_01b3:  ldarg.0 
	IL_01b4:  ldstr bytearray (
	20 00 20 00 20 00 ac c0 cc b8 20 00 88 bc 38 d6  //  . . ..... ...8.
	20 00 5c cd 8c c1 20 00 c8 b9 14 b5 20 00 18 c2  //  .\... ..... ...
	01 )                                             // .
	
	IL_01b9:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Lbl(string)
	IL_01be:  stloc.s 11
	IL_01c0:  ldloc.s 10
	IL_01c2:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_01c7:  ldc.i4.4 
	IL_01c8:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_01cd:  dup 
	IL_01ce:  ldc.i4.0 
	IL_01cf:  ldarg.0 
	IL_01d0:  ldstr bytearray (
	74 c7 f8 bb c0 c9 20 00 88 bc 38 d6 20 00 90 c7  // t..... ...8. ...
	bf b9 18 c2 01 )                                 // .....
	
	IL_01d5:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Lbl(string)
	IL_01da:  stelem.ref 
	IL_01db:  dup 
	IL_01dc:  ldc.i4.1 
	IL_01dd:  ldarg.0 
	IL_01de:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits3
	IL_01e3:  stelem.ref 
	IL_01e4:  dup 
	IL_01e5:  ldc.i4.2 
	IL_01e6:  ldloc.s 11
	IL_01e8:  stelem.ref 
	IL_01e9:  dup 
	IL_01ea:  ldc.i4.3 
	IL_01eb:  ldarg.0 
	IL_01ec:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	IL_01f1:  stelem.ref 
	IL_01f2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_01f7:  ldarg.0 
	IL_01f8:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_01fd:  ldarg.0 
	IL_01fe:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	IL_0203:  ldstr bytearray (
	5f 00 20 00 5c b8 20 00 98 b0 5c b2 20 00 70 c8  // _. .\. ...\. .p.
	01 ac 20 00 18 c2 85 c7 c8 b2 e4 b2 2e 00 20 00  // .. ........... .
	44 00 32 00 30 00 32 00 36 00 5f 00 50 00 30 00  // D.2.0.2.6._.P.0.
	31 00 5f 00 30 00 30 00 30 00 34 00 20 00 40 c6  // 1._.0.0.0.4. .@.
	20 00 44 00 4d 00 49 00 30 00 31 00 39 00 5f 00  //  .D.M.I.0.1.9._.
	30 00 31 00 5f 00 30 00 33 00 4b 00 30 00 30 00  // 0.1._.0.3.K.0.0.
	30 00 31 00 20 00 40 c7 20 00 33 00 c8 b9 14 b5  // 0.1. .@. .3.....
	2e 00 0a 00 88 bc 38 d6 7c b9 20 00 bc b5 e0 ac  // ......8.|. .....
	20 00 98 b0 74 ba 20 00 74 c7 f4 bc e4 b2 20 00  //  ...t. .t..... .
	e7 c9 44 c5 c0 c9 94 b2 20 00 bd ac b0 c6 28 00  // ..D..... .....(.
	08 c6 3a 00 20 00 44 00 32 00 30 00 32 00 36 00  // ..:. .D.2.0.2.6.
	5f 00 50 00 30 00 31 00 5f 00 30 00 30 00 30 00  // _.P.0.1._.0.0.0.
	34 00 20 00 92 21 20 00 44 00 32 00 30 00 32 00  // 4. ..! .D.2.0.2.
	36 00 5f 00 50 00 30 00 31 00 29 00 d0 c5 94 b2  // 6._.P.0.1.).....
	20 00 bc b5 c0 c9 20 00 4a c5 b5 c2 c8 b2 e4 b2  //  ..... .J.......
	2e 00 01 )                                       // ...
	
	IL_0208:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_020d:  ldarg.0 
	IL_020e:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_0213:  ldloc.s 11
	IL_0215:  ldarg.0 
	IL_0216:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_021b:  ldarg.0 
	IL_021c:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	IL_0221:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.ToolTip::GetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0226:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_022b:  ldarg.0 
	IL_022c:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::'.ctor'()
	IL_0231:  stloc.s 12
	IL_0233:  ldloc.s 12
	IL_0235:  ldstr bytearray (
	74 ac 20 00 f4 d3 54 b3 7c b9 20 00 a0 cc 20 00  // t. ...T.|. ... .
	f4 d3 54 b3 20 00 48 c5 d0 c5 20 00 23 b1 30 ae  // ..T. .H... .#.0.
	01 )                                             // .
	
	IL_023a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_023f:  ldloc.s 12
	IL_0241:  ldc.i4.1 
	IL_0242:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0247:  ldloc.s 12
	IL_0249:  ldc.i4.6 
	IL_024a:  ldc.i4.8 
	IL_024b:  ldc.i4.0 
	IL_024c:  ldc.i4.0 
	IL_024d:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0252:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0257:  ldloc.s 12
	IL_0259:  stfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkNest
	IL_025e:  ldarg.0 
	IL_025f:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_0264:  ldarg.0 
	IL_0265:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkNest
	IL_026a:  ldstr bytearray (
	08 c6 29 00 20 00 44 00 4d 00 49 00 30 00 31 00  // ..). .D.M.I.0.1.
	39 00 5f 00 30 00 31 00 5f 00 30 00 33 00 4b 00  // 9._.0.1._.0.3.K.
	30 00 30 00 30 00 31 00 5f 00 30 00 30 00 39 00  // 0.0.0.1._.0.0.9.
	20 00 92 21 20 00 44 00 4d 00 49 00 30 00 31 00  //  ..! .D.M.I.0.1.
	39 00 5f 00 30 00 31 00 5f 00 30 00 33 00 4b 00  // 9._.0.1._.0.3.K.
	30 00 30 00 30 00 31 00 5c 00 44 00 4d 00 49 00  // 0.0.0.1.\.D.M.I.
	30 00 31 00 39 00 5f 00 30 00 31 00 5f 00 30 00  // 0.1.9._.0.1._.0.
	33 00 4b 00 30 00 30 00 30 00 31 00 5f 00 30 00  // 3.K.0.0.0.1._.0.
	30 00 39 00 5c 00 0a 00 20 00 20 00 20 00 20 00  // 0.9.\... . . . .
	44 00 32 00 30 00 32 00 36 00 5f 00 50 00 30 00  // D.2.0.2.6._.P.0.
	31 00 5f 00 30 00 30 00 30 00 34 00 5f 00 30 00  // 1._.0.0.0.4._.0.
	30 00 30 00 31 00 20 00 92 21 20 00 44 00 32 00  // 0.0.1. ..! .D.2.
	30 00 32 00 36 00 5f 00 50 00 30 00 31 00 5f 00  // 0.2.6._.P.0.1._.
	30 00 30 00 30 00 34 00 5c 00 44 00 32 00 30 00  // 0.0.0.4.\.D.2.0.
	32 00 36 00 5f 00 50 00 30 00 31 00 5f 00 30 00  // 2.6._.P.0.1._.0.
	30 00 30 00 34 00 5f 00 30 00 30 00 30 00 31 00  // 0.0.4._.0.0.0.1.
	5c 00 0a 00 91 c7 c5 c5 20 00 f4 d3 54 b3 d0 c5  // \....... ...T...
	20 00 74 c7 f8 bb 20 00 30 b5 5c b8 20 00 88 c7  //  .t... .0.\. ...
	94 b2 20 00 74 ac 20 00 f4 d3 54 b3 c4 b3 20 00  // .. .t. ...T... .
	a0 cc 20 00 f4 d3 54 b3 20 00 48 c5 3c c7 5c b8  // .. ...T. .H.<.\.
	20 00 2e c6 41 ae c8 b2 e4 b2 2e 00 01 )         //  ...A........
	
	IL_026f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_0274:  ldarg.0 
	IL_0275:  ldstr bytearray (
	90 c7 d9 b3 3a 00 20 00 20 00 44 00 4d 00 49 00  // ....:. . .D.M.I.
	30 00 31 00 39 00 5f 00 30 00 31 00 5f 00 30 00  // 0.1.9._.0.1._.0.
	33 00 4b 00 30 00 30 00 30 00 31 00 5f 00 30 00  // 3.K.0.0.0.1._.0.
	30 00 39 00 5f 00 30 00 30 00 30 00 32 00 2e 00  // 0.9._.0.0.0.2...
	6a 00 70 00 67 00 20 00 92 21 20 00 44 00 4d 00  // j.p.g. ..! .D.M.
	49 00 30 00 31 00 39 00 5f 00 30 00 31 00 5f 00  // I.0.1.9._.0.1._.
	30 00 33 00 4b 00 30 00 30 00 30 00 31 00 5f 00  // 0.3.K.0.0.0.1._.
	30 00 30 00 39 00 20 00 f4 d3 54 b3 0a 00 20 00  // 0.0.9. ...T... .
	20 00 20 00 20 00 20 00 20 00 20 00 20 00 20 00  //  . . . . . . . .
	44 00 32 00 30 00 32 00 36 00 5f 00 50 00 30 00  // D.2.0.2.6._.P.0.
	31 00 5f 00 30 00 30 00 30 00 34 00 2e 00 70 00  // 1._.0.0.0.4...p.
	64 00 66 00 20 00 92 21 20 00 44 00 32 00 30 00  // d.f. ..! .D.2.0.
	32 00 36 00 5f 00 50 00 30 00 31 00 5f 00 30 00  // 2.6._.P.0.1._.0.
	30 00 30 00 34 00 20 00 f4 d3 54 b3 20 00 20 00  // 0.0.4. ...T. . .
	28 00 44 00 32 00 30 00 32 00 36 00 5f 00 50 00  // (.D.2.0.2.6._.P.
	30 00 31 00 20 00 5c b8 20 00 36 bb c0 c9 20 00  // 0.1. .\. .6... .
	4a c5 4c c7 29 00 0a 00 18 c2 d1 c9 15 c8 ac b9  // J.L.)...........
	88 bc 38 d6 98 cc fc b7 20 00 74 ac 20 00 88 bc  // ..8..... .t. ...
	38 d6 40 c6 20 00 74 c7 f8 bb c0 c9 20 00 88 bc  // 8.@. .t..... ...
	38 d6 00 ac 20 00 a8 ba 50 b4 20 00 34 00 90 c7  // 8... ...P. .4...
	ac b9 7c b7 20 00 f7 d5 08 ac b4 b9 20 00 4c b5  // ..|. ....... .L.
	94 b2 20 00 27 00 a9 ba 5d b8 20 00 c0 c9 15 c8  // .. .'...]. .....
	27 00 44 c7 20 00 f0 c4 38 c1 94 c6 2e 00 01 )   // '.D. ...8......
	
	IL_027a:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Help(string)
	IL_027f:  stloc.s 13
	IL_0281:  ldloc.s 13
	IL_0283:  call valuetype [System.Drawing]System.Drawing.Color class SaryoTool.MainForm::get_Gray()
	IL_0288:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_028d:  ldloc.s 13
	IL_028f:  ldc.i4.6 
	IL_0290:  ldc.i4.8 
	IL_0291:  ldc.i4.0 
	IL_0292:  ldc.i4.0 
	IL_0293:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0298:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_029d:  ldloc.s 4
	IL_029f:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_02a4:  ldc.i4.7 
	IL_02a5:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_02aa:  dup 
	IL_02ab:  ldc.i4.0 
	IL_02ac:  ldloc.s 6
	IL_02ae:  stelem.ref 
	IL_02af:  dup 
	IL_02b0:  ldc.i4.1 
	IL_02b1:  ldarg.0 
	IL_02b2:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbStrip
	IL_02b7:  stelem.ref 
	IL_02b8:  dup 
	IL_02b9:  ldc.i4.2 
	IL_02ba:  ldarg.0 
	IL_02bb:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	IL_02c0:  stelem.ref 
	IL_02c1:  dup 
	IL_02c2:  ldc.i4.3 
	IL_02c3:  ldarg.0 
	IL_02c4:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbSame
	IL_02c9:  stelem.ref 
	IL_02ca:  dup 
	IL_02cb:  ldc.i4.4 
	IL_02cc:  ldloc.s 10
	IL_02ce:  stelem.ref 
	IL_02cf:  dup 
	IL_02d0:  ldc.i4.5 
	IL_02d1:  ldarg.0 
	IL_02d2:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkNest
	IL_02d7:  stelem.ref 
	IL_02d8:  dup 
	IL_02d9:  ldc.i4.6 
	IL_02da:  ldloc.s 13
	IL_02dc:  stelem.ref 
	IL_02dd:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_02e2:  ldloc.2 
	IL_02e3:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_02e8:  ldloc.s 4
	IL_02ea:  ldc.i4.0 
	IL_02eb:  ldc.i4.0 
	IL_02ec:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_02f1:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::'.ctor'()
	IL_02f6:  stloc.3 
	IL_02f7:  ldloc.3 
	IL_02f8:  ldc.i4.5 
	IL_02f9:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_02fe:  ldloc.3 
	IL_02ff:  ldc.i4.4 
	IL_0300:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::set_RowCount(int32)
	IL_0305:  ldloc.3 
	IL_0306:  ldc.i4.0 
	IL_0307:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_030c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0311:  ldloc.3 
	IL_0312:  stloc.s 14
	IL_0314:  ldloc.s 14
	IL_0316:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_031b:  ldc.i4.1 
	IL_031c:  ldc.r4 22.
	IL_0321:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0326:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_032b:  pop 
	IL_032c:  ldloc.s 14
	IL_032e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_0333:  ldc.i4.2 
	IL_0334:  ldc.r4 100.
	IL_0339:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_033e:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_0343:  pop 
	IL_0344:  ldloc.s 14
	IL_0346:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_034b:  ldc.i4.1 
	IL_034c:  ldc.r4 34.
	IL_0351:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_0356:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_035b:  pop 
	IL_035c:  ldloc.s 14
	IL_035e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_RowStyles()
	IL_0363:  ldc.i4.1 
	IL_0364:  ldc.r4 18.
	IL_0369:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RowStyle::'.ctor'(valuetype [System.Windows.Forms]System.Windows.Forms.SizeType, float32)
	IL_036e:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.TableLayoutRowStyleCollection::Add(class [System.Windows.Forms]System.Windows.Forms.RowStyle)
	IL_0373:  pop 
	IL_0374:  ldarg.0 
	IL_0375:  ldstr bytearray (
	30 ae 00 c9 20 00 a9 ba 5d b8 20 00 14 20 20 00  // 0... ...]. ..  .
	ac c0 cc b8 38 cc 70 c8 54 cf dc b4 b7 00 18 c2  // ....8.p.T.......
	d1 c9 15 c8 ac b9 88 bc 38 d6 20 00 28 00 5c d5  // ........8. .(.\.
	20 00 04 c9 d0 c5 20 00 58 d5 98 b0 2c 00 20 00  //  ..... .X...,. .
	a0 cc b7 00 74 ac 20 00 1e c1 b4 c5 c4 b3 20 00  // ....t. ....... .
	28 b4 29 00 01 )                                 // (.)..
	
	IL_037a:  call instance class [System.Windows.Forms]System.Windows.Forms.Label class SaryoTool.MainForm::Lbl(string)
	IL_037f:  stloc.s 15
	IL_0381:  ldloc.s 15
	IL_0383:  ldc.i4.0 
	IL_0384:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0389:  ldloc.s 15
	IL_038b:  ldc.i4.5 
	IL_038c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_0391:  ldloc.s 15
	IL_0393:  ldc.i4.0 
	IL_0394:  ldc.i4.3 
	IL_0395:  ldc.i4.0 
	IL_0396:  ldc.i4.0 
	IL_0397:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_039c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_03a1:  ldarg.0 
	IL_03a2:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.TextBox::'.ctor'()
	IL_03a7:  stloc.s 16
	IL_03a9:  ldloc.s 16
	IL_03ab:  ldc.i4.1 
	IL_03ac:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_Multiline(bool)
	IL_03b1:  ldloc.s 16
	IL_03b3:  ldc.i4.2 
	IL_03b4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBox::set_ScrollBars(valuetype [System.Windows.Forms]System.Windows.Forms.ScrollBars)
	IL_03b9:  ldloc.s 16
	IL_03bb:  ldc.i4.5 
	IL_03bc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_03c1:  ldloc.s 16
	IL_03c3:  ldstr "Consolas"
	IL_03c8:  ldc.r4 9.5
	IL_03cd:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32)
	IL_03d2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_03d7:  ldloc.s 16
	IL_03d9:  ldc.i4.0 
	IL_03da:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_WordWrap(bool)
	IL_03df:  ldloc.s 16
	IL_03e1:  stfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_03e6:  ldarg.0 
	IL_03e7:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_03ec:  ldarg.0 
	IL_03ed:  ldftn instance void class SaryoTool.MainForm::'<BuildTab3>m__9'(object, class [mscorlib]System.EventArgs)
	IL_03f3:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_03f8:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_TextChanged(class [mscorlib]System.EventHandler)
	IL_03fd:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_0402:  stloc.s 5
	IL_0404:  ldloc.s 5
	IL_0406:  ldc.i4.5 
	IL_0407:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_040c:  ldloc.s 5
	IL_040e:  ldc.i4.0 
	IL_040f:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_0414:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0419:  ldloc.s 5
	IL_041b:  ldc.i4.0 
	IL_041c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_0421:  ldloc.s 5
	IL_0423:  stloc.s 17
	IL_0425:  ldarg.0 
	IL_0426:  ldstr bytearray (
	d1 c5 40 c1 d0 c5 1c c1 20 00 88 bd ec b7 24 c6  // ..@..... .....$.
	30 ae 26 20 01 )                                 // 0.& .
	
	IL_042b:  ldc.i4 130
	IL_0430:  ldc.i4.0 
	IL_0431:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_0436:  stloc.s 18
	IL_0438:  ldloc.s 18
	IL_043a:  ldarg.0 
	IL_043b:  ldftn instance void class SaryoTool.MainForm::'<BuildTab3>m__A'(object, class [mscorlib]System.EventArgs)
	IL_0441:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0446:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_044b:  ldarg.0 
	IL_044c:  ldstr bytearray (
	62 24 20 00 ed d0 58 c7 20 00 5c d4 d0 c5 1c c1  // b$ ...X. .\.....
	20 00 00 ac 38 c8 24 c6 30 ae 01 )               //  ...8.$.0..
	
	IL_0451:  ldc.i4 160
	IL_0456:  ldc.i4.0 
	IL_0457:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_045c:  stloc.s 19
	IL_045e:  ldloc.s 19
	IL_0460:  ldarg.0 
	IL_0461:  ldftn instance void class SaryoTool.MainForm::'<BuildTab3>m__B'(object, class [mscorlib]System.EventArgs)
	IL_0467:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_046c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0471:  ldarg.0 
	IL_0472:  ldstr bytearray (
	44 be b0 c6 30 ae 01 )                           // D...0..
	
	IL_0477:  ldc.i4.s 0x3c
	IL_0479:  ldc.i4.0 
	IL_047a:  call instance class [System.Windows.Forms]System.Windows.Forms.Button class SaryoTool.MainForm::Btn(string, int32, bool)
	IL_047f:  stloc.s 20
	IL_0481:  ldloc.s 20
	IL_0483:  ldarg.0 
	IL_0484:  ldftn instance void class SaryoTool.MainForm::'<BuildTab3>m__C'(object, class [mscorlib]System.EventArgs)
	IL_048a:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_048f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_Click(class [mscorlib]System.EventHandler)
	IL_0494:  ldloc.s 17
	IL_0496:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_049b:  ldc.i4.3 
	IL_049c:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	IL_04a1:  dup 
	IL_04a2:  ldc.i4.0 
	IL_04a3:  ldloc.s 18
	IL_04a5:  stelem.ref 
	IL_04a6:  dup 
	IL_04a7:  ldc.i4.1 
	IL_04a8:  ldloc.s 19
	IL_04aa:  stelem.ref 
	IL_04ab:  dup 
	IL_04ac:  ldc.i4.2 
	IL_04ad:  ldloc.s 20
	IL_04af:  stelem.ref 
	IL_04b0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	IL_04b5:  ldarg.0 
	IL_04b6:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_04bb:  ldloc.s 18
	IL_04bd:  ldstr bytearray (
	d1 c5 40 c1 58 c7 20 00 a8 ba e0 b4 20 00 78 ce  // ..@.X. ..... .x.
	d0 c5 1c c1 20 00 88 bc 38 d6 98 cc fc b7 20 00  // .... ...8..... .
	f4 bc 74 c7 94 b2 20 00 12 ac 28 00 2b c2 90 c7  // ..t... ...(.+...
	00 ac 20 00 e4 b4 b4 c5 04 ac 20 00 12 ac 29 00  // .. ....... ...).
	44 c7 20 00 a8 ba 50 b4 20 00 00 ac 38 c8 35 c6  // D. ...P. ...8.5.
	c8 b2 e4 b2 2e 00 01 )                           // .......
	
	IL_04c2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_04c7:  ldarg.0 
	IL_04c8:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_04cd:  ldloc.s 19
	IL_04cf:  ldstr bytearray (
	62 24 20 00 ed d0 20 00 5c d4 58 c7 20 00 50 b4  // b$ ... .\.X. .P.
	20 00 f4 c5 d0 c5 20 00 88 c7 94 b2 20 00 88 bc  //  ..... ..... ...
	38 d6 7c b9 20 00 a8 ba 50 b4 20 00 00 ac 38 c8  // 8.|. ...P. ...8.
	35 c6 c8 b2 e4 b2 2e 00 01 )                     // 5........
	
	IL_04d4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_04d9:  ldarg.0 
	IL_04da:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_04df:  stloc.s 21
	IL_04e1:  ldloc.s 21
	IL_04e3:  ldc.i4.5 
	IL_04e4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_04e9:  ldloc.s 21
	IL_04eb:  call valuetype [System.Drawing]System.Drawing.Color class SaryoTool.MainForm::get_Gray()
	IL_04f0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_04f5:  ldloc.s 21
	IL_04f7:  ldstr bytearray (
	30 00 1c ac 01 )                                 // 0....
	
	IL_04fc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0501:  ldloc.s 21
	IL_0503:  stfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblIdCount
	IL_0508:  ldloc.s 14
	IL_050a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_050f:  ldloc.s 15
	IL_0511:  ldc.i4.0 
	IL_0512:  ldc.i4.0 
	IL_0513:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0518:  ldloc.s 14
	IL_051a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_051f:  ldarg.0 
	IL_0520:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_0525:  ldc.i4.0 
	IL_0526:  ldc.i4.1 
	IL_0527:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_052c:  ldloc.s 14
	IL_052e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0533:  ldloc.s 17
	IL_0535:  ldc.i4.0 
	IL_0536:  ldc.i4.2 
	IL_0537:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_053c:  ldloc.s 14
	IL_053e:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_0543:  ldarg.0 
	IL_0544:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblIdCount
	IL_0549:  ldc.i4.0 
	IL_054a:  ldc.i4.3 
	IL_054b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0550:  ldarg.0 
	IL_0551:  ldloc.s 14
	IL_0553:  stfld class [System.Windows.Forms]System.Windows.Forms.Control SaryoTool.MainForm::idPanel
	IL_0558:  ldloc.2 
	IL_0559:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection class [System.Windows.Forms]System.Windows.Forms.TableLayoutPanel::get_Controls()
	IL_055e:  ldloc.s 14
	IL_0560:  ldc.i4.1 
	IL_0561:  ldc.i4.0 
	IL_0562:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TableLayoutControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control, int32, int32)
	IL_0567:  ldloc.0 
	IL_0568:  ret 
    } // end of method MainForm::BuildTab3

    // method line 97
    .method private hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.Button Btn (string text, int32 w, [opt] bool bold)  cil managed 
    {
	.param [3] = bool(false)
        // Method begins at RVA 0x7064
	// Code size 71 (0x47)
	.maxstack 5
	.locals init (
		class Themed.RButton	V_0,
		class Themed.RButton	V_1)
	IL_0000:  newobj instance void class Themed.RButton::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000d:  ldloc.1 
	IL_000e:  ldarg.2 
	IL_000f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	IL_0014:  ldloc.1 
	IL_0015:  ldc.i4.s 0x1e
	IL_0017:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	IL_001c:  ldloc.1 
	IL_001d:  ldc.i4.0 
	IL_001e:  ldc.i4.3 
	IL_001f:  ldc.i4.6 
	IL_0020:  ldc.i4.3 
	IL_0021:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0026:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_002b:  ldloc.1 
	IL_002c:  stloc.0 
	IL_002d:  ldarg.3 
	IL_002e:  brfalse IL_0045

	IL_0033:  ldloc.0 
	IL_0034:  ldarg.0 
	IL_0035:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_003a:  ldc.i4.1 
	IL_003b:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0040:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_0045:  ldloc.0 
	IL_0046:  ret 
    } // end of method MainForm::Btn

    // method line 98
    .method private hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.RadioButton Radio (string text, [opt] bool chk)  cil managed 
    {
	.param [2] = bool(false)
        // Method begins at RVA 0x70b8
	// Code size 45 (0x2d)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.RadioButton	V_0)
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.1 
	IL_000f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0014:  ldloc.0 
	IL_0015:  ldarg.2 
	IL_0016:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	IL_001b:  ldloc.0 
	IL_001c:  ldc.i4.3 
	IL_001d:  ldc.i4.2 
	IL_001e:  ldc.i4.s 0x0a
	IL_0020:  ldc.i4.2 
	IL_0021:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0026:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_002b:  ldloc.0 
	IL_002c:  ret 
    } // end of method MainForm::Radio

    // method line 99
    .method private hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.Label Lbl (string text)  cil managed 
    {
        // Method begins at RVA 0x70f4
	// Code size 37 (0x25)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.Label	V_0)
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.1 
	IL_000f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0014:  ldloc.0 
	IL_0015:  ldc.i4.3 
	IL_0016:  ldc.i4.6 
	IL_0017:  ldc.i4.3 
	IL_0018:  ldc.i4.0 
	IL_0019:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_001e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0023:  ldloc.0 
	IL_0024:  ret 
    } // end of method MainForm::Lbl

    // method line 100
    .method private hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.Label Help (string text)  cil managed 
    {
        // Method begins at RVA 0x7128
	// Code size 54 (0x36)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.Label	V_0)
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.1 
	IL_000f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	IL_0014:  ldloc.0 
	IL_0015:  ldc.i4.3 
	IL_0016:  ldc.i4.8 
	IL_0017:  ldc.i4.0 
	IL_0018:  ldc.i4.0 
	IL_0019:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_001e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0023:  ldloc.0 
	IL_0024:  ldc.i4.s 0x3c
	IL_0026:  ldc.i4.s 0x3c
	IL_0028:  ldc.i4.s 0x3c
	IL_002a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_002f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0034:  ldloc.0 
	IL_0035:  ret 
    } // end of method MainForm::Help

    // method line 101
    .method private hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.NumericUpDown Num (int32 min, int32 max, int32 val)  cil managed 
    {
        // Method begins at RVA 0x716c
	// Code size 87 (0x57)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.NumericUpDown	V_0,
		class [System.Windows.Forms]System.Windows.Forms.NumericUpDown	V_1)
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldarg.1 
	IL_0008:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	IL_000d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Minimum(valuetype [mscorlib]System.Decimal)
	IL_0012:  ldloc.1 
	IL_0013:  ldarg.2 
	IL_0014:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	IL_0019:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Maximum(valuetype [mscorlib]System.Decimal)
	IL_001e:  ldloc.1 
	IL_001f:  ldarg.3 
	IL_0020:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	IL_0025:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Value(valuetype [mscorlib]System.Decimal)
	IL_002a:  ldloc.1 
	IL_002b:  ldc.i4.s 0x3c
	IL_002d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	IL_0032:  ldloc.1 
	IL_0033:  ldc.i4.3 
	IL_0034:  ldc.i4.3 
	IL_0035:  ldc.i4.3 
	IL_0036:  ldc.i4.0 
	IL_0037:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_003c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0041:  ldloc.1 
	IL_0042:  stloc.0 
	IL_0043:  ldloc.0 
	IL_0044:  ldarg.0 
	IL_0045:  ldftn instance void class SaryoTool.MainForm::'<Num>m__D'(object, class [mscorlib]System.EventArgs)
	IL_004b:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_0050:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::add_ValueChanged(class [mscorlib]System.EventHandler)
	IL_0055:  ldloc.0 
	IL_0056:  ret 
    } // end of method MainForm::Num

    // method line 102
    .method private hidebysig 
           instance default class [System.Windows.Forms]System.Windows.Forms.GroupBox Group (string text, int32 w, int32 h)  cil managed 
    {
        // Method begins at RVA 0x71d0
	// Code size 90 (0x5a)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.GroupBox	V_0,
		class [System.Windows.Forms]System.Windows.Forms.GroupBox	V_1,
		class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel	V_2)
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.GroupBox::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000d:  ldloc.1 
	IL_000e:  ldarg.2 
	IL_000f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	IL_0014:  ldloc.1 
	IL_0015:  ldarg.3 
	IL_0016:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	IL_001b:  ldloc.1 
	IL_001c:  ldc.i4.0 
	IL_001d:  ldc.i4.0 
	IL_001e:  ldc.i4.0 
	IL_001f:  ldc.i4.4 
	IL_0020:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_0025:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_002a:  ldloc.1 
	IL_002b:  stloc.0 
	IL_002c:  ldloc.0 
	IL_002d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0032:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::'.ctor'()
	IL_0037:  stloc.2 
	IL_0038:  ldloc.2 
	IL_0039:  ldc.i4.5 
	IL_003a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_003f:  ldloc.2 
	IL_0040:  ldc.i4.0 
	IL_0041:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlowLayoutPanel::set_WrapContents(bool)
	IL_0046:  ldloc.2 
	IL_0047:  ldc.i4.0 
	IL_0048:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32)
	IL_004d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Margin(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0052:  ldloc.2 
	IL_0053:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_0058:  ldloc.0 
	IL_0059:  ret 
    } // end of method MainForm::Group

    // method line 103
    .method private hidebysig specialname 
           instance default string get_Root ()  cil managed 
    {
        // Method begins at RVA 0x7236
	// Code size 45 (0x2d)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_0006:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_000b:  dup 
	IL_000c:  brtrue IL_0017

	IL_0011:  pop 
	IL_0012:  ldsfld string [mscorlib]System.String::Empty
	IL_0017:  callvirt instance string string::Trim()
	IL_001c:  ldc.i4.1 
	IL_001d:  newarr [mscorlib]System.Char
	IL_0022:  dup 
	IL_0023:  ldc.i4.0 
	IL_0024:  ldc.i4.s 0x22
	IL_0026:  stelem.i2 
	IL_0027:  callvirt instance string string::Trim(char[])
	IL_002c:  ret 
    } // end of method MainForm::get_Root

    // method line 104
    .method private hidebysig 
           instance default void UpdateMapCount ()  cil managed 
    {
        // Method begins at RVA 0x7264
	// Code size 67 (0x43)
	.maxstack 4
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  call instance class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> class SaryoTool.MainForm::GetPairs()
	IL_0006:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::get_Count()
	IL_000b:  stloc.0 
	IL_000c:  ldarg.0 
	IL_000d:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblMapCount
	IL_0012:  ldloc.0 
	IL_0013:  brtrue IL_0022

	IL_0018:  ldstr bytearray (
	5c d4 00 ac 20 00 44 be b4 c5 20 00 88 c7 b5 c2  // \... .D... .....
	c8 b2 e4 b2 20 00 14 20 20 00 d1 c5 40 c1 20 00  // .... ..  ...@. .
	0c d3 7c c7 44 c7 20 00 88 bd ec b7 24 c6 70 ac  // ..|.D. .....$.p.
	98 b0 2c 00 20 00 d1 c5 40 c1 d0 c5 1c c1 20 00  // ..,. ...@..... .
	50 b4 20 00 f4 c5 44 c7 20 00 f5 bc ac c0 74 d5  // P. ...D. .....t.
	20 00 99 bd ec c5 23 b1 3c c7 38 c1 94 c6 01 )   //  .....#.<.8....
	
	IL_001d:  br IL_0037

	IL_0022:  ldstr bytearray (
	14 bc c0 af 20 00 74 c7 84 b9 20 00 01 )         // .... .t... ..
	
	IL_0027:  ldloc.0 
	IL_0028:  box [mscorlib]System.Int32
	IL_002d:  ldstr bytearray (
	04 c9 01 )                                       // ...
	
	IL_0032:  call string string::Concat(object, object, object)
	IL_0037:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_003c:  ldarg.0 
	IL_003d:  call instance void class SaryoTool.MainForm::ClearList()
	IL_0042:  ret 
    } // end of method MainForm::UpdateMapCount

    // method line 105
    .method private hidebysig 
           instance default class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>> GetPairs ()  cil managed 
    {
        // Method begins at RVA 0x72b4
	// Code size 192 (0xc0)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>	V_0,
		class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow	V_1,
		class [mscorlib]System.Collections.IEnumerator	V_2,
		string	V_3,
		string	V_4,
		class [mscorlib]System.IDisposable	V_5)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_000c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	IL_0011:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [mscorlib]System.Collections.IEnumerable::GetEnumerator()
	IL_0016:  stloc.2 
	.try { // 0
	  IL_0017:  br IL_0098

	  IL_001c:  ldloc.2 
	  IL_001d:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_0022:  castclass [System.Windows.Forms]System.Windows.Forms.DataGridViewRow
	  IL_0027:  stloc.1 
	  IL_0028:  ldloc.1 
	  IL_0029:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_IsNewRow()
	  IL_002e:  brfalse IL_0038

	  IL_0033:  leave IL_0098

	  IL_0038:  ldloc.1 
	  IL_0039:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_003e:  ldc.i4.0 
	  IL_003f:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_0044:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_Value()
	  IL_0049:  call string class [mscorlib]System.Convert::ToString(object)
	  IL_004e:  callvirt instance string string::Trim()
	  IL_0053:  stloc.3 
	  IL_0054:  ldloc.1 
	  IL_0055:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_005a:  ldc.i4.1 
	  IL_005b:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_0060:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_Value()
	  IL_0065:  call string class [mscorlib]System.Convert::ToString(object)
	  IL_006a:  callvirt instance string string::Trim()
	  IL_006f:  stloc.s 4
	  IL_0071:  ldloc.3 
	  IL_0072:  callvirt instance int32 string::get_Length()
	  IL_0077:  ldc.i4.0 
	  IL_0078:  ble IL_0098

	  IL_007d:  ldloc.s 4
	  IL_007f:  callvirt instance int32 string::get_Length()
	  IL_0084:  ldc.i4.0 
	  IL_0085:  ble IL_0098

	  IL_008a:  ldloc.0 
	  IL_008b:  ldloc.3 
	  IL_008c:  ldloc.s 4
	  IL_008e:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::'.ctor'(!0, !1)
	  IL_0093:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::Add(!0)
	  IL_0098:  ldloc.2 
	  IL_0099:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_009e:  brtrue IL_001c

	  IL_00a3:  leave IL_00be

	} // end .try 0
	finally  { // 0
	  IL_00a8:  ldloc.2 
	  IL_00a9:  isinst [mscorlib]System.IDisposable
	  IL_00ae:  dup 
	  IL_00af:  stloc.s 5
	  IL_00b1:  brfalse IL_00bd

	  IL_00b6:  ldloc.s 5
	  IL_00b8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00bd:  endfinally 
	} // end handler 0
	IL_00be:  ldloc.0 
	IL_00bf:  ret 
    } // end of method MainForm::GetPairs

    // method line 106
    .method private hidebysig 
           instance default void AddRows (class [mscorlib]System.Collections.Generic.List`1<string[]> rows, string source)  cil managed 
    {
        // Method begins at RVA 0x7390
	// Code size 574 (0x23e)
	.maxstack 5
	.locals init (
		class SaryoTool.MainForm/'<AddRows>c__AnonStorey4'	V_0,
		int32	V_1,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		string[]	V_6,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string[]>	V_7,
		string	V_8,
		string	V_9,
		string	V_10)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_000d:  ldloc.0 
	IL_000e:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_0013:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string[]>::get_Count()
	IL_0018:  ldc.i4.0 
	IL_0019:  ble IL_0040

	IL_001e:  ldloc.0 
	IL_001f:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_0024:  ldc.i4.0 
	IL_0025:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<string[]>::get_Item(int32)
	IL_002a:  call bool class SaryoTool.TableReader::LooksLikeHeader(string[])
	IL_002f:  brfalse IL_0040

	IL_0034:  ldloc.0 
	IL_0035:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_003a:  ldc.i4.0 
	IL_003b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string[]>::RemoveAt(int32)
	IL_0040:  ldloc.0 
	IL_0041:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_0046:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string[]>::get_Count()
	IL_004b:  brtrue IL_0056

	IL_0050:  ldc.i4.0 
	IL_0051:  br IL_007e

	IL_0056:  ldloc.0 
	IL_0057:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_005c:  ldsfld class [mscorlib]System.Func`2<string[],int32> SaryoTool.MainForm::'<>f__am$cache0'
	IL_0061:  brtrue.s IL_0074

	IL_0063:  ldnull 
	IL_0064:  ldftn int32 class SaryoTool.MainForm::'<AddRows>m__E'(string[])
	IL_006a:  newobj instance void class [mscorlib]System.Func`2<string[], int32>::'.ctor'(object, native int)
	IL_006f:  stsfld class [mscorlib]System.Func`2<string[],int32> SaryoTool.MainForm::'<>f__am$cache0'
	IL_0074:  ldsfld class [mscorlib]System.Func`2<string[],int32> SaryoTool.MainForm::'<>f__am$cache0'
	IL_0079:  call int32 class [System.Core]System.Linq.Enumerable::Max<string[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	IL_007e:  stloc.1 
	IL_007f:  ldc.i4.0 
	IL_0080:  ldloc.1 
	IL_0081:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> class [System.Core]System.Linq.Enumerable::Range(int32, int32)
	IL_0086:  ldloc.0 
	IL_0087:  ldftn instance bool class SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::'<>m__0'(int32)
	IL_008d:  newobj instance void class [mscorlib]System.Func`2<int32, bool>::'.ctor'(object, native int)
	IL_0092:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0097:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_009c:  stloc.2 
	IL_009d:  ldloc.2 
	IL_009e:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_00a3:  ldc.i4.0 
	IL_00a4:  ble IL_00b5

	IL_00a9:  ldloc.2 
	IL_00aa:  ldc.i4.0 
	IL_00ab:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_00b0:  br IL_00b6

	IL_00b5:  ldc.i4.0 
	IL_00b6:  stloc.3 
	IL_00b7:  ldloc.2 
	IL_00b8:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_00bd:  ldc.i4.1 
	IL_00be:  ble IL_00cf

	IL_00c3:  ldloc.2 
	IL_00c4:  ldc.i4.1 
	IL_00c5:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_00ca:  br IL_00d0

	IL_00cf:  ldc.i4.1 
	IL_00d0:  stloc.s 4
	IL_00d2:  ldloc.2 
	IL_00d3:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_00d8:  ldc.i4.2 
	IL_00d9:  ble IL_00f5

	IL_00de:  ldarg.0 
	IL_00df:  ldloc.0 
	IL_00e0:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_00e5:  ldloc.2 
	IL_00e6:  ldloca.s 3
	IL_00e8:  ldloca.s 4
	IL_00ea:  call instance bool class SaryoTool.MainForm::PickColumns(class [mscorlib]System.Collections.Generic.List`1<string[]>, class [mscorlib]System.Collections.Generic.List`1<int32>, [out] int32&, [out] int32&)
	IL_00ef:  brtrue IL_00f5

	IL_00f4:  ret 
	IL_00f5:  ldloc.2 
	IL_00f6:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_00fb:  ldc.i4.2 
	IL_00fc:  bge IL_0117

	IL_0101:  ldarg.0 
	IL_0102:  ldstr bytearray (
	50 b4 20 00 f4 c5 28 00 04 d6 ac c7 20 00 74 c7  // P. ...(..... .t.
	84 b9 2c 00 20 00 c8 c0 20 00 74 c7 84 b9 29 00  // ..,. ... .t...).
	74 c7 20 00 88 c7 94 b2 20 00 5c d4 00 ac 20 00  // t. ..... .\... .
	44 d5 94 c6 69 d5 c8 b2 e4 b2 2e 00 01 )         // D...i........
	
	IL_0107:  ldarg.0 
	IL_0108:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_010d:  ldc.i4.0 
	IL_010e:  ldc.i4.s 0x40
	IL_0110:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_0115:  pop 
	IL_0116:  ret 
	IL_0117:  ldc.i4.0 
	IL_0118:  stloc.s 5
	IL_011a:  ldarg.0 
	IL_011b:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0120:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::SuspendLayout()
	IL_0125:  ldloc.0 
	IL_0126:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_012b:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string[]>::GetEnumerator()
	IL_0130:  stloc.s 7
	.try { // 0
	  IL_0132:  br IL_01c4

	  IL_0137:  ldloca.s 7
	  IL_0139:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string[]>::get_Current()
	  IL_013e:  stloc.s 6
	  IL_0140:  ldloc.3 
	  IL_0141:  ldloc.s 6
	  IL_0143:  ldlen 
	  IL_0144:  conv.i4 
	  IL_0145:  bge IL_0158

	  IL_014a:  ldloc.s 6
	  IL_014c:  ldloc.3 
	  IL_014d:  ldelem.ref 
	  IL_014e:  callvirt instance string string::Trim()
	  IL_0153:  br IL_015d

	  IL_0158:  ldsfld string [mscorlib]System.String::Empty
	  IL_015d:  stloc.s 8
	  IL_015f:  ldloc.s 4
	  IL_0161:  ldloc.s 6
	  IL_0163:  ldlen 
	  IL_0164:  conv.i4 
	  IL_0165:  bge IL_0179

	  IL_016a:  ldloc.s 6
	  IL_016c:  ldloc.s 4
	  IL_016e:  ldelem.ref 
	  IL_016f:  callvirt instance string string::Trim()
	  IL_0174:  br IL_017e

	  IL_0179:  ldsfld string [mscorlib]System.String::Empty
	  IL_017e:  stloc.s 9
	  IL_0180:  ldloc.s 8
	  IL_0182:  callvirt instance int32 string::get_Length()
	  IL_0187:  brtrue IL_019d

	  IL_018c:  ldloc.s 9
	  IL_018e:  callvirt instance int32 string::get_Length()
	  IL_0193:  brtrue IL_019d

	  IL_0198:  leave IL_01c4

	  IL_019d:  ldarg.0 
	  IL_019e:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	  IL_01a3:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	  IL_01a8:  ldc.i4.2 
	  IL_01a9:  newarr [mscorlib]System.Object
	  IL_01ae:  dup 
	  IL_01af:  ldc.i4.0 
	  IL_01b0:  ldloc.s 8
	  IL_01b2:  stelem.ref 
	  IL_01b3:  dup 
	  IL_01b4:  ldc.i4.1 
	  IL_01b5:  ldloc.s 9
	  IL_01b7:  stelem.ref 
	  IL_01b8:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection::Add(object[])
	  IL_01bd:  pop 
	  IL_01be:  ldloc.s 5
	  IL_01c0:  ldc.i4.1 
	  IL_01c1:  add 
	  IL_01c2:  stloc.s 5
	  IL_01c4:  ldloca.s 7
	  IL_01c6:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string[]>::MoveNext()
	  IL_01cb:  brtrue IL_0137

	  IL_01d0:  leave IL_01e3

	} // end .try 0
	finally  { // 0
	  IL_01d5:  ldloca.s 7
	  IL_01d7:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string[]>
	  IL_01dd:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01e2:  endfinally 
	} // end handler 0
	IL_01e3:  ldarg.0 
	IL_01e4:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_01e9:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::ResumeLayout()
	IL_01ee:  ldarg.0 
	IL_01ef:  call instance void class SaryoTool.MainForm::UpdateMapCount()
	IL_01f4:  ldarg.0 
	IL_01f5:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblMapCount
	IL_01fa:  dup 
	IL_01fb:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_0200:  stloc.s 10
	IL_0202:  ldc.i4.6 
	IL_0203:  newarr [mscorlib]System.Object
	IL_0208:  dup 
	IL_0209:  ldc.i4.0 
	IL_020a:  ldloc.s 10
	IL_020c:  stelem.ref 
	IL_020d:  dup 
	IL_020e:  ldc.i4.1 
	IL_020f:  ldstr "  ("
	IL_0214:  stelem.ref 
	IL_0215:  dup 
	IL_0216:  ldc.i4.2 
	IL_0217:  ldarg.2 
	IL_0218:  stelem.ref 
	IL_0219:  dup 
	IL_021a:  ldc.i4.3 
	IL_021b:  ldstr bytearray (
	d0 c5 1c c1 20 00 01 )                           // .... ..
	
	IL_0220:  stelem.ref 
	IL_0221:  dup 
	IL_0222:  ldc.i4.4 
	IL_0223:  ldloc.s 5
	IL_0225:  box [mscorlib]System.Int32
	IL_022a:  stelem.ref 
	IL_022b:  dup 
	IL_022c:  ldc.i4.5 
	IL_022d:  ldstr bytearray (
	04 c9 20 00 94 cd 00 ac 29 00 01 )               // .. .....)..
	
	IL_0232:  stelem.ref 
	IL_0233:  call string string::Concat(object[])
	IL_0238:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_023d:  ret 
    } // end of method MainForm::AddRows

    // method line 107
    .method private hidebysig 
           instance default void LoadTableFile (string path)  cil managed 
    {
        // Method begins at RVA 0x75ec
	// Code size 208 (0xd0)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog	V_0,
		class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog	V_1,
		class [mscorlib]System.Collections.Generic.List`1<string[]>	V_2,
		class [mscorlib]System.Exception	V_3)
	IL_0000:  ldarg.1 
	IL_0001:  brtrue IL_0050

	IL_0006:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog::'.ctor'()
	IL_000b:  stloc.1 
	IL_000c:  ldloc.1 
	IL_000d:  ldstr bytearray (
	d1 c5 40 c1 b7 00 43 00 53 00 56 00 20 00 0c d3  // ..@...C.S.V. ...
	7c c7 7c 00 2a 00 2e 00 78 00 6c 00 73 00 78 00  // |.|.*...x.l.s.x.
	3b 00 2a 00 2e 00 78 00 6c 00 73 00 6d 00 3b 00  // ;.*...x.l.s.m.;.
	2a 00 2e 00 63 00 73 00 76 00 3b 00 2a 00 2e 00  // *...c.s.v.;.*...
	74 00 78 00 74 00 3b 00 2a 00 2e 00 78 00 6c 00  // t.x.t.;.*...x.l.
	73 00 7c 00 a8 ba e0 b4 20 00 0c d3 7c c7 7c 00  // s.|..... ...|.|.
	2a 00 2e 00 2a 00 01 )                           // *...*..
	
	IL_0012:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FileDialog::set_Filter(string)
	IL_0017:  ldloc.1 
	IL_0018:  ldstr bytearray (
	74 c7 84 b9 20 00 14 bc b8 af 30 ae 20 00 5c d4  // t... .....0. .\.
	20 00 88 bd ec b7 24 c6 30 ae 01 )               //  .....$.0..
	
	IL_001d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FileDialog::set_Title(string)
	IL_0022:  ldloc.1 
	IL_0023:  stloc.0 
	.try { // 0
	  IL_0024:  ldloc.0 
	  IL_0025:  ldarg.0 
	  IL_0026:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_002b:  ldc.i4.1 
	  IL_002c:  beq IL_0036

	  IL_0031:  leave IL_00cf

	  IL_0036:  ldloc.0 
	  IL_0037:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.FileDialog::get_FileName()
	  IL_003c:  starg.s 1
	  IL_003e:  leave IL_0050

	} // end .try 0
	finally  { // 0
	  IL_0043:  ldloc.0 
	  IL_0044:  brfalse IL_004f

	  IL_0049:  ldloc.0 
	  IL_004a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004f:  endfinally 
	} // end handler 0
	.try { // 1
	  IL_0050:  ldarg.1 
	  IL_0051:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::Read(string)
	  IL_0056:  stloc.2 
	  IL_0057:  ldarg.0 
	  IL_0058:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	  IL_005d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	  IL_0062:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection::get_Count()
	  IL_0067:  ldc.i4.1 
	  IL_0068:  ble IL_0097

	  IL_006d:  ldarg.0 
	  IL_006e:  ldstr bytearray (
	5c d4 d0 c5 20 00 74 c7 f8 bb 20 00 b4 b0 a9 c6  // \... .t... .....
	74 c7 20 00 88 c7 b5 c2 c8 b2 e4 b2 2e 00 20 00  // t. ........... .
	c0 c9 b0 c6 e0 ac 20 00 c8 c0 5c b8 20 00 88 bd  // ...... ...\. ...
	ec b7 2c c6 4c ae 94 c6 3f 00 0a 00 28 00 27 00  // ..,.L...?...(.'.
	44 c5 c8 b2 94 c6 27 00 7c b9 20 00 04 b2 74 b9  // D.....'.|. ...t.
	74 ba 20 00 44 c5 98 b7 d0 c5 20 00 67 b3 99 bd  // t. .D..... .g...
	85 c7 c8 b2 e4 b2 2e 00 29 00 01 )               // ........)..
	
	  IL_0073:  ldarg.0 
	  IL_0074:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_0079:  ldc.i4.4 
	  IL_007a:  ldc.i4.s 0x20
	  IL_007c:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	  IL_0081:  ldc.i4.6 
	  IL_0082:  bne.un IL_0097

	  IL_0087:  ldarg.0 
	  IL_0088:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	  IL_008d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	  IL_0092:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection::Clear()
	  IL_0097:  ldarg.0 
	  IL_0098:  ldloc.2 
	  IL_0099:  ldarg.1 
	  IL_009a:  call string class [mscorlib]System.IO.Path::GetFileName(string)
	  IL_009f:  call instance void class SaryoTool.MainForm::AddRows(class [mscorlib]System.Collections.Generic.List`1<string[]>, string)
	  IL_00a4:  leave IL_00cf

	} // end .try 1
	catch class [mscorlib]System.Exception { // 1
	  IL_00a9:  stloc.3 
	  IL_00aa:  ldarg.0 
	  IL_00ab:  ldstr bytearray (
	88 bd ec b7 24 c6 c0 c9 20 00 bb ba 88 d5 b5 c2  // ....$... .......
	c8 b2 e4 b2 2e 00 0a 00 0a 00 01 )               // ...........
	
	  IL_00b0:  ldloc.3 
	  IL_00b1:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_00b6:  call string string::Concat(string, string)
	  IL_00bb:  ldarg.0 
	  IL_00bc:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_00c1:  ldc.i4.0 
	  IL_00c2:  ldc.i4.s 0x30
	  IL_00c4:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	  IL_00c9:  pop 
	  IL_00ca:  leave IL_00cf

	} // end handler 1
	IL_00cf:  ret 
    } // end of method MainForm::LoadTableFile

    // method line 108
    .method private hidebysig 
           instance default void PasteTable ()  cil managed 
    {
        // Method begins at RVA 0x76e4
	// Code size 73 (0x49)
	.maxstack 3
	.locals init (
		string	V_0)
	IL_0000:  ldsfld string [mscorlib]System.String::Empty
	IL_0005:  stloc.0 
	.try { // 0
	  IL_0006:  call string class [System.Windows.Forms]System.Windows.Forms.Clipboard::GetText()
	  IL_000b:  stloc.0 
	  IL_000c:  leave IL_0017

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0011:  pop 
	  IL_0012:  leave IL_0017

	} // end handler 0
	IL_0017:  ldloc.0 
	IL_0018:  call bool string::IsNullOrWhiteSpace(string)
	IL_001d:  brfalse IL_0035

	IL_0022:  ldarg.0 
	IL_0023:  ldstr bytearray (
	f5 bc ac c0 1c b4 20 00 b4 b0 a9 c6 74 c7 20 00  // ...... .....t. .
	c6 c5 b5 c2 c8 b2 e4 b2 2e 00 20 00 d1 c5 40 c1  // .......... ...@.
	d0 c5 1c c1 20 00 50 b4 20 00 f4 c5 44 c7 20 00  // .... .P. ...D. .
	20 c1 dd d0 74 d5 20 00 43 00 74 00 72 00 6c 00  //  ...t. .C.t.r.l.
	2b 00 43 00 20 00 5c d5 20 00 a4 b4 20 00 e4 b2  // +.C. .\. ... ...
	dc c2 20 00 0c b2 ec b7 20 00 fc c8 38 c1 94 c6  // .. ..... ...8...
	2e 00 01 )                                       // ...
	
	IL_0028:  ldarg.0 
	IL_0029:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_002e:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string)
	IL_0033:  pop 
	IL_0034:  ret 
	IL_0035:  ldarg.0 
	IL_0036:  ldloc.0 
	IL_0037:  ldc.i4.s 0x09
	IL_0039:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::ParseDelimited(string, char)
	IL_003e:  ldstr bytearray (
	99 bd ec c5 23 b1 30 ae 01 )                     // ....#.0..
	
	IL_0043:  call instance void class SaryoTool.MainForm::AddRows(class [mscorlib]System.Collections.Generic.List`1<string[]>, string)
	IL_0048:  ret 
    } // end of method MainForm::PasteTable

    // method line 109
    .method private hidebysig 
           instance default void SwapTable ()  cil managed 
    {
        // Method begins at RVA 0x774c
	// Code size 285 (0x11d)
	.maxstack 4
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow	V_0,
		class [mscorlib]System.Collections.IEnumerator	V_1,
		object	V_2,
		class [mscorlib]System.IDisposable	V_3,
		string	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0006:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	IL_000b:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [mscorlib]System.Collections.IEnumerable::GetEnumerator()
	IL_0010:  stloc.1 
	.try { // 0
	  IL_0011:  br IL_0078

	  IL_0016:  ldloc.1 
	  IL_0017:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_001c:  castclass [System.Windows.Forms]System.Windows.Forms.DataGridViewRow
	  IL_0021:  stloc.0 
	  IL_0022:  ldloc.0 
	  IL_0023:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_IsNewRow()
	  IL_0028:  brfalse IL_0032

	  IL_002d:  leave IL_0078

	  IL_0032:  ldloc.0 
	  IL_0033:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_0038:  ldc.i4.0 
	  IL_0039:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_003e:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_Value()
	  IL_0043:  stloc.2 
	  IL_0044:  ldloc.0 
	  IL_0045:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_004a:  ldc.i4.0 
	  IL_004b:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_0050:  ldloc.0 
	  IL_0051:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_0056:  ldc.i4.1 
	  IL_0057:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_005c:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_Value()
	  IL_0061:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::set_Value(object)
	  IL_0066:  ldloc.0 
	  IL_0067:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_006c:  ldc.i4.1 
	  IL_006d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_0072:  ldloc.2 
	  IL_0073:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::set_Value(object)
	  IL_0078:  ldloc.1 
	  IL_0079:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_007e:  brtrue IL_0016

	  IL_0083:  leave IL_009c

	} // end .try 0
	finally  { // 0
	  IL_0088:  ldloc.1 
	  IL_0089:  isinst [mscorlib]System.IDisposable
	  IL_008e:  dup 
	  IL_008f:  stloc.3 
	  IL_0090:  brfalse IL_009b

	  IL_0095:  ldloc.3 
	  IL_0096:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_009b:  endfinally 
	} // end handler 0
	IL_009c:  ldarg.0 
	IL_009d:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_00a2:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_00a7:  ldc.i4.0 
	IL_00a8:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection::get_Item(int32)
	IL_00ad:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn::get_HeaderText()
	IL_00b2:  stloc.s 4
	IL_00b4:  ldarg.0 
	IL_00b5:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_00ba:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_00bf:  ldc.i4.0 
	IL_00c0:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection::get_Item(int32)
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_00cb:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_00d0:  ldc.i4.1 
	IL_00d1:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection::get_Item(int32)
	IL_00d6:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn::get_HeaderText()
	IL_00db:  ldstr bytearray (
	c8 c0 20 00 74 c7 84 b9 01 )                     // .. .t....
	
	IL_00e0:  ldstr bytearray (
	04 d6 ac c7 20 00 74 c7 84 b9 01 )               // .... .t....
	
	IL_00e5:  callvirt instance string string::Replace(string, string)
	IL_00ea:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn::set_HeaderText(string)
	IL_00ef:  ldarg.0 
	IL_00f0:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_00f5:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Columns()
	IL_00fa:  ldc.i4.1 
	IL_00fb:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumnCollection::get_Item(int32)
	IL_0100:  ldloc.s 4
	IL_0102:  ldstr bytearray (
	04 d6 ac c7 20 00 74 c7 84 b9 01 )               // .... .t....
	
	IL_0107:  ldstr bytearray (
	c8 c0 20 00 74 c7 84 b9 01 )                     // .. .t....
	
	IL_010c:  callvirt instance string string::Replace(string, string)
	IL_0111:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewColumn::set_HeaderText(string)
	IL_0116:  ldarg.0 
	IL_0117:  call instance void class SaryoTool.MainForm::UpdateMapCount()
	IL_011c:  ret 
    } // end of method MainForm::SwapTable

    // method line 110
    .method private hidebysig 
           instance default bool PickColumns (class [mscorlib]System.Collections.Generic.List`1<string[]> rows, class [mscorlib]System.Collections.Generic.List`1<int32> used, int32& ca, int32& cb)  cil managed 
    {
        // Method begins at RVA 0x7888
	// Code size 681 (0x2a9)
	.maxstack 7
	.locals init (
		class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'	V_0,
		class [mscorlib]System.Func`2<int32, string>	V_1,
		class [System.Windows.Forms]System.Windows.Forms.Form	V_2,
		class [System.Windows.Forms]System.Windows.Forms.Form	V_3,
		class [System.Windows.Forms]System.Windows.Forms.ComboBox	V_4,
		class [System.Windows.Forms]System.Windows.Forms.ComboBox	V_5,
		class [System.Windows.Forms]System.Windows.Forms.ComboBox	V_6,
		int32	V_7,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>	V_8,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_9,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_10,
		class [System.Windows.Forms]System.Windows.Forms.Button	V_11,
		class [System.Windows.Forms]System.Windows.Forms.Label	V_12,
		bool	V_13)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::rows
	IL_000d:  ldloc.0 
	IL_000e:  ldftn instance string class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::'<>m__0'(int32)
	IL_0014:  newobj instance void class [mscorlib]System.Func`2<int32, string>::'.ctor'(object, native int)
	IL_0019:  stloc.1 
	IL_001a:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Form::'.ctor'()
	IL_001f:  stloc.3 
	IL_0020:  ldloc.3 
	IL_0021:  ldstr bytearray (
	b4 c5 90 b2 20 00 f4 c5 44 c7 20 00 f8 c4 4c ae  // .... ...D. ...L.
	94 c6 3f 00 01 )                                 // ..?..
	
	IL_0026:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_002b:  ldloc.3 
	IL_002c:  ldc.i4.3 
	IL_002d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_FormBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FormBorderStyle)
	IL_0032:  ldloc.3 
	IL_0033:  ldc.i4.4 
	IL_0034:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_StartPosition(valuetype [System.Windows.Forms]System.Windows.Forms.FormStartPosition)
	IL_0039:  ldloc.3 
	IL_003a:  ldc.i4.0 
	IL_003b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MinimizeBox(bool)
	IL_0040:  ldloc.3 
	IL_0041:  ldc.i4.0 
	IL_0042:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_MaximizeBox(bool)
	IL_0047:  ldloc.3 
	IL_0048:  ldc.i4 440
	IL_004d:  ldc.i4 150
	IL_0052:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_0057:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_ClientSize(valuetype [System.Drawing]System.Drawing.Size)
	IL_005c:  ldloc.3 
	IL_005d:  ldarg.0 
	IL_005e:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0063:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_0068:  ldloc.3 
	IL_0069:  stloc.2 
	.try { // 1
	  IL_006a:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::'.ctor'()
	  IL_006f:  stloc.s 5
	  IL_0071:  ldloc.s 5
	  IL_0073:  ldc.i4.2 
	  IL_0074:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::set_DropDownStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ComboBoxStyle)
	  IL_0079:  ldloc.s 5
	  IL_007b:  ldc.i4.s 0x6e
	  IL_007d:  ldc.i4.s 0x12
	  IL_007f:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0084:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	  IL_0089:  ldloc.s 5
	  IL_008b:  ldc.i4 310
	  IL_0090:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	  IL_0095:  ldloc.s 5
	  IL_0097:  stloc.s 4
	  IL_0099:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::'.ctor'()
	  IL_009e:  stloc.s 5
	  IL_00a0:  ldloc.s 5
	  IL_00a2:  ldc.i4.2 
	  IL_00a3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::set_DropDownStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ComboBoxStyle)
	  IL_00a8:  ldloc.s 5
	  IL_00aa:  ldc.i4.s 0x6e
	  IL_00ac:  ldc.i4.s 0x36
	  IL_00ae:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_00b3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	  IL_00b8:  ldloc.s 5
	  IL_00ba:  ldc.i4 310
	  IL_00bf:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	  IL_00c4:  ldloc.s 5
	  IL_00c6:  stloc.s 6
	  IL_00c8:  ldarg.2 
	  IL_00c9:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	  IL_00ce:  stloc.s 8
	  .try { // 0
	    IL_00d0:  br IL_0108

	    IL_00d5:  ldloca.s 8
	    IL_00d7:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	    IL_00dc:  stloc.s 7
	    IL_00de:  ldloc.s 4
	    IL_00e0:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ComboBox/ObjectCollection class [System.Windows.Forms]System.Windows.Forms.ComboBox::get_Items()
	    IL_00e5:  ldloc.1 
	    IL_00e6:  ldloc.s 7
	    IL_00e8:  callvirt instance !1 class [mscorlib]System.Func`2<int32, string>::Invoke(!0)
	    IL_00ed:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ComboBox/ObjectCollection::Add(object)
	    IL_00f2:  pop 
	    IL_00f3:  ldloc.s 6
	    IL_00f5:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ComboBox/ObjectCollection class [System.Windows.Forms]System.Windows.Forms.ComboBox::get_Items()
	    IL_00fa:  ldloc.1 
	    IL_00fb:  ldloc.s 7
	    IL_00fd:  callvirt instance !1 class [mscorlib]System.Func`2<int32, string>::Invoke(!0)
	    IL_0102:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ComboBox/ObjectCollection::Add(object)
	    IL_0107:  pop 
	    IL_0108:  ldloca.s 8
	    IL_010a:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	    IL_010f:  brtrue IL_00d5

	    IL_0114:  leave IL_0127

	  } // end .try 0
	  finally  { // 0
	    IL_0119:  ldloca.s 8
	    IL_011b:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	    IL_0121:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0126:  endfinally 
	  } // end handler 0
	  IL_0127:  ldloc.s 4
	  IL_0129:  ldc.i4.0 
	  IL_012a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListControl::set_SelectedIndex(int32)
	  IL_012f:  ldloc.s 6
	  IL_0131:  ldc.i4.1 
	  IL_0132:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListControl::set_SelectedIndex(int32)
	  IL_0137:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Button::'.ctor'()
	  IL_013c:  stloc.s 10
	  IL_013e:  ldloc.s 10
	  IL_0140:  ldstr bytearray (
	55 d6 78 c7 01 )                                 // U.x..
	
	  IL_0145:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	  IL_014a:  ldloc.s 10
	  IL_014c:  ldc.i4.1 
	  IL_014d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Button::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	  IL_0152:  ldloc.s 10
	  IL_0154:  ldc.i4 250
	  IL_0159:  ldc.i4.s 0x68
	  IL_015b:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0160:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	  IL_0165:  ldloc.s 10
	  IL_0167:  ldc.i4.s 0x50
	  IL_0169:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	  IL_016e:  ldloc.s 10
	  IL_0170:  ldc.i4.s 0x1c
	  IL_0172:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	  IL_0177:  ldloc.s 10
	  IL_0179:  stloc.s 9
	  IL_017b:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Button::'.ctor'()
	  IL_0180:  stloc.s 10
	  IL_0182:  ldloc.s 10
	  IL_0184:  ldstr bytearray (
	e8 cd 8c c1 01 )                                 // .....
	
	  IL_0189:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	  IL_018e:  ldloc.s 10
	  IL_0190:  ldc.i4.2 
	  IL_0191:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Button::set_DialogResult(valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult)
	  IL_0196:  ldloc.s 10
	  IL_0198:  ldc.i4 340
	  IL_019d:  ldc.i4.s 0x68
	  IL_019f:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_01a4:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	  IL_01a9:  ldloc.s 10
	  IL_01ab:  ldc.i4.s 0x50
	  IL_01ad:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Width(int32)
	  IL_01b2:  ldloc.s 10
	  IL_01b4:  ldc.i4.s 0x1c
	  IL_01b6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	  IL_01bb:  ldloc.s 10
	  IL_01bd:  stloc.s 11
	  IL_01bf:  ldloc.2 
	  IL_01c0:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	  IL_01c5:  ldc.i4.6 
	  IL_01c6:  newarr [System.Windows.Forms]System.Windows.Forms.Control
	  IL_01cb:  dup 
	  IL_01cc:  ldc.i4.0 
	  IL_01cd:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	  IL_01d2:  stloc.s 12
	  IL_01d4:  ldloc.s 12
	  IL_01d6:  ldstr bytearray (
	04 d6 ac c7 20 00 74 c7 84 b9 20 00 f4 c5 01 )   // .... .t... ....
	
	  IL_01db:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	  IL_01e0:  ldloc.s 12
	  IL_01e2:  ldc.i4.s 0x0e
	  IL_01e4:  ldc.i4.s 0x16
	  IL_01e6:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_01eb:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	  IL_01f0:  ldloc.s 12
	  IL_01f2:  ldc.i4.1 
	  IL_01f3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	  IL_01f8:  ldloc.s 12
	  IL_01fa:  stelem.ref 
	  IL_01fb:  dup 
	  IL_01fc:  ldc.i4.1 
	  IL_01fd:  ldloc.s 4
	  IL_01ff:  stelem.ref 
	  IL_0200:  dup 
	  IL_0201:  ldc.i4.2 
	  IL_0202:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.Label::'.ctor'()
	  IL_0207:  stloc.s 12
	  IL_0209:  ldloc.s 12
	  IL_020b:  ldstr bytearray (
	c8 c0 20 00 74 c7 84 b9 20 00 f4 c5 01 )         // .. .t... ....
	
	  IL_0210:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	  IL_0215:  ldloc.s 12
	  IL_0217:  ldc.i4.s 0x0e
	  IL_0219:  ldc.i4.s 0x3a
	  IL_021b:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0220:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Location(valuetype [System.Drawing]System.Drawing.Point)
	  IL_0225:  ldloc.s 12
	  IL_0227:  ldc.i4.1 
	  IL_0228:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AutoSize(bool)
	  IL_022d:  ldloc.s 12
	  IL_022f:  stelem.ref 
	  IL_0230:  dup 
	  IL_0231:  ldc.i4.3 
	  IL_0232:  ldloc.s 6
	  IL_0234:  stelem.ref 
	  IL_0235:  dup 
	  IL_0236:  ldc.i4.4 
	  IL_0237:  ldloc.s 9
	  IL_0239:  stelem.ref 
	  IL_023a:  dup 
	  IL_023b:  ldc.i4.5 
	  IL_023c:  ldloc.s 11
	  IL_023e:  stelem.ref 
	  IL_023f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.Control[])
	  IL_0244:  ldloc.2 
	  IL_0245:  ldloc.s 9
	  IL_0247:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_AcceptButton(class [System.Windows.Forms]System.Windows.Forms.IButtonControl)
	  IL_024c:  ldloc.2 
	  IL_024d:  ldloc.s 11
	  IL_024f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_CancelButton(class [System.Windows.Forms]System.Windows.Forms.IButtonControl)
	  IL_0254:  ldloc.2 
	  IL_0255:  ldarg.0 
	  IL_0256:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.Form::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_025b:  ldc.i4.1 
	  IL_025c:  beq IL_0269

	  IL_0261:  ldc.i4.0 
	  IL_0262:  stloc.s 13
	  IL_0264:  leave IL_02a6

	  IL_0269:  ldarg.3 
	  IL_026a:  ldarg.2 
	  IL_026b:  ldloc.s 4
	  IL_026d:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ListControl::get_SelectedIndex()
	  IL_0272:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Item(int32)
	  IL_0277:  stind.i4 
	  IL_0278:  ldarg.s 4
	  IL_027a:  ldarg.2 
	  IL_027b:  ldloc.s 6
	  IL_027d:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.ListControl::get_SelectedIndex()
	  IL_0282:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Item(int32)
	  IL_0287:  stind.i4 
	  IL_0288:  ldarg.3 
	  IL_0289:  ldind.i4 
	  IL_028a:  ldarg.s 4
	  IL_028c:  ldind.i4 
	  IL_028d:  ceq 
	  IL_028f:  ldc.i4.0 
	  IL_0290:  ceq 
	  IL_0292:  stloc.s 13
	  IL_0294:  leave IL_02a6

	} // end .try 1
	finally  { // 1
	  IL_0299:  ldloc.2 
	  IL_029a:  brfalse IL_02a5

	  IL_029f:  ldloc.2 
	  IL_02a0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_02a5:  endfinally 
	} // end handler 1
	IL_02a6:  ldloc.s 13
	IL_02a8:  ret 
    } // end of method MainForm::PickColumns

    // method line 111
    .method private hidebysig 
           instance default class [mscorlib]System.Collections.Generic.List`1<string> GetIds ()  cil managed 
    {
        // Method begins at RVA 0x7b74
	// Code size 95 (0x5f)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_0006:  callvirt instance string[] class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::get_Lines()
	IL_000b:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache1'
	IL_0010:  brtrue.s IL_0023

	IL_0012:  ldnull 
	IL_0013:  ldftn string class SaryoTool.MainForm::'<GetIds>m__F'(string)
	IL_0019:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_001e:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache1'
	IL_0023:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache1'
	IL_0028:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_002d:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__am$cache2'
	IL_0032:  brtrue.s IL_0045

	IL_0034:  ldnull 
	IL_0035:  ldftn bool class SaryoTool.MainForm::'<GetIds>m__10'(string)
	IL_003b:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0040:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__am$cache2'
	IL_0045:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__am$cache2'
	IL_004a:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_004f:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_0054:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Distinct<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!!0>)
	IL_0059:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_005e:  ret 
    } // end of method MainForm::GetIds

    // method line 112
    .method private hidebysig 
           instance default void UpdateIdCount ()  cil managed 
    {
        // Method begins at RVA 0x7bdf
	// Code size 38 (0x26)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblIdCount
	IL_0006:  ldarg.0 
	IL_0007:  call instance class [mscorlib]System.Collections.Generic.List`1<string> class SaryoTool.MainForm::GetIds()
	IL_000c:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0011:  box [mscorlib]System.Int32
	IL_0016:  ldstr bytearray (
	1c ac 01 )                                       // ...
	
	IL_001b:  call string string::Concat(object, object)
	IL_0020:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0025:  ret 
    } // end of method MainForm::UpdateIdCount

    // method line 113
    .method private hidebysig 
           instance default void UpdateIdPanel ()  cil managed 
    {
        // Method begins at RVA 0x7c06
	// Code size 34 (0x22)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.Control SaryoTool.MainForm::idPanel
	IL_0006:  brfalse IL_0021

	IL_000b:  ldarg.0 
	IL_000c:  ldfld class [System.Windows.Forms]System.Windows.Forms.Control SaryoTool.MainForm::idPanel
	IL_0011:  ldarg.0 
	IL_0012:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	IL_0017:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	IL_001c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_0021:  ret 
    } // end of method MainForm::UpdateIdPanel

    // method line 114
    .method private hidebysig 
           instance default void AppendIds (class [mscorlib]System.Collections.Generic.IEnumerable`1<string> ids, string source)  cil managed 
    {
        // Method begins at RVA 0x7c2c
	// Code size 287 (0x11f)
	.maxstack 5
	.locals init (
		class SaryoTool.MainForm/'<AppendIds>c__AnonStorey8'	V_0,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_1,
		string	V_2)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<AppendIds>c__AnonStorey8'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  call instance class [mscorlib]System.Collections.Generic.List`1<string> class SaryoTool.MainForm::GetIds()
	IL_000d:  ldsfld class [mscorlib]System.StringComparer SaryoTool.Util::IC
	IL_0012:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>, class [mscorlib]System.Collections.Generic.IEqualityComparer`1<!0>)
	IL_0017:  stfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.MainForm/'<AppendIds>c__AnonStorey8'::have
	IL_001c:  ldarg.1 
	IL_001d:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache3'
	IL_0022:  brtrue.s IL_0035

	IL_0024:  ldnull 
	IL_0025:  ldftn string class SaryoTool.MainForm::'<AppendIds>m__11'(string)
	IL_002b:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	IL_0030:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache3'
	IL_0035:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache3'
	IL_003a:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_003f:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__mg$cache0'
	IL_0044:  brtrue.s IL_0057

	IL_0046:  ldnull 
	IL_0047:  ldftn bool class SaryoTool.TableReader::LooksLikeId(string)
	IL_004d:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0052:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__mg$cache0'
	IL_0057:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__mg$cache0'
	IL_005c:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0061:  ldloc.0 
	IL_0062:  ldftn instance bool class SaryoTool.MainForm/'<AppendIds>c__AnonStorey8'::'<>m__0'(string)
	IL_0068:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_006d:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0072:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0077:  stloc.1 
	IL_0078:  ldarg.0 
	IL_0079:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_007e:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_0083:  ldc.i4.0 
	IL_0084:  newarr [mscorlib]System.Char
	IL_0089:  callvirt instance string string::TrimEnd(char[])
	IL_008e:  stloc.2 
	IL_008f:  ldarg.0 
	IL_0090:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_0095:  ldloc.2 
	IL_0096:  callvirt instance int32 string::get_Length()
	IL_009b:  ldc.i4.0 
	IL_009c:  ble IL_00b1

	IL_00a1:  ldloc.2 
	IL_00a2:  call string class [mscorlib]System.Environment::get_NewLine()
	IL_00a7:  call string string::Concat(string, string)
	IL_00ac:  br IL_00b6

	IL_00b1:  ldsfld string [mscorlib]System.String::Empty
	IL_00b6:  call string class [mscorlib]System.Environment::get_NewLine()
	IL_00bb:  ldloc.1 
	IL_00bc:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_00c1:  call string string::Concat(string, string)
	IL_00c6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_00cb:  ldarg.0 
	IL_00cc:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblIdCount
	IL_00d1:  ldc.i4.6 
	IL_00d2:  newarr [mscorlib]System.Object
	IL_00d7:  dup 
	IL_00d8:  ldc.i4.0 
	IL_00d9:  ldarg.0 
	IL_00da:  call instance class [mscorlib]System.Collections.Generic.List`1<string> class SaryoTool.MainForm::GetIds()
	IL_00df:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_00e4:  box [mscorlib]System.Int32
	IL_00e9:  stelem.ref 
	IL_00ea:  dup 
	IL_00eb:  ldc.i4.1 
	IL_00ec:  ldstr bytearray (
	1c ac 20 00 20 00 28 00 01 )                     // .. . .(..
	
	IL_00f1:  stelem.ref 
	IL_00f2:  dup 
	IL_00f3:  ldc.i4.2 
	IL_00f4:  ldarg.2 
	IL_00f5:  stelem.ref 
	IL_00f6:  dup 
	IL_00f7:  ldc.i4.3 
	IL_00f8:  ldstr bytearray (
	d0 c5 1c c1 20 00 01 )                           // .... ..
	
	IL_00fd:  stelem.ref 
	IL_00fe:  dup 
	IL_00ff:  ldc.i4.4 
	IL_0100:  ldloc.1 
	IL_0101:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0106:  box [mscorlib]System.Int32
	IL_010b:  stelem.ref 
	IL_010c:  dup 
	IL_010d:  ldc.i4.5 
	IL_010e:  ldstr bytearray (
	1c ac 20 00 94 cd 00 ac 29 00 01 )               // .. .....)..
	
	IL_0113:  stelem.ref 
	IL_0114:  call string string::Concat(object[])
	IL_0119:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_011e:  ret 
    } // end of method MainForm::AppendIds

    // method line 115
    .method private hidebysig 
           instance default void LoadIdsFile (string path)  cil managed 
    {
        // Method begins at RVA 0x7d58
	// Code size 188 (0xbc)
	.maxstack 5
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog	V_0,
		class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog	V_1,
		class [mscorlib]System.Exception	V_2)
	IL_0000:  ldarg.1 
	IL_0001:  brtrue IL_0050

	IL_0006:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog::'.ctor'()
	IL_000b:  stloc.1 
	IL_000c:  ldloc.1 
	IL_000d:  ldstr bytearray (
	d1 c5 40 c1 b7 00 43 00 53 00 56 00 20 00 0c d3  // ..@...C.S.V. ...
	7c c7 7c 00 2a 00 2e 00 78 00 6c 00 73 00 78 00  // |.|.*...x.l.s.x.
	3b 00 2a 00 2e 00 78 00 6c 00 73 00 6d 00 3b 00  // ;.*...x.l.s.m.;.
	2a 00 2e 00 63 00 73 00 76 00 3b 00 2a 00 2e 00  // *...c.s.v.;.*...
	74 00 78 00 74 00 3b 00 2a 00 2e 00 78 00 6c 00  // t.x.t.;.*...x.l.
	73 00 7c 00 a8 ba e0 b4 20 00 0c d3 7c c7 7c 00  // s.|..... ...|.|.
	2a 00 2e 00 2a 00 01 )                           // *...*..
	
	IL_0012:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FileDialog::set_Filter(string)
	IL_0017:  ldloc.1 
	IL_0018:  ldstr bytearray (
	30 ae 00 c9 20 00 a9 ba 5d b8 20 00 88 bd ec b7  // 0... ...]. .....
	24 c6 30 ae 01 )                                 // $.0..
	
	IL_001d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FileDialog::set_Title(string)
	IL_0022:  ldloc.1 
	IL_0023:  stloc.0 
	.try { // 0
	  IL_0024:  ldloc.0 
	  IL_0025:  ldarg.0 
	  IL_0026:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_002b:  ldc.i4.1 
	  IL_002c:  beq IL_0036

	  IL_0031:  leave IL_00bb

	  IL_0036:  ldloc.0 
	  IL_0037:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.FileDialog::get_FileName()
	  IL_003c:  starg.s 1
	  IL_003e:  leave IL_0050

	} // end .try 0
	finally  { // 0
	  IL_0043:  ldloc.0 
	  IL_0044:  brfalse IL_004f

	  IL_0049:  ldloc.0 
	  IL_004a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004f:  endfinally 
	} // end handler 0
	.try { // 1
	  IL_0050:  ldarg.0 
	  IL_0051:  ldarg.1 
	  IL_0052:  call class [mscorlib]System.Collections.Generic.List`1<string[]> class SaryoTool.TableReader::Read(string)
	  IL_0057:  ldsfld class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> SaryoTool.MainForm::'<>f__am$cache4'
	  IL_005c:  brtrue.s IL_006f

	  IL_005e:  ldnull 
	  IL_005f:  ldftn class [mscorlib]System.Collections.Generic.IEnumerable`1<string> class SaryoTool.MainForm::'<LoadIdsFile>m__12'(string[])
	  IL_0065:  newobj instance void class [mscorlib]System.Func`2<string[], class [mscorlib]System.Collections.Generic.IEnumerable`1<string>>::'.ctor'(object, native int)
	  IL_006a:  stsfld class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> SaryoTool.MainForm::'<>f__am$cache4'
	  IL_006f:  ldsfld class [mscorlib]System.Func`2<string[],class [mscorlib]System.Collections.Generic.IEnumerable`1<string>> SaryoTool.MainForm::'<>f__am$cache4'
	  IL_0074:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::SelectMany<string[], string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1>>)
	  IL_0079:  ldarg.1 
	  IL_007a:  call string class [mscorlib]System.IO.Path::GetFileName(string)
	  IL_007f:  call instance void class SaryoTool.MainForm::AppendIds(class [mscorlib]System.Collections.Generic.IEnumerable`1<string>, string)
	  IL_0084:  ldarg.0 
	  IL_0085:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	  IL_008a:  ldc.i4.1 
	  IL_008b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_0090:  leave IL_00bb

	} // end .try 1
	catch class [mscorlib]System.Exception { // 1
	  IL_0095:  stloc.2 
	  IL_0096:  ldarg.0 
	  IL_0097:  ldstr bytearray (
	88 bd ec b7 24 c6 c0 c9 20 00 bb ba 88 d5 b5 c2  // ....$... .......
	c8 b2 e4 b2 2e 00 0a 00 0a 00 01 )               // ...........
	
	  IL_009c:  ldloc.2 
	  IL_009d:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_00a2:  call string string::Concat(string, string)
	  IL_00a7:  ldarg.0 
	  IL_00a8:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_00ad:  ldc.i4.0 
	  IL_00ae:  ldc.i4.s 0x30
	  IL_00b0:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	  IL_00b5:  pop 
	  IL_00b6:  leave IL_00bb

	} // end handler 1
	IL_00bb:  ret 
    } // end of method MainForm::LoadIdsFile

    // method line 116
    .method private hidebysig 
           instance default void IdsFromTable ()  cil managed 
    {
        // Method begins at RVA 0x7e3c
	// Code size 203 (0xcb)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0,
		class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow	V_1,
		class [mscorlib]System.Collections.IEnumerator	V_2,
		class [mscorlib]System.IDisposable	V_3)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_000c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	IL_0011:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [mscorlib]System.Collections.IEnumerable::GetEnumerator()
	IL_0016:  stloc.2 
	.try { // 0
	  IL_0017:  br IL_0070

	  IL_001c:  ldloc.2 
	  IL_001d:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_0022:  castclass [System.Windows.Forms]System.Windows.Forms.DataGridViewRow
	  IL_0027:  stloc.1 
	  IL_0028:  ldloc.1 
	  IL_0029:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_IsNewRow()
	  IL_002e:  brfalse IL_0038

	  IL_0033:  leave IL_0070

	  IL_0038:  ldloc.0 
	  IL_0039:  ldloc.1 
	  IL_003a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_003f:  ldc.i4.0 
	  IL_0040:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_0045:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_Value()
	  IL_004a:  call string class [mscorlib]System.Convert::ToString(object)
	  IL_004f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_0054:  ldloc.0 
	  IL_0055:  ldloc.1 
	  IL_0056:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_Cells()
	  IL_005b:  ldc.i4.1 
	  IL_005c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellCollection::get_Item(int32)
	  IL_0061:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_Value()
	  IL_0066:  call string class [mscorlib]System.Convert::ToString(object)
	  IL_006b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_0070:  ldloc.2 
	  IL_0071:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_0076:  brtrue IL_001c

	  IL_007b:  leave IL_0094

	} // end .try 0
	finally  { // 0
	  IL_0080:  ldloc.2 
	  IL_0081:  isinst [mscorlib]System.IDisposable
	  IL_0086:  dup 
	  IL_0087:  stloc.3 
	  IL_0088:  brfalse IL_0093

	  IL_008d:  ldloc.3 
	  IL_008e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0093:  endfinally 
	} // end handler 0
	IL_0094:  ldloc.0 
	IL_0095:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_009a:  brtrue IL_00b2

	IL_009f:  ldarg.0 
	IL_00a0:  ldstr bytearray (
	62 24 20 00 ed d0 58 c7 20 00 5c d4 00 ac 20 00  // b$ ...X. .\... .
	44 be b4 c5 20 00 88 c7 b5 c2 c8 b2 e4 b2 2e 00  // D... ...........
	01 )                                             // .
	
	IL_00a5:  ldarg.0 
	IL_00a6:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_00ab:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string)
	IL_00b0:  pop 
	IL_00b1:  ret 
	IL_00b2:  ldarg.0 
	IL_00b3:  ldloc.0 
	IL_00b4:  ldstr bytearray (
	62 24 20 00 ed d0 20 00 5c d4 01 )               // b$ ... .\..
	
	IL_00b9:  call instance void class SaryoTool.MainForm::AppendIds(class [mscorlib]System.Collections.Generic.IEnumerable`1<string>, string)
	IL_00be:  ldarg.0 
	IL_00bf:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	IL_00c4:  ldc.i4.1 
	IL_00c5:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	IL_00ca:  ret 
    } // end of method MainForm::IdsFromTable

    // method line 117
    .method private hidebysig 
           instance default class [mscorlib]System.Func`1<class SaryoTool.Plan> MakePlanner ()  cil managed 
    {
        // Method begins at RVA 0x7f24
	// Code size 579 (0x243)
	.maxstack 5
	.locals init (
		class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'	V_0,
		int32	V_1,
		class SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'	V_2)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  call instance string class SaryoTool.MainForm::get_Root()
	IL_000d:  stfld string SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::root
	IL_0012:  ldloc.0 
	IL_0013:  ldfld string SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::root
	IL_0018:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	IL_001d:  brtrue IL_0044

	IL_0022:  ldarg.0 
	IL_0023:  ldstr bytearray (
	91 c7 c5 c5 20 00 f4 d3 54 b3 7c b9 20 00 3e cc  // .... ...T.|. .>.
	44 c7 20 00 18 c2 20 00 c6 c5 b5 c2 c8 b2 e4 b2  // D. ... .........
	2e 00 0a 00 01 )                                 // .....
	
	IL_0028:  ldloc.0 
	IL_0029:  ldfld string SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::root
	IL_002e:  call string string::Concat(string, string)
	IL_0033:  ldarg.0 
	IL_0034:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_0039:  ldc.i4.0 
	IL_003a:  ldc.i4.s 0x30
	IL_003c:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_0041:  pop 
	IL_0042:  ldnull 
	IL_0043:  ret 
	IL_0044:  ldarg.0 
	IL_0045:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_004a:  callvirt instance class Themed.Page class Themed.PageHost::get_SelectedTab()
	IL_004f:  ldarg.0 
	IL_0050:  ldfld class Themed.Page SaryoTool.MainForm::pageRename
	IL_0055:  bne.un IL_0060

	IL_005a:  ldc.i4.0 
	IL_005b:  br IL_007d

	IL_0060:  ldarg.0 
	IL_0061:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_0066:  callvirt instance class Themed.Page class Themed.PageHost::get_SelectedTab()
	IL_006b:  ldarg.0 
	IL_006c:  ldfld class Themed.Page SaryoTool.MainForm::pageNumber
	IL_0071:  bne.un IL_007c

	IL_0076:  ldc.i4.1 
	IL_0077:  br IL_007d

	IL_007c:  ldc.i4.2 
	IL_007d:  stloc.1 
	IL_007e:  newobj instance void class SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'.ctor'()
	IL_0083:  stloc.2 
	IL_0084:  ldloc.2 
	IL_0085:  ldloc.0 
	IL_0086:  stfld class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9' SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>f__ref$9'
	IL_008b:  ldloc.1 
	IL_008c:  brfalse IL_009d

	IL_0091:  ldloc.1 
	IL_0092:  ldc.i4.1 
	IL_0093:  beq IL_012f

	IL_0098:  br IL_018a

	IL_009d:  ldloc.2 
	IL_009e:  ldarg.0 
	IL_009f:  call instance class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> class SaryoTool.MainForm::GetPairs()
	IL_00a4:  stfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::pairs
	IL_00a9:  ldloc.2 
	IL_00aa:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::pairs
	IL_00af:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>>::get_Count()
	IL_00b4:  brtrue IL_00cd

	IL_00b9:  ldarg.0 
	IL_00ba:  ldstr bytearray (
	62 24 20 00 ed d0 58 c7 20 00 5c d4 00 ac 20 00  // b$ ...X. .\... .
	44 be b4 c5 20 00 88 c7 b5 c2 c8 b2 e4 b2 2e 00  // D... ...........
	0a 00 d1 c5 40 c1 20 00 0c d3 7c c7 44 c7 20 00  // ....@. ...|.D. .
	88 bd ec b7 24 c6 70 ac 98 b0 2c 00 20 00 d1 c5  // ....$.p...,. ...
	40 c1 d0 c5 1c c1 20 00 50 b4 20 00 f4 c5 44 c7  // @..... .P. ...D.
	20 00 f5 bc ac c0 74 d5 20 00 5b 00 99 bd ec c5  //  .....t. .[.....
	23 b1 30 ae 5d 00 20 00 58 d5 38 c1 94 c6 2e 00  // #.0.]. .X.8.....
	01 )                                             // .
	
	IL_00bf:  ldarg.0 
	IL_00c0:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_00c5:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string)
	IL_00ca:  pop 
	IL_00cb:  ldnull 
	IL_00cc:  ret 
	IL_00cd:  ldloc.2 
	IL_00ce:  ldarg.0 
	IL_00cf:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbFiles
	IL_00d4:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	IL_00d9:  brfalse IL_00e4

	IL_00de:  ldc.i4.1 
	IL_00df:  br IL_00fb

	IL_00e4:  ldarg.0 
	IL_00e5:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbDirs
	IL_00ea:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	IL_00ef:  brfalse IL_00fa

	IL_00f4:  ldc.i4.2 
	IL_00f5:  br IL_00fb

	IL_00fa:  ldc.i4.0 
	IL_00fb:  stfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::target
	IL_0100:  ldloc.2 
	IL_0101:  ldarg.0 
	IL_0102:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkRec1
	IL_0107:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	IL_010c:  stfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::rec
	IL_0111:  ldloc.2 
	IL_0112:  ldarg.0 
	IL_0113:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbExact
	IL_0118:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	IL_011d:  stfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::exact
	IL_0122:  ldloc.2 
	IL_0123:  ldftn instance class SaryoTool.Plan class SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>m__0'()
	IL_0129:  newobj instance void class [mscorlib]System.Func`1<class SaryoTool.Plan>::'.ctor'(object, native int)
	IL_012e:  ret 
	IL_012f:  ldloc.2 
	IL_0130:  ldarg.0 
	IL_0131:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits2
	IL_0136:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	IL_013b:  call int32 valuetype [mscorlib]System.Decimal::op_Explicit(valuetype [mscorlib]System.Decimal)
	IL_0140:  stfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::d2
	IL_0145:  ldloc.2 
	IL_0146:  ldarg.0 
	IL_0147:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numStart2
	IL_014c:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	IL_0151:  call int32 valuetype [mscorlib]System.Decimal::op_Explicit(valuetype [mscorlib]System.Decimal)
	IL_0156:  stfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::s2
	IL_015b:  ldloc.2 
	IL_015c:  ldarg.0 
	IL_015d:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkAll2
	IL_0162:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	IL_0167:  stfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::all
	IL_016c:  ldloc.2 
	IL_016d:  ldarg.0 
	IL_016e:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkSelf2
	IL_0173:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	IL_0178:  stfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::self
	IL_017d:  ldloc.2 
	IL_017e:  ldftn instance class SaryoTool.Plan class SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>m__1'()
	IL_0184:  newobj instance void class [mscorlib]System.Func`1<class SaryoTool.Plan>::'.ctor'(object, native int)
	IL_0189:  ret 
	IL_018a:  ldloc.2 
	IL_018b:  ldarg.0 
	IL_018c:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	IL_0191:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	IL_0196:  brfalse IL_01a1

	IL_019b:  ldc.i4.1 
	IL_019c:  br IL_01b8

	IL_01a1:  ldarg.0 
	IL_01a2:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbSame
	IL_01a7:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	IL_01ac:  brfalse IL_01b7

	IL_01b1:  ldc.i4.2 
	IL_01b2:  br IL_01b8

	IL_01b7:  ldc.i4.0 
	IL_01b8:  stfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::rule
	IL_01bd:  ldloc.2 
	IL_01be:  ldarg.0 
	IL_01bf:  call instance class [mscorlib]System.Collections.Generic.List`1<string> class SaryoTool.MainForm::GetIds()
	IL_01c4:  stfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::ids
	IL_01c9:  ldloc.2 
	IL_01ca:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::rule
	IL_01cf:  ldc.i4.1 
	IL_01d0:  bne.un IL_01f9

	IL_01d5:  ldloc.2 
	IL_01d6:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::ids
	IL_01db:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_01e0:  brtrue IL_01f9

	IL_01e5:  ldarg.0 
	IL_01e6:  ldstr bytearray (
	30 ae 00 c9 20 00 a9 ba 5d b8 74 c7 20 00 44 be  // 0... ...].t. .D.
	b4 c5 20 00 88 c7 b5 c2 c8 b2 e4 b2 2e 00 0a 00  // .. .............
	24 c6 78 b9 bd ca 20 00 78 ce d0 c5 20 00 ac c0  // $.x... .x... ...
	cc b8 20 00 88 bc 38 d6 7c b9 20 00 99 bd ec c5  // .. ...8.|. .....
	23 b1 70 ac 98 b0 20 00 d1 c5 40 c1 d0 c5 1c c1  // #.p... ...@.....
	20 00 88 bd ec b7 24 c6 38 c1 94 c6 2e 00 01 )   //  .....$.8......
	
	IL_01eb:  ldarg.0 
	IL_01ec:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_01f1:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string)
	IL_01f6:  pop 
	IL_01f7:  ldnull 
	IL_01f8:  ret 
	IL_01f9:  ldloc.2 
	IL_01fa:  ldarg.0 
	IL_01fb:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits3
	IL_0200:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	IL_0205:  call int32 valuetype [mscorlib]System.Decimal::op_Explicit(valuetype [mscorlib]System.Decimal)
	IL_020a:  stfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::d3
	IL_020f:  ldloc.2 
	IL_0210:  ldarg.0 
	IL_0211:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	IL_0216:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	IL_021b:  call int32 valuetype [mscorlib]System.Decimal::op_Explicit(valuetype [mscorlib]System.Decimal)
	IL_0220:  stfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::seg
	IL_0225:  ldloc.2 
	IL_0226:  ldarg.0 
	IL_0227:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkNest
	IL_022c:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	IL_0231:  stfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::nest
	IL_0236:  ldloc.2 
	IL_0237:  ldftn instance class SaryoTool.Plan class SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>m__2'()
	IL_023d:  newobj instance void class [mscorlib]System.Func`1<class SaryoTool.Plan>::'.ctor'(object, native int)
	IL_0242:  ret 
    } // end of method MainForm::MakePlanner

    // method line 118
    .method private hidebysig 
           instance default class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Plan> BuildPlan ()  cil managed 
    {
        .custom instance void class [mscorlib]System.Diagnostics.DebuggerStepThroughAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        .custom instance void class [mscorlib]System.Runtime.CompilerServices.AsyncStateMachineAttribute::'.ctor'(class [mscorlib]System.Type) =  (
		01 00 27 53 61 72 79 6F 54 6F 6F 6C 2E 4D 61 69   // ..'SaryoTool.Mai
		6E 46 6F 72 6D 2B 3C 42 75 69 6C 64 50 6C 61 6E   // nForm+<BuildPlan
		3E 63 5F 5F 61 73 79 6E 63 30 00 00             ) // >c__async0..

        // Method begins at RVA 0x8174
	// Code size 41 (0x29)
	.maxstack 3
	.locals init (
		valuetype SaryoTool.MainForm/'<BuildPlan>c__async0'	V_0)
	IL_0000:  ldloca.s 0
	IL_0002:  ldarg.0 
	IL_0003:  stfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildPlan>c__async0'::$this
	IL_0008:  ldloca.s 0
	IL_000a:  call valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<!0> valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::Create()
	IL_000f:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$builder
	IL_0014:  ldloca.s 0
	IL_0016:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$builder
	IL_001b:  dup 
	IL_001c:  ldloca.s 0
	IL_001e:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::Start<valuetype SaryoTool.MainForm/'<BuildPlan>c__async0'> ([out] !!0&)
	IL_0023:  call instance class [mscorlib]System.Threading.Tasks.Task`1<!0> valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::get_Task()
	IL_0028:  ret 
    } // end of method MainForm::BuildPlan

    // method line 119
    .method private hidebysig 
           instance default void DoPreview ()  cil managed 
    {
        .custom instance void class [mscorlib]System.Diagnostics.DebuggerStepThroughAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        .custom instance void class [mscorlib]System.Runtime.CompilerServices.AsyncStateMachineAttribute::'.ctor'(class [mscorlib]System.Type) =  (
		01 00 27 53 61 72 79 6F 54 6F 6F 6C 2E 4D 61 69   // ..'SaryoTool.Mai
		6E 46 6F 72 6D 2B 3C 44 6F 50 72 65 76 69 65 77   // nForm+<DoPreview
		3E 63 5F 5F 61 73 79 6E 63 31 00 00             ) // >c__async1..

        // Method begins at RVA 0x81ac
	// Code size 35 (0x23)
	.maxstack 2
	.locals init (
		valuetype SaryoTool.MainForm/'<DoPreview>c__async1'	V_0)
	IL_0000:  ldloca.s 0
	IL_0002:  ldarg.0 
	IL_0003:  stfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoPreview>c__async1'::$this
	IL_0008:  ldloca.s 0
	IL_000a:  call valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create()
	IL_000f:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoPreview>c__async1'::$builder
	IL_0014:  ldloca.s 0
	IL_0016:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoPreview>c__async1'::$builder
	IL_001b:  ldloca.s 0
	IL_001d:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start<valuetype SaryoTool.MainForm/'<DoPreview>c__async1'> ([out] !!0&)
	IL_0022:  ret 
    } // end of method MainForm::DoPreview

    // method line 120
    .method private hidebysig 
           instance default void DoRun ()  cil managed 
    {
        .custom instance void class [mscorlib]System.Diagnostics.DebuggerStepThroughAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        .custom instance void class [mscorlib]System.Runtime.CompilerServices.AsyncStateMachineAttribute::'.ctor'(class [mscorlib]System.Type) =  (
		01 00 23 53 61 72 79 6F 54 6F 6F 6C 2E 4D 61 69   // ..#SaryoTool.Mai
		6E 46 6F 72 6D 2B 3C 44 6F 52 75 6E 3E 63 5F 5F   // nForm+<DoRun>c__
		61 73 79 6E 63 32 00 00                         ) // async2..

        // Method begins at RVA 0x81dc
	// Code size 35 (0x23)
	.maxstack 2
	.locals init (
		valuetype SaryoTool.MainForm/'<DoRun>c__async2'	V_0)
	IL_0000:  ldloca.s 0
	IL_0002:  ldarg.0 
	IL_0003:  stfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	IL_0008:  ldloca.s 0
	IL_000a:  call valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Create()
	IL_000f:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	IL_0014:  ldloca.s 0
	IL_0016:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	IL_001b:  ldloca.s 0
	IL_001d:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::Start<valuetype SaryoTool.MainForm/'<DoRun>c__async2'> ([out] !!0&)
	IL_0022:  ret 
    } // end of method MainForm::DoRun

    // method line 121
    .method private hidebysig 
           instance default void DoUndo ()  cil managed 
    {
        // Method begins at RVA 0x820c
	// Code size 419 (0x1a3)
	.maxstack 7
	.locals init (
		class SaryoTool.Journal	V_0,
		string	V_1,
		class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>	V_2,
		string	V_3,
		string	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SaryoTool.MainForm::busy
	IL_0006:  brfalse IL_000c

	IL_000b:  ret 
	IL_000c:  call class SaryoTool.Journal class SaryoTool.Executor::LoadJournal()
	IL_0011:  stloc.0 
	IL_0012:  ldloc.0 
	IL_0013:  brtrue IL_001f

	IL_0018:  ldarg.0 
	IL_0019:  call instance void class SaryoTool.MainForm::UpdateUndoButton()
	IL_001e:  ret 
	IL_001f:  ldc.i4.7 
	IL_0020:  newarr [mscorlib]System.Object
	IL_0025:  dup 
	IL_0026:  ldc.i4.0 
	IL_0027:  ldstr bytearray (
	c8 b9 c0 c9 c9 b9 20 00 91 c7 c5 c5 44 c7 20 00  // ...... .....D. .
	18 b4 cc b3 b4 b9 4c ae 94 c6 3f 00 0a 00 0a 00  // ......L...?.....
	5b 00 01 )                                       // [..
	
	IL_002c:  stelem.ref 
	IL_002d:  dup 
	IL_002e:  ldc.i4.1 
	IL_002f:  ldloc.0 
	IL_0030:  ldfld string SaryoTool.Journal::Title
	IL_0035:  stelem.ref 
	IL_0036:  dup 
	IL_0037:  ldc.i4.2 
	IL_0038:  ldstr "]  "
	IL_003d:  stelem.ref 
	IL_003e:  dup 
	IL_003f:  ldc.i4.3 
	IL_0040:  ldloc.0 
	IL_0041:  ldflda valuetype [mscorlib]System.DateTime SaryoTool.Journal::When
	IL_0046:  ldstr "yyyy-MM-dd HH:mm"
	IL_004b:  call instance string valuetype [mscorlib]System.DateTime::ToString(string)
	IL_0050:  stelem.ref 
	IL_0051:  dup 
	IL_0052:  ldc.i4.4 
	IL_0053:  ldstr "\n"
	IL_0058:  stelem.ref 
	IL_0059:  dup 
	IL_005a:  ldc.i4.5 
	IL_005b:  ldloc.0 
	IL_005c:  callvirt instance int32 class SaryoTool.Journal::get_MoveCount()
	IL_0061:  box [mscorlib]System.Int32
	IL_0066:  stelem.ref 
	IL_0067:  dup 
	IL_0068:  ldc.i4.6 
	IL_0069:  ldstr bytearray (
	1c ac 20 00 6d d5 a9 ba 44 c7 20 00 d0 c6 98 b7  // .. .m...D. .....
	20 00 74 c7 84 b9 b7 00 04 c7 58 ce 5c b8 20 00  //  .t.......X.\. .
	cc b3 ac b9 e0 ac 2c 00 20 00 f8 ad 4c b5 20 00  // ......,. ...L. .
	c8 c0 5c b8 20 00 cc b9 e0 b4 20 00 48 be 20 00  // ..\. ..... .H. .
	f4 d3 54 b3 94 b2 20 00 c0 c9 c1 c6 c8 b2 e4 b2  // ..T... .........
	2e 00 01 )                                       // ...
	
	IL_006e:  stelem.ref 
	IL_006f:  call string string::Concat(object[])
	IL_0074:  stloc.1 
	IL_0075:  ldarg.0 
	IL_0076:  ldloc.1 
	IL_0077:  ldarg.0 
	IL_0078:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_007d:  ldc.i4.4 
	IL_007e:  ldc.i4.s 0x20
	IL_0080:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_0085:  ldc.i4.6 
	IL_0086:  beq IL_008c

	IL_008b:  ret 
	IL_008c:  ldloc.0 
	IL_008d:  call class [mscorlib]System.Tuple`3<int32,int32,class [mscorlib]System.Collections.Generic.List`1<string>> class SaryoTool.Executor::Undo(class SaryoTool.Journal)
	IL_0092:  stloc.2 
	IL_0093:  call void class SaryoTool.Executor::ClearJournal()
	IL_0098:  ldarg.0 
	IL_0099:  call instance void class SaryoTool.MainForm::UpdateUndoButton()
	IL_009e:  ldarg.0 
	IL_009f:  call instance void class SaryoTool.MainForm::ClearList()
	IL_00a4:  ldstr bytearray (
	18 b4 cc b3 38 b8 b5 c2 c8 b2 e4 b2 3a 00 20 00  // ....8.......:. .
	01 )                                             // .
	
	IL_00a9:  ldloc.2 
	IL_00aa:  callvirt instance !0 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item1()
	IL_00af:  box [mscorlib]System.Int32
	IL_00b4:  ldstr bytearray (
	1c ac 01 )                                       // ...
	
	IL_00b9:  call string string::Concat(object, object, object)
	IL_00be:  stloc.3 
	IL_00bf:  ldloc.2 
	IL_00c0:  callvirt instance !1 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item2()
	IL_00c5:  ldc.i4.0 
	IL_00c6:  ble IL_0117

	IL_00cb:  ldloc.3 
	IL_00cc:  stloc.s 4
	IL_00ce:  ldc.i4.5 
	IL_00cf:  newarr [mscorlib]System.Object
	IL_00d4:  dup 
	IL_00d5:  ldc.i4.0 
	IL_00d6:  ldloc.s 4
	IL_00d8:  stelem.ref 
	IL_00d9:  dup 
	IL_00da:  ldc.i4.1 
	IL_00db:  ldstr bytearray (
	0a 00 18 b4 cc b3 ac b9 c0 c9 20 00 bb ba 5c d5  // .......... ...\.
	20 00 6d d5 a9 ba 3a 00 20 00 01 )               //  .m...:. ..
	
	IL_00e0:  stelem.ref 
	IL_00e1:  dup 
	IL_00e2:  ldc.i4.2 
	IL_00e3:  ldloc.2 
	IL_00e4:  callvirt instance !1 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item2()
	IL_00e9:  box [mscorlib]System.Int32
	IL_00ee:  stelem.ref 
	IL_00ef:  dup 
	IL_00f0:  ldc.i4.3 
	IL_00f1:  ldstr bytearray (
	1c ac 0a 00 0a 00 01 )                           // .......
	
	IL_00f6:  stelem.ref 
	IL_00f7:  dup 
	IL_00f8:  ldc.i4.4 
	IL_00f9:  ldstr "\n"
	IL_00fe:  ldloc.2 
	IL_00ff:  callvirt instance !2 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item3()
	IL_0104:  ldc.i4.s 0x0a
	IL_0106:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Take<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, int32)
	IL_010b:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_0110:  stelem.ref 
	IL_0111:  call string string::Concat(object[])
	IL_0116:  stloc.3 
	IL_0117:  ldarg.0 
	IL_0118:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_011d:  ldc.i4.4 
	IL_011e:  newarr [mscorlib]System.Object
	IL_0123:  dup 
	IL_0124:  ldc.i4.0 
	IL_0125:  ldstr bytearray (
	18 b4 cc b3 ac b9 30 ae 20 00 44 c6 cc b8 20 00  // ......0. .D... .
	01 )                                             // .
	
	IL_012a:  stelem.ref 
	IL_012b:  dup 
	IL_012c:  ldc.i4.1 
	IL_012d:  ldloc.2 
	IL_012e:  callvirt instance !0 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item1()
	IL_0133:  box [mscorlib]System.Int32
	IL_0138:  stelem.ref 
	IL_0139:  dup 
	IL_013a:  ldc.i4.2 
	IL_013b:  ldstr bytearray (
	1c ac 01 )                                       // ...
	
	IL_0140:  stelem.ref 
	IL_0141:  dup 
	IL_0142:  ldc.i4.3 
	IL_0143:  ldloc.2 
	IL_0144:  callvirt instance !1 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item2()
	IL_0149:  ldc.i4.0 
	IL_014a:  ble IL_016e

	IL_014f:  ldstr bytearray (
	20 00 b7 00 20 00 bb ba 20 00 18 b4 cc b3 bc b9  //  ... ... .......
	20 00 01 )                                       //  ..
	
	IL_0154:  ldloc.2 
	IL_0155:  callvirt instance !1 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item2()
	IL_015a:  box [mscorlib]System.Int32
	IL_015f:  ldstr bytearray (
	1c ac 01 )                                       // ...
	
	IL_0164:  call string string::Concat(object, object, object)
	IL_0169:  br IL_0173

	IL_016e:  ldsfld string [mscorlib]System.String::Empty
	IL_0173:  stelem.ref 
	IL_0174:  call string string::Concat(object[])
	IL_0179:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_017e:  ldarg.0 
	IL_017f:  ldloc.3 
	IL_0180:  ldarg.0 
	IL_0181:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_0186:  ldc.i4.0 
	IL_0187:  ldloc.2 
	IL_0188:  callvirt instance !1 class [mscorlib]System.Tuple`3<int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>>::get_Item2()
	IL_018d:  ldc.i4.0 
	IL_018e:  ble IL_019a

	IL_0193:  ldc.i4.s 0x30
	IL_0195:  br IL_019c

	IL_019a:  ldc.i4.s 0x40
	IL_019c:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	IL_01a1:  pop 
	IL_01a2:  ret 
    } // end of method MainForm::DoUndo

    // method line 122
    .method private hidebysig 
           instance default void UpdateUndoButton ()  cil managed 
    {
        // Method begins at RVA 0x83bc
	// Code size 143 (0x8f)
	.maxstack 7
	.locals init (
		class SaryoTool.Journal	V_0)
	IL_0000:  call class SaryoTool.Journal class SaryoTool.Executor::LoadJournal()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_000c:  ldloc.0 
	IL_000d:  ldnull 
	IL_000e:  ceq 
	IL_0010:  ldc.i4.0 
	IL_0011:  ceq 
	IL_0013:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_0018:  ldarg.0 
	IL_0019:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_001e:  ldarg.0 
	IL_001f:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_0024:  ldloc.0 
	IL_0025:  brtrue IL_0034

	IL_002a:  ldstr bytearray (
	18 b4 cc b3 b4 b9 20 00 91 c7 c5 c5 74 c7 20 00  // ...... .....t. .
	c6 c5 b5 c2 c8 b2 e4 b2 2e 00 01 )               // ...........
	
	IL_002f:  br IL_0089

	IL_0034:  ldc.i4.7 
	IL_0035:  newarr [mscorlib]System.Object
	IL_003a:  dup 
	IL_003b:  ldc.i4.0 
	IL_003c:  ldstr bytearray (
	c8 b9 c0 c9 c9 b9 20 00 91 c7 c5 c5 20 00 18 b4  // ...... ..... ...
	cc b3 ac b9 30 ae 3a 00 20 00 5b 00 01 )         // ....0.:. .[..
	
	IL_0041:  stelem.ref 
	IL_0042:  dup 
	IL_0043:  ldc.i4.1 
	IL_0044:  ldloc.0 
	IL_0045:  ldfld string SaryoTool.Journal::Title
	IL_004a:  stelem.ref 
	IL_004b:  dup 
	IL_004c:  ldc.i4.2 
	IL_004d:  ldstr "] "
	IL_0052:  stelem.ref 
	IL_0053:  dup 
	IL_0054:  ldc.i4.3 
	IL_0055:  ldloc.0 
	IL_0056:  ldflda valuetype [mscorlib]System.DateTime SaryoTool.Journal::When
	IL_005b:  ldstr "MM-dd HH:mm"
	IL_0060:  call instance string valuetype [mscorlib]System.DateTime::ToString(string)
	IL_0065:  stelem.ref 
	IL_0066:  dup 
	IL_0067:  ldc.i4.4 
	IL_0068:  ldstr ", "
	IL_006d:  stelem.ref 
	IL_006e:  dup 
	IL_006f:  ldc.i4.5 
	IL_0070:  ldloc.0 
	IL_0071:  callvirt instance int32 class SaryoTool.Journal::get_MoveCount()
	IL_0076:  box [mscorlib]System.Int32
	IL_007b:  stelem.ref 
	IL_007c:  dup 
	IL_007d:  ldc.i4.6 
	IL_007e:  ldstr bytearray (
	1c ac 01 )                                       // ...
	
	IL_0083:  stelem.ref 
	IL_0084:  call string string::Concat(object[])
	IL_0089:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_008e:  ret 
    } // end of method MainForm::UpdateUndoButton

    // method line 123
    .method private hidebysig 
           instance default void ShowPlan (class SaryoTool.Plan plan, bool afterRun)  cil managed 
    {
        // Method begins at RVA 0x8458
	// Code size 706 (0x2c2)
	.maxstack 5
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<class [System.Windows.Forms]System.Windows.Forms.ListViewItem>	V_0,
		class SaryoTool.PlanItem	V_1,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>	V_2,
		class [System.Windows.Forms]System.Windows.Forms.ListViewItem	V_3,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld class SaryoTool.Plan SaryoTool.MainForm::shown
	IL_0007:  ldarg.0 
	IL_0008:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_000d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::BeginUpdate()
	IL_0012:  ldarg.0 
	IL_0013:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_0018:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListView/ListViewItemCollection class [System.Windows.Forms]System.Windows.Forms.ListView::get_Items()
	IL_001d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView/ListViewItemCollection::Clear()
	IL_0022:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class [System.Windows.Forms]System.Windows.Forms.ListViewItem>::'.ctor'()
	IL_0027:  stloc.0 
	IL_0028:  ldarg.1 
	IL_0029:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem> class SaryoTool.MainForm::Ordered(class SaryoTool.Plan)
	IL_002e:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem>::GetEnumerator()
	IL_0033:  stloc.2 
	.try { // 0
	  IL_0034:  br IL_00f7

	  IL_0039:  ldloc.2 
	  IL_003a:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>::get_Current()
	  IL_003f:  stloc.1 
	  IL_0040:  ldc.i4.3 
	  IL_0041:  newarr [mscorlib]System.String
	  IL_0046:  dup 
	  IL_0047:  ldc.i4.0 
	  IL_0048:  ldloc.1 
	  IL_0049:  ldfld string SaryoTool.PlanItem::ShowSrc
	  IL_004e:  stelem.ref 
	  IL_004f:  dup 
	  IL_0050:  ldc.i4.1 
	  IL_0051:  ldloc.1 
	  IL_0052:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0057:  ldc.i4.2 
	  IL_0058:  bne.un IL_0077

	  IL_005d:  ldloc.1 
	  IL_005e:  ldfld string SaryoTool.PlanItem::ShowDst
	  IL_0063:  call bool string::IsNullOrEmpty(string)
	  IL_0068:  brfalse IL_0077

	  IL_006d:  ldstr bytearray (
	14 20 01 )                                       // . .
	
	  IL_0072:  br IL_007d

	  IL_0077:  ldloc.1 
	  IL_0078:  ldfld string SaryoTool.PlanItem::ShowDst
	  IL_007d:  stelem.ref 
	  IL_007e:  dup 
	  IL_007f:  ldc.i4.2 
	  IL_0080:  ldloc.1 
	  IL_0081:  call string class SaryoTool.MainForm::StateText(class SaryoTool.PlanItem)
	  IL_0086:  stelem.ref 
	  IL_0087:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.ListViewItem::'.ctor'(string[])
	  IL_008c:  stloc.3 
	  IL_008d:  ldloc.3 
	  IL_008e:  ldloc.1 
	  IL_008f:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_0094:  ldc.i4.3 
	  IL_0095:  bne.un IL_00a4

	  IL_009a:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CDone
	  IL_009f:  br IL_00eb

	  IL_00a4:  ldloc.1 
	  IL_00a5:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_00aa:  ldc.i4.4 
	  IL_00ab:  bne.un IL_00ba

	  IL_00b0:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CFail
	  IL_00b5:  br IL_00eb

	  IL_00ba:  ldloc.1 
	  IL_00bb:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_00c0:  ldc.i4.2 
	  IL_00c1:  bne.un IL_00d0

	  IL_00c6:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CSkip
	  IL_00cb:  br IL_00eb

	  IL_00d0:  ldloc.1 
	  IL_00d1:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	  IL_00d6:  ldc.i4.1 
	  IL_00d7:  bne.un IL_00e6

	  IL_00dc:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CSame
	  IL_00e1:  br IL_00eb

	  IL_00e6:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CReady
	  IL_00eb:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListViewItem::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	  IL_00f0:  ldloc.0 
	  IL_00f1:  ldloc.3 
	  IL_00f2:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class [System.Windows.Forms]System.Windows.Forms.ListViewItem>::Add(!0)
	  IL_00f7:  ldloc.2 
	  IL_00f8:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_00fd:  brtrue IL_0039

	  IL_0102:  leave IL_0114

	} // end .try 0
	finally  { // 0
	  IL_0107:  ldloc.2 
	  IL_0108:  brfalse IL_0113

	  IL_010d:  ldloc.2 
	  IL_010e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0113:  endfinally 
	} // end handler 0
	IL_0114:  ldarg.0 
	IL_0115:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_011a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListView/ListViewItemCollection class [System.Windows.Forms]System.Windows.Forms.ListView::get_Items()
	IL_011f:  ldloc.0 
	IL_0120:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<class [System.Windows.Forms]System.Windows.Forms.ListViewItem>::ToArray()
	IL_0125:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView/ListViewItemCollection::AddRange(class [System.Windows.Forms]System.Windows.Forms.ListViewItem[])
	IL_012a:  ldarg.0 
	IL_012b:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_0130:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::EndUpdate()
	IL_0135:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_013a:  stloc.s 4
	IL_013c:  ldarg.2 
	IL_013d:  brfalse IL_018e

	IL_0142:  ldloc.s 4
	IL_0144:  ldstr bytearray (
	44 c6 cc b8 20 00 01 )                           // D... ..
	
	IL_0149:  ldarg.1 
	IL_014a:  ldc.i4.3 
	IL_014b:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_0150:  box [mscorlib]System.Int32
	IL_0155:  call string string::Concat(object, object)
	IL_015a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_015f:  ldarg.1 
	IL_0160:  ldc.i4.4 
	IL_0161:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_0166:  ldc.i4.0 
	IL_0167:  ble IL_0189

	IL_016c:  ldloc.s 4
	IL_016e:  ldstr bytearray (
	e4 c2 28 d3 20 00 01 )                           // ..(. ..
	
	IL_0173:  ldarg.1 
	IL_0174:  ldc.i4.4 
	IL_0175:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_017a:  box [mscorlib]System.Int32
	IL_017f:  call string string::Concat(object, object)
	IL_0184:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_0189:  br IL_01c0

	IL_018e:  ldloc.s 4
	IL_0190:  ldarg.1 
	IL_0191:  ldfld bool SaryoTool.Plan::InPlaceRename
	IL_0196:  brfalse IL_01a5

	IL_019b:  ldstr bytearray (
	14 bc 14 b0 20 00 6d d5 a9 ba 20 00 01 )         // .... .m... ..
	
	IL_01a0:  br IL_01aa

	IL_01a5:  ldstr bytearray (
	2e c6 38 ae 20 00 0c d3 7c c7 20 00 01 )         // ..8. ...|. ..
	
	IL_01aa:  ldarg.1 
	IL_01ab:  ldc.i4.0 
	IL_01ac:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_01b1:  box [mscorlib]System.Int32
	IL_01b6:  call string string::Concat(object, object)
	IL_01bb:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_01c0:  ldarg.1 
	IL_01c1:  ldc.i4.2 
	IL_01c2:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_01c7:  ldc.i4.0 
	IL_01c8:  ble IL_01ea

	IL_01cd:  ldloc.s 4
	IL_01cf:  ldstr bytearray (
	74 ac 08 b1 00 b7 20 00 01 )                     // t..... ..
	
	IL_01d4:  ldarg.1 
	IL_01d5:  ldc.i4.2 
	IL_01d6:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_01db:  box [mscorlib]System.Int32
	IL_01e0:  call string string::Concat(object, object)
	IL_01e5:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_01ea:  ldarg.1 
	IL_01eb:  ldc.i4.1 
	IL_01ec:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_01f1:  ldc.i4.0 
	IL_01f2:  ble IL_0214

	IL_01f7:  ldloc.s 4
	IL_01f9:  ldstr bytearray (
	74 c7 f8 bb 20 00 de b9 4c c7 20 00 01 )         // t... ...L. ..
	
	IL_01fe:  ldarg.1 
	IL_01ff:  ldc.i4.1 
	IL_0200:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	IL_0205:  box [mscorlib]System.Int32
	IL_020a:  call string string::Concat(object, object)
	IL_020f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_0214:  ldarg.0 
	IL_0215:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_021a:  ldarg.2 
	IL_021b:  brfalse IL_022a

	IL_0220:  ldstr bytearray (
	e4 c2 89 d5 20 00 b0 ac fc ac 3a 00 20 00 20 00  // .... .....:. . .
	01 )                                             // .
	
	IL_0225:  br IL_022f

	IL_022a:  ldstr bytearray (
	f8 bb ac b9 f4 bc 30 ae 3a 00 20 00 20 00 01 )   // ......0.:. . ..
	
	IL_022f:  ldstr bytearray (
	20 00 20 00 b7 00 20 00 20 00 01 )               //  . ... . ..
	
	IL_0234:  ldloc.s 4
	IL_0236:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_023b:  call string string::Concat(string, string)
	IL_0240:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0245:  ldarg.0 
	IL_0246:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_024b:  ldarg.2 
	IL_024c:  brfalse IL_025b

	IL_0251:  ldsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CDone
	IL_0256:  br IL_0260

	IL_025b:  call valuetype [System.Drawing]System.Drawing.Color class SaryoTool.MainForm::get_Navy()
	IL_0260:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0265:  ldarg.1 
	IL_0266:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_026b:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Count()
	IL_0270:  brtrue IL_0285

	IL_0275:  ldarg.0 
	IL_0276:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_027b:  ldstr bytearray (
	74 d5 f9 b2 58 d5 94 b2 20 00 0c d3 7c c7 74 c7  // t...X... ...|.t.
	98 b0 20 00 f4 d3 54 b3 00 ac 20 00 c6 c5 b5 c2  // .. ...T... .....
	c8 b2 e4 b2 01 )                                 // .....
	
	IL_0280:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0285:  ldarg.0 
	IL_0286:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblWarn
	IL_028b:  ldstr "   /   "
	IL_0290:  ldarg.1 
	IL_0291:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_0296:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_029b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_02a0:  ldarg.0 
	IL_02a1:  ldfld class [System.Windows.Forms]System.Windows.Forms.ToolTip SaryoTool.MainForm::tip
	IL_02a6:  ldarg.0 
	IL_02a7:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblWarn
	IL_02ac:  ldstr "\n"
	IL_02b1:  ldarg.1 
	IL_02b2:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.Plan::Warnings
	IL_02b7:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_02bc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ToolTip::SetToolTip(class [System.Windows.Forms]System.Windows.Forms.Control, string)
	IL_02c1:  ret 
    } // end of method MainForm::ShowPlan

    // method line 124
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem> Ordered (class SaryoTool.Plan plan)  cil managed 
    {
        // Method begins at RVA 0x8738
	// Code size 80 (0x50)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_0006:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.MainForm::'<>f__am$cache5'
	IL_000b:  brtrue.s IL_001e

	IL_000d:  ldnull 
	IL_000e:  ldftn int32 class SaryoTool.MainForm::'<Ordered>m__13'(class SaryoTool.PlanItem)
	IL_0014:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, int32>::'.ctor'(object, native int)
	IL_0019:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.MainForm::'<>f__am$cache5'
	IL_001e:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,int32> SaryoTool.MainForm::'<>f__am$cache5'
	IL_0023:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<class SaryoTool.PlanItem, int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0028:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.MainForm::'<>f__am$cache6'
	IL_002d:  brtrue.s IL_0040

	IL_002f:  ldnull 
	IL_0030:  ldftn string class SaryoTool.MainForm::'<Ordered>m__14'(class SaryoTool.PlanItem)
	IL_0036:  newobj instance void class [mscorlib]System.Func`2<class SaryoTool.PlanItem, string>::'.ctor'(object, native int)
	IL_003b:  stsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.MainForm::'<>f__am$cache6'
	IL_0040:  ldsfld class [mscorlib]System.Func`2<class SaryoTool.PlanItem,string> SaryoTool.MainForm::'<>f__am$cache6'
	IL_0045:  ldsfld class SaryoTool.NaturalComparer SaryoTool.NaturalComparer::Instance
	IL_004a:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::ThenBy<class SaryoTool.PlanItem, string> (class [System.Core]System.Linq.IOrderedEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Collections.Generic.IComparer`1<!!1>)
	IL_004f:  ret 
    } // end of method MainForm::Ordered

    // method line 125
    .method private static hidebysig 
           default int32 Rank (valuetype SaryoTool.ItemState s)  cil managed 
    {
        // Method begins at RVA 0x8794
	// Code size 47 (0x2f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.4 
	IL_0002:  bne.un IL_000d

	IL_0007:  ldc.i4.0 
	IL_0008:  br IL_002e

	IL_000d:  ldarg.0 
	IL_000e:  brfalse IL_001a

	IL_0013:  ldarg.0 
	IL_0014:  ldc.i4.3 
	IL_0015:  bne.un IL_0020

	IL_001a:  ldc.i4.1 
	IL_001b:  br IL_002e

	IL_0020:  ldarg.0 
	IL_0021:  ldc.i4.2 
	IL_0022:  bne.un IL_002d

	IL_0027:  ldc.i4.2 
	IL_0028:  br IL_002e

	IL_002d:  ldc.i4.3 
	IL_002e:  ret 
    } // end of method MainForm::Rank

    // method line 126
    .method private static hidebysig 
           default string StateText (class SaryoTool.PlanItem it)  cil managed 
    {
        // Method begins at RVA 0x87c4
	// Code size 147 (0x93)
	.maxstack 3
	.locals init (
		valuetype SaryoTool.ItemState	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldc.i4.1 
	IL_0009:  sub 
	IL_000a:  switch (
	  IL_0057,
	  IL_0046,
	  IL_0024,
	  IL_0035)
	IL_001f:  br IL_006d

	IL_0024:  ldstr bytearray (
	14 27 20 00 01 )                                 // .' ..
	
	IL_0029:  ldarg.0 
	IL_002a:  ldfld string SaryoTool.PlanItem::Note
	IL_002f:  call string string::Concat(string, string)
	IL_0034:  ret 
	IL_0035:  ldstr bytearray (
	16 27 20 00 01 )                                 // .' ..
	
	IL_003a:  ldarg.0 
	IL_003b:  ldfld string SaryoTool.PlanItem::Note
	IL_0040:  call string string::Concat(string, string)
	IL_0045:  ret 
	IL_0046:  ldstr bytearray (
	74 ac 08 b1 00 b7 3a 00 20 00 01 )               // t.....:. ..
	
	IL_004b:  ldarg.0 
	IL_004c:  ldfld string SaryoTool.PlanItem::Note
	IL_0051:  call string string::Concat(string, string)
	IL_0056:  ret 
	IL_0057:  ldstr bytearray (
	f8 ad 00 b3 5c b8 20 00 28 00 01 )               // ....\. .(..
	
	IL_005c:  ldarg.0 
	IL_005d:  ldfld string SaryoTool.PlanItem::Note
	IL_0062:  ldstr ")"
	IL_0067:  call string string::Concat(string, string, string)
	IL_006c:  ret 
	IL_006d:  ldarg.0 
	IL_006e:  ldfld bool SaryoTool.PlanItem::IsDir
	IL_0073:  brfalse IL_0082

	IL_0078:  ldstr bytearray (
	5b 00 f4 d3 54 b3 5d 00 20 00 01 )               // [...T.]. ..
	
	IL_007d:  br IL_0087

	IL_0082:  ldsfld string [mscorlib]System.String::Empty
	IL_0087:  ldarg.0 
	IL_0088:  ldfld string SaryoTool.PlanItem::Note
	IL_008d:  call string string::Concat(string, string)
	IL_0092:  ret 
    } // end of method MainForm::StateText

    // method line 127
    .method private hidebysig 
           instance default void ClearList ()  cil managed 
    {
        // Method begins at RVA 0x8864
	// Code size 79 (0x4f)
	.maxstack 2
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_0006:  brfalse IL_0016

	IL_000b:  ldarg.0 
	IL_000c:  ldfld bool SaryoTool.MainForm::busy
	IL_0011:  brfalse IL_0017

	IL_0016:  ret 
	IL_0017:  ldarg.0 
	IL_0018:  ldnull 
	IL_0019:  stfld class SaryoTool.Plan SaryoTool.MainForm::shown
	IL_001e:  ldarg.0 
	IL_001f:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView SaryoTool.MainForm::lv
	IL_0024:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListView/ListViewItemCollection class [System.Windows.Forms]System.Windows.Forms.ListView::get_Items()
	IL_0029:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView/ListViewItemCollection::Clear()
	IL_002e:  ldarg.0 
	IL_002f:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_0034:  ldsfld string [mscorlib]System.String::Empty
	IL_0039:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_003e:  ldarg.0 
	IL_003f:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblWarn
	IL_0044:  ldsfld string [mscorlib]System.String::Empty
	IL_0049:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_004e:  ret 
    } // end of method MainForm::ClearList

    // method line 128
    .method private hidebysig 
           instance default void SetBusy (bool b, string msg)  cil managed 
    {
        // Method begins at RVA 0x88c0
	// Code size 151 (0x97)
	.maxstack 3
	.locals init (
		bool	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld bool SaryoTool.MainForm::busy
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.1 
	IL_0009:  brfalse IL_0018

	IL_000e:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_WaitCursor()
	IL_0013:  br IL_001d

	IL_0018:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Default()
	IL_001d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_0022:  ldarg.0 
	IL_0023:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnPreview
	IL_0028:  ldarg.1 
	IL_0029:  ldc.i4.0 
	IL_002a:  ceq 
	IL_002c:  stloc.0 
	IL_002d:  ldarg.0 
	IL_002e:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnRun
	IL_0033:  ldloc.0 
	IL_0034:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_0039:  ldloc.0 
	IL_003a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_003f:  ldarg.0 
	IL_0040:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_0045:  ldarg.1 
	IL_0046:  ldc.i4.0 
	IL_0047:  ceq 
	IL_0049:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_004e:  ldarg.0 
	IL_004f:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_0054:  ldarg.1 
	IL_0055:  ldc.i4.0 
	IL_0056:  ceq 
	IL_0058:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_005d:  ldarg.1 
	IL_005e:  brfalse IL_0090

	IL_0063:  ldarg.0 
	IL_0064:  ldfld class [System.Windows.Forms]System.Windows.Forms.Button SaryoTool.MainForm::btnUndo
	IL_0069:  ldc.i4.0 
	IL_006a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Enabled(bool)
	IL_006f:  ldarg.0 
	IL_0070:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_0075:  ldarg.2 
	IL_0076:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_007b:  ldarg.0 
	IL_007c:  ldfld class [System.Windows.Forms]System.Windows.Forms.Label SaryoTool.MainForm::lblSummary
	IL_0081:  call valuetype [System.Drawing]System.Drawing.Color class SaryoTool.MainForm::get_Gray()
	IL_0086:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_008b:  br IL_0096

	IL_0090:  ldarg.0 
	IL_0091:  call instance void class SaryoTool.MainForm::UpdateUndoButton()
	IL_0096:  ret 
    } // end of method MainForm::SetBusy

    // method line 129
    .method private hidebysig 
           instance default void SaveList ()  cil managed 
    {
        // Method begins at RVA 0x8964
	// Code size 428 (0x1ac)
	.maxstack 6
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.SaveFileDialog	V_0,
		class [System.Windows.Forms]System.Windows.Forms.SaveFileDialog	V_1,
		valuetype [mscorlib]System.DateTime	V_2,
		class [mscorlib]System.Func`2<string, string>	V_3,
		class [mscorlib]System.Text.StringBuilder	V_4,
		class SaryoTool.PlanItem	V_5,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>	V_6)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.Plan SaryoTool.MainForm::shown
	IL_0006:  brfalse IL_0020

	IL_000b:  ldarg.0 
	IL_000c:  ldfld class SaryoTool.Plan SaryoTool.MainForm::shown
	IL_0011:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem> SaryoTool.Plan::Items
	IL_0016:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoTool.PlanItem>::get_Count()
	IL_001b:  brtrue IL_0033

	IL_0020:  ldarg.0 
	IL_0021:  ldstr bytearray (
	3c ba 00 c8 20 00 5b 00 f8 bb ac b9 f4 bc 30 ae  // <... .[.......0.
	5d 00 98 b0 20 00 5b 00 e4 c2 89 d5 5d 00 44 c7  // ]... .[.....].D.
	20 00 74 d5 20 00 fc c8 38 c1 94 c6 2e 00 01 )   //  .t. ...8......
	
	IL_0026:  ldarg.0 
	IL_0027:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_002c:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string)
	IL_0031:  pop 
	IL_0032:  ret 
	IL_0033:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.SaveFileDialog::'.ctor'()
	IL_0038:  stloc.1 
	IL_0039:  ldloc.1 
	IL_003a:  ldstr bytearray (
	43 00 53 00 56 00 20 00 0c d3 7c c7 20 00 28 00  // C.S.V. ...|. .(.
	d1 c5 40 c1 d0 c5 1c c1 20 00 f4 c5 bc b9 29 00  // ..@..... .....).
	7c 00 2a 00 2e 00 63 00 73 00 76 00 01 )         // |.*...c.s.v..
	
	IL_003f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FileDialog::set_Filter(string)
	IL_0044:  ldloc.1 
	IL_0045:  ldarg.0 
	IL_0046:  ldfld class SaryoTool.Plan SaryoTool.MainForm::shown
	IL_004b:  ldfld string SaryoTool.Plan::Title
	IL_0050:  ldstr " "
	IL_0055:  ldstr "_"
	IL_005a:  callvirt instance string string::Replace(string, string)
	IL_005f:  ldstr "_"
	IL_0064:  call valuetype [mscorlib]System.DateTime valuetype [mscorlib]System.DateTime::get_Now()
	IL_0069:  stloc.2 
	IL_006a:  ldloca.s 2
	IL_006c:  ldstr "yyyyMMdd_HHmm"
	IL_0071:  call instance string valuetype [mscorlib]System.DateTime::ToString(string)
	IL_0076:  ldstr ".csv"
	IL_007b:  call string string::Concat(string, string, string, string)
	IL_0080:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FileDialog::set_FileName(string)
	IL_0085:  ldloc.1 
	IL_0086:  stloc.0 
	.try { // 1
	  IL_0087:  ldloc.0 
	  IL_0088:  ldarg.0 
	  IL_0089:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_008e:  ldc.i4.1 
	  IL_008f:  beq IL_0099

	  IL_0094:  leave IL_01ab

	  IL_0099:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache7'
	  IL_009e:  brtrue.s IL_00b1

	  IL_00a0:  ldnull 
	  IL_00a1:  ldftn string class SaryoTool.MainForm::'<SaveList>m__15'(string)
	  IL_00a7:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	  IL_00ac:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache7'
	  IL_00b1:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cache7'
	  IL_00b6:  stloc.3 
	  IL_00b7:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	  IL_00bc:  stloc.s 4
	  IL_00be:  ldloc.s 4
	  IL_00c0:  ldstr bytearray (
	91 c7 c5 c5 20 00 f4 d3 54 b3 2c 00 01 )         // .... ...T.,..
	
	  IL_00c5:  ldloc.3 
	  IL_00c6:  ldarg.0 
	  IL_00c7:  ldfld class SaryoTool.Plan SaryoTool.MainForm::shown
	  IL_00cc:  ldfld string SaryoTool.Plan::Root
	  IL_00d1:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_00d6:  call string string::Concat(string, string)
	  IL_00db:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_00e0:  pop 
	  IL_00e1:  ldloc.s 4
	  IL_00e3:  ldstr bytearray (
	d0 c6 98 b7 20 00 04 c7 58 ce 2c 00 14 bc 10 b0  // .... ...X.,.....
	20 00 b0 ac fc ac 2c 00 c1 c0 dc d0 01 )         //  .....,......
	
	  IL_00e8:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	  IL_00ed:  pop 
	  IL_00ee:  ldarg.0 
	  IL_00ef:  ldfld class SaryoTool.Plan SaryoTool.MainForm::shown
	  IL_00f4:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem> class SaryoTool.MainForm::Ordered(class SaryoTool.Plan)
	  IL_00f9:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class SaryoTool.PlanItem>::GetEnumerator()
	  IL_00fe:  stloc.s 6
	  .try { // 0
	    IL_0100:  br IL_0161

	    IL_0105:  ldloc.s 6
	    IL_0107:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class SaryoTool.PlanItem>::get_Current()
	    IL_010c:  stloc.s 5
	    IL_010e:  ldloc.s 4
	    IL_0110:  ldc.i4.5 
	    IL_0111:  newarr [mscorlib]System.String
	    IL_0116:  dup 
	    IL_0117:  ldc.i4.0 
	    IL_0118:  ldloc.3 
	    IL_0119:  ldloc.s 5
	    IL_011b:  ldfld string SaryoTool.PlanItem::ShowSrc
	    IL_0120:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	    IL_0125:  stelem.ref 
	    IL_0126:  dup 
	    IL_0127:  ldc.i4.1 
	    IL_0128:  ldstr ","
	    IL_012d:  stelem.ref 
	    IL_012e:  dup 
	    IL_012f:  ldc.i4.2 
	    IL_0130:  ldloc.3 
	    IL_0131:  ldloc.s 5
	    IL_0133:  ldfld string SaryoTool.PlanItem::ShowDst
	    IL_0138:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	    IL_013d:  stelem.ref 
	    IL_013e:  dup 
	    IL_013f:  ldc.i4.3 
	    IL_0140:  ldstr ","
	    IL_0145:  stelem.ref 
	    IL_0146:  dup 
	    IL_0147:  ldc.i4.4 
	    IL_0148:  ldloc.3 
	    IL_0149:  ldloc.s 5
	    IL_014b:  call string class SaryoTool.MainForm::StateText(class SaryoTool.PlanItem)
	    IL_0150:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	    IL_0155:  stelem.ref 
	    IL_0156:  call string string::Concat(string[])
	    IL_015b:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::AppendLine(string)
	    IL_0160:  pop 
	    IL_0161:  ldloc.s 6
	    IL_0163:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	    IL_0168:  brtrue IL_0105

	    IL_016d:  leave IL_0181

	  } // end .try 0
	  finally  { // 0
	    IL_0172:  ldloc.s 6
	    IL_0174:  brfalse IL_0180

	    IL_0179:  ldloc.s 6
	    IL_017b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0180:  endfinally 
	  } // end handler 0
	  IL_0181:  ldloc.0 
	  IL_0182:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.FileDialog::get_FileName()
	  IL_0187:  ldloc.s 4
	  IL_0189:  callvirt instance string object::ToString()
	  IL_018e:  ldc.i4.1 
	  IL_018f:  newobj instance void class [mscorlib]System.Text.UTF8Encoding::'.ctor'(bool)
	  IL_0194:  call void class [mscorlib]System.IO.File::WriteAllText(string, string, class [mscorlib]System.Text.Encoding)
	  IL_0199:  leave IL_01ab

	} // end .try 1
	finally  { // 1
	  IL_019e:  ldloc.0 
	  IL_019f:  brfalse IL_01aa

	  IL_01a4:  ldloc.0 
	  IL_01a5:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01aa:  endfinally 
	} // end handler 1
	IL_01ab:  ret 
    } // end of method MainForm::SaveList

    // method line 130
    .method private hidebysig 
           instance default void BrowseRoot ()  cil managed 
    {
        // Method begins at RVA 0x8b50
	// Code size 103 (0x67)
	.maxstack 2
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog	V_0,
		class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog	V_1)
	IL_0000:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::'.ctor'()
	IL_0005:  stloc.1 
	IL_0006:  ldloc.1 
	IL_0007:  ldstr bytearray (
	15 c8 ac b9 60 d5 20 00 0c d3 7c c7 b7 00 f4 d3  // ....`. ...|.....
	54 b3 00 ac 20 00 e4 b4 b4 c5 20 00 88 c7 94 b2  // T... ..... .....
	20 00 91 c7 c5 c5 20 00 f4 d3 54 b3 7c b9 20 00  //  ..... ...T.|. .
	e0 ac 74 b9 38 c1 94 c6 01 )                     // ..t.8....
	
	IL_000c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::set_Description(string)
	IL_0011:  ldloc.1 
	IL_0012:  ldc.i4.0 
	IL_0013:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::set_ShowNewFolderButton(bool)
	IL_0018:  ldloc.1 
	IL_0019:  stloc.0 
	.try { // 0
	  IL_001a:  ldarg.0 
	  IL_001b:  call instance string class SaryoTool.MainForm::get_Root()
	  IL_0020:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	  IL_0025:  brfalse IL_0036

	  IL_002a:  ldloc.0 
	  IL_002b:  ldarg.0 
	  IL_002c:  call instance string class SaryoTool.MainForm::get_Root()
	  IL_0031:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::set_SelectedPath(string)
	  IL_0036:  ldloc.0 
	  IL_0037:  ldarg.0 
	  IL_0038:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog(class [System.Windows.Forms]System.Windows.Forms.IWin32Window)
	  IL_003d:  ldc.i4.1 
	  IL_003e:  bne.un IL_0054

	  IL_0043:  ldarg.0 
	  IL_0044:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	  IL_0049:  ldloc.0 
	  IL_004a:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::get_SelectedPath()
	  IL_004f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	  IL_0054:  leave IL_0066

	} // end .try 0
	finally  { // 0
	  IL_0059:  ldloc.0 
	  IL_005a:  brfalse IL_0065

	  IL_005f:  ldloc.0 
	  IL_0060:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0065:  endfinally 
	} // end handler 0
	IL_0066:  ret 
    } // end of method MainForm::BrowseRoot

    // method line 131
    .method private hidebysig 
           instance default void EnableDrop (class [System.Windows.Forms]System.Windows.Forms.Control c)  cil managed 
    {
        // Method begins at RVA 0x8bd4
	// Code size 160 (0xa0)
	.maxstack 3
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.Control	V_0,
		class [mscorlib]System.Collections.IEnumerator	V_1,
		class [mscorlib]System.IDisposable	V_2)
	IL_0000:  ldarg.1 
	IL_0001:  isinst [System.Windows.Forms]System.Windows.Forms.TextBox
	IL_0006:  brfalse IL_001b

	IL_000b:  ldarg.1 
	IL_000c:  castclass [System.Windows.Forms]System.Windows.Forms.TextBox
	IL_0011:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::get_Multiline()
	IL_0016:  brtrue IL_0022

	IL_001b:  ldarg.1 
	IL_001c:  ldc.i4.1 
	IL_001d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AllowDrop(bool)
	IL_0022:  ldarg.1 
	IL_0023:  ldsfld class [System.Windows.Forms]System.Windows.Forms.DragEventHandler SaryoTool.MainForm::'<>f__am$cache8'
	IL_0028:  brtrue.s IL_003b

	IL_002a:  ldnull 
	IL_002b:  ldftn void class SaryoTool.MainForm::'<EnableDrop>m__16'(object, class [System.Windows.Forms]System.Windows.Forms.DragEventArgs)
	IL_0031:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DragEventHandler::'.ctor'(object, native int)
	IL_0036:  stsfld class [System.Windows.Forms]System.Windows.Forms.DragEventHandler SaryoTool.MainForm::'<>f__am$cache8'
	IL_003b:  ldsfld class [System.Windows.Forms]System.Windows.Forms.DragEventHandler SaryoTool.MainForm::'<>f__am$cache8'
	IL_0040:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_DragEnter(class [System.Windows.Forms]System.Windows.Forms.DragEventHandler)
	IL_0045:  ldarg.1 
	IL_0046:  ldarg.0 
	IL_0047:  ldftn instance void class SaryoTool.MainForm::'<EnableDrop>m__17'(object, class [System.Windows.Forms]System.Windows.Forms.DragEventArgs)
	IL_004d:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DragEventHandler::'.ctor'(object, native int)
	IL_0052:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::add_DragDrop(class [System.Windows.Forms]System.Windows.Forms.DragEventHandler)
	IL_0057:  ldarg.1 
	IL_0058:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_005d:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Windows.Forms]System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator()
	IL_0062:  stloc.1 
	.try { // 0
	  IL_0063:  br IL_007b

	  IL_0068:  ldloc.1 
	  IL_0069:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_006e:  castclass [System.Windows.Forms]System.Windows.Forms.Control
	  IL_0073:  stloc.0 
	  IL_0074:  ldarg.0 
	  IL_0075:  ldloc.0 
	  IL_0076:  call instance void class SaryoTool.MainForm::EnableDrop(class [System.Windows.Forms]System.Windows.Forms.Control)
	  IL_007b:  ldloc.1 
	  IL_007c:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_0081:  brtrue IL_0068

	  IL_0086:  leave IL_009f

	} // end .try 0
	finally  { // 0
	  IL_008b:  ldloc.1 
	  IL_008c:  isinst [mscorlib]System.IDisposable
	  IL_0091:  dup 
	  IL_0092:  stloc.2 
	  IL_0093:  brfalse IL_009e

	  IL_0098:  ldloc.2 
	  IL_0099:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_009e:  endfinally 
	} // end handler 0
	IL_009f:  ret 
    } // end of method MainForm::EnableDrop

    // method line 132
    .method private static hidebysig specialname 
           default string get_SettingsPath ()  cil managed 
    {
        // Method begins at RVA 0x8c90
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  call string class SaryoTool.Executor::get_JournalPath()
	IL_0005:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_000a:  ldstr "settings.txt"
	IL_000f:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0014:  ret 
    } // end of method MainForm::get_SettingsPath

    // method line 133
    .method private hidebysig 
           instance default void SaveSettings ()  cil managed 
    {
        // Method begins at RVA 0x8ca8
	// Code size 743 (0x2e7)
	.maxstack 4
	.locals init (
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_0,
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>	V_1,
		int32	V_2,
		valuetype [mscorlib]System.Decimal	V_3,
		valuetype [mscorlib]System.Decimal	V_4,
		valuetype [mscorlib]System.Decimal	V_5,
		valuetype [mscorlib]System.Decimal	V_6,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_7,
		int32	V_8,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_9,
		int32	V_10)
	.try { // 0
	  IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::'.ctor'()
	  IL_0005:  stloc.1 
	  IL_0006:  ldloc.1 
	  IL_0007:  ldstr "root"
	  IL_000c:  ldarg.0 
	  IL_000d:  call instance string class SaryoTool.MainForm::get_Root()
	  IL_0012:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_0017:  ldloc.1 
	  IL_0018:  ldstr "tab2"
	  IL_001d:  ldarg.0 
	  IL_001e:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	  IL_0023:  callvirt instance int32 class Themed.PageHost::get_SelectedIndex()
	  IL_0028:  stloc.2 
	  IL_0029:  ldloca.s 2
	  IL_002b:  constrained. [mscorlib]System.Int32
	  IL_0031:  callvirt instance string object::ToString()
	  IL_0036:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_003b:  ldloc.1 
	  IL_003c:  ldstr "t1target"
	  IL_0041:  ldarg.0 
	  IL_0042:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbFiles
	  IL_0047:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	  IL_004c:  brfalse IL_005b

	  IL_0051:  ldstr "1"
	  IL_0056:  br IL_007a

	  IL_005b:  ldarg.0 
	  IL_005c:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbDirs
	  IL_0061:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	  IL_0066:  brfalse IL_0075

	  IL_006b:  ldstr "2"
	  IL_0070:  br IL_007a

	  IL_0075:  ldstr "0"
	  IL_007a:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_007f:  ldloc.1 
	  IL_0080:  ldstr "t1exact"
	  IL_0085:  ldarg.0 
	  IL_0086:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbExact
	  IL_008b:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	  IL_0090:  brfalse IL_009f

	  IL_0095:  ldstr "1"
	  IL_009a:  br IL_00a4

	  IL_009f:  ldstr "0"
	  IL_00a4:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_00a9:  ldloc.1 
	  IL_00aa:  ldstr "t1rec"
	  IL_00af:  ldarg.0 
	  IL_00b0:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkRec1
	  IL_00b5:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	  IL_00ba:  brfalse IL_00c9

	  IL_00bf:  ldstr "1"
	  IL_00c4:  br IL_00ce

	  IL_00c9:  ldstr "0"
	  IL_00ce:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_00d3:  ldloc.1 
	  IL_00d4:  ldstr "t2digits"
	  IL_00d9:  ldarg.0 
	  IL_00da:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits2
	  IL_00df:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	  IL_00e4:  stloc.3 
	  IL_00e5:  ldloca.s 3
	  IL_00e7:  constrained. [mscorlib]System.Decimal
	  IL_00ed:  callvirt instance string object::ToString()
	  IL_00f2:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_00f7:  ldloc.1 
	  IL_00f8:  ldstr "t2start"
	  IL_00fd:  ldarg.0 
	  IL_00fe:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numStart2
	  IL_0103:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	  IL_0108:  stloc.s 4
	  IL_010a:  ldloca.s 4
	  IL_010c:  constrained. [mscorlib]System.Decimal
	  IL_0112:  callvirt instance string object::ToString()
	  IL_0117:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_011c:  ldloc.1 
	  IL_011d:  ldstr "t2all"
	  IL_0122:  ldarg.0 
	  IL_0123:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkAll2
	  IL_0128:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	  IL_012d:  brfalse IL_013c

	  IL_0132:  ldstr "1"
	  IL_0137:  br IL_0141

	  IL_013c:  ldstr "0"
	  IL_0141:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_0146:  ldloc.1 
	  IL_0147:  ldstr "t2self"
	  IL_014c:  ldarg.0 
	  IL_014d:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkSelf2
	  IL_0152:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	  IL_0157:  brfalse IL_0166

	  IL_015c:  ldstr "1"
	  IL_0161:  br IL_016b

	  IL_0166:  ldstr "0"
	  IL_016b:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_0170:  ldloc.1 
	  IL_0171:  ldstr "t3rule"
	  IL_0176:  ldarg.0 
	  IL_0177:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	  IL_017c:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	  IL_0181:  brfalse IL_0190

	  IL_0186:  ldstr "1"
	  IL_018b:  br IL_01af

	  IL_0190:  ldarg.0 
	  IL_0191:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbSame
	  IL_0196:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	  IL_019b:  brfalse IL_01aa

	  IL_01a0:  ldstr "2"
	  IL_01a5:  br IL_01af

	  IL_01aa:  ldstr "0"
	  IL_01af:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_01b4:  ldloc.1 
	  IL_01b5:  ldstr "t3digits"
	  IL_01ba:  ldarg.0 
	  IL_01bb:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits3
	  IL_01c0:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	  IL_01c5:  stloc.s 5
	  IL_01c7:  ldloca.s 5
	  IL_01c9:  constrained. [mscorlib]System.Decimal
	  IL_01cf:  callvirt instance string object::ToString()
	  IL_01d4:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_01d9:  ldloc.1 
	  IL_01da:  ldstr "t3seg"
	  IL_01df:  ldarg.0 
	  IL_01e0:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	  IL_01e5:  callvirt instance valuetype [mscorlib]System.Decimal class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::get_Value()
	  IL_01ea:  stloc.s 6
	  IL_01ec:  ldloca.s 6
	  IL_01ee:  constrained. [mscorlib]System.Decimal
	  IL_01f4:  callvirt instance string object::ToString()
	  IL_01f9:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_01fe:  ldloc.1 
	  IL_01ff:  ldstr "t3nest"
	  IL_0204:  ldarg.0 
	  IL_0205:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkNest
	  IL_020a:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.CheckBox::get_Checked()
	  IL_020f:  brfalse IL_021e

	  IL_0214:  ldstr "1"
	  IL_0219:  br IL_0223

	  IL_021e:  ldstr "0"
	  IL_0223:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_0228:  ldloc.1 
	  IL_0229:  ldstr "w"
	  IL_022e:  ldarg.0 
	  IL_022f:  call instance valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState class [System.Windows.Forms]System.Windows.Forms.Form::get_WindowState()
	  IL_0234:  brtrue IL_0244

	  IL_0239:  ldarg.0 
	  IL_023a:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_023f:  br IL_0253

	  IL_0244:  ldarg.0 
	  IL_0245:  call instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Form::get_RestoreBounds()
	  IL_024a:  stloc.s 7
	  IL_024c:  ldloca.s 7
	  IL_024e:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Width()
	  IL_0253:  stloc.s 8
	  IL_0255:  ldloca.s 8
	  IL_0257:  constrained. [mscorlib]System.Int32
	  IL_025d:  callvirt instance string object::ToString()
	  IL_0262:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_0267:  ldloc.1 
	  IL_0268:  ldstr "h"
	  IL_026d:  ldarg.0 
	  IL_026e:  call instance valuetype [System.Windows.Forms]System.Windows.Forms.FormWindowState class [System.Windows.Forms]System.Windows.Forms.Form::get_WindowState()
	  IL_0273:  brtrue IL_0283

	  IL_0278:  ldarg.0 
	  IL_0279:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_027e:  br IL_0292

	  IL_0283:  ldarg.0 
	  IL_0284:  call instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Form::get_RestoreBounds()
	  IL_0289:  stloc.s 9
	  IL_028b:  ldloca.s 9
	  IL_028d:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Height()
	  IL_0292:  stloc.s 10
	  IL_0294:  ldloca.s 10
	  IL_0296:  constrained. [mscorlib]System.Int32
	  IL_029c:  callvirt instance string object::ToString()
	  IL_02a1:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::Add(!0, !1)
	  IL_02a6:  ldloc.1 
	  IL_02a7:  stloc.0 
	  IL_02a8:  call string class SaryoTool.MainForm::get_SettingsPath()
	  IL_02ad:  ldloc.0 
	  IL_02ae:  ldsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> SaryoTool.MainForm::'<>f__am$cache9'
	  IL_02b3:  brtrue.s IL_02c6

	  IL_02b5:  ldnull 
	  IL_02b6:  ldftn string class SaryoTool.MainForm::'<SaveSettings>m__18'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>)
	  IL_02bc:  newobj instance void class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>, string>::'.ctor'(object, native int)
	  IL_02c1:  stsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> SaryoTool.MainForm::'<>f__am$cache9'
	  IL_02c6:  ldsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> SaryoTool.MainForm::'<>f__am$cache9'
	  IL_02cb:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	  IL_02d0:  ldc.i4.1 
	  IL_02d1:  newobj instance void class [mscorlib]System.Text.UTF8Encoding::'.ctor'(bool)
	  IL_02d6:  call void class [mscorlib]System.IO.File::WriteAllLines(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>, class [mscorlib]System.Text.Encoding)
	  IL_02db:  leave IL_02e6

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_02e0:  pop 
	  IL_02e1:  leave IL_02e6

	} // end handler 0
	IL_02e6:  ret 
    } // end of method MainForm::SaveSettings

    // method line 134
    .method private hidebysig 
           instance default void LoadSettings ()  cil managed 
    {
        // Method begins at RVA 0x8fb8
	// Code size 907 (0x38b)
	.maxstack 6
	.locals init (
		class SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'	V_0,
		class [mscorlib]System.Func`3<string, int32, int32>	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		valuetype [System.Drawing]System.Drawing.Size	V_6,
		valuetype [System.Drawing]System.Drawing.Size	V_7,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_8,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_9)
	.try { // 0
	  IL_0000:  newobj instance void class SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::'.ctor'()
	  IL_0005:  stloc.0 
	  IL_0006:  call string class SaryoTool.MainForm::get_SettingsPath()
	  IL_000b:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_0010:  brtrue IL_001a

	  IL_0015:  leave IL_038a

	  IL_001a:  ldloc.0 
	  IL_001b:  call string class SaryoTool.MainForm::get_SettingsPath()
	  IL_0020:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_UTF8()
	  IL_0025:  call string[] class [mscorlib]System.IO.File::ReadAllLines(string, class [mscorlib]System.Text.Encoding)
	  IL_002a:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__am$cacheA'
	  IL_002f:  brtrue.s IL_0042

	  IL_0031:  ldnull 
	  IL_0032:  ldftn bool class SaryoTool.MainForm::'<LoadSettings>m__19'(string)
	  IL_0038:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	  IL_003d:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__am$cacheA'
	  IL_0042:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm::'<>f__am$cacheA'
	  IL_0047:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_004c:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cacheB'
	  IL_0051:  brtrue.s IL_0064

	  IL_0053:  ldnull 
	  IL_0054:  ldftn string class SaryoTool.MainForm::'<LoadSettings>m__1A'(string)
	  IL_005a:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	  IL_005f:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cacheB'
	  IL_0064:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cacheB'
	  IL_0069:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cacheC'
	  IL_006e:  brtrue.s IL_0081

	  IL_0070:  ldnull 
	  IL_0071:  ldftn string class SaryoTool.MainForm::'<LoadSettings>m__1B'(string)
	  IL_0077:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	  IL_007c:  stsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cacheC'
	  IL_0081:  ldsfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm::'<>f__am$cacheC'
	  IL_0086:  call class [mscorlib]System.Collections.Generic.Dictionary`2<!!1,!!2> class [System.Core]System.Linq.Enumerable::ToDictionary<string, string, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Func`2<!!0,!!2>)
	  IL_008b:  stfld class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::d
	  IL_0090:  ldloc.0 
	  IL_0091:  ldloc.0 
	  IL_0092:  ldftn instance string class SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::'<>m__0'(string)
	  IL_0098:  newobj instance void class [mscorlib]System.Func`2<string, string>::'.ctor'(object, native int)
	  IL_009d:  stfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_00a2:  ldloc.0 
	  IL_00a3:  ldftn instance int32 class SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::'<>m__1'(string, int32)
	  IL_00a9:  newobj instance void class [mscorlib]System.Func`3<string, int32, int32>::'.ctor'(object, native int)
	  IL_00ae:  stloc.1 
	  IL_00af:  ldloc.0 
	  IL_00b0:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_00b5:  ldstr "root"
	  IL_00ba:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_00bf:  dup 
	  IL_00c0:  brtrue IL_00cb

	  IL_00c5:  pop 
	  IL_00c6:  ldsfld string [mscorlib]System.String::Empty
	  IL_00cb:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	  IL_00d0:  brfalse IL_00f0

	  IL_00d5:  ldarg.0 
	  IL_00d6:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	  IL_00db:  ldloc.0 
	  IL_00dc:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_00e1:  ldstr "root"
	  IL_00e6:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_00eb:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	  IL_00f0:  ldloc.1 
	  IL_00f1:  ldstr "t1target"
	  IL_00f6:  ldc.i4.0 
	  IL_00f7:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_00fc:  stloc.2 
	  IL_00fd:  ldarg.0 
	  IL_00fe:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbBoth
	  IL_0103:  ldloc.2 
	  IL_0104:  ldc.i4.0 
	  IL_0105:  ceq 
	  IL_0107:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_010c:  ldarg.0 
	  IL_010d:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbFiles
	  IL_0112:  ldloc.2 
	  IL_0113:  ldc.i4.1 
	  IL_0114:  ceq 
	  IL_0116:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_011b:  ldarg.0 
	  IL_011c:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbDirs
	  IL_0121:  ldloc.2 
	  IL_0122:  ldc.i4.2 
	  IL_0123:  ceq 
	  IL_0125:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_012a:  ldarg.0 
	  IL_012b:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbExact
	  IL_0130:  ldloc.0 
	  IL_0131:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_0136:  ldstr "t1exact"
	  IL_013b:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_0140:  ldstr "1"
	  IL_0145:  call bool string::op_Equality(string, string)
	  IL_014a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_014f:  ldarg.0 
	  IL_0150:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbPrefix
	  IL_0155:  ldarg.0 
	  IL_0156:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbExact
	  IL_015b:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.RadioButton::get_Checked()
	  IL_0160:  ldc.i4.0 
	  IL_0161:  ceq 
	  IL_0163:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_0168:  ldarg.0 
	  IL_0169:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkRec1
	  IL_016e:  ldloc.0 
	  IL_016f:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_0174:  ldstr "t1rec"
	  IL_0179:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_017e:  ldstr "0"
	  IL_0183:  call bool string::op_Inequality(string, string)
	  IL_0188:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::set_Checked(bool)
	  IL_018d:  ldarg.0 
	  IL_018e:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits2
	  IL_0193:  ldc.i4.1 
	  IL_0194:  ldc.i4.6 
	  IL_0195:  ldloc.1 
	  IL_0196:  ldstr "t2digits"
	  IL_019b:  ldc.i4.4 
	  IL_019c:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_01a1:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_01a6:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_01ab:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	  IL_01b0:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Value(valuetype [mscorlib]System.Decimal)
	  IL_01b5:  ldarg.0 
	  IL_01b6:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numStart2
	  IL_01bb:  ldc.i4.0 
	  IL_01bc:  ldloc.1 
	  IL_01bd:  ldstr "t2start"
	  IL_01c2:  ldc.i4.1 
	  IL_01c3:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_01c8:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_01cd:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	  IL_01d2:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Value(valuetype [mscorlib]System.Decimal)
	  IL_01d7:  ldarg.0 
	  IL_01d8:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkAll2
	  IL_01dd:  ldloc.0 
	  IL_01de:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_01e3:  ldstr "t2all"
	  IL_01e8:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_01ed:  ldstr "0"
	  IL_01f2:  call bool string::op_Inequality(string, string)
	  IL_01f7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::set_Checked(bool)
	  IL_01fc:  ldarg.0 
	  IL_01fd:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkSelf2
	  IL_0202:  ldloc.0 
	  IL_0203:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_0208:  ldstr "t2self"
	  IL_020d:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_0212:  ldstr "1"
	  IL_0217:  call bool string::op_Equality(string, string)
	  IL_021c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::set_Checked(bool)
	  IL_0221:  ldloc.1 
	  IL_0222:  ldstr "t3rule"
	  IL_0227:  ldc.i4.0 
	  IL_0228:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_022d:  stloc.3 
	  IL_022e:  ldarg.0 
	  IL_022f:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbStrip
	  IL_0234:  ldloc.3 
	  IL_0235:  ldc.i4.0 
	  IL_0236:  ceq 
	  IL_0238:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_023d:  ldarg.0 
	  IL_023e:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbList
	  IL_0243:  ldloc.3 
	  IL_0244:  ldc.i4.1 
	  IL_0245:  ceq 
	  IL_0247:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_024c:  ldarg.0 
	  IL_024d:  ldfld class [System.Windows.Forms]System.Windows.Forms.RadioButton SaryoTool.MainForm::rbSame
	  IL_0252:  ldloc.3 
	  IL_0253:  ldc.i4.2 
	  IL_0254:  ceq 
	  IL_0256:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.RadioButton::set_Checked(bool)
	  IL_025b:  ldarg.0 
	  IL_025c:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numDigits3
	  IL_0261:  ldc.i4.1 
	  IL_0262:  ldc.i4.6 
	  IL_0263:  ldloc.1 
	  IL_0264:  ldstr "t3digits"
	  IL_0269:  ldc.i4.4 
	  IL_026a:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_026f:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_0274:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_0279:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	  IL_027e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Value(valuetype [mscorlib]System.Decimal)
	  IL_0283:  ldarg.0 
	  IL_0284:  ldfld class [System.Windows.Forms]System.Windows.Forms.NumericUpDown SaryoTool.MainForm::numSeg3
	  IL_0289:  ldc.i4.1 
	  IL_028a:  ldc.i4.s 0x09
	  IL_028c:  ldloc.1 
	  IL_028d:  ldstr "t3seg"
	  IL_0292:  ldc.i4.3 
	  IL_0293:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_0298:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_029d:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_02a2:  call valuetype [mscorlib]System.Decimal valuetype [mscorlib]System.Decimal::op_Implicit(int32)
	  IL_02a7:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.NumericUpDown::set_Value(valuetype [mscorlib]System.Decimal)
	  IL_02ac:  ldarg.0 
	  IL_02ad:  ldfld class [System.Windows.Forms]System.Windows.Forms.CheckBox SaryoTool.MainForm::chkNest
	  IL_02b2:  ldloc.0 
	  IL_02b3:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	  IL_02b8:  ldstr "t3nest"
	  IL_02bd:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	  IL_02c2:  ldstr "1"
	  IL_02c7:  call bool string::op_Equality(string, string)
	  IL_02cc:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.CheckBox::set_Checked(bool)
	  IL_02d1:  ldarg.0 
	  IL_02d2:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	  IL_02d7:  ldc.i4.0 
	  IL_02d8:  ldc.i4.2 
	  IL_02d9:  ldloc.1 
	  IL_02da:  ldstr "tab2"
	  IL_02df:  ldc.i4.0 
	  IL_02e0:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_02e5:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_02ea:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_02ef:  callvirt instance void class Themed.PageHost::set_SelectedIndex(int32)
	  IL_02f4:  ldloc.1 
	  IL_02f5:  ldstr "w"
	  IL_02fa:  ldc.i4.0 
	  IL_02fb:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_0300:  stloc.s 4
	  IL_0302:  ldloc.1 
	  IL_0303:  ldstr "h"
	  IL_0308:  ldc.i4.0 
	  IL_0309:  callvirt instance !2 class [mscorlib]System.Func`3<string, int32, int32>::Invoke(!0, !1)
	  IL_030e:  stloc.s 5
	  IL_0310:  ldloc.s 4
	  IL_0312:  ldarg.0 
	  IL_0313:  callvirt instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Control::get_MinimumSize()
	  IL_0318:  stloc.s 6
	  IL_031a:  ldloca.s 6
	  IL_031c:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_0321:  blt IL_037f

	  IL_0326:  ldloc.s 5
	  IL_0328:  ldarg.0 
	  IL_0329:  callvirt instance valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.Control::get_MinimumSize()
	  IL_032e:  stloc.s 7
	  IL_0330:  ldloca.s 7
	  IL_0332:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_0337:  blt IL_037f

	  IL_033c:  ldloc.s 4
	  IL_033e:  call class [System.Windows.Forms]System.Windows.Forms.Screen class [System.Windows.Forms]System.Windows.Forms.Screen::get_PrimaryScreen()
	  IL_0343:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Screen::get_WorkingArea()
	  IL_0348:  stloc.s 8
	  IL_034a:  ldloca.s 8
	  IL_034c:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Width()
	  IL_0351:  bgt IL_037f

	  IL_0356:  ldloc.s 5
	  IL_0358:  call class [System.Windows.Forms]System.Windows.Forms.Screen class [System.Windows.Forms]System.Windows.Forms.Screen::get_PrimaryScreen()
	  IL_035d:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Screen::get_WorkingArea()
	  IL_0362:  stloc.s 9
	  IL_0364:  ldloca.s 9
	  IL_0366:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Height()
	  IL_036b:  bgt IL_037f

	  IL_0370:  ldarg.0 
	  IL_0371:  ldloc.s 4
	  IL_0373:  ldloc.s 5
	  IL_0375:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	  IL_037a:  call instance void class [System.Windows.Forms]System.Windows.Forms.Form::set_Size(valuetype [System.Drawing]System.Drawing.Size)
	  IL_037f:  leave IL_038a

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0384:  pop 
	  IL_0385:  leave IL_038a

	} // end handler 0
	IL_038a:  ret 
    } // end of method MainForm::LoadSettings

    // method line 135
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x936c
	// Code size 99 (0x63)
	.maxstack 3
	IL_0000:  ldc.i4.s 0x3e
	IL_0002:  ldc.i4.s 0x3a
	IL_0004:  ldc.i4.s 0x39
	IL_0006:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_000b:  stsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CReady
	IL_0010:  ldc.i4 165
	IL_0015:  ldc.i4 158
	IL_001a:  ldc.i4 152
	IL_001f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0024:  stsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CSame
	IL_0029:  ldc.i4 196
	IL_002e:  ldc.i4.s 0x78
	IL_0030:  ldc.i4.s 0x34
	IL_0032:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0037:  stsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CSkip
	IL_003c:  ldc.i4.s 0x4c
	IL_003e:  ldc.i4 128
	IL_0043:  ldc.i4.s 0x58
	IL_0045:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_004a:  stsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CDone
	IL_004f:  ldc.i4 190
	IL_0054:  ldc.i4.s 0x48
	IL_0056:  ldc.i4.s 0x48
	IL_0058:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_005d:  stsfld valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::CFail
	IL_0062:  ret 
    } // end of method MainForm::.cctor

    // method line 136
    .method private hidebysig 
           instance default void '<MainForm>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.FormClosingEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x93db
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::SaveSettings()
	IL_0006:  ret 
    } // end of method MainForm::<MainForm>m__0

    // method line 137
    .method private hidebysig 
           instance default void '<BuildTab1>m__1' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x93e3
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldnull 
	IL_0002:  call instance void class SaryoTool.MainForm::LoadTableFile(string)
	IL_0007:  ret 
    } // end of method MainForm::<BuildTab1>m__1

    // method line 138
    .method private hidebysig 
           instance default void '<BuildTab1>m__2' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x93ec
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::PasteTable()
	IL_0006:  ret 
    } // end of method MainForm::<BuildTab1>m__2

    // method line 139
    .method private hidebysig 
           instance default void '<BuildTab1>m__3' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x93f4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::SwapTable()
	IL_0006:  ret 
    } // end of method MainForm::<BuildTab1>m__3

    // method line 140
    .method private hidebysig 
           instance default void '<BuildTab1>m__4' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x93fc
	// Code size 23 (0x17)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_0006:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_Rows()
	IL_000b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowCollection::Clear()
	IL_0010:  ldarg.0 
	IL_0011:  call instance void class SaryoTool.MainForm::UpdateMapCount()
	IL_0016:  ret 
    } // end of method MainForm::<BuildTab1>m__4

    // method line 141
    .method private hidebysig 
           instance default void '<BuildTab1>m__5' (object s, class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9414
	// Code size 194 (0xc2)
	.maxstack 2
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell	V_0,
		class [mscorlib]System.Collections.IEnumerator	V_1,
		class [mscorlib]System.IDisposable	V_2)
	IL_0000:  ldarg.2 
	IL_0001:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_Control()
	IL_0006:  brfalse IL_003a

	IL_000b:  ldarg.2 
	IL_000c:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.Keys class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_KeyCode()
	IL_0011:  ldc.i4.s 0x56
	IL_0013:  bne.un IL_003a

	IL_0018:  ldarg.0 
	IL_0019:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_001e:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_IsCurrentCellInEditMode()
	IL_0023:  brtrue IL_003a

	IL_0028:  ldarg.0 
	IL_0029:  call instance void class SaryoTool.MainForm::PasteTable()
	IL_002e:  ldarg.2 
	IL_002f:  ldc.i4.1 
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::set_Handled(bool)
	IL_0035:  br IL_00c1

	IL_003a:  ldarg.2 
	IL_003b:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.Keys class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_KeyCode()
	IL_0040:  ldc.i4.s 0x2e
	IL_0042:  bne.un IL_00c1

	IL_0047:  ldarg.0 
	IL_0048:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_004d:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_IsCurrentCellInEditMode()
	IL_0052:  brtrue IL_00c1

	IL_0057:  ldarg.0 
	IL_0058:  ldfld class [System.Windows.Forms]System.Windows.Forms.DataGridView SaryoTool.MainForm::grid
	IL_005d:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewSelectedCellCollection class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_SelectedCells()
	IL_0062:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Windows.Forms]System.Windows.Forms.BaseCollection::GetEnumerator()
	IL_0067:  stloc.1 
	.try { // 0
	  IL_0068:  br IL_0090

	  IL_006d:  ldloc.1 
	  IL_006e:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_0073:  castclass [System.Windows.Forms]System.Windows.Forms.DataGridViewCell
	  IL_0078:  stloc.0 
	  IL_0079:  ldloc.0 
	  IL_007a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::get_OwningRow()
	  IL_007f:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.DataGridViewRow::get_IsNewRow()
	  IL_0084:  brtrue IL_0090

	  IL_0089:  ldloc.0 
	  IL_008a:  ldnull 
	  IL_008b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCell::set_Value(object)
	  IL_0090:  ldloc.1 
	  IL_0091:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_0096:  brtrue IL_006d

	  IL_009b:  leave IL_00b4

	} // end .try 0
	finally  { // 0
	  IL_00a0:  ldloc.1 
	  IL_00a1:  isinst [mscorlib]System.IDisposable
	  IL_00a6:  dup 
	  IL_00a7:  stloc.2 
	  IL_00a8:  brfalse IL_00b3

	  IL_00ad:  ldloc.2 
	  IL_00ae:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00b3:  endfinally 
	} // end handler 0
	IL_00b4:  ldarg.2 
	IL_00b5:  ldc.i4.1 
	IL_00b6:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::set_Handled(bool)
	IL_00bb:  ldarg.0 
	IL_00bc:  call instance void class SaryoTool.MainForm::UpdateMapCount()
	IL_00c1:  ret 
    } // end of method MainForm::<BuildTab1>m__5

    // method line 142
    .method private hidebysig 
           instance default void '<BuildTab1>m__6' (object s, class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x94f4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::UpdateMapCount()
	IL_0006:  ret 
    } // end of method MainForm::<BuildTab1>m__6

    // method line 143
    .method private hidebysig 
           instance default void '<BuildTab1>m__7' (object s, class [System.Windows.Forms]System.Windows.Forms.DataGridViewRowsRemovedEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x94fc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::UpdateMapCount()
	IL_0006:  ret 
    } // end of method MainForm::<BuildTab1>m__7

    // method line 144
    .method private hidebysig 
           instance default void '<BuildTab3>m__8' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9504
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::UpdateIdPanel()
	IL_0006:  ldarg.0 
	IL_0007:  call instance void class SaryoTool.MainForm::ClearList()
	IL_000c:  ret 
    } // end of method MainForm::<BuildTab3>m__8

    // method line 145
    .method private hidebysig 
           instance default void '<BuildTab3>m__9' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9512
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::UpdateIdCount()
	IL_0006:  ldarg.0 
	IL_0007:  call instance void class SaryoTool.MainForm::ClearList()
	IL_000c:  ret 
    } // end of method MainForm::<BuildTab3>m__9

    // method line 146
    .method private hidebysig 
           instance default void '<BuildTab3>m__A' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9520
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldnull 
	IL_0002:  call instance void class SaryoTool.MainForm::LoadIdsFile(string)
	IL_0007:  ret 
    } // end of method MainForm::<BuildTab3>m__A

    // method line 147
    .method private hidebysig 
           instance default void '<BuildTab3>m__B' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9529
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::IdsFromTable()
	IL_0006:  ret 
    } // end of method MainForm::<BuildTab3>m__B

    // method line 148
    .method private hidebysig 
           instance default void '<BuildTab3>m__C' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9531
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtIds
	IL_0006:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::Clear()
	IL_000b:  ret 
    } // end of method MainForm::<BuildTab3>m__C

    // method line 149
    .method private hidebysig 
           instance default void '<Num>m__D' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x953e
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SaryoTool.MainForm::ClearList()
	IL_0006:  ret 
    } // end of method MainForm::<Num>m__D

    // method line 150
    .method private static hidebysig 
           default int32 '<AddRows>m__E' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9546
	// Code size 4 (0x4)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ret 
    } // end of method MainForm::<AddRows>m__E

    // method line 151
    .method private static hidebysig 
           default string '<GetIds>m__F' (string l)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x954b
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string string::Trim()
	IL_0006:  ret 
    } // end of method MainForm::<GetIds>m__F

    // method line 152
    .method private static hidebysig 
           default bool '<GetIds>m__10' (string l)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9553
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 string::get_Length()
	IL_0006:  ldc.i4.0 
	IL_0007:  cgt 
	IL_0009:  ret 
    } // end of method MainForm::<GetIds>m__10

    // method line 153
    .method private static hidebysig 
           default string '<AppendIds>m__11' (string x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x955e
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string string::Trim()
	IL_0006:  ret 
    } // end of method MainForm::<AppendIds>m__11

    // method line 154
    .method private static hidebysig 
           default class [mscorlib]System.Collections.Generic.IEnumerable`1<string> '<LoadIdsFile>m__12' (string[] r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9566
	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ret 
    } // end of method MainForm::<LoadIdsFile>m__12

    // method line 155
    .method private static hidebysig 
           default int32 '<Ordered>m__13' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9569
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype SaryoTool.ItemState SaryoTool.PlanItem::State
	IL_0006:  call int32 class SaryoTool.MainForm::Rank(valuetype SaryoTool.ItemState)
	IL_000b:  ret 
    } // end of method MainForm::<Ordered>m__13

    // method line 156
    .method private static hidebysig 
           default string '<Ordered>m__14' (class SaryoTool.PlanItem i)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9576
	// Code size 34 (0x22)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoTool.PlanItem::ShowDst
	IL_0006:  call bool string::IsNullOrEmpty(string)
	IL_000b:  brfalse IL_001b

	IL_0010:  ldarg.0 
	IL_0011:  ldfld string SaryoTool.PlanItem::ShowSrc
	IL_0016:  br IL_0021

	IL_001b:  ldarg.0 
	IL_001c:  ldfld string SaryoTool.PlanItem::ShowDst
	IL_0021:  ret 
    } // end of method MainForm::<Ordered>m__14

    // method line 157
    .method private static hidebysig 
           default string '<SaveList>m__15' (string s)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9599
	// Code size 44 (0x2c)
	.maxstack 8
	IL_0000:  ldstr "\""
	IL_0005:  ldarg.0 
	IL_0006:  dup 
	IL_0007:  brtrue IL_0012

	IL_000c:  pop 
	IL_000d:  ldsfld string [mscorlib]System.String::Empty
	IL_0012:  ldstr "\""
	IL_0017:  ldstr "\"\""
	IL_001c:  callvirt instance string string::Replace(string, string)
	IL_0021:  ldstr "\""
	IL_0026:  call string string::Concat(string, string, string)
	IL_002b:  ret 
    } // end of method MainForm::<SaveList>m__15

    // method line 158
    .method private static hidebysig 
           default void '<EnableDrop>m__16' (object s, class [System.Windows.Forms]System.Windows.Forms.DragEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x95c6
	// Code size 29 (0x1d)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.IDataObject class [System.Windows.Forms]System.Windows.Forms.DragEventArgs::get_Data()
	IL_0006:  ldsfld string [System.Windows.Forms]System.Windows.Forms.DataFormats::FileDrop
	IL_000b:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.IDataObject::GetDataPresent(string)
	IL_0010:  brfalse IL_001c

	IL_0015:  ldarg.1 
	IL_0016:  ldc.i4.1 
	IL_0017:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DragEventArgs::set_Effect(valuetype [System.Windows.Forms]System.Windows.Forms.DragDropEffects)
	IL_001c:  ret 
    } // end of method MainForm::<EnableDrop>m__16

    // method line 159
    .method private hidebysig 
           instance default void '<EnableDrop>m__17' (object s, class [System.Windows.Forms]System.Windows.Forms.DragEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x95e4
	// Code size 260 (0x104)
	.maxstack 2
	.locals init (
		string[]	V_0,
		string	V_1,
		string	V_2)
	IL_0000:  ldarg.2 
	IL_0001:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.IDataObject class [System.Windows.Forms]System.Windows.Forms.DragEventArgs::get_Data()
	IL_0006:  ldsfld string [System.Windows.Forms]System.Windows.Forms.DataFormats::FileDrop
	IL_000b:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.IDataObject::GetData(string)
	IL_0010:  isinst string[]
	IL_0015:  stloc.0 
	IL_0016:  ldloc.0 
	IL_0017:  brfalse IL_002f

	IL_001c:  ldloc.0 
	IL_001d:  ldlen 
	IL_001e:  conv.i4 
	IL_001f:  brfalse IL_002f

	IL_0024:  ldarg.0 
	IL_0025:  ldfld bool SaryoTool.MainForm::busy
	IL_002a:  brfalse IL_0030

	IL_002f:  ret 
	IL_0030:  ldloc.0 
	IL_0031:  ldc.i4.0 
	IL_0032:  ldelem.ref 
	IL_0033:  stloc.1 
	IL_0034:  ldloc.1 
	IL_0035:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	IL_003a:  brfalse IL_004c

	IL_003f:  ldarg.0 
	IL_0040:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_0045:  ldloc.1 
	IL_0046:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_004b:  ret 
	IL_004c:  ldloc.1 
	IL_004d:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0052:  callvirt instance string string::ToLowerInvariant()
	IL_0057:  stloc.2 
	IL_0058:  ldloc.2 
	IL_0059:  ldstr ".xlsx"
	IL_005e:  call bool string::op_Equality(string, string)
	IL_0063:  brtrue IL_00a8

	IL_0068:  ldloc.2 
	IL_0069:  ldstr ".xlsm"
	IL_006e:  call bool string::op_Equality(string, string)
	IL_0073:  brtrue IL_00a8

	IL_0078:  ldloc.2 
	IL_0079:  ldstr ".csv"
	IL_007e:  call bool string::op_Equality(string, string)
	IL_0083:  brtrue IL_00a8

	IL_0088:  ldloc.2 
	IL_0089:  ldstr ".xls"
	IL_008e:  call bool string::op_Equality(string, string)
	IL_0093:  brtrue IL_00a8

	IL_0098:  ldloc.2 
	IL_0099:  ldstr ".txt"
	IL_009e:  call bool string::op_Equality(string, string)
	IL_00a3:  brfalse IL_00e7

	IL_00a8:  ldarg.0 
	IL_00a9:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_00ae:  callvirt instance class Themed.Page class Themed.PageHost::get_SelectedTab()
	IL_00b3:  ldarg.0 
	IL_00b4:  ldfld class Themed.Page SaryoTool.MainForm::pageFolder
	IL_00b9:  bne.un IL_00ca

	IL_00be:  ldarg.0 
	IL_00bf:  ldloc.1 
	IL_00c0:  call instance void class SaryoTool.MainForm::LoadIdsFile(string)
	IL_00c5:  br IL_00e2

	IL_00ca:  ldarg.0 
	IL_00cb:  ldfld class Themed.PageHost SaryoTool.MainForm::tabs
	IL_00d0:  ldarg.0 
	IL_00d1:  ldfld class Themed.Page SaryoTool.MainForm::pageRename
	IL_00d6:  callvirt instance void class Themed.PageHost::set_SelectedTab(class Themed.Page)
	IL_00db:  ldarg.0 
	IL_00dc:  ldloc.1 
	IL_00dd:  call instance void class SaryoTool.MainForm::LoadTableFile(string)
	IL_00e2:  br IL_0103

	IL_00e7:  ldloc.1 
	IL_00e8:  call bool class [mscorlib]System.IO.File::Exists(string)
	IL_00ed:  brfalse IL_0103

	IL_00f2:  ldarg.0 
	IL_00f3:  ldfld class [System.Windows.Forms]System.Windows.Forms.TextBox SaryoTool.MainForm::txtRoot
	IL_00f8:  ldloc.1 
	IL_00f9:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_00fe:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_0103:  ret 
    } // end of method MainForm::<EnableDrop>m__17

    // method line 160
    .method private static hidebysig 
           default string '<SaveSettings>m__18' (valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string> kv)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x96f4
	// Code size 25 (0x19)
	.maxstack 8
	IL_0000:  ldarga.s 0
	IL_0002:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Key()
	IL_0007:  ldstr "="
	IL_000c:  ldarga.s 0
	IL_000e:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, string>::get_Value()
	IL_0013:  call string string::Concat(string, string, string)
	IL_0018:  ret 
    } // end of method MainForm::<SaveSettings>m__18

    // method line 161
    .method private static hidebysig 
           default bool '<LoadSettings>m__19' (string l)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x970e
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldstr "="
	IL_0006:  callvirt instance bool string::Contains(string)
	IL_000b:  ret 
    } // end of method MainForm::<LoadSettings>m__19

    // method line 162
    .method private static hidebysig 
           default string '<LoadSettings>m__1A' (string l)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x971b
	// Code size 16 (0x10)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  ldarg.0 
	IL_0003:  ldc.i4.s 0x3d
	IL_0005:  callvirt instance int32 string::IndexOf(char)
	IL_000a:  callvirt instance string string::Substring(int32, int32)
	IL_000f:  ret 
    } // end of method MainForm::<LoadSettings>m__1A

    // method line 163
    .method private static hidebysig 
           default string '<LoadSettings>m__1B' (string l)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x972c
	// Code size 17 (0x11)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.0 
	IL_0002:  ldc.i4.s 0x3d
	IL_0004:  callvirt instance int32 string::IndexOf(char)
	IL_0009:  ldc.i4.1 
	IL_000a:  add 
	IL_000b:  callvirt instance string string::Substring(int32)
	IL_0010:  ret 
    } // end of method MainForm::<LoadSettings>m__1B

	.property valuetype [System.Drawing]System.Drawing.Color Navy ()
	{
		.get default valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::get_Navy () 
	}
	.property valuetype [System.Drawing]System.Drawing.Color Gray ()
	{
		.get default valuetype [System.Drawing]System.Drawing.Color SaryoTool.MainForm::get_Gray () 
	}
	.property instance string Root ()
	{
		.get instance default string SaryoTool.MainForm::get_Root () 
	}
	.property string SettingsPath ()
	{
		.get default string SaryoTool.MainForm::get_SettingsPath () 
	}
  .class nested private auto ansi sealed beforefieldinit '<BuildUi>c__AnonStorey3'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [System.Windows.Forms]System.Windows.Forms.Panel card
    .field  assembly  class SaryoTool.MainForm $this

    // method line 227
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x973e
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <BuildUi>c__AnonStorey3::.ctor

    // method line 228
    .method assembly hidebysig 
           instance default void '<>m__0' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x9746
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::ClearList()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__0

    // method line 229
    .method assembly hidebysig 
           instance default void '<>m__1' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x9753
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::BrowseRoot()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__1

    // method line 230
    .method assembly hidebysig 
           instance default void '<>m__2' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x9760
	// Code size 59 (0x3b)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance string class SaryoTool.MainForm::get_Root()
	IL_000b:  call bool class [mscorlib]System.IO.Directory::Exists(string)
	IL_0010:  brfalse IL_003a

	IL_0015:  ldstr "explorer.exe"
	IL_001a:  ldstr "\""
	IL_001f:  ldarg.0 
	IL_0020:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0025:  call instance string class SaryoTool.MainForm::get_Root()
	IL_002a:  ldstr "\""
	IL_002f:  call string string::Concat(string, string, string)
	IL_0034:  call class [System]System.Diagnostics.Process class [System]System.Diagnostics.Process::Start(string, string)
	IL_0039:  pop 
	IL_003a:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__2

    // method line 231
    .method assembly hidebysig 
           instance default void '<>m__3' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x979c
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::ClearList()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__3

    // method line 232
    .method assembly hidebysig 
           instance default void '<>m__4' (object s, class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x97ac
	// Code size 70 (0x46)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Pen	V_0)
	IL_0000:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	IL_0005:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_000a:  stloc.0 
	.try { // 0
	  IL_000b:  ldarg.2 
	  IL_000c:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	  IL_0011:  ldloc.0 
	  IL_0012:  ldc.i4.0 
	  IL_0013:  ldc.i4.0 
	  IL_0014:  ldarg.0 
	  IL_0015:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::card
	  IL_001a:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_001f:  ldc.i4.1 
	  IL_0020:  sub 
	  IL_0021:  ldarg.0 
	  IL_0022:  ldfld class [System.Windows.Forms]System.Windows.Forms.Panel SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::card
	  IL_0027:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_002c:  ldc.i4.1 
	  IL_002d:  sub 
	  IL_002e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawRectangle(class [System.Drawing]System.Drawing.Pen, int32, int32, int32, int32)
	  IL_0033:  leave IL_0045

	} // end .try 0
	finally  { // 0
	  IL_0038:  ldloc.0 
	  IL_0039:  brfalse IL_0044

	  IL_003e:  ldloc.0 
	  IL_003f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0044:  endfinally 
	} // end handler 0
	IL_0045:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__4

    // method line 233
    .method assembly hidebysig 
           instance default void '<>m__5' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x9810
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::DoPreview()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__5

    // method line 234
    .method assembly hidebysig 
           instance default void '<>m__6' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x981d
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::DoRun()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__6

    // method line 235
    .method assembly hidebysig 
           instance default void '<>m__7' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x982a
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::DoUndo()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__7

    // method line 236
    .method assembly hidebysig 
           instance default void '<>m__8' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x9837
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildUi>c__AnonStorey3'::$this
	IL_0006:  call instance void class SaryoTool.MainForm::SaveList()
	IL_000b:  ret 
    } // end of method <BuildUi>c__AnonStorey3::<>m__8

  } // end of class <BuildUi>c__AnonStorey3

  .class nested private auto ansi sealed beforefieldinit '<AddRows>c__AnonStorey4'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [mscorlib]System.Collections.Generic.List`1<string[]> rows

    // method line 237
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x9844
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <AddRows>c__AnonStorey4::.ctor

    // method line 238
    .method assembly hidebysig 
           instance default bool '<>m__0' (int32 c)  cil managed 
    {
        // Method begins at RVA 0x984c
	// Code size 44 (0x2c)
	.maxstack 3
	.locals init (
		class SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'	V_0)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoTool.MainForm/'<AddRows>c__AnonStorey4' SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'::'<>f__ref$4'
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld int32 SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'::c
	IL_0014:  ldarg.0 
	IL_0015:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<AddRows>c__AnonStorey4'::rows
	IL_001a:  ldloc.0 
	IL_001b:  ldftn instance bool class SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'::'<>m__0'(string[])
	IL_0021:  newobj instance void class [mscorlib]System.Func`2<string[], bool>::'.ctor'(object, native int)
	IL_0026:  call bool class [System.Core]System.Linq.Enumerable::Any<string[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_002b:  ret 
    } // end of method <AddRows>c__AnonStorey4::<>m__0

  .class nested private auto ansi sealed beforefieldinit '<AddRows>c__AnonStorey5'
  	extends [mscorlib]System.Object
  {
    .field  assembly  int32 c
    .field  assembly  class SaryoTool.MainForm/'<AddRows>c__AnonStorey4' '<>f__ref$4'

    // method line 258
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x9884
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <AddRows>c__AnonStorey5::.ctor

    // method line 259
    .method assembly hidebysig 
           instance default bool '<>m__0' (string[] r)  cil managed 
    {
        // Method begins at RVA 0x988c
	// Code size 39 (0x27)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'::c
	IL_0006:  ldarg.1 
	IL_0007:  ldlen 
	IL_0008:  conv.i4 
	IL_0009:  bge IL_0025

	IL_000e:  ldarg.1 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld int32 SaryoTool.MainForm/'<AddRows>c__AnonStorey4'/'<AddRows>c__AnonStorey5'::c
	IL_0015:  ldelem.ref 
	IL_0016:  callvirt instance string string::Trim()
	IL_001b:  callvirt instance int32 string::get_Length()
	IL_0020:  ldc.i4.0 
	IL_0021:  cgt 
	IL_0023:  br.s IL_0026

	IL_0025:  ldc.i4.0 
	IL_0026:  ret 
    } // end of method <AddRows>c__AnonStorey5::<>m__0

  } // end of class <AddRows>c__AnonStorey5

  } // end of class <AddRows>c__AnonStorey4

  .class nested private auto ansi sealed beforefieldinit '<PickColumns>c__AnonStorey6'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [mscorlib]System.Collections.Generic.List`1<string[]> rows
    .field  private static  class [mscorlib]System.Func`2<string,bool> '<>f__am$cache0'

    // method line 239
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x98b4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <PickColumns>c__AnonStorey6::.ctor

    // method line 240
    .method assembly hidebysig 
           instance default string '<>m__0' (int32 c)  cil managed 
    {
        // Method begins at RVA 0x98bc
	// Code size 116 (0x74)
	.maxstack 5
	.locals init (
		class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'	V_0)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6' SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::'<>f__ref$6'
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld int32 SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::c
	IL_0014:  ldloc.0 
	IL_0015:  ldfld int32 SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::c
	IL_001a:  call string class SaryoTool.TableReader::ColName(int32)
	IL_001f:  ldstr bytearray (
	f4 c5 20 00 20 00 28 00 08 c6 3a 00 20 00 01 )   // .. . .(...:. ..
	
	IL_0024:  ldarg.0 
	IL_0025:  ldfld class [mscorlib]System.Collections.Generic.List`1<string[]> SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::rows
	IL_002a:  ldloc.0 
	IL_002b:  ldftn instance string class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::'<>m__0'(string[])
	IL_0031:  newobj instance void class [mscorlib]System.Func`2<string[], string>::'.ctor'(object, native int)
	IL_0036:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<string[], string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_003b:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::'<>f__am$cache0'
	IL_0040:  brtrue.s IL_0053

	IL_0042:  ldnull 
	IL_0043:  ldftn bool class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::'<>m__1'(string)
	IL_0049:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_004e:  stsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::'<>f__am$cache0'
	IL_0053:  ldsfld class [mscorlib]System.Func`2<string,bool> SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'::'<>f__am$cache0'
	IL_0058:  call !!0 class [System.Core]System.Linq.Enumerable::FirstOrDefault<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_005d:  dup 
	IL_005e:  brtrue IL_0069

	IL_0063:  pop 
	IL_0064:  ldsfld string [mscorlib]System.String::Empty
	IL_0069:  ldstr ")"
	IL_006e:  call string string::Concat(string, string, string, string)
	IL_0073:  ret 
    } // end of method <PickColumns>c__AnonStorey6::<>m__0

    // method line 241
    .method private static hidebysig 
           default bool '<>m__1' (string v)  cil managed 
    {
        // Method begins at RVA 0x993c
	// Code size 15 (0xf)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance string string::Trim()
	IL_0006:  callvirt instance int32 string::get_Length()
	IL_000b:  ldc.i4.0 
	IL_000c:  cgt 
	IL_000e:  ret 
    } // end of method <PickColumns>c__AnonStorey6::<>m__1

  .class nested private auto ansi sealed beforefieldinit '<PickColumns>c__AnonStorey7'
  	extends [mscorlib]System.Object
  {
    .field  assembly  int32 c
    .field  assembly  class SaryoTool.MainForm/'<PickColumns>c__AnonStorey6' '<>f__ref$6'

    // method line 260
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x994c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <PickColumns>c__AnonStorey7::.ctor

    // method line 261
    .method assembly hidebysig 
           instance default string '<>m__0' (string[] r)  cil managed 
    {
        // Method begins at RVA 0x9954
	// Code size 33 (0x21)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::c
	IL_0006:  ldarg.1 
	IL_0007:  ldlen 
	IL_0008:  conv.i4 
	IL_0009:  bge IL_001b

	IL_000e:  ldarg.1 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld int32 SaryoTool.MainForm/'<PickColumns>c__AnonStorey6'/'<PickColumns>c__AnonStorey7'::c
	IL_0015:  ldelem.ref 
	IL_0016:  br IL_0020

	IL_001b:  ldsfld string [mscorlib]System.String::Empty
	IL_0020:  ret 
    } // end of method <PickColumns>c__AnonStorey7::<>m__0

  } // end of class <PickColumns>c__AnonStorey7

  } // end of class <PickColumns>c__AnonStorey6

  .class nested private auto ansi sealed beforefieldinit '<AppendIds>c__AnonStorey8'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [System.Core]System.Collections.Generic.HashSet`1<string> have

    // method line 242
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x9976
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <AppendIds>c__AnonStorey8::.ctor

    // method line 243
    .method assembly hidebysig 
           instance default bool '<>m__0' (string x)  cil managed 
    {
        // Method begins at RVA 0x997e
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Core]System.Collections.Generic.HashSet`1<string> SaryoTool.MainForm/'<AppendIds>c__AnonStorey8'::have
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_000c:  ret 
    } // end of method <AppendIds>c__AnonStorey8::<>m__0

  } // end of class <AppendIds>c__AnonStorey8

  .class nested private auto ansi sealed beforefieldinit '<MakePlanner>c__AnonStorey9'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  string root

    // method line 244
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x998c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <MakePlanner>c__AnonStorey9::.ctor

  } // end of class <MakePlanner>c__AnonStorey9

  .class nested private auto ansi sealed beforefieldinit '<MakePlanner>c__AnonStoreyA'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> pairs
    .field  assembly  bool rec
    .field  assembly  int32 target
    .field  assembly  bool exact
    .field  assembly  int32 d2
    .field  assembly  int32 s2
    .field  assembly  bool all
    .field  assembly  bool self
    .field  assembly  int32 rule
    .field  assembly  int32 d3
    .field  assembly  int32 seg
    .field  assembly  class [mscorlib]System.Collections.Generic.List`1<string> ids
    .field  assembly  bool nest
    .field  assembly  class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9' '<>f__ref$9'

    // method line 245
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x9994
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <MakePlanner>c__AnonStoreyA::.ctor

    // method line 246
    .method assembly hidebysig 
           instance default class SaryoTool.Plan '<>m__0' ()  cil managed 
    {
        // Method begins at RVA 0x999c
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9' SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>f__ref$9'
	IL_0006:  ldfld string SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::root
	IL_000b:  ldarg.0 
	IL_000c:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::pairs
	IL_0011:  ldarg.0 
	IL_0012:  ldfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::rec
	IL_0017:  ldarg.0 
	IL_0018:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::target
	IL_001d:  ldarg.0 
	IL_001e:  ldfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::exact
	IL_0023:  call class SaryoTool.Plan class SaryoTool.Planner::Rename(string, class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>>, bool, int32, bool)
	IL_0028:  ret 
    } // end of method <MakePlanner>c__AnonStoreyA::<>m__0

    // method line 247
    .method assembly hidebysig 
           instance default class SaryoTool.Plan '<>m__1' ()  cil managed 
    {
        // Method begins at RVA 0x99c6
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9' SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>f__ref$9'
	IL_0006:  ldfld string SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::root
	IL_000b:  ldarg.0 
	IL_000c:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::d2
	IL_0011:  ldarg.0 
	IL_0012:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::s2
	IL_0017:  ldarg.0 
	IL_0018:  ldfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::all
	IL_001d:  ldarg.0 
	IL_001e:  ldfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::self
	IL_0023:  call class SaryoTool.Plan class SaryoTool.Planner::Number(string, int32, int32, bool, bool)
	IL_0028:  ret 
    } // end of method <MakePlanner>c__AnonStoreyA::<>m__1

    // method line 248
    .method assembly hidebysig 
           instance default class SaryoTool.Plan '<>m__2' ()  cil managed 
    {
        // Method begins at RVA 0x99f0
	// Code size 47 (0x2f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9' SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::'<>f__ref$9'
	IL_0006:  ldfld string SaryoTool.MainForm/'<MakePlanner>c__AnonStorey9'::root
	IL_000b:  ldarg.0 
	IL_000c:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::rule
	IL_0011:  ldarg.0 
	IL_0012:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::d3
	IL_0017:  ldarg.0 
	IL_0018:  ldfld int32 SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::seg
	IL_001d:  ldarg.0 
	IL_001e:  ldfld class [mscorlib]System.Collections.Generic.List`1<string> SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::ids
	IL_0023:  ldarg.0 
	IL_0024:  ldfld bool SaryoTool.MainForm/'<MakePlanner>c__AnonStoreyA'::nest
	IL_0029:  call class SaryoTool.Plan class SaryoTool.Planner::Folderize(string, int32, int32, int32, class [mscorlib]System.Collections.Generic.List`1<string>, bool)
	IL_002e:  ret 
    } // end of method <MakePlanner>c__AnonStoreyA::<>m__2

  } // end of class <MakePlanner>c__AnonStoreyA

  .class nested private auto ansi sealed beforefieldinit '<BuildPlan>c__async0'
  	extends [mscorlib]System.ValueType
  	implements [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [mscorlib]System.Func`1<class SaryoTool.Plan> '<f>__0'
    .field  assembly  class SaryoTool.MainForm $this
    .field  assembly  valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> $builder
    .field  assembly  int32 $PC
    .field  private  valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> $awaiter0

    // method line 249
    .method public final virtual hidebysig newslot 
           instance default void MoveNext ()  cil managed 
    {
        // Method begins at RVA 0x9a20
	// Code size 309 (0x135)
	.maxstack 5
	.locals init (
		unsigned int32	V_0,
		bool	V_1,
		class SaryoTool.Plan	V_2,
		class [mscorlib]System.Exception	V_3,
		class [mscorlib]System.Exception	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoTool.MainForm/'<BuildPlan>c__async0'::$PC
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.m1 
	IL_0009:  stfld int32 SaryoTool.MainForm/'<BuildPlan>c__async0'::$PC
	IL_000e:  ldc.i4.0 
	IL_000f:  stloc.1 
	.try { // 2
	  IL_0010:  ldloc.0 
	  IL_0011:  switch (
	    IL_0023,
	    IL_005a)
	  IL_001e:  leave IL_0134

	  IL_0023:  ldarg.0 
	  IL_0024:  ldarg.0 
	  IL_0025:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildPlan>c__async0'::$this
	  IL_002a:  call instance class [mscorlib]System.Func`1<class SaryoTool.Plan> class SaryoTool.MainForm::MakePlanner()
	  IL_002f:  stfld class [mscorlib]System.Func`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::'<f>__0'
	  IL_0034:  ldarg.0 
	  IL_0035:  ldfld class [mscorlib]System.Func`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::'<f>__0'
	  IL_003a:  brtrue IL_0046

	  IL_003f:  ldnull 
	  IL_0040:  stloc.2 
	  IL_0041:  leave IL_0101

	  IL_0046:  ldarg.0 
	  IL_0047:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildPlan>c__async0'::$this
	  IL_004c:  ldc.i4.1 
	  IL_004d:  ldstr bytearray (
	b4 c0 b4 d3 f4 bc 94 b2 20 00 11 c9 26 20 01 )   // ........ ...& .
	
	  IL_0052:  call instance void class SaryoTool.MainForm::SetBusy(bool, string)
	  IL_0057:  ldc.i4.s 0xfffffffd
	  IL_0059:  stloc.0 
	  .try { // 1
	    .try { // 0
	      IL_005a:  ldloc.0 
	      IL_005b:  ldc.i4.1 
	      IL_005c:  sub 
	      IL_005d:  switch (
	        IL_00ac)
	      IL_0066:  ldarg.0 
	      IL_0067:  ldarg.0 
	      IL_0068:  ldfld class [mscorlib]System.Func`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::'<f>__0'
	      IL_006d:  call class [mscorlib]System.Threading.Tasks.Task`1<!!0> class [mscorlib]System.Threading.Tasks.Task::Run<class SaryoTool.Plan> (class [mscorlib]System.Func`1<!!0>)
	      IL_0072:  callvirt instance valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<!0> class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Plan>::GetAwaiter()
	      IL_0077:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$awaiter0
	      IL_007c:  ldarg.0 
	      IL_007d:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$awaiter0
	      IL_0082:  call instance bool valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>::get_IsCompleted()
	      IL_0087:  brtrue IL_00ac

	      IL_008c:  ldarg.0 
	      IL_008d:  ldc.i4.1 
	      IL_008e:  stfld int32 SaryoTool.MainForm/'<BuildPlan>c__async0'::$PC
	      IL_0093:  ldc.i4.1 
	      IL_0094:  stloc.1 
	      IL_0095:  ldarg.0 
	      IL_0096:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$builder
	      IL_009b:  ldarg.0 
	      IL_009c:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$awaiter0
	      IL_00a1:  ldarg.0 
	      IL_00a2:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::AwaitUnsafeOnCompleted<valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>, valuetype SaryoTool.MainForm/'<BuildPlan>c__async0'> ([out] !!0&, [out] !!1&)
	      IL_00a7:  leave IL_0134

	      IL_00ac:  ldarg.0 
	      IL_00ad:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$awaiter0
	      IL_00b2:  call instance !0 valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>::GetResult()
	      IL_00b7:  stloc.2 
	      IL_00b8:  leave IL_0101

	    } // end .try 0
	    catch class [mscorlib]System.Exception { // 0
	      IL_00bd:  stloc.3 
	      IL_00be:  ldarg.0 
	      IL_00bf:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildPlan>c__async0'::$this
	      IL_00c4:  ldstr bytearray (
	a9 ba 5d b8 44 c7 20 00 cc b9 dc b4 94 b2 20 00  // ..].D. ....... .
	11 c9 20 00 38 bb 1c c8 00 ac 20 00 dd c0 bc ac  // .. .8..... .....
	b5 c2 c8 b2 e4 b2 2e 00 0a 00 0a 00 01 )         // .............
	
	      IL_00c9:  ldloc.3 
	      IL_00ca:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	      IL_00cf:  call string string::Concat(string, string)
	      IL_00d4:  ldarg.0 
	      IL_00d5:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildPlan>c__async0'::$this
	      IL_00da:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	      IL_00df:  ldc.i4.0 
	      IL_00e0:  ldc.i4.s 0x30
	      IL_00e2:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	      IL_00e7:  pop 
	      IL_00e8:  ldnull 
	      IL_00e9:  stloc.2 
	      IL_00ea:  leave IL_0101

	    } // end handler 0
	  } // end .try 1
	  finally  { // 1
	    IL_00ef:  ldloc.1 
	    IL_00f0:  brfalse.s IL_00f3

	    IL_00f2:  endfinally 
	    IL_00f3:  ldarg.0 
	    IL_00f4:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<BuildPlan>c__async0'::$this
	    IL_00f9:  ldc.i4.0 
	    IL_00fa:  ldnull 
	    IL_00fb:  call instance void class SaryoTool.MainForm::SetBusy(bool, string)
	    IL_0100:  endfinally 
	  } // end handler 1
	  IL_0101:  leave IL_0121

	} // end .try 2
	catch class [mscorlib]System.Exception { // 2
	  IL_0106:  stloc.s 4
	  IL_0108:  ldarg.0 
	  IL_0109:  ldc.i4.m1 
	  IL_010a:  stfld int32 SaryoTool.MainForm/'<BuildPlan>c__async0'::$PC
	  IL_010f:  ldarg.0 
	  IL_0110:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$builder
	  IL_0115:  ldloc.s 4
	  IL_0117:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::SetException(class [mscorlib]System.Exception)
	  IL_011c:  leave IL_0134

	} // end handler 2
	IL_0121:  ldarg.0 
	IL_0122:  ldc.i4.m1 
	IL_0123:  stfld int32 SaryoTool.MainForm/'<BuildPlan>c__async0'::$PC
	IL_0128:  ldarg.0 
	IL_0129:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$builder
	IL_012e:  ldloc.2 
	IL_012f:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::SetResult(!0)
	IL_0134:  ret 
    } // end of method <BuildPlan>c__async0::MoveNext

    // method line 250
    .method public final virtual hidebysig newslot 
           instance default void SetStateMachine (class [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine stateMachine)  cil managed 
    {
        .custom instance void class [mscorlib]System.Diagnostics.DebuggerHiddenAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9b8c
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan> SaryoTool.MainForm/'<BuildPlan>c__async0'::$builder
	IL_0006:  ldarg.1 
	IL_0007:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1<class SaryoTool.Plan>::SetStateMachine(class [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine)
	IL_000c:  ret 
    } // end of method <BuildPlan>c__async0::SetStateMachine

  } // end of class <BuildPlan>c__async0

  .class nested private auto ansi sealed beforefieldinit '<DoPreview>c__async1'
  	extends [mscorlib]System.ValueType
  	implements [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class SaryoTool.Plan '<plan>__0'
    .field  assembly  class SaryoTool.MainForm $this
    .field  assembly  valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder $builder
    .field  assembly  int32 $PC
    .field  private  valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> $awaiter0

    // method line 251
    .method public final virtual hidebysig newslot 
           instance default void MoveNext ()  cil managed 
    {
        // Method begins at RVA 0x9b9c
	// Code size 217 (0xd9)
	.maxstack 3
	.locals init (
		unsigned int32	V_0,
		class [mscorlib]System.Exception	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoTool.MainForm/'<DoPreview>c__async1'::$PC
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.m1 
	IL_0009:  stfld int32 SaryoTool.MainForm/'<DoPreview>c__async1'::$PC
	.try { // 0
	  IL_000e:  ldloc.0 
	  IL_000f:  switch (
	    IL_0021,
	    IL_007a)
	  IL_001c:  leave IL_00d8

	  IL_0021:  ldarg.0 
	  IL_0022:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoPreview>c__async1'::$this
	  IL_0027:  ldfld bool SaryoTool.MainForm::busy
	  IL_002c:  brfalse IL_0036

	  IL_0031:  leave IL_00d8

	  IL_0036:  ldarg.0 
	  IL_0037:  ldarg.0 
	  IL_0038:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoPreview>c__async1'::$this
	  IL_003d:  call instance class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Plan> class SaryoTool.MainForm::BuildPlan()
	  IL_0042:  callvirt instance valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<!0> class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Plan>::GetAwaiter()
	  IL_0047:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoPreview>c__async1'::$awaiter0
	  IL_004c:  ldarg.0 
	  IL_004d:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoPreview>c__async1'::$awaiter0
	  IL_0052:  call instance bool valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>::get_IsCompleted()
	  IL_0057:  brtrue IL_007a

	  IL_005c:  ldarg.0 
	  IL_005d:  ldc.i4.1 
	  IL_005e:  stfld int32 SaryoTool.MainForm/'<DoPreview>c__async1'::$PC
	  IL_0063:  ldarg.0 
	  IL_0064:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoPreview>c__async1'::$builder
	  IL_0069:  ldarg.0 
	  IL_006a:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoPreview>c__async1'::$awaiter0
	  IL_006f:  ldarg.0 
	  IL_0070:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted<valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>, valuetype SaryoTool.MainForm/'<DoPreview>c__async1'> ([out] !!0&, [out] !!1&)
	  IL_0075:  leave IL_00d8

	  IL_007a:  ldarg.0 
	  IL_007b:  ldarg.0 
	  IL_007c:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoPreview>c__async1'::$awaiter0
	  IL_0081:  call instance !0 valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>::GetResult()
	  IL_0086:  stfld class SaryoTool.Plan SaryoTool.MainForm/'<DoPreview>c__async1'::'<plan>__0'
	  IL_008b:  ldarg.0 
	  IL_008c:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoPreview>c__async1'::'<plan>__0'
	  IL_0091:  brfalse IL_00a8

	  IL_0096:  ldarg.0 
	  IL_0097:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoPreview>c__async1'::$this
	  IL_009c:  ldarg.0 
	  IL_009d:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoPreview>c__async1'::'<plan>__0'
	  IL_00a2:  ldc.i4.0 
	  IL_00a3:  call instance void class SaryoTool.MainForm::ShowPlan(class SaryoTool.Plan, bool)
	  IL_00a8:  leave IL_00c6

	} // end .try 0
	catch class [mscorlib]System.Exception { // 0
	  IL_00ad:  stloc.1 
	  IL_00ae:  ldarg.0 
	  IL_00af:  ldc.i4.m1 
	  IL_00b0:  stfld int32 SaryoTool.MainForm/'<DoPreview>c__async1'::$PC
	  IL_00b5:  ldarg.0 
	  IL_00b6:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoPreview>c__async1'::$builder
	  IL_00bb:  ldloc.1 
	  IL_00bc:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException(class [mscorlib]System.Exception)
	  IL_00c1:  leave IL_00d8

	} // end handler 0
	IL_00c6:  ldarg.0 
	IL_00c7:  ldc.i4.m1 
	IL_00c8:  stfld int32 SaryoTool.MainForm/'<DoPreview>c__async1'::$PC
	IL_00cd:  ldarg.0 
	IL_00ce:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoPreview>c__async1'::$builder
	IL_00d3:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult()
	IL_00d8:  ret 
    } // end of method <DoPreview>c__async1::MoveNext

    // method line 252
    .method public final virtual hidebysig newslot 
           instance default void SetStateMachine (class [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine stateMachine)  cil managed 
    {
        .custom instance void class [mscorlib]System.Diagnostics.DebuggerHiddenAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x9c94
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoPreview>c__async1'::$builder
	IL_0006:  ldarg.1 
	IL_0007:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine(class [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine)
	IL_000c:  ret 
    } // end of method <DoPreview>c__async1::SetStateMachine

  } // end of class <DoPreview>c__async1

  .class nested private auto ansi sealed beforefieldinit '<DoRun>c__async2'
  	extends [mscorlib]System.ValueType
  	implements [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  int32 '<n>__0'
    .field  assembly  string '<msg>__0'
    .field  assembly  int32 '<sk>__0'
    .field  assembly  class SaryoTool.Journal '<j>__0'
    .field  assembly  int32 '<fail>__0'
    .field  assembly  class SaryoTool.MainForm $this
    .field  assembly  valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder $builder
    .field  assembly  int32 $PC
    .field  private  class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' $locvar0
    .field  private  valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> $awaiter0
    .field  private  valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal> $awaiter1

    // method line 253
    .method public final virtual hidebysig newslot 
           instance default void MoveNext ()  cil managed 
    {
        // Method begins at RVA 0x9ca4
	// Code size 1099 (0x44b)
	.maxstack 6
	.locals init (
		unsigned int32	V_0,
		bool	V_1,
		string	V_2,
		class [mscorlib]System.Exception	V_3,
		class [mscorlib]System.Exception	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::$PC
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.m1 
	IL_0009:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::$PC
	IL_000e:  ldc.i4.0 
	IL_000f:  stloc.1 
	.try { // 2
	  IL_0010:  ldloc.0 
	  IL_0011:  switch (
	    IL_0027,
	    IL_009e,
	    IL_028d)
	  IL_0022:  leave IL_044a

	  IL_0027:  ldarg.0 
	  IL_0028:  newobj instance void class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::'.ctor'()
	  IL_002d:  stfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_0032:  ldarg.0 
	  IL_0033:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_0038:  ldarg.0 
	  IL_0039:  ldobj SaryoTool.MainForm/<DoRun>c__async2
	  IL_003e:  stfld valuetype SaryoTool.MainForm/'<DoRun>c__async2' SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::'<>f__ref$2'
	  IL_0043:  ldarg.0 
	  IL_0044:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_0049:  ldfld bool SaryoTool.MainForm::busy
	  IL_004e:  brfalse IL_0058

	  IL_0053:  leave IL_044a

	  IL_0058:  ldarg.0 
	  IL_0059:  ldarg.0 
	  IL_005a:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_005f:  call instance class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Plan> class SaryoTool.MainForm::BuildPlan()
	  IL_0064:  callvirt instance valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<!0> class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Plan>::GetAwaiter()
	  IL_0069:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter0
	  IL_006e:  ldarg.0 
	  IL_006f:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter0
	  IL_0074:  call instance bool valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>::get_IsCompleted()
	  IL_0079:  brtrue IL_009e

	  IL_007e:  ldarg.0 
	  IL_007f:  ldc.i4.1 
	  IL_0080:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::$PC
	  IL_0085:  ldc.i4.1 
	  IL_0086:  stloc.1 
	  IL_0087:  ldarg.0 
	  IL_0088:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	  IL_008d:  ldarg.0 
	  IL_008e:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter0
	  IL_0093:  ldarg.0 
	  IL_0094:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted<valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>, valuetype SaryoTool.MainForm/'<DoRun>c__async2'> ([out] !!0&, [out] !!1&)
	  IL_0099:  leave IL_044a

	  IL_009e:  ldarg.0 
	  IL_009f:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_00a4:  ldarg.0 
	  IL_00a5:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter0
	  IL_00aa:  call instance !0 valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Plan>::GetResult()
	  IL_00af:  stfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_00b4:  ldarg.0 
	  IL_00b5:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_00ba:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_00bf:  brtrue IL_00c9

	  IL_00c4:  leave IL_044a

	  IL_00c9:  ldarg.0 
	  IL_00ca:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_00cf:  ldarg.0 
	  IL_00d0:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_00d5:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_00da:  ldc.i4.0 
	  IL_00db:  call instance void class SaryoTool.MainForm::ShowPlan(class SaryoTool.Plan, bool)
	  IL_00e0:  ldarg.0 
	  IL_00e1:  ldarg.0 
	  IL_00e2:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_00e7:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_00ec:  ldc.i4.0 
	  IL_00ed:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	  IL_00f2:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<n>__0'
	  IL_00f7:  ldarg.0 
	  IL_00f8:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<n>__0'
	  IL_00fd:  brtrue IL_0126

	  IL_0102:  ldarg.0 
	  IL_0103:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_0108:  ldstr bytearray (
	14 bc c0 af 20 00 6d d5 a9 ba 74 c7 20 00 c6 c5  // .... .m...t. ...
	b5 c2 c8 b2 e4 b2 2e 00 01 )                     // .........
	
	  IL_010d:  ldarg.0 
	  IL_010e:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_0113:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_0118:  ldc.i4.0 
	  IL_0119:  ldc.i4.s 0x40
	  IL_011b:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	  IL_0120:  pop 
	  IL_0121:  leave IL_044a

	  IL_0126:  ldarg.0 
	  IL_0127:  ldc.i4.6 
	  IL_0128:  newarr [mscorlib]System.Object
	  IL_012d:  dup 
	  IL_012e:  ldc.i4.0 
	  IL_012f:  ldstr "["
	  IL_0134:  stelem.ref 
	  IL_0135:  dup 
	  IL_0136:  ldc.i4.1 
	  IL_0137:  ldarg.0 
	  IL_0138:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_013d:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_0142:  ldfld string SaryoTool.Plan::Title
	  IL_0147:  stelem.ref 
	  IL_0148:  dup 
	  IL_0149:  ldc.i4.2 
	  IL_014a:  ldstr "]\n\n"
	  IL_014f:  stelem.ref 
	  IL_0150:  dup 
	  IL_0151:  ldc.i4.3 
	  IL_0152:  ldarg.0 
	  IL_0153:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_0158:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_015d:  ldfld bool SaryoTool.Plan::InPlaceRename
	  IL_0162:  brfalse IL_0171

	  IL_0167:  ldstr bytearray (
	74 c7 84 b9 44 c7 20 00 14 bc c0 af 20 00 6d d5  // t...D. ..... .m.
	a9 ba 3a 00 20 00 01 )                           // ..:. ..
	
	  IL_016c:  br IL_0176

	  IL_0171:  ldstr bytearray (
	2e c6 38 ae 20 00 6d d5 a9 ba 3a 00 20 00 01 )   // ..8. .m...:. ..
	
	  IL_0176:  stelem.ref 
	  IL_0177:  dup 
	  IL_0178:  ldc.i4.4 
	  IL_0179:  ldarg.0 
	  IL_017a:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<n>__0'
	  IL_017f:  box [mscorlib]System.Int32
	  IL_0184:  stelem.ref 
	  IL_0185:  dup 
	  IL_0186:  ldc.i4.5 
	  IL_0187:  ldstr bytearray (
	1c ac 01 )                                       // ...
	
	  IL_018c:  stelem.ref 
	  IL_018d:  call string string::Concat(object[])
	  IL_0192:  stfld string SaryoTool.MainForm/'<DoRun>c__async2'::'<msg>__0'
	  IL_0197:  ldarg.0 
	  IL_0198:  ldarg.0 
	  IL_0199:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_019e:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_01a3:  ldc.i4.2 
	  IL_01a4:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	  IL_01a9:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<sk>__0'
	  IL_01ae:  ldarg.0 
	  IL_01af:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<sk>__0'
	  IL_01b4:  ldc.i4.0 
	  IL_01b5:  ble IL_01f4

	  IL_01ba:  ldarg.0 
	  IL_01bb:  ldarg.0 
	  IL_01bc:  ldfld string SaryoTool.MainForm/'<DoRun>c__async2'::'<msg>__0'
	  IL_01c1:  stloc.2 
	  IL_01c2:  ldc.i4.4 
	  IL_01c3:  newarr [mscorlib]System.Object
	  IL_01c8:  dup 
	  IL_01c9:  ldc.i4.0 
	  IL_01ca:  ldloc.2 
	  IL_01cb:  stelem.ref 
	  IL_01cc:  dup 
	  IL_01cd:  ldc.i4.1 
	  IL_01ce:  ldstr bytearray (
	0a 00 74 ac 08 b1 f8 b6 20 00 6d d5 a9 ba 3a 00  // ..t..... .m...:.
	20 00 01 )                                       //  ..
	
	  IL_01d3:  stelem.ref 
	  IL_01d4:  dup 
	  IL_01d5:  ldc.i4.2 
	  IL_01d6:  ldarg.0 
	  IL_01d7:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<sk>__0'
	  IL_01dc:  box [mscorlib]System.Int32
	  IL_01e1:  stelem.ref 
	  IL_01e2:  dup 
	  IL_01e3:  ldc.i4.3 
	  IL_01e4:  ldstr bytearray (
	1c ac 20 00 28 00 a9 ba 5d b8 d0 c5 1c c1 20 00  // .. .(...]..... .
	fc c8 69 d6 c9 c0 29 00 01 )                     // ..i...)..
	
	  IL_01e9:  stelem.ref 
	  IL_01ea:  call string string::Concat(object[])
	  IL_01ef:  stfld string SaryoTool.MainForm/'<DoRun>c__async2'::'<msg>__0'
	  IL_01f4:  ldarg.0 
	  IL_01f5:  ldarg.0 
	  IL_01f6:  ldfld string SaryoTool.MainForm/'<DoRun>c__async2'::'<msg>__0'
	  IL_01fb:  ldstr bytearray (
	0a 00 0a 00 e4 c2 89 d5 60 d5 4c ae 94 c6 3f 00  // ........`.L...?.
	20 00 20 00 e4 c2 89 d5 5c d5 20 00 a4 b4 d0 c5  //  . .....\. .....
	c4 b3 20 00 5b 00 18 b4 cc b3 ac b9 30 ae 5d 00  // .. .[.......0.].
	5c b8 20 00 d0 c6 98 b7 00 b3 5c b8 20 00 cc b3  // \. .......\. ...
	b4 b9 20 00 18 c2 20 00 88 c7 b5 c2 c8 b2 e4 b2  // .. ... .........
	2e 00 01 )                                       // ...
	
	  IL_0200:  call string string::Concat(string, string)
	  IL_0205:  stfld string SaryoTool.MainForm/'<DoRun>c__async2'::'<msg>__0'
	  IL_020a:  ldarg.0 
	  IL_020b:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_0210:  ldarg.0 
	  IL_0211:  ldfld string SaryoTool.MainForm/'<DoRun>c__async2'::'<msg>__0'
	  IL_0216:  ldarg.0 
	  IL_0217:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_021c:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_0221:  ldc.i4.4 
	  IL_0222:  ldc.i4.s 0x20
	  IL_0224:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	  IL_0229:  ldc.i4.6 
	  IL_022a:  beq IL_0234

	  IL_022f:  leave IL_044a

	  IL_0234:  ldarg.0 
	  IL_0235:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_023a:  ldc.i4.1 
	  IL_023b:  ldstr bytearray (
	e4 c2 89 d5 20 00 11 c9 26 20 01 )               // .... ...& .
	
	  IL_0240:  call instance void class SaryoTool.MainForm::SetBusy(bool, string)
	  IL_0245:  ldarg.0 
	  IL_0246:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_024b:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	  IL_0250:  ldc.i4.1 
	  IL_0251:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Visible(bool)
	  IL_0256:  ldarg.0 
	  IL_0257:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_025c:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	  IL_0261:  ldc.i4.1 
	  IL_0262:  ldarg.0 
	  IL_0263:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<n>__0'
	  IL_0268:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_026d:  callvirt instance void class Themed.ThinBar::set_Maximum(int32)
	  IL_0272:  ldarg.0 
	  IL_0273:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_0278:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	  IL_027d:  ldc.i4.0 
	  IL_027e:  callvirt instance void class Themed.ThinBar::set_Value(int32)
	  IL_0283:  ldarg.0 
	  IL_0284:  ldnull 
	  IL_0285:  stfld class SaryoTool.Journal SaryoTool.MainForm/'<DoRun>c__async2'::'<j>__0'
	  IL_028a:  ldc.i4.s 0xfffffffd
	  IL_028c:  stloc.0 
	  .try { // 1
	    .try { // 0
	      IL_028d:  ldloc.0 
	      IL_028e:  ldc.i4.2 
	      IL_028f:  sub 
	      IL_0290:  switch (
	        IL_02ea)
	      IL_0299:  ldarg.0 
	      IL_029a:  ldarg.0 
	      IL_029b:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	      IL_02a0:  ldftn instance class SaryoTool.Journal class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::'<>m__0'()
	      IL_02a6:  newobj instance void class [mscorlib]System.Func`1<class SaryoTool.Journal>::'.ctor'(object, native int)
	      IL_02ab:  call class [mscorlib]System.Threading.Tasks.Task`1<!!0> class [mscorlib]System.Threading.Tasks.Task::Run<class SaryoTool.Journal> (class [mscorlib]System.Func`1<!!0>)
	      IL_02b0:  callvirt instance valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<!0> class [mscorlib]System.Threading.Tasks.Task`1<class SaryoTool.Journal>::GetAwaiter()
	      IL_02b5:  stfld valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter1
	      IL_02ba:  ldarg.0 
	      IL_02bb:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter1
	      IL_02c0:  call instance bool valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal>::get_IsCompleted()
	      IL_02c5:  brtrue IL_02ea

	      IL_02ca:  ldarg.0 
	      IL_02cb:  ldc.i4.2 
	      IL_02cc:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::$PC
	      IL_02d1:  ldc.i4.1 
	      IL_02d2:  stloc.1 
	      IL_02d3:  ldarg.0 
	      IL_02d4:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	      IL_02d9:  ldarg.0 
	      IL_02da:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter1
	      IL_02df:  ldarg.0 
	      IL_02e0:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::AwaitUnsafeOnCompleted<valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal>, valuetype SaryoTool.MainForm/'<DoRun>c__async2'> ([out] !!0&, [out] !!1&)
	      IL_02e5:  leave IL_044a

	      IL_02ea:  ldarg.0 
	      IL_02eb:  ldarg.0 
	      IL_02ec:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal> SaryoTool.MainForm/'<DoRun>c__async2'::$awaiter1
	      IL_02f1:  call instance !0 valuetype [mscorlib]System.Runtime.CompilerServices.TaskAwaiter`1<class SaryoTool.Journal>::GetResult()
	      IL_02f6:  stfld class SaryoTool.Journal SaryoTool.MainForm/'<DoRun>c__async2'::'<j>__0'
	      IL_02fb:  ldarg.0 
	      IL_02fc:  ldfld class SaryoTool.Journal SaryoTool.MainForm/'<DoRun>c__async2'::'<j>__0'
	      IL_0301:  callvirt instance int32 class SaryoTool.Journal::get_MoveCount()
	      IL_0306:  ldc.i4.0 
	      IL_0307:  ble IL_0317

	      IL_030c:  ldarg.0 
	      IL_030d:  ldfld class SaryoTool.Journal SaryoTool.MainForm/'<DoRun>c__async2'::'<j>__0'
	      IL_0312:  call void class SaryoTool.Executor::SaveJournal(class SaryoTool.Journal)
	      IL_0317:  leave IL_036f

	    } // end .try 0
	    catch class [mscorlib]System.Exception { // 0
	      IL_031c:  stloc.3 
	      IL_031d:  ldarg.0 
	      IL_031e:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	      IL_0323:  ldstr bytearray (
	e4 c2 89 d5 20 00 11 c9 20 00 38 bb 1c c8 00 ac  // .... ... .8.....
	20 00 dd c0 bc ac b5 c2 c8 b2 e4 b2 2e 00 0a 00  //  ...............
	0a 00 01 )                                       // ...
	
	      IL_0328:  ldloc.3 
	      IL_0329:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	      IL_032e:  call string string::Concat(string, string)
	      IL_0333:  ldarg.0 
	      IL_0334:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	      IL_0339:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	      IL_033e:  ldc.i4.0 
	      IL_033f:  ldc.i4.s 0x10
	      IL_0341:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	      IL_0346:  pop 
	      IL_0347:  leave IL_036f

	    } // end handler 0
	  } // end .try 1
	  finally  { // 1
	    IL_034c:  ldloc.1 
	    IL_034d:  brfalse.s IL_0350

	    IL_034f:  endfinally 
	    IL_0350:  ldarg.0 
	    IL_0351:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	    IL_0356:  ldc.i4.0 
	    IL_0357:  ldnull 
	    IL_0358:  call instance void class SaryoTool.MainForm::SetBusy(bool, string)
	    IL_035d:  ldarg.0 
	    IL_035e:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	    IL_0363:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	    IL_0368:  ldc.i4.0 
	    IL_0369:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Visible(bool)
	    IL_036e:  endfinally 
	  } // end handler 1
	  IL_036f:  ldarg.0 
	  IL_0370:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_0375:  ldarg.0 
	  IL_0376:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_037b:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_0380:  ldc.i4.1 
	  IL_0381:  call instance void class SaryoTool.MainForm::ShowPlan(class SaryoTool.Plan, bool)
	  IL_0386:  ldarg.0 
	  IL_0387:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_038c:  call instance void class SaryoTool.MainForm::UpdateUndoButton()
	  IL_0391:  ldarg.0 
	  IL_0392:  ldarg.0 
	  IL_0393:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_0398:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_039d:  ldc.i4.4 
	  IL_039e:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	  IL_03a3:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<fail>__0'
	  IL_03a8:  ldarg.0 
	  IL_03a9:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<fail>__0'
	  IL_03ae:  ldc.i4.0 
	  IL_03af:  ble IL_0418

	  IL_03b4:  ldarg.0 
	  IL_03b5:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_03ba:  ldc.i4.5 
	  IL_03bb:  newarr [mscorlib]System.Object
	  IL_03c0:  dup 
	  IL_03c1:  ldc.i4.0 
	  IL_03c2:  ldstr bytearray (
	44 c6 cc b8 20 00 01 )                           // D... ..
	
	  IL_03c7:  stelem.ref 
	  IL_03c8:  dup 
	  IL_03c9:  ldc.i4.1 
	  IL_03ca:  ldarg.0 
	  IL_03cb:  ldfld class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB' SaryoTool.MainForm/'<DoRun>c__async2'::$locvar0
	  IL_03d0:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	  IL_03d5:  ldc.i4.3 
	  IL_03d6:  callvirt instance int32 class SaryoTool.Plan::Count(valuetype SaryoTool.ItemState)
	  IL_03db:  box [mscorlib]System.Int32
	  IL_03e0:  stelem.ref 
	  IL_03e1:  dup 
	  IL_03e2:  ldc.i4.2 
	  IL_03e3:  ldstr bytearray (
	1c ac 2c 00 20 00 e4 c2 28 d3 20 00 01 )         // ..,. ...(. ..
	
	  IL_03e8:  stelem.ref 
	  IL_03e9:  dup 
	  IL_03ea:  ldc.i4.3 
	  IL_03eb:  ldarg.0 
	  IL_03ec:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::'<fail>__0'
	  IL_03f1:  box [mscorlib]System.Int32
	  IL_03f6:  stelem.ref 
	  IL_03f7:  dup 
	  IL_03f8:  ldc.i4.4 
	  IL_03f9:  ldstr bytearray (
	1c ac 85 c7 c8 b2 e4 b2 2e 00 0a 00 e4 c2 28 d3  // ..............(.
	5c d5 20 00 6d d5 a9 ba 40 c7 20 00 a9 ba 5d b8  // \. .m...@. ...].
	d0 c5 20 00 68 be 04 ac c9 c0 3c c7 5c b8 20 00  // .. .h.....<.\. .
	5c d4 dc c2 29 b4 c8 b2 e4 b2 2e 00 20 00 28 00  // \...)....... .(.
	0c d3 7c c7 74 c7 20 00 e4 b2 78 b9 20 00 04 d5  // ..|.t. ...x. ...
	5c b8 f8 ad a8 b7 d0 c5 1c c1 20 00 f4 c5 24 b8  // \......... ...$.
	20 00 88 c7 94 b2 c0 c9 20 00 55 d6 78 c7 74 d5  //  ....... .U.x.t.
	20 00 fc c8 38 c1 94 c6 29 00 01 )               //  ...8...)..
	
	  IL_03fe:  stelem.ref 
	  IL_03ff:  call string string::Concat(object[])
	  IL_0404:  ldarg.0 
	  IL_0405:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	  IL_040a:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_040f:  ldc.i4.0 
	  IL_0410:  ldc.i4.s 0x30
	  IL_0412:  call valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult class [System.Windows.Forms]System.Windows.Forms.MessageBox::Show(class [System.Windows.Forms]System.Windows.Forms.IWin32Window, string, string, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxButtons, valuetype [System.Windows.Forms]System.Windows.Forms.MessageBoxIcon)
	  IL_0417:  pop 
	  IL_0418:  leave IL_0438

	} // end .try 2
	catch class [mscorlib]System.Exception { // 2
	  IL_041d:  stloc.s 4
	  IL_041f:  ldarg.0 
	  IL_0420:  ldc.i4.m1 
	  IL_0421:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::$PC
	  IL_0426:  ldarg.0 
	  IL_0427:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	  IL_042c:  ldloc.s 4
	  IL_042e:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetException(class [mscorlib]System.Exception)
	  IL_0433:  leave IL_044a

	} // end handler 2
	IL_0438:  ldarg.0 
	IL_0439:  ldc.i4.m1 
	IL_043a:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'::$PC
	IL_043f:  ldarg.0 
	IL_0440:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	IL_0445:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetResult()
	IL_044a:  ret 
    } // end of method <DoRun>c__async2::MoveNext

    // method line 254
    .method public final virtual hidebysig newslot 
           instance default void SetStateMachine (class [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine stateMachine)  cil managed 
    {
        .custom instance void class [mscorlib]System.Diagnostics.DebuggerHiddenAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0xa148
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldflda valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder SaryoTool.MainForm/'<DoRun>c__async2'::$builder
	IL_0006:  ldarg.1 
	IL_0007:  call instance void valuetype [mscorlib]System.Runtime.CompilerServices.AsyncVoidMethodBuilder::SetStateMachine(class [mscorlib]System.Runtime.CompilerServices.IAsyncStateMachine)
	IL_000c:  ret 
    } // end of method <DoRun>c__async2::SetStateMachine

  .class nested private auto ansi sealed beforefieldinit '<DoRun>c__AnonStoreyB'
  	extends [mscorlib]System.Object
  {
    .field  assembly  class SaryoTool.Plan plan
    .field  assembly  valuetype SaryoTool.MainForm/'<DoRun>c__async2' '<>f__ref$2'

    // method line 262
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa156
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <DoRun>c__AnonStoreyB::.ctor

    // method line 263
    .method assembly hidebysig 
           instance default class SaryoTool.Journal '<>m__0' ()  cil managed 
    {
        // Method begins at RVA 0xa15e
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoTool.Plan SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::plan
	IL_0006:  ldarg.0 
	IL_0007:  ldftn instance void class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::'<>m__1'(int32, int32)
	IL_000d:  newobj instance void class [mscorlib]System.Action`2<int32, int32>::'.ctor'(object, native int)
	IL_0012:  call class SaryoTool.Journal class SaryoTool.Executor::Run(class SaryoTool.Plan, class [mscorlib]System.Action`2<int32,int32>)
	IL_0017:  ret 
    } // end of method <DoRun>c__AnonStoreyB::<>m__0

    // method line 264
    .method assembly hidebysig 
           instance default void '<>m__1' (int32 d, int32 t)  cil managed 
    {
        // Method begins at RVA 0xa178
	// Code size 55 (0x37)
	.maxstack 3
	.locals init (
		class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'	V_0)
	IL_0000:  newobj instance void class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld valuetype SaryoTool.MainForm/'<DoRun>c__async2' SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::'<>f__ref$2'
	IL_000d:  stfld valuetype SaryoTool.MainForm/'<DoRun>c__async2' SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::'<>f__ref$2'
	IL_0012:  ldloc.0 
	IL_0013:  ldarg.1 
	IL_0014:  stfld int32 SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::d
	IL_0019:  ldarg.0 
	IL_001a:  ldflda valuetype SaryoTool.MainForm/'<DoRun>c__async2' SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'::'<>f__ref$2'
	IL_001f:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	IL_0024:  ldloc.0 
	IL_0025:  ldftn instance void class SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::'<>m__0'()
	IL_002b:  newobj instance void class [mscorlib]System.Action::'.ctor'(object, native int)
	IL_0030:  call instance class [mscorlib]System.IAsyncResult class [System.Windows.Forms]System.Windows.Forms.Control::BeginInvoke(class [mscorlib]System.Delegate)
	IL_0035:  pop 
	IL_0036:  ret 
    } // end of method <DoRun>c__AnonStoreyB::<>m__1

  .class nested private auto ansi sealed beforefieldinit '<DoRun>c__AnonStoreyC'
  	extends [mscorlib]System.Object
  {
    .field  assembly  int32 d
    .field  assembly  valuetype SaryoTool.MainForm/'<DoRun>c__async2' '<>f__ref$2'

    // method line 265
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa1bb
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <DoRun>c__AnonStoreyC::.ctor

    // method line 266
    .method assembly hidebysig 
           instance default void '<>m__0' ()  cil managed 
    {
        // Method begins at RVA 0xa1c3
	// Code size 54 (0x36)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldflda valuetype SaryoTool.MainForm/'<DoRun>c__async2' SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::'<>f__ref$2'
	IL_0006:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	IL_000b:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	IL_0010:  ldarg.0 
	IL_0011:  ldflda valuetype SaryoTool.MainForm/'<DoRun>c__async2' SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::'<>f__ref$2'
	IL_0016:  ldfld class SaryoTool.MainForm SaryoTool.MainForm/'<DoRun>c__async2'::$this
	IL_001b:  ldfld class Themed.ThinBar SaryoTool.MainForm::prog
	IL_0020:  callvirt instance int32 class Themed.ThinBar::get_Maximum()
	IL_0025:  ldarg.0 
	IL_0026:  ldfld int32 SaryoTool.MainForm/'<DoRun>c__async2'/'<DoRun>c__AnonStoreyB'/'<DoRun>c__AnonStoreyC'::d
	IL_002b:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0030:  callvirt instance void class Themed.ThinBar::set_Value(int32)
	IL_0035:  ret 
    } // end of method <DoRun>c__AnonStoreyC::<>m__0

  } // end of class <DoRun>c__AnonStoreyC

  } // end of class <DoRun>c__AnonStoreyB

  } // end of class <DoRun>c__async2

  .class nested private auto ansi sealed beforefieldinit '<LoadSettings>c__AnonStoreyD'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> d
    .field  assembly  class [mscorlib]System.Func`2<string,string> g

    // method line 255
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa1fa
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <LoadSettings>c__AnonStoreyD::.ctor

    // method line 256
    .method assembly hidebysig 
           instance default string '<>m__0' (string k)  cil managed 
    {
        // Method begins at RVA 0xa202
	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::d
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::ContainsKey(!0)
	IL_000c:  brfalse IL_0022

	IL_0011:  ldarg.0 
	IL_0012:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::d
	IL_0017:  ldarg.1 
	IL_0018:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string, string>::get_Item(!0)
	IL_001d:  br IL_0023

	IL_0022:  ldnull 
	IL_0023:  ret 
    } // end of method <LoadSettings>c__AnonStoreyD::<>m__0

    // method line 257
    .method assembly hidebysig 
           instance default int32 '<>m__1' (string k, int32 def)  cil managed 
    {
        // Method begins at RVA 0xa228
	// Code size 32 (0x20)
	.maxstack 2
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Func`2<string,string> SaryoTool.MainForm/'<LoadSettings>c__AnonStoreyD'::g
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance !1 class [mscorlib]System.Func`2<string, string>::Invoke(!0)
	IL_000c:  ldloca.s 0
	IL_000e:  call bool int32::TryParse(string, [out] int32&)
	IL_0013:  brfalse IL_001e

	IL_0018:  ldloc.0 
	IL_0019:  br IL_001f

	IL_001e:  ldarg.2 
	IL_001f:  ret 
    } // end of method <LoadSettings>c__AnonStoreyD::<>m__1

  } // end of class <LoadSettings>c__AnonStoreyD

  } // end of class SaryoTool.MainForm
}

.namespace Themed
{
  .class public auto ansi abstract sealed beforefieldinit Th
  	extends [mscorlib]System.Object
  {
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Bg
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Panel
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Text
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Sub
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Line
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Sage
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Accent
    .field  public static  valuetype [System.Drawing]System.Drawing.Color AccentDark
    .field  public static  valuetype [System.Drawing]System.Drawing.Color AccentLight
    .field  private static  class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  private static  class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 164
    .method public static hidebysig 
           default void Init (valuetype [System.Drawing]System.Drawing.Color accent, valuetype [System.Drawing]System.Drawing.Color dark, valuetype [System.Drawing]System.Drawing.Color light)  cil managed 
    {
        // Method begins at RVA 0xa254
	// Code size 19 (0x13)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0006:  ldarg.1 
	IL_0007:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_000c:  ldarg.2 
	IL_000d:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0012:  ret 
    } // end of method Th::Init

    // method line 165
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.Color Mix (valuetype [System.Drawing]System.Drawing.Color a, valuetype [System.Drawing]System.Drawing.Color b, float32 t)  cil managed 
    {
        // Method begins at RVA 0xa268
	// Code size 90 (0x5a)
	.maxstack 5
	IL_0000:  ldarga.s 0
	IL_0002:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_R()
	IL_0007:  conv.r4 
	IL_0008:  ldarga.s 1
	IL_000a:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_R()
	IL_000f:  ldarga.s 0
	IL_0011:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_R()
	IL_0016:  sub 
	IL_0017:  conv.r4 
	IL_0018:  ldarg.2 
	IL_0019:  mul 
	IL_001a:  add 
	IL_001b:  conv.i4 
	IL_001c:  ldarga.s 0
	IL_001e:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_G()
	IL_0023:  conv.r4 
	IL_0024:  ldarga.s 1
	IL_0026:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_G()
	IL_002b:  ldarga.s 0
	IL_002d:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_G()
	IL_0032:  sub 
	IL_0033:  conv.r4 
	IL_0034:  ldarg.2 
	IL_0035:  mul 
	IL_0036:  add 
	IL_0037:  conv.i4 
	IL_0038:  ldarga.s 0
	IL_003a:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_B()
	IL_003f:  conv.r4 
	IL_0040:  ldarga.s 1
	IL_0042:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_B()
	IL_0047:  ldarga.s 0
	IL_0049:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_B()
	IL_004e:  sub 
	IL_004f:  conv.r4 
	IL_0050:  ldarg.2 
	IL_0051:  mul 
	IL_0052:  add 
	IL_0053:  conv.i4 
	IL_0054:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0059:  ret 
    } // end of method Th::Mix

    // method line 166
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath Round (valuetype [System.Drawing]System.Drawing.RectangleF r, float32 rad)  cil managed 
    {
        // Method begins at RVA 0xa2d0
	// Code size 220 (0xdc)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_0,
		float32	V_1)
	IL_0000:  newobj instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.1 
	IL_0007:  ldc.r4 2.
	IL_000c:  mul 
	IL_000d:  stloc.1 
	IL_000e:  ldloc.1 
	IL_000f:  ldarga.s 0
	IL_0011:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0016:  ble.un IL_0023

	IL_001b:  ldarga.s 0
	IL_001d:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0022:  stloc.1 
	IL_0023:  ldloc.1 
	IL_0024:  ldarga.s 0
	IL_0026:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_002b:  ble.un IL_0038

	IL_0030:  ldarga.s 0
	IL_0032:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0037:  stloc.1 
	IL_0038:  ldloc.1 
	IL_0039:  ldc.r4 1.
	IL_003e:  bge.un IL_004c

	IL_0043:  ldloc.0 
	IL_0044:  ldarg.0 
	IL_0045:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddRectangle(valuetype [System.Drawing]System.Drawing.RectangleF)
	IL_004a:  ldloc.0 
	IL_004b:  ret 
	IL_004c:  ldloc.0 
	IL_004d:  ldarga.s 0
	IL_004f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0054:  ldarga.s 0
	IL_0056:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_005b:  ldloc.1 
	IL_005c:  ldloc.1 
	IL_005d:  ldc.r4 180.
	IL_0062:  ldc.r4 90.
	IL_0067:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_006c:  ldloc.0 
	IL_006d:  ldarga.s 0
	IL_006f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_0074:  ldloc.1 
	IL_0075:  sub 
	IL_0076:  ldarga.s 0
	IL_0078:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_007d:  ldloc.1 
	IL_007e:  ldloc.1 
	IL_007f:  ldc.r4 270.
	IL_0084:  ldc.r4 90.
	IL_0089:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_008e:  ldloc.0 
	IL_008f:  ldarga.s 0
	IL_0091:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_0096:  ldloc.1 
	IL_0097:  sub 
	IL_0098:  ldarga.s 0
	IL_009a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_009f:  ldloc.1 
	IL_00a0:  sub 
	IL_00a1:  ldloc.1 
	IL_00a2:  ldloc.1 
	IL_00a3:  ldc.r4 0.
	IL_00a8:  ldc.r4 90.
	IL_00ad:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_00b2:  ldloc.0 
	IL_00b3:  ldarga.s 0
	IL_00b5:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_00ba:  ldarga.s 0
	IL_00bc:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_00c1:  ldloc.1 
	IL_00c2:  sub 
	IL_00c3:  ldloc.1 
	IL_00c4:  ldloc.1 
	IL_00c5:  ldc.r4 90.
	IL_00ca:  ldc.r4 90.
	IL_00cf:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_00d4:  ldloc.0 
	IL_00d5:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::CloseFigure()
	IL_00da:  ldloc.0 
	IL_00db:  ret 
    } // end of method Th::Round

    // method line 167
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Image Resource (string name)  cil managed 
    {
        // Method begins at RVA 0xa3b8
	// Code size 46 (0x2e)
	.maxstack 2
	.locals init (
		class [mscorlib]System.IO.Stream	V_0,
		class [System.Drawing]System.Drawing.Image	V_1)
	.try { // 0
	  IL_0000:  call class [mscorlib]System.Reflection.Assembly class [mscorlib]System.Reflection.Assembly::GetExecutingAssembly()
	  IL_0005:  ldarg.0 
	  IL_0006:  callvirt instance class [mscorlib]System.IO.Stream class [mscorlib]System.Reflection.Assembly::GetManifestResourceStream(string)
	  IL_000b:  stloc.0 
	  IL_000c:  ldloc.0 
	  IL_000d:  brtrue IL_0018

	  IL_0012:  ldnull 
	  IL_0013:  br IL_001e

	  IL_0018:  ldloc.0 
	  IL_0019:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream)
	  IL_001e:  stloc.1 
	  IL_001f:  leave IL_002c

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0024:  pop 
	  IL_0025:  ldnull 
	  IL_0026:  stloc.1 
	  IL_0027:  leave IL_002c

	} // end handler 0
	IL_002c:  ldloc.1 
	IL_002d:  ret 
    } // end of method Th::Resource

    // method line 168
    .method public static hidebysig 
           default void Style (class [System.Windows.Forms]System.Windows.Forms.Control c)  cil managed 
    {
        // Method begins at RVA 0xa404
	// Code size 303 (0x12f)
	.maxstack 2
	.locals init (
		class [System.Windows.Forms]System.Windows.Forms.Control	V_0,
		class [mscorlib]System.Collections.IEnumerator	V_1,
		class [mscorlib]System.IDisposable	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  isinst [System.Windows.Forms]System.Windows.Forms.TextBox
	IL_0006:  brfalse IL_0027

	IL_000b:  ldarg.0 
	IL_000c:  castclass [System.Windows.Forms]System.Windows.Forms.TextBox
	IL_0011:  ldc.i4.1 
	IL_0012:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.TextBoxBase::set_BorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.BorderStyle)
	IL_0017:  ldarg.0 
	IL_0018:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_001d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0022:  br IL_00e7

	IL_0027:  ldarg.0 
	IL_0028:  isinst [System.Windows.Forms]System.Windows.Forms.NumericUpDown
	IL_002d:  brfalse IL_004e

	IL_0032:  ldarg.0 
	IL_0033:  castclass [System.Windows.Forms]System.Windows.Forms.NumericUpDown
	IL_0038:  ldc.i4.1 
	IL_0039:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.UpDownBase::set_BorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.BorderStyle)
	IL_003e:  ldarg.0 
	IL_003f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0044:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0049:  br IL_00e7

	IL_004e:  ldarg.0 
	IL_004f:  isinst [System.Windows.Forms]System.Windows.Forms.ListBox
	IL_0054:  brfalse IL_0069

	IL_0059:  ldarg.0 
	IL_005a:  castclass [System.Windows.Forms]System.Windows.Forms.ListBox
	IL_005f:  call void class Themed.Th::StyleListBox(class [System.Windows.Forms]System.Windows.Forms.ListBox)
	IL_0064:  br IL_00e7

	IL_0069:  ldarg.0 
	IL_006a:  isinst [System.Windows.Forms]System.Windows.Forms.ComboBox
	IL_006f:  brfalse IL_0090

	IL_0074:  ldarg.0 
	IL_0075:  castclass [System.Windows.Forms]System.Windows.Forms.ComboBox
	IL_007a:  ldc.i4.0 
	IL_007b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ComboBox::set_FlatStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FlatStyle)
	IL_0080:  ldarg.0 
	IL_0081:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0086:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_008b:  br IL_00e7

	IL_0090:  ldarg.0 
	IL_0091:  isinst [System.Windows.Forms]System.Windows.Forms.CheckBox
	IL_0096:  brtrue IL_00a6

	IL_009b:  ldarg.0 
	IL_009c:  isinst [System.Windows.Forms]System.Windows.Forms.RadioButton
	IL_00a1:  brfalse IL_00b6

	IL_00a6:  ldarg.0 
	IL_00a7:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_00ac:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_00b1:  br IL_00e7

	IL_00b6:  ldarg.0 
	IL_00b7:  isinst [System.Windows.Forms]System.Windows.Forms.ListView
	IL_00bc:  brfalse IL_00d1

	IL_00c1:  ldarg.0 
	IL_00c2:  castclass [System.Windows.Forms]System.Windows.Forms.ListView
	IL_00c7:  call void class Themed.Th::StyleList(class [System.Windows.Forms]System.Windows.Forms.ListView)
	IL_00cc:  br IL_00e7

	IL_00d1:  ldarg.0 
	IL_00d2:  isinst [System.Windows.Forms]System.Windows.Forms.DataGridView
	IL_00d7:  brfalse IL_00e7

	IL_00dc:  ldarg.0 
	IL_00dd:  castclass [System.Windows.Forms]System.Windows.Forms.DataGridView
	IL_00e2:  call void class Themed.Th::StyleGrid(class [System.Windows.Forms]System.Windows.Forms.DataGridView)
	IL_00e7:  ldarg.0 
	IL_00e8:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_00ed:  callvirt instance class [mscorlib]System.Collections.IEnumerator class [System.Windows.Forms]System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator()
	IL_00f2:  stloc.1 
	.try { // 0
	  IL_00f3:  br IL_010a

	  IL_00f8:  ldloc.1 
	  IL_00f9:  callvirt instance object class [mscorlib]System.Collections.IEnumerator::get_Current()
	  IL_00fe:  castclass [System.Windows.Forms]System.Windows.Forms.Control
	  IL_0103:  stloc.0 
	  IL_0104:  ldloc.0 
	  IL_0105:  call void class Themed.Th::Style(class [System.Windows.Forms]System.Windows.Forms.Control)
	  IL_010a:  ldloc.1 
	  IL_010b:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_0110:  brtrue IL_00f8

	  IL_0115:  leave IL_012e

	} // end .try 0
	finally  { // 0
	  IL_011a:  ldloc.1 
	  IL_011b:  isinst [mscorlib]System.IDisposable
	  IL_0120:  dup 
	  IL_0121:  stloc.2 
	  IL_0122:  brfalse IL_012d

	  IL_0127:  ldloc.2 
	  IL_0128:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_012d:  endfinally 
	} // end handler 0
	IL_012e:  ret 
    } // end of method Th::Style

    // method line 169
    .method public static hidebysig 
           default void StyleListBox (class [System.Windows.Forms]System.Windows.Forms.ListBox lb)  cil managed 
    {
        // Method begins at RVA 0xa550
	// Code size 113 (0x71)
	.maxstack 4
	.locals init (
		class Themed.Th/'<StyleListBox>c__AnonStorey0'	V_0)
	IL_0000:  newobj instance void class Themed.Th/'<StyleListBox>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_000d:  ldloc.0 
	IL_000e:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_0013:  ldc.i4.1 
	IL_0014:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListBox::set_BorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.BorderStyle)
	IL_0019:  ldloc.0 
	IL_001a:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_001f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0024:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0029:  ldloc.0 
	IL_002a:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_002f:  ldc.i4.1 
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListBox::set_DrawMode(valuetype [System.Windows.Forms]System.Windows.Forms.DrawMode)
	IL_0035:  ldloc.0 
	IL_0036:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_003b:  ldc.i4.s 0x14
	IL_003d:  ldloc.0 
	IL_003e:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_0043:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0048:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	IL_004d:  ldc.i4.6 
	IL_004e:  add 
	IL_004f:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0054:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListBox::set_ItemHeight(int32)
	IL_0059:  ldloc.0 
	IL_005a:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_005f:  ldloc.0 
	IL_0060:  ldftn instance void class Themed.Th/'<StyleListBox>c__AnonStorey0'::'<>m__0'(object, class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs)
	IL_0066:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DrawItemEventHandler::'.ctor'(object, native int)
	IL_006b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListBox::add_DrawItem(class [System.Windows.Forms]System.Windows.Forms.DrawItemEventHandler)
	IL_0070:  ret 
    } // end of method Th::StyleListBox

    // method line 170
    .method public static hidebysig 
           default void StyleList (class [System.Windows.Forms]System.Windows.Forms.ListView lv)  cil managed 
    {
        // Method begins at RVA 0xa5d0
	// Code size 169 (0xa9)
	.maxstack 3
	.locals init (
		class Themed.Th/'<StyleList>c__AnonStorey1'	V_0)
	IL_0000:  newobj instance void class Themed.Th/'<StyleList>c__AnonStorey1'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_000d:  ldloc.0 
	IL_000e:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_0013:  ldc.i4.1 
	IL_0014:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::set_BorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.BorderStyle)
	IL_0019:  ldloc.0 
	IL_001a:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_001f:  ldc.i4.0 
	IL_0020:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::set_GridLines(bool)
	IL_0025:  ldloc.0 
	IL_0026:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_002b:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0030:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0035:  ldloc.0 
	IL_0036:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_003b:  ldc.i4.1 
	IL_003c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::set_OwnerDraw(bool)
	IL_0041:  ldloc.0 
	IL_0042:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_0047:  ldloc.0 
	IL_0048:  ldftn instance void class Themed.Th/'<StyleList>c__AnonStorey1'::'<>m__0'(object, class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs)
	IL_004e:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventHandler::'.ctor'(object, native int)
	IL_0053:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::add_DrawColumnHeader(class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventHandler)
	IL_0058:  ldloc.0 
	IL_0059:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_005e:  ldsfld class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler Themed.Th::'<>f__am$cache0'
	IL_0063:  brtrue.s IL_0076

	IL_0065:  ldnull 
	IL_0066:  ldftn void class Themed.Th::'<StyleList>m__0'(object, class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventArgs)
	IL_006c:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler::'.ctor'(object, native int)
	IL_0071:  stsfld class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler Themed.Th::'<>f__am$cache0'
	IL_0076:  ldsfld class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler Themed.Th::'<>f__am$cache0'
	IL_007b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::add_DrawItem(class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler)
	IL_0080:  ldloc.0 
	IL_0081:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_0086:  ldsfld class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler Themed.Th::'<>f__am$cache1'
	IL_008b:  brtrue.s IL_009e

	IL_008d:  ldnull 
	IL_008e:  ldftn void class Themed.Th::'<StyleList>m__1'(object, class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventArgs)
	IL_0094:  newobj instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler::'.ctor'(object, native int)
	IL_0099:  stsfld class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler Themed.Th::'<>f__am$cache1'
	IL_009e:  ldsfld class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler Themed.Th::'<>f__am$cache1'
	IL_00a3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.ListView::add_DrawSubItem(class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler)
	IL_00a8:  ret 
    } // end of method Th::StyleList

    // method line 171
    .method public static hidebysig 
           default void StyleGrid (class [System.Windows.Forms]System.Windows.Forms.DataGridView g)  cil managed 
    {
        // Method begins at RVA 0xa688
	// Code size 217 (0xd9)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_BorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.BorderStyle)
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.0 
	IL_0009:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_EnableHeadersVisualStyles(bool)
	IL_000e:  ldarg.0 
	IL_000f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	IL_0014:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_GridColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0019:  ldarg.0 
	IL_001a:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Panel
	IL_001f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_BackgroundColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0024:  ldarg.0 
	IL_0025:  ldc.i4.1 
	IL_0026:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_ColumnHeadersBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.DataGridViewHeaderBorderStyle)
	IL_002b:  ldarg.0 
	IL_002c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_ColumnHeadersDefaultCellStyle()
	IL_0031:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0036:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_003b:  ldarg.0 
	IL_003c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_ColumnHeadersDefaultCellStyle()
	IL_0041:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0046:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_004b:  ldarg.0 
	IL_004c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_ColumnHeadersDefaultCellStyle()
	IL_0051:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0056:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_005b:  ldarg.0 
	IL_005c:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_ColumnHeadersDefaultCellStyle()
	IL_0061:  ldarg.0 
	IL_0062:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0067:  ldc.i4.1 
	IL_0068:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_006d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_Font(class [System.Drawing]System.Drawing.Font)
	IL_0072:  ldarg.0 
	IL_0073:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_RowHeadersDefaultCellStyle()
	IL_0078:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_007d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0082:  ldarg.0 
	IL_0083:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_RowHeadersDefaultCellStyle()
	IL_0088:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_008d:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0092:  ldarg.0 
	IL_0093:  ldc.i4.1 
	IL_0094:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridView::set_RowHeadersBorderStyle(valuetype [System.Windows.Forms]System.Windows.Forms.DataGridViewHeaderBorderStyle)
	IL_0099:  ldarg.0 
	IL_009a:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_DefaultCellStyle()
	IL_009f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_00a4:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_00a9:  ldc.r4 0.34999999403953552
	IL_00ae:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00b3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_00b8:  ldarg.0 
	IL_00b9:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_DefaultCellStyle()
	IL_00be:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_00c3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_00c8:  ldarg.0 
	IL_00c9:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle class [System.Windows.Forms]System.Windows.Forms.DataGridView::get_DefaultCellStyle()
	IL_00ce:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_00d3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DataGridViewCellStyle::set_ForeColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_00d8:  ret 
    } // end of method Th::StyleGrid

    // method line 172
    .method private static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0xa770
	// Code size 190 (0xbe)
	.maxstack 3
	IL_0000:  ldc.i4 250
	IL_0005:  ldc.i4 247
	IL_000a:  ldc.i4 242
	IL_000f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0014:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_0019:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_001e:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Panel
	IL_0023:  ldc.i4.s 0x3e
	IL_0025:  ldc.i4.s 0x3a
	IL_0027:  ldc.i4.s 0x39
	IL_0029:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_002e:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0033:  ldc.i4 138
	IL_0038:  ldc.i4 130
	IL_003d:  ldc.i4.s 0x7c
	IL_003f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0044:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sub
	IL_0049:  ldc.i4 226
	IL_004e:  ldc.i4 219
	IL_0053:  ldc.i4 210
	IL_0058:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_005d:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	IL_0062:  ldc.i4 132
	IL_0067:  ldc.i4 154
	IL_006c:  ldc.i4 128
	IL_0071:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0076:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sage
	IL_007b:  ldc.i4 201
	IL_0080:  ldc.i4 156
	IL_0085:  ldc.i4.s 0x70
	IL_0087:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_008c:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0091:  ldc.i4 160
	IL_0096:  ldc.i4.s 0x70
	IL_0098:  ldc.i4.s 0x48
	IL_009a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_009f:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_00a4:  ldc.i4 246
	IL_00a9:  ldc.i4 236
	IL_00ae:  ldc.i4 225
	IL_00b3:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00b8:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_00bd:  ret 
    } // end of method Th::.cctor

    // method line 173
    .method private static hidebysig 
           default void '<StyleList>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0xa83a
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventArgs::set_DrawDefault(bool)
	IL_0007:  ret 
    } // end of method Th::<StyleList>m__0

    // method line 174
    .method private static hidebysig 
           default void '<StyleList>m__1' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0xa843
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventArgs::set_DrawDefault(bool)
	IL_0007:  ret 
    } // end of method Th::<StyleList>m__1

  .class nested private auto ansi sealed beforefieldinit '<StyleListBox>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [System.Windows.Forms]System.Windows.Forms.ListBox lb

    // method line 267
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa84c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <StyleListBox>c__AnonStorey0::.ctor

    // method line 268
    .method assembly hidebysig 
           instance default void '<>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xa854
	// Code size 259 (0x103)
	.maxstack 6
	.locals init (
		bool	V_0,
		class [System.Drawing]System.Drawing.SolidBrush	V_1,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_2,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_3,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_4,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_5,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_6)
	IL_0000:  ldarg.2 
	IL_0001:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Index()
	IL_0006:  ldc.i4.0 
	IL_0007:  bge IL_000d

	IL_000c:  ret 
	IL_000d:  ldarg.2 
	IL_000e:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.DrawItemState class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_State()
	IL_0013:  ldc.i4.1 
	IL_0014:  and 
	IL_0015:  ldc.i4.0 
	IL_0016:  ceq 
	IL_0018:  ldc.i4.0 
	IL_0019:  ceq 
	IL_001b:  stloc.0 
	IL_001c:  ldloc.0 
	IL_001d:  brfalse IL_003b

	IL_0022:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0027:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_002c:  ldc.r4 0.30000001192092896
	IL_0031:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0036:  br IL_0046

	IL_003b:  ldarg.0 
	IL_003c:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_0041:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_0046:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_004b:  stloc.1 
	.try { // 0
	  IL_004c:  ldarg.2 
	  IL_004d:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Graphics()
	  IL_0052:  ldloc.1 
	  IL_0053:  ldarg.2 
	  IL_0054:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Bounds()
	  IL_0059:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillRectangle(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.Rectangle)
	  IL_005e:  leave IL_0070

	} // end .try 0
	finally  { // 0
	  IL_0063:  ldloc.1 
	  IL_0064:  brfalse IL_006f

	  IL_0069:  ldloc.1 
	  IL_006a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_006f:  endfinally 
	} // end handler 0
	IL_0070:  ldloca.s 2
	IL_0072:  ldarg.2 
	IL_0073:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Bounds()
	IL_0078:  stloc.3 
	IL_0079:  ldloca.s 3
	IL_007b:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_X()
	IL_0080:  ldc.i4.6 
	IL_0081:  add 
	IL_0082:  ldarg.2 
	IL_0083:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Bounds()
	IL_0088:  stloc.s 4
	IL_008a:  ldloca.s 4
	IL_008c:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Y()
	IL_0091:  ldarg.2 
	IL_0092:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Bounds()
	IL_0097:  stloc.s 5
	IL_0099:  ldloca.s 5
	IL_009b:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Width()
	IL_00a0:  ldc.i4.8 
	IL_00a1:  sub 
	IL_00a2:  ldarg.2 
	IL_00a3:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Bounds()
	IL_00a8:  stloc.s 6
	IL_00aa:  ldloca.s 6
	IL_00ac:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Height()
	IL_00b1:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_00b6:  ldarg.2 
	IL_00b7:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Graphics()
	IL_00bc:  ldarg.0 
	IL_00bd:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_00c2:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ListBox/ObjectCollection class [System.Windows.Forms]System.Windows.Forms.ListBox::get_Items()
	IL_00c7:  ldarg.2 
	IL_00c8:  callvirt instance int32 class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs::get_Index()
	IL_00cd:  callvirt instance object class [System.Windows.Forms]System.Windows.Forms.ListBox/ObjectCollection::get_Item(int32)
	IL_00d2:  callvirt instance string object::ToString()
	IL_00d7:  ldarg.0 
	IL_00d8:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListBox Themed.Th/'<StyleListBox>c__AnonStorey0'::lb
	IL_00dd:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_00e2:  ldloc.2 
	IL_00e3:  ldloc.0 
	IL_00e4:  brfalse IL_00f3

	IL_00e9:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_00ee:  br IL_00f8

	IL_00f3:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_00f8:  ldc.i4 32772
	IL_00fd:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0102:  ret 
    } // end of method <StyleListBox>c__AnonStorey0::<>m__0

  } // end of class <StyleListBox>c__AnonStorey0

  .class nested private auto ansi sealed beforefieldinit '<StyleList>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [System.Windows.Forms]System.Windows.Forms.ListView lv

    // method line 269
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa974
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <StyleList>c__AnonStorey1::.ctor

    // method line 270
    .method assembly hidebysig 
           instance default void '<>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xa97c
	// Code size 353 (0x161)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.SolidBrush	V_0,
		class [System.Drawing]System.Drawing.Pen	V_1,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_2,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_3,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_4,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_5,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_6,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_7,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_8,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_9,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_10,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_11,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_12,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_13,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_14)
	IL_0000:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0005:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_000a:  stloc.0 
	.try { // 0
	  IL_000b:  ldarg.2 
	  IL_000c:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Graphics()
	  IL_0011:  ldloc.0 
	  IL_0012:  ldarg.2 
	  IL_0013:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_0018:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillRectangle(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.Rectangle)
	  IL_001d:  leave IL_002f

	} // end .try 0
	finally  { // 0
	  IL_0022:  ldloc.0 
	  IL_0023:  brfalse IL_002e

	  IL_0028:  ldloc.0 
	  IL_0029:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_002e:  endfinally 
	} // end handler 0
	IL_002f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	IL_0034:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0039:  stloc.1 
	.try { // 1
	  IL_003a:  ldarg.2 
	  IL_003b:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Graphics()
	  IL_0040:  ldloc.1 
	  IL_0041:  ldarg.2 
	  IL_0042:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_0047:  stloc.2 
	  IL_0048:  ldloca.s 2
	  IL_004a:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Left()
	  IL_004f:  ldarg.2 
	  IL_0050:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_0055:  stloc.3 
	  IL_0056:  ldloca.s 3
	  IL_0058:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Bottom()
	  IL_005d:  ldc.i4.1 
	  IL_005e:  sub 
	  IL_005f:  ldarg.2 
	  IL_0060:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_0065:  stloc.s 4
	  IL_0067:  ldloca.s 4
	  IL_0069:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Right()
	  IL_006e:  ldarg.2 
	  IL_006f:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_0074:  stloc.s 5
	  IL_0076:  ldloca.s 5
	  IL_0078:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Bottom()
	  IL_007d:  ldc.i4.1 
	  IL_007e:  sub 
	  IL_007f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, int32, int32, int32, int32)
	  IL_0084:  ldarg.2 
	  IL_0085:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Graphics()
	  IL_008a:  ldloc.1 
	  IL_008b:  ldarg.2 
	  IL_008c:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_0091:  stloc.s 6
	  IL_0093:  ldloca.s 6
	  IL_0095:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Right()
	  IL_009a:  ldc.i4.1 
	  IL_009b:  sub 
	  IL_009c:  ldarg.2 
	  IL_009d:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_00a2:  stloc.s 7
	  IL_00a4:  ldloca.s 7
	  IL_00a6:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Top()
	  IL_00ab:  ldc.i4.4 
	  IL_00ac:  add 
	  IL_00ad:  ldarg.2 
	  IL_00ae:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_00b3:  stloc.s 8
	  IL_00b5:  ldloca.s 8
	  IL_00b7:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Right()
	  IL_00bc:  ldc.i4.1 
	  IL_00bd:  sub 
	  IL_00be:  ldarg.2 
	  IL_00bf:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	  IL_00c4:  stloc.s 9
	  IL_00c6:  ldloca.s 9
	  IL_00c8:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Bottom()
	  IL_00cd:  ldc.i4.5 
	  IL_00ce:  sub 
	  IL_00cf:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, int32, int32, int32, int32)
	  IL_00d4:  leave IL_00e6

	} // end .try 1
	finally  { // 1
	  IL_00d9:  ldloc.1 
	  IL_00da:  brfalse IL_00e5

	  IL_00df:  ldloc.1 
	  IL_00e0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00e5:  endfinally 
	} // end handler 1
	IL_00e6:  ldloca.s 10
	IL_00e8:  ldarg.2 
	IL_00e9:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	IL_00ee:  stloc.s 11
	IL_00f0:  ldloca.s 11
	IL_00f2:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_X()
	IL_00f7:  ldc.i4.6 
	IL_00f8:  add 
	IL_00f9:  ldarg.2 
	IL_00fa:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	IL_00ff:  stloc.s 12
	IL_0101:  ldloca.s 12
	IL_0103:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Y()
	IL_0108:  ldarg.2 
	IL_0109:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	IL_010e:  stloc.s 13
	IL_0110:  ldloca.s 13
	IL_0112:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Width()
	IL_0117:  ldc.i4.8 
	IL_0118:  sub 
	IL_0119:  ldarg.2 
	IL_011a:  callvirt instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Bounds()
	IL_011f:  stloc.s 14
	IL_0121:  ldloca.s 14
	IL_0123:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Height()
	IL_0128:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_012d:  ldarg.2 
	IL_012e:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Graphics()
	IL_0133:  ldarg.2 
	IL_0134:  callvirt instance class [System.Windows.Forms]System.Windows.Forms.ColumnHeader class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs::get_Header()
	IL_0139:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.ColumnHeader::get_Text()
	IL_013e:  ldarg.0 
	IL_013f:  ldfld class [System.Windows.Forms]System.Windows.Forms.ListView Themed.Th/'<StyleList>c__AnonStorey1'::lv
	IL_0144:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0149:  ldc.i4.1 
	IL_014a:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_014f:  ldloc.s 10
	IL_0151:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0156:  ldc.i4 32772
	IL_015b:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0160:  ret 
    } // end of method <StyleList>c__AnonStorey1::<>m__0

  } // end of class <StyleList>c__AnonStorey1

  } // end of class Themed.Th
}

.namespace Themed
{
  .class public auto ansi beforefieldinit RButton
  	extends [System.Windows.Forms]System.Windows.Forms.Button
  {
    .field  private  valuetype Themed.RButton/Kinds kind
    .field  private  bool hot
    .field  private  bool down

    // method line 175
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xab08
	// Code size 60 (0x3c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4 141330
	IL_000c:  ldc.i4.1 
	IL_000d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_0012:  ldarg.0 
	IL_0013:  ldc.i4.0 
	IL_0014:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::set_FlatStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FlatStyle)
	IL_0019:  ldarg.0 
	IL_001a:  call instance class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance class [System.Windows.Forms]System.Windows.Forms.ButtonBase::get_FlatAppearance()
	IL_001f:  ldc.i4.0 
	IL_0020:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance::set_BorderSize(int32)
	IL_0025:  ldarg.0 
	IL_0026:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Transparent()
	IL_002b:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0030:  ldarg.0 
	IL_0031:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Hand()
	IL_0036:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_003b:  ret 
    } // end of method RButton::.ctor

    // method line 176
    .method public hidebysig specialname 
           instance default valuetype Themed.RButton/Kinds get_Kind ()  cil managed 
    {
        // Method begins at RVA 0xab45
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0006:  ret 
    } // end of method RButton::get_Kind

    // method line 177
    .method public hidebysig specialname 
           instance default void set_Kind (valuetype Themed.RButton/Kinds 'value')  cil managed 
    {
        // Method begins at RVA 0xab4d
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ret 
    } // end of method RButton::set_Kind

    // method line 178
    .method family virtual hidebysig 
           instance default void OnMouseEnter (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0xab5c
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  stfld bool Themed.RButton::hot
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::OnMouseEnter(class [mscorlib]System.EventArgs)
	IL_0014:  ret 
    } // end of method RButton::OnMouseEnter

    // method line 179
    .method family virtual hidebysig 
           instance default void OnMouseLeave (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0xab72
	// Code size 28 (0x1c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  stfld bool Themed.RButton::hot
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.0 
	IL_0009:  stfld bool Themed.RButton::down
	IL_000e:  ldarg.0 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.1 
	IL_0016:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::OnMouseLeave(class [mscorlib]System.EventArgs)
	IL_001b:  ret 
    } // end of method RButton::OnMouseLeave

    // method line 180
    .method family virtual hidebysig 
           instance default void OnMouseDown (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xab8f
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  stfld bool Themed.RButton::down
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::OnMouseDown(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0014:  ret 
    } // end of method RButton::OnMouseDown

    // method line 181
    .method family virtual hidebysig 
           instance default void OnMouseUp (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xaba5
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  stfld bool Themed.RButton::down
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::OnMouseUp(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0014:  ret 
    } // end of method RButton::OnMouseUp

    // method line 182
    .method family virtual hidebysig 
           instance default void OnEnabledChanged (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0xabbb
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::OnEnabledChanged(class [mscorlib]System.EventArgs)
	IL_000d:  ret 
    } // end of method RButton::OnEnabledChanged

    // method line 183
    .method family virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xabcc
	// Code size 808 (0x328)
	.maxstack 6
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		valuetype [System.Drawing]System.Drawing.Color	V_1,
		valuetype [System.Drawing]System.Drawing.Color	V_2,
		valuetype [System.Drawing]System.Drawing.Color	V_3,
		valuetype [System.Drawing]System.Drawing.Color	V_4,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_5,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_6,
		class [System.Drawing]System.Drawing.SolidBrush	V_7,
		class [System.Drawing]System.Drawing.Pen	V_8,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_9,
		class [System.Drawing]System.Drawing.Pen	V_10,
		class [System.Drawing]System.Drawing.Pen	V_11)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000d:  brfalse IL_0022

	IL_0012:  ldarg.0 
	IL_0013:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_0018:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001d:  br IL_0027

	IL_0022:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_0027:  stloc.1 
	IL_0028:  ldloca.s 1
	IL_002a:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_A()
	IL_002f:  ldc.i4 255
	IL_0034:  blt IL_0049

	IL_0039:  ldloc.1 
	IL_003a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Transparent()
	IL_003f:  call bool valuetype [System.Drawing]System.Drawing.Color::op_Equality(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color)
	IL_0044:  brfalse IL_004f

	IL_0049:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_004e:  stloc.1 
	IL_004f:  ldloc.0 
	IL_0050:  ldloc.1 
	IL_0051:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0056:  ldloc.0 
	IL_0057:  ldc.i4.4 
	IL_0058:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_005d:  ldarg.0 
	IL_005e:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0063:  ldc.i4.1 
	IL_0064:  bne.un IL_0081

	IL_0069:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_006e:  stloc.2 
	IL_006f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0074:  stloc.3 
	IL_0075:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_007a:  stloc.s 4
	IL_007c:  br IL_00c7

	IL_0081:  ldarg.0 
	IL_0082:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0087:  ldc.i4.2 
	IL_0088:  bne.un IL_00b4

	IL_008d:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0092:  stloc.2 
	IL_0093:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0098:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_009d:  ldc.r4 0.34999999403953552
	IL_00a2:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00a7:  stloc.3 
	IL_00a8:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_00ad:  stloc.s 4
	IL_00af:  br IL_00c7

	IL_00b4:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_00b9:  stloc.2 
	IL_00ba:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	IL_00bf:  stloc.3 
	IL_00c0:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_00c5:  stloc.s 4
	IL_00c7:  ldarg.0 
	IL_00c8:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Enabled()
	IL_00cd:  brtrue IL_0100

	IL_00d2:  ldloc.2 
	IL_00d3:  ldloc.1 
	IL_00d4:  ldc.r4 0.55000001192092896
	IL_00d9:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00de:  stloc.2 
	IL_00df:  ldloc.3 
	IL_00e0:  ldloc.1 
	IL_00e1:  ldc.r4 0.5
	IL_00e6:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00eb:  stloc.3 
	IL_00ec:  ldloc.s 4
	IL_00ee:  ldloc.1 
	IL_00ef:  ldc.r4 0.55000001192092896
	IL_00f4:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00f9:  stloc.s 4
	IL_00fb:  br IL_0195

	IL_0100:  ldarg.0 
	IL_0101:  ldfld bool Themed.RButton::down
	IL_0106:  brfalse IL_0142

	IL_010b:  ldarg.0 
	IL_010c:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0111:  ldc.i4.1 
	IL_0112:  bne.un IL_012c

	IL_0117:  ldloc.2 
	IL_0118:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Black()
	IL_011d:  ldc.r4 0.11999999731779099
	IL_0122:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0127:  br IL_013c

	IL_012c:  ldloc.2 
	IL_012d:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0132:  ldc.r4 0.2199999988079071
	IL_0137:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_013c:  stloc.2 
	IL_013d:  br IL_0195

	IL_0142:  ldarg.0 
	IL_0143:  ldfld bool Themed.RButton::hot
	IL_0148:  brfalse IL_0195

	IL_014d:  ldarg.0 
	IL_014e:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0153:  ldc.i4.1 
	IL_0154:  bne.un IL_016e

	IL_0159:  ldloc.2 
	IL_015a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_015f:  ldc.r4 0.11999999731779099
	IL_0164:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0169:  br IL_0194

	IL_016e:  ldloc.2 
	IL_016f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0174:  ldarg.0 
	IL_0175:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_017a:  ldc.i4.2 
	IL_017b:  bne.un IL_018a

	IL_0180:  ldc.r4 0.
	IL_0185:  br IL_018f

	IL_018a:  ldc.r4 0.89999997615814209
	IL_018f:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0194:  stloc.2 
	IL_0195:  ldloca.s 5
	IL_0197:  ldc.r4 0.5
	IL_019c:  ldc.r4 0.5
	IL_01a1:  ldarg.0 
	IL_01a2:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_01a7:  conv.r4 
	IL_01a8:  ldc.r4 1.5
	IL_01ad:  sub 
	IL_01ae:  ldarg.0 
	IL_01af:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_01b4:  conv.r4 
	IL_01b5:  ldc.r4 1.5
	IL_01ba:  sub 
	IL_01bb:  call instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_01c0:  ldloc.s 5
	IL_01c2:  ldc.r4 6.
	IL_01c7:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_01cc:  stloc.s 6
	.try { // 2
	  IL_01ce:  ldloc.2 
	  IL_01cf:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_01d4:  stloc.s 7
	  .try { // 1
	    IL_01d6:  ldarg.0 
	    IL_01d7:  ldfld bool Themed.RButton::hot
	    IL_01dc:  brfalse IL_0210

	    IL_01e1:  ldarg.0 
	    IL_01e2:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Enabled()
	    IL_01e7:  brfalse IL_0210

	    IL_01ec:  ldarg.0 
	    IL_01ed:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	    IL_01f2:  brtrue IL_0210

	    IL_01f7:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	    IL_01fc:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	    IL_0201:  ldc.r4 0.5
	    IL_0206:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	    IL_020b:  br IL_0211

	    IL_0210:  ldloc.3 
	    IL_0211:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	    IL_0216:  stloc.s 8
	    .try { // 0
	      IL_0218:  ldloc.0 
	      IL_0219:  ldloc.s 7
	      IL_021b:  ldloc.s 6
	      IL_021d:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	      IL_0222:  ldloc.0 
	      IL_0223:  ldloc.s 8
	      IL_0225:  ldloc.s 6
	      IL_0227:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	      IL_022c:  leave IL_0240

	    } // end .try 0
	    finally  { // 0
	      IL_0231:  ldloc.s 8
	      IL_0233:  brfalse IL_023f

	      IL_0238:  ldloc.s 8
	      IL_023a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_023f:  endfinally 
	    } // end handler 0
	    IL_0240:  leave IL_0254

	  } // end .try 1
	  finally  { // 1
	    IL_0245:  ldloc.s 7
	    IL_0247:  brfalse IL_0253

	    IL_024c:  ldloc.s 7
	    IL_024e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0253:  endfinally 
	  } // end handler 1
	  IL_0254:  leave IL_0268

	} // end .try 2
	finally  { // 2
	  IL_0259:  ldloc.s 6
	  IL_025b:  brfalse IL_0267

	  IL_0260:  ldloc.s 6
	  IL_0262:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0267:  endfinally 
	} // end handler 2
	IL_0268:  ldarg.0 
	IL_0269:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Focused()
	IL_026e:  brfalse IL_0308

	IL_0273:  ldarg.0 
	IL_0274:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_ShowFocusCues()
	IL_0279:  brfalse IL_0308

	IL_027e:  ldc.r4 2.5
	IL_0283:  ldc.r4 2.5
	IL_0288:  ldarg.0 
	IL_0289:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_028e:  conv.r4 
	IL_028f:  ldc.r4 5.5
	IL_0294:  sub 
	IL_0295:  ldarg.0 
	IL_0296:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_029b:  conv.r4 
	IL_029c:  ldc.r4 5.5
	IL_02a1:  sub 
	IL_02a2:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_02a7:  ldc.r4 4.
	IL_02ac:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_02b1:  stloc.s 9
	.try { // 4
	  IL_02b3:  ldloc.3 
	  IL_02b4:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	  IL_02b9:  ldc.r4 0.60000002384185791
	  IL_02be:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_02c3:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_02c8:  stloc.s 11
	  IL_02ca:  ldloc.s 11
	  IL_02cc:  ldc.i4.2 
	  IL_02cd:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_DashStyle(valuetype [System.Drawing]System.Drawing.Drawing2D.DashStyle)
	  IL_02d2:  ldloc.s 11
	  IL_02d4:  stloc.s 10
	  .try { // 3
	    IL_02d6:  ldloc.0 
	    IL_02d7:  ldloc.s 10
	    IL_02d9:  ldloc.s 9
	    IL_02db:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_02e0:  leave IL_02f4

	  } // end .try 3
	  finally  { // 3
	    IL_02e5:  ldloc.s 10
	    IL_02e7:  brfalse IL_02f3

	    IL_02ec:  ldloc.s 10
	    IL_02ee:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_02f3:  endfinally 
	  } // end handler 3
	  IL_02f4:  leave IL_0308

	} // end .try 4
	finally  { // 4
	  IL_02f9:  ldloc.s 9
	  IL_02fb:  brfalse IL_0307

	  IL_0300:  ldloc.s 9
	  IL_0302:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0307:  endfinally 
	} // end handler 4
	IL_0308:  ldloc.0 
	IL_0309:  ldarg.0 
	IL_030a:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_030f:  ldarg.0 
	IL_0310:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0315:  ldarg.0 
	IL_0316:  call instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Control::get_ClientRectangle()
	IL_031b:  ldloc.s 4
	IL_031d:  ldc.i4 32805
	IL_0322:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0327:  ret 
    } // end of method RButton::OnPaint

	.property instance valuetype Themed.RButton/Kinds Kind ()
	{
		.get instance default valuetype Themed.RButton/Kinds Themed.RButton::get_Kind () 
		.set instance default void Themed.RButton::set_Kind (valuetype Themed.RButton/Kinds 'value') 
	}
  .class nested public auto ansi sealed Kinds
  	extends [mscorlib]System.Enum
  {
    .field  public specialname rtspecialname  int32 value__
    .field public static literal  valuetype Themed.RButton/Kinds Normal = int32(0x00000000)
    .field public static literal  valuetype Themed.RButton/Kinds Primary = int32(0x00000001)
    .field public static literal  valuetype Themed.RButton/Kinds Soft = int32(0x00000002)

  } // end of class Kinds

  } // end of class Themed.RButton
}

.namespace Themed
{
  .class public auto ansi beforefieldinit ThinBar
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  private  int32 max
    .field  private  int32 val

    // method line 184
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xaf40
	// Code size 27 (0x1b)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.s 0x64
	IL_0003:  stfld int32 Themed.ThinBar::max
	IL_0008:  ldarg.0 
	IL_0009:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4 139282
	IL_0014:  ldc.i4.1 
	IL_0015:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_001a:  ret 
    } // end of method ThinBar::.ctor

    // method line 185
    .method public hidebysig specialname 
           instance default int32 get_Maximum ()  cil managed 
    {
        // Method begins at RVA 0xaf5c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.ThinBar::max
	IL_0006:  ret 
    } // end of method ThinBar::get_Maximum

    // method line 186
    .method public hidebysig specialname 
           instance default void set_Maximum (int32 'value')  cil managed 
    {
        // Method begins at RVA 0xaf64
	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  ldarg.1 
	IL_0003:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0008:  stfld int32 Themed.ThinBar::max
	IL_000d:  ldarg.0 
	IL_000e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0013:  ret 
    } // end of method ThinBar::set_Maximum

    // method line 187
    .method public hidebysig specialname 
           instance default int32 get_Value ()  cil managed 
    {
        // Method begins at RVA 0xaf79
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.ThinBar::val
	IL_0006:  ret 
    } // end of method ThinBar::get_Value

    // method line 188
    .method public hidebysig specialname 
           instance default void set_Value (int32 'value')  cil managed 
    {
        // Method begins at RVA 0xaf81
	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  ldarg.0 
	IL_0003:  ldfld int32 Themed.ThinBar::max
	IL_0008:  ldarg.1 
	IL_0009:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_000e:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0013:  stfld int32 Themed.ThinBar::val
	IL_0018:  ldarg.0 
	IL_0019:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_001e:  ret 
    } // end of method ThinBar::set_Value

    // method line 189
    .method family virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xafa4
	// Code size 308 (0x134)
	.maxstack 4
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		float32	V_1,
		float32	V_2,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_3,
		class [System.Drawing]System.Drawing.SolidBrush	V_4,
		float32	V_5,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_6,
		class [System.Drawing]System.Drawing.SolidBrush	V_7)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000e:  brfalse IL_0023

	IL_0013:  ldarg.0 
	IL_0014:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_0019:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001e:  br IL_0028

	IL_0023:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_0028:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_002d:  ldloc.0 
	IL_002e:  ldc.i4.4 
	IL_002f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_0034:  ldc.r4 6.
	IL_0039:  stloc.1 
	IL_003a:  ldarg.0 
	IL_003b:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0040:  conv.r4 
	IL_0041:  ldloc.1 
	IL_0042:  sub 
	IL_0043:  ldc.r4 2.
	IL_0048:  div 
	IL_0049:  stloc.2 
	IL_004a:  ldc.r4 0.
	IL_004f:  ldloc.2 
	IL_0050:  ldarg.0 
	IL_0051:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0056:  ldc.i4.1 
	IL_0057:  sub 
	IL_0058:  conv.r4 
	IL_0059:  ldloc.1 
	IL_005a:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_005f:  ldc.r4 3.
	IL_0064:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0069:  stloc.3 
	.try { // 1
	  IL_006a:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	  IL_006f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	  IL_0074:  ldc.r4 0.30000001192092896
	  IL_0079:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_007e:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0083:  stloc.s 4
	  .try { // 0
	    IL_0085:  ldloc.0 
	    IL_0086:  ldloc.s 4
	    IL_0088:  ldloc.3 
	    IL_0089:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_008e:  leave IL_00a2

	  } // end .try 0
	  finally  { // 0
	    IL_0093:  ldloc.s 4
	    IL_0095:  brfalse IL_00a1

	    IL_009a:  ldloc.s 4
	    IL_009c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00a1:  endfinally 
	  } // end handler 0
	  IL_00a2:  leave IL_00b4

	} // end .try 1
	finally  { // 1
	  IL_00a7:  ldloc.3 
	  IL_00a8:  brfalse IL_00b3

	  IL_00ad:  ldloc.3 
	  IL_00ae:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00b3:  endfinally 
	} // end handler 1
	IL_00b4:  ldarg.0 
	IL_00b5:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_00ba:  ldc.i4.1 
	IL_00bb:  sub 
	IL_00bc:  conv.r4 
	IL_00bd:  ldarg.0 
	IL_00be:  ldfld int32 Themed.ThinBar::val
	IL_00c3:  conv.r4 
	IL_00c4:  mul 
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld int32 Themed.ThinBar::max
	IL_00cb:  conv.r4 
	IL_00cc:  div 
	IL_00cd:  stloc.s 5
	IL_00cf:  ldloc.s 5
	IL_00d1:  ldc.r4 2.
	IL_00d6:  blt.un IL_0133

	IL_00db:  ldc.r4 0.
	IL_00e0:  ldloc.2 
	IL_00e1:  ldloc.s 5
	IL_00e3:  ldloc.1 
	IL_00e4:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00e9:  ldc.r4 3.
	IL_00ee:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_00f3:  stloc.s 6
	.try { // 3
	  IL_00f5:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	  IL_00fa:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_00ff:  stloc.s 7
	  .try { // 2
	    IL_0101:  ldloc.0 
	    IL_0102:  ldloc.s 7
	    IL_0104:  ldloc.s 6
	    IL_0106:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_010b:  leave IL_011f

	  } // end .try 2
	  finally  { // 2
	    IL_0110:  ldloc.s 7
	    IL_0112:  brfalse IL_011e

	    IL_0117:  ldloc.s 7
	    IL_0119:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_011e:  endfinally 
	  } // end handler 2
	  IL_011f:  leave IL_0133

	} // end .try 3
	finally  { // 3
	  IL_0124:  ldloc.s 6
	  IL_0126:  brfalse IL_0132

	  IL_012b:  ldloc.s 6
	  IL_012d:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0132:  endfinally 
	} // end handler 3
	IL_0133:  ret 
    } // end of method ThinBar::OnPaint

	.property instance int32 Maximum ()
	{
		.get instance default int32 Themed.ThinBar::get_Maximum () 
		.set instance default void Themed.ThinBar::set_Maximum (int32 'value') 
	}
	.property instance int32 Value ()
	{
		.get instance default int32 Themed.ThinBar::get_Value () 
		.set instance default void Themed.ThinBar::set_Value (int32 'value') 
	}
  } // end of class Themed.ThinBar
}

.namespace Themed
{
  .class public auto ansi beforefieldinit Page
  	extends [System.Windows.Forms]System.Windows.Forms.Panel
  {

    // method line 190
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (string text)  cil managed 
    {
        // Method begins at RVA 0xb118
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Text(string)
	IL_000d:  ldarg.0 
	IL_000e:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Panel
	IL_0013:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0018:  ldarg.0 
	IL_0019:  ldc.i4.5 
	IL_001a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Dock(valuetype [System.Windows.Forms]System.Windows.Forms.DockStyle)
	IL_001f:  ret 
    } // end of method Page::.ctor

  } // end of class Themed.Page
}

.namespace Themed
{
  .class public auto ansi beforefieldinit PageHost
  	extends [System.Windows.Forms]System.Windows.Forms.Panel
  {
    .field  public initonly  class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Pages
    .field  private  int32 sel
    .field  private  class [mscorlib]System.EventHandler SelectedIndexChanged
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class [mscorlib]System.Diagnostics.DebuggerBrowsableAttribute::'.ctor'(valuetype [mscorlib]System.Diagnostics.DebuggerBrowsableState) =  (01 00 00 00 00 00 00 00 ) // ........


    // method line 191
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xb139
	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_000b:  ldarg.0 
	IL_000c:  ldc.i4.m1 
	IL_000d:  stfld int32 Themed.PageHost::sel
	IL_0012:  ldarg.0 
	IL_0013:  call instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_0018:  ldarg.0 
	IL_0019:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Panel
	IL_001e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0023:  ret 
    } // end of method PageHost::.ctor

    // method line 192
    .method public hidebysig specialname 
           instance default void add_SelectedIndexChanged (class [mscorlib]System.EventHandler 'value')  cil managed 
    {
        // Method begins at RVA 0xb160
	// Code size 42 (0x2a)
	.maxstack 3
	.locals init (
		class [mscorlib]System.EventHandler	V_0,
		class [mscorlib]System.EventHandler	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.EventHandler Themed.PageHost::SelectedIndexChanged
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  stloc.1 
	IL_0009:  ldarg.0 
	IL_000a:  ldflda class [mscorlib]System.EventHandler Themed.PageHost::SelectedIndexChanged
	IL_000f:  ldloc.1 
	IL_0010:  ldarg.1 
	IL_0011:  call class [mscorlib]System.Delegate class [mscorlib]System.Delegate::Combine(class [mscorlib]System.Delegate, class [mscorlib]System.Delegate)
	IL_0016:  castclass [mscorlib]System.EventHandler
	IL_001b:  ldloc.0 
	IL_001c:  call !!0 class [mscorlib]System.Threading.Interlocked::CompareExchange<class [mscorlib]System.EventHandler> ([out] !!0&, !!0, !!0)
	IL_0021:  stloc.0 
	IL_0022:  ldloc.0 
	IL_0023:  ldloc.1 
	IL_0024:  bne.un IL_0007

	IL_0029:  ret 
    } // end of method PageHost::add_SelectedIndexChanged

    // method line 193
    .method public hidebysig specialname 
           instance default void remove_SelectedIndexChanged (class [mscorlib]System.EventHandler 'value')  cil managed 
    {
        // Method begins at RVA 0xb198
	// Code size 42 (0x2a)
	.maxstack 3
	.locals init (
		class [mscorlib]System.EventHandler	V_0,
		class [mscorlib]System.EventHandler	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.EventHandler Themed.PageHost::SelectedIndexChanged
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  stloc.1 
	IL_0009:  ldarg.0 
	IL_000a:  ldflda class [mscorlib]System.EventHandler Themed.PageHost::SelectedIndexChanged
	IL_000f:  ldloc.1 
	IL_0010:  ldarg.1 
	IL_0011:  call class [mscorlib]System.Delegate class [mscorlib]System.Delegate::Remove(class [mscorlib]System.Delegate, class [mscorlib]System.Delegate)
	IL_0016:  castclass [mscorlib]System.EventHandler
	IL_001b:  ldloc.0 
	IL_001c:  call !!0 class [mscorlib]System.Threading.Interlocked::CompareExchange<class [mscorlib]System.EventHandler> ([out] !!0&, !!0, !!0)
	IL_0021:  stloc.0 
	IL_0022:  ldloc.0 
	IL_0023:  ldloc.1 
	IL_0024:  bne.un IL_0007

	IL_0029:  ret 
    } // end of method PageHost::remove_SelectedIndexChanged

    // method line 194
    .method public hidebysig 
           instance default void AddPage (class Themed.Page p)  cil managed 
    {
        // Method begins at RVA 0xb1ce
	// Code size 51 (0x33)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::Add(!0)
	IL_000c:  ldarg.1 
	IL_000d:  ldc.i4.0 
	IL_000e:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Visible(bool)
	IL_0013:  ldarg.0 
	IL_0014:  call instance class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection class [System.Windows.Forms]System.Windows.Forms.Control::get_Controls()
	IL_0019:  ldarg.1 
	IL_001a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control/ControlCollection::Add(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_001f:  ldarg.0 
	IL_0020:  ldfld int32 Themed.PageHost::sel
	IL_0025:  ldc.i4.0 
	IL_0026:  bge IL_0032

	IL_002b:  ldarg.0 
	IL_002c:  ldc.i4.0 
	IL_002d:  call instance void class Themed.PageHost::set_SelectedIndex(int32)
	IL_0032:  ret 
    } // end of method PageHost::AddPage

    // method line 195
    .method public hidebysig specialname 
           instance default int32 get_SelectedIndex ()  cil managed 
    {
        // Method begins at RVA 0xb202
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.PageHost::sel
	IL_0006:  ret 
    } // end of method PageHost::get_SelectedIndex

    // method line 196
    .method public hidebysig specialname 
           instance default void set_SelectedIndex (int32 'value')  cil managed 
    {
        // Method begins at RVA 0xb20c
	// Code size 127 (0x7f)
	.maxstack 3
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.0 
	IL_0002:  blt IL_0024

	IL_0007:  ldarg.1 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_000e:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Count()
	IL_0013:  bge IL_0024

	IL_0018:  ldarg.1 
	IL_0019:  ldarg.0 
	IL_001a:  ldfld int32 Themed.PageHost::sel
	IL_001f:  bne.un IL_0025

	IL_0024:  ret 
	IL_0025:  ldarg.0 
	IL_0026:  ldarg.1 
	IL_0027:  stfld int32 Themed.PageHost::sel
	IL_002c:  ldc.i4.0 
	IL_002d:  stloc.0 
	IL_002e:  br IL_0051

	IL_0033:  ldarg.0 
	IL_0034:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_0039:  ldloc.0 
	IL_003a:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Item(int32)
	IL_003f:  ldloc.0 
	IL_0040:  ldarg.0 
	IL_0041:  ldfld int32 Themed.PageHost::sel
	IL_0046:  ceq 
	IL_0048:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Visible(bool)
	IL_004d:  ldloc.0 
	IL_004e:  ldc.i4.1 
	IL_004f:  add 
	IL_0050:  stloc.0 
	IL_0051:  ldloc.0 
	IL_0052:  ldarg.0 
	IL_0053:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_0058:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Count()
	IL_005d:  blt IL_0033

	IL_0062:  ldarg.0 
	IL_0063:  ldfld class [mscorlib]System.EventHandler Themed.PageHost::SelectedIndexChanged
	IL_0068:  brfalse IL_007e

	IL_006d:  ldarg.0 
	IL_006e:  ldfld class [mscorlib]System.EventHandler Themed.PageHost::SelectedIndexChanged
	IL_0073:  ldarg.0 
	IL_0074:  ldsfld class [mscorlib]System.EventArgs [mscorlib]System.EventArgs::Empty
	IL_0079:  callvirt instance void class [mscorlib]System.EventHandler::Invoke(object, class [mscorlib]System.EventArgs)
	IL_007e:  ret 
    } // end of method PageHost::set_SelectedIndex

    // method line 197
    .method public hidebysig specialname 
           instance default class Themed.Page get_SelectedTab ()  cil managed 
    {
        // Method begins at RVA 0xb297
	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.PageHost::sel
	IL_0006:  ldc.i4.0 
	IL_0007:  blt IL_0022

	IL_000c:  ldarg.0 
	IL_000d:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_0012:  ldarg.0 
	IL_0013:  ldfld int32 Themed.PageHost::sel
	IL_0018:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Item(int32)
	IL_001d:  br IL_0023

	IL_0022:  ldnull 
	IL_0023:  ret 
    } // end of method PageHost::get_SelectedTab

    // method line 198
    .method public hidebysig specialname 
           instance default void set_SelectedTab (class Themed.Page 'value')  cil managed 
    {
        // Method begins at RVA 0xb2bc
	// Code size 19 (0x13)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.0 
	IL_0002:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_0007:  ldarg.1 
	IL_0008:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::IndexOf(!0)
	IL_000d:  call instance void class Themed.PageHost::set_SelectedIndex(int32)
	IL_0012:  ret 
    } // end of method PageHost::set_SelectedTab

	.property instance int32 SelectedIndex ()
	{
		.get instance default int32 Themed.PageHost::get_SelectedIndex () 
		.set instance default void Themed.PageHost::set_SelectedIndex (int32 'value') 
	}
	.property instance class Themed.Page SelectedTab ()
	{
		.get instance default class Themed.Page Themed.PageHost::get_SelectedTab () 
		.set instance default void Themed.PageHost::set_SelectedTab (class Themed.Page 'value') 
	}
	.event [mscorlib]System.EventHandler SelectedIndexChanged
	{
		.addon instance default void Themed.PageHost::add_SelectedIndexChanged (class [mscorlib]System.EventHandler 'value') 
		.removeon instance default void Themed.PageHost::remove_SelectedIndexChanged (class [mscorlib]System.EventHandler 'value') 
	}
  } // end of class Themed.PageHost
}

.namespace Themed
{
  .class public auto ansi beforefieldinit TabStrip
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  private initonly  class Themed.PageHost tabs
    .field  private  int32 hot
    .field  private  valuetype [System.Drawing]System.Drawing.Rectangle[] rects

    // method line 199
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class Themed.PageHost t)  cil managed 
    {
        // Method begins at RVA 0xb2d0
	// Code size 82 (0x52)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.m1 
	IL_0002:  stfld int32 Themed.TabStrip::hot
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.0 
	IL_0009:  newarr [System.Drawing]System.Drawing.Rectangle
	IL_000e:  stfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	IL_0013:  ldarg.0 
	IL_0014:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_0019:  ldarg.0 
	IL_001a:  ldarg.1 
	IL_001b:  stfld class Themed.PageHost Themed.TabStrip::tabs
	IL_0020:  ldarg.0 
	IL_0021:  ldc.i4 139282
	IL_0026:  ldc.i4.1 
	IL_0027:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_002c:  ldarg.0 
	IL_002d:  ldc.i4.s 0x24
	IL_002f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Height(int32)
	IL_0034:  ldarg.0 
	IL_0035:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Hand()
	IL_003a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_003f:  ldarg.1 
	IL_0040:  ldarg.0 
	IL_0041:  ldftn instance void class Themed.TabStrip::'<TabStrip>m__0'(object, class [mscorlib]System.EventArgs)
	IL_0047:  newobj instance void class [mscorlib]System.EventHandler::'.ctor'(object, native int)
	IL_004c:  callvirt instance void class Themed.PageHost::add_SelectedIndexChanged(class [mscorlib]System.EventHandler)
	IL_0051:  ret 
    } // end of method TabStrip::.ctor

    // method line 200
    .method private hidebysig 
           instance default void Layout2 (class [System.Drawing]System.Drawing.Graphics g)  cil managed 
    {
        // Method begins at RVA 0xb330
	// Code size 180 (0xb4)
	.maxstack 6
	.locals init (
		int32	V_0,
		class [System.Drawing]System.Drawing.Font	V_1,
		int32	V_2,
		valuetype [System.Drawing]System.Drawing.Size	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.0 
	IL_0002:  ldfld class Themed.PageHost Themed.TabStrip::tabs
	IL_0007:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	IL_000c:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Count()
	IL_0011:  newarr [System.Drawing]System.Drawing.Rectangle
	IL_0016:  stfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	IL_001b:  ldc.i4.0 
	IL_001c:  stloc.0 
	IL_001d:  ldarg.0 
	IL_001e:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0023:  ldc.i4.1 
	IL_0024:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0029:  stloc.1 
	.try { // 0
	  IL_002a:  ldc.i4.0 
	  IL_002b:  stloc.2 
	  IL_002c:  br IL_0093

	  IL_0031:  ldarg.1 
	  IL_0032:  ldarg.0 
	  IL_0033:  ldfld class Themed.PageHost Themed.TabStrip::tabs
	  IL_0038:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	  IL_003d:  ldloc.2 
	  IL_003e:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Item(int32)
	  IL_0043:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_0048:  ldloc.1 
	  IL_0049:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font)
	  IL_004e:  stloc.3 
	  IL_004f:  ldarg.0 
	  IL_0050:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	  IL_0055:  ldloc.2 
	  IL_0056:  ldelema [System.Drawing]System.Drawing.Rectangle
	  IL_005b:  ldloc.0 
	  IL_005c:  ldc.i4.3 
	  IL_005d:  ldloca.s 3
	  IL_005f:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_0064:  ldc.i4.s 0x1e
	  IL_0066:  add 
	  IL_0067:  ldarg.0 
	  IL_0068:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_006d:  ldc.i4.6 
	  IL_006e:  sub 
	  IL_006f:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_0074:  stobj [System.Drawing]System.Drawing.Rectangle
	  IL_0079:  ldloc.0 
	  IL_007a:  ldarg.0 
	  IL_007b:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	  IL_0080:  ldloc.2 
	  IL_0081:  ldelema [System.Drawing]System.Drawing.Rectangle
	  IL_0086:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Width()
	  IL_008b:  ldc.i4.6 
	  IL_008c:  add 
	  IL_008d:  add 
	  IL_008e:  stloc.0 
	  IL_008f:  ldloc.2 
	  IL_0090:  ldc.i4.1 
	  IL_0091:  add 
	  IL_0092:  stloc.2 
	  IL_0093:  ldloc.2 
	  IL_0094:  ldarg.0 
	  IL_0095:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	  IL_009a:  ldlen 
	  IL_009b:  conv.i4 
	  IL_009c:  blt IL_0031

	  IL_00a1:  leave IL_00b3

	} // end .try 0
	finally  { // 0
	  IL_00a6:  ldloc.1 
	  IL_00a7:  brfalse IL_00b2

	  IL_00ac:  ldloc.1 
	  IL_00ad:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00b2:  endfinally 
	} // end handler 0
	IL_00b3:  ret 
    } // end of method TabStrip::Layout2

    // method line 201
    .method family virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xb400
	// Code size 388 (0x184)
	.maxstack 6
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		int32	V_1,
		bool	V_2,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_3,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_4,
		class [System.Drawing]System.Drawing.SolidBrush	V_5,
		class [System.Drawing]System.Drawing.Font	V_6)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000e:  brfalse IL_0023

	IL_0013:  ldarg.0 
	IL_0014:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_0019:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001e:  br IL_0028

	IL_0023:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Bg
	IL_0028:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_002d:  ldloc.0 
	IL_002e:  ldc.i4.4 
	IL_002f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_0034:  ldarg.0 
	IL_0035:  ldloc.0 
	IL_0036:  call instance void class Themed.TabStrip::Layout2(class [System.Drawing]System.Drawing.Graphics)
	IL_003b:  ldc.i4.0 
	IL_003c:  stloc.1 
	IL_003d:  br IL_0175

	IL_0042:  ldloc.1 
	IL_0043:  ldarg.0 
	IL_0044:  ldfld class Themed.PageHost Themed.TabStrip::tabs
	IL_0049:  callvirt instance int32 class Themed.PageHost::get_SelectedIndex()
	IL_004e:  ceq 
	IL_0050:  stloc.2 
	IL_0051:  ldarg.0 
	IL_0052:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	IL_0057:  ldloc.1 
	IL_0058:  ldelema [System.Drawing]System.Drawing.Rectangle
	IL_005d:  ldobj [System.Drawing]System.Drawing.Rectangle
	IL_0062:  stloc.3 
	IL_0063:  ldloc.2 
	IL_0064:  brtrue IL_0075

	IL_0069:  ldloc.1 
	IL_006a:  ldarg.0 
	IL_006b:  ldfld int32 Themed.TabStrip::hot
	IL_0070:  bne.un IL_010d

	IL_0075:  ldloca.s 3
	IL_0077:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_X()
	IL_007c:  conv.r4 
	IL_007d:  ldc.r4 0.5
	IL_0082:  add 
	IL_0083:  ldloca.s 3
	IL_0085:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Y()
	IL_008a:  conv.r4 
	IL_008b:  ldc.r4 0.5
	IL_0090:  add 
	IL_0091:  ldloca.s 3
	IL_0093:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Width()
	IL_0098:  ldc.i4.1 
	IL_0099:  sub 
	IL_009a:  conv.r4 
	IL_009b:  ldloca.s 3
	IL_009d:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Height()
	IL_00a2:  ldc.i4.1 
	IL_00a3:  sub 
	IL_00a4:  conv.r4 
	IL_00a5:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00aa:  ldloca.s 3
	IL_00ac:  call instance int32 valuetype [System.Drawing]System.Drawing.Rectangle::get_Height()
	IL_00b1:  conv.r4 
	IL_00b2:  ldc.r4 2.
	IL_00b7:  div 
	IL_00b8:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_00bd:  stloc.s 4
	.try { // 1
	  IL_00bf:  ldloc.2 
	  IL_00c0:  brfalse IL_00cf

	  IL_00c5:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	  IL_00ca:  br IL_00d4

	  IL_00cf:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	  IL_00d4:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_00d9:  stloc.s 5
	  .try { // 0
	    IL_00db:  ldloc.0 
	    IL_00dc:  ldloc.s 5
	    IL_00de:  ldloc.s 4
	    IL_00e0:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_00e5:  leave IL_00f9

	  } // end .try 0
	  finally  { // 0
	    IL_00ea:  ldloc.s 5
	    IL_00ec:  brfalse IL_00f8

	    IL_00f1:  ldloc.s 5
	    IL_00f3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00f8:  endfinally 
	  } // end handler 0
	  IL_00f9:  leave IL_010d

	} // end .try 1
	finally  { // 1
	  IL_00fe:  ldloc.s 4
	  IL_0100:  brfalse IL_010c

	  IL_0105:  ldloc.s 4
	  IL_0107:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_010c:  endfinally 
	} // end handler 1
	IL_010d:  ldarg.0 
	IL_010e:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0113:  ldloc.2 
	IL_0114:  brfalse IL_011f

	IL_0119:  ldc.i4.1 
	IL_011a:  br IL_0120

	IL_011f:  ldc.i4.0 
	IL_0120:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0125:  stloc.s 6
	.try { // 2
	  IL_0127:  ldloc.0 
	  IL_0128:  ldarg.0 
	  IL_0129:  ldfld class Themed.PageHost Themed.TabStrip::tabs
	  IL_012e:  ldfld class [mscorlib]System.Collections.Generic.List`1<class Themed.Page> Themed.PageHost::Pages
	  IL_0133:  ldloc.1 
	  IL_0134:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class Themed.Page>::get_Item(int32)
	  IL_0139:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_013e:  ldloc.s 6
	  IL_0140:  ldloc.3 
	  IL_0141:  ldloc.2 
	  IL_0142:  brfalse IL_0151

	  IL_0147:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	  IL_014c:  br IL_0156

	  IL_0151:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	  IL_0156:  ldc.i4.s 0x25
	  IL_0158:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	  IL_015d:  leave IL_0171

	} // end .try 2
	finally  { // 2
	  IL_0162:  ldloc.s 6
	  IL_0164:  brfalse IL_0170

	  IL_0169:  ldloc.s 6
	  IL_016b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0170:  endfinally 
	} // end handler 2
	IL_0171:  ldloc.1 
	IL_0172:  ldc.i4.1 
	IL_0173:  add 
	IL_0174:  stloc.1 
	IL_0175:  ldloc.1 
	IL_0176:  ldarg.0 
	IL_0177:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	IL_017c:  ldlen 
	IL_017d:  conv.i4 
	IL_017e:  blt IL_0042

	IL_0183:  ret 
    } // end of method TabStrip::OnPaint

    // method line 202
    .method family virtual hidebysig 
           instance default void OnMouseMove (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xb5b8
	// Code size 75 (0x4b)
	.maxstack 3
	.locals init (
		class Themed.TabStrip/'<OnMouseMove>c__AnonStorey0'	V_0,
		int32	V_1)
	IL_0000:  newobj instance void class Themed.TabStrip/'<OnMouseMove>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs Themed.TabStrip/'<OnMouseMove>c__AnonStorey0'::e
	IL_000d:  ldarg.0 
	IL_000e:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	IL_0013:  ldloc.0 
	IL_0014:  ldftn instance bool class Themed.TabStrip/'<OnMouseMove>c__AnonStorey0'::'<>m__0'(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_001a:  newobj instance void class [mscorlib]System.Predicate`1<valuetype [System.Drawing]System.Drawing.Rectangle>::'.ctor'(object, native int)
	IL_001f:  call int32 class [mscorlib]System.Array::FindIndex<valuetype [System.Drawing]System.Drawing.Rectangle> (!!0[], class [mscorlib]System.Predicate`1<!!0>)
	IL_0024:  stloc.1 
	IL_0025:  ldloc.1 
	IL_0026:  ldarg.0 
	IL_0027:  ldfld int32 Themed.TabStrip::hot
	IL_002c:  beq IL_003e

	IL_0031:  ldarg.0 
	IL_0032:  ldloc.1 
	IL_0033:  stfld int32 Themed.TabStrip::hot
	IL_0038:  ldarg.0 
	IL_0039:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_003e:  ldarg.0 
	IL_003f:  ldloc.0 
	IL_0040:  ldfld class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs Themed.TabStrip/'<OnMouseMove>c__AnonStorey0'::e
	IL_0045:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseMove(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_004a:  ret 
    } // end of method TabStrip::OnMouseMove

    // method line 203
    .method family virtual hidebysig 
           instance default void OnMouseLeave (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0xb60f
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.m1 
	IL_0002:  stfld int32 Themed.TabStrip::hot
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseLeave(class [mscorlib]System.EventArgs)
	IL_0014:  ret 
    } // end of method TabStrip::OnMouseLeave

    // method line 204
    .method family virtual hidebysig 
           instance default void OnMouseClick (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xb628
	// Code size 85 (0x55)
	.maxstack 3
	.locals init (
		class Themed.TabStrip/'<OnMouseClick>c__AnonStorey1'	V_0,
		int32	V_1)
	IL_0000:  newobj instance void class Themed.TabStrip/'<OnMouseClick>c__AnonStorey1'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs Themed.TabStrip/'<OnMouseClick>c__AnonStorey1'::e
	IL_000d:  ldarg.0 
	IL_000e:  ldfld valuetype [System.Drawing]System.Drawing.Rectangle[] Themed.TabStrip::rects
	IL_0013:  ldloc.0 
	IL_0014:  ldftn instance bool class Themed.TabStrip/'<OnMouseClick>c__AnonStorey1'::'<>m__0'(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_001a:  newobj instance void class [mscorlib]System.Predicate`1<valuetype [System.Drawing]System.Drawing.Rectangle>::'.ctor'(object, native int)
	IL_001f:  call int32 class [mscorlib]System.Array::FindIndex<valuetype [System.Drawing]System.Drawing.Rectangle> (!!0[], class [mscorlib]System.Predicate`1<!!0>)
	IL_0024:  stloc.1 
	IL_0025:  ldloc.1 
	IL_0026:  ldc.i4.0 
	IL_0027:  blt IL_0048

	IL_002c:  ldarg.0 
	IL_002d:  ldfld class Themed.PageHost Themed.TabStrip::tabs
	IL_0032:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Enabled()
	IL_0037:  brfalse IL_0048

	IL_003c:  ldarg.0 
	IL_003d:  ldfld class Themed.PageHost Themed.TabStrip::tabs
	IL_0042:  ldloc.1 
	IL_0043:  callvirt instance void class Themed.PageHost::set_SelectedIndex(int32)
	IL_0048:  ldarg.0 
	IL_0049:  ldloc.0 
	IL_004a:  ldfld class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs Themed.TabStrip/'<OnMouseClick>c__AnonStorey1'::e
	IL_004f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseClick(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0054:  ret 
    } // end of method TabStrip::OnMouseClick

    // method line 205
    .method private hidebysig 
           instance default void '<TabStrip>m__0' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0xb689
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0006:  ret 
    } // end of method TabStrip::<TabStrip>m__0

  .class nested private auto ansi sealed beforefieldinit '<OnMouseMove>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e

    // method line 271
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xb691
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <OnMouseMove>c__AnonStorey0::.ctor

    // method line 272
    .method assembly hidebysig 
           instance default bool '<>m__0' (valuetype [System.Drawing]System.Drawing.Rectangle r)  cil managed 
    {
        // Method begins at RVA 0xb699
	// Code size 19 (0x13)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  ldarg.0 
	IL_0003:  ldfld class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs Themed.TabStrip/'<OnMouseMove>c__AnonStorey0'::e
	IL_0008:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_000d:  call instance bool valuetype [System.Drawing]System.Drawing.Rectangle::Contains(valuetype [System.Drawing]System.Drawing.Point)
	IL_0012:  ret 
    } // end of method <OnMouseMove>c__AnonStorey0::<>m__0

  } // end of class <OnMouseMove>c__AnonStorey0

  .class nested private auto ansi sealed beforefieldinit '<OnMouseClick>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly  class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e

    // method line 273
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xb6ad
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <OnMouseClick>c__AnonStorey1::.ctor

    // method line 274
    .method assembly hidebysig 
           instance default bool '<>m__0' (valuetype [System.Drawing]System.Drawing.Rectangle r)  cil managed 
    {
        // Method begins at RVA 0xb6b5
	// Code size 19 (0x13)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  ldarg.0 
	IL_0003:  ldfld class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs Themed.TabStrip/'<OnMouseClick>c__AnonStorey1'::e
	IL_0008:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_000d:  call instance bool valuetype [System.Drawing]System.Drawing.Rectangle::Contains(valuetype [System.Drawing]System.Drawing.Point)
	IL_0012:  ret 
    } // end of method <OnMouseClick>c__AnonStorey1::<>m__0

  } // end of class <OnMouseClick>c__AnonStorey1

  } // end of class Themed.TabStrip
}

.namespace Themed
{
  .class public auto ansi beforefieldinit HeaderPanel
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  private initonly  class [System.Drawing]System.Drawing.Image badge
    .field  private initonly  string title
    .field  private initonly  string 'sub'
    .field  private initonly  string ver

    // method line 206
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class [System.Drawing]System.Drawing.Image badge, string title, string 'sub', string ver)  cil managed 
    {
        // Method begins at RVA 0xb6c9
	// Code size 48 (0x30)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld class [System.Drawing]System.Drawing.Image Themed.HeaderPanel::badge
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld string Themed.HeaderPanel::title
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.3 
	IL_0016:  stfld string Themed.HeaderPanel::'sub'
	IL_001b:  ldarg.0 
	IL_001c:  ldarg.s 4
	IL_001e:  stfld string Themed.HeaderPanel::ver
	IL_0023:  ldarg.0 
	IL_0024:  ldc.i4 139282
	IL_0029:  ldc.i4.1 
	IL_002a:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_002f:  ret 
    } // end of method HeaderPanel::.ctor

    // method line 207
    .method family virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xb6fc
	// Code size 526 (0x20e)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		class [System.Drawing]System.Drawing.SolidBrush	V_1,
		class [System.Drawing]System.Drawing.Pen	V_2,
		int32	V_3,
		int32	V_4,
		class [System.Drawing]System.Drawing.Font	V_5,
		valuetype [System.Drawing]System.Drawing.Size	V_6,
		int32	V_7,
		valuetype [System.Drawing]System.Drawing.Size	V_8,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_9,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_10,
		class [System.Drawing]System.Drawing.SolidBrush	V_11)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Panel
	IL_000d:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0012:  ldloc.0 
	IL_0013:  ldc.i4.4 
	IL_0014:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_0019:  ldloc.0 
	IL_001a:  ldc.i4.7 
	IL_001b:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	IL_0020:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0025:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_002a:  stloc.1 
	.try { // 0
	  IL_002b:  ldloc.0 
	  IL_002c:  ldloc.1 
	  IL_002d:  ldc.i4.0 
	  IL_002e:  ldc.i4.0 
	  IL_002f:  ldarg.0 
	  IL_0030:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0035:  ldc.i4.4 
	  IL_0036:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillRectangle(class [System.Drawing]System.Drawing.Brush, int32, int32, int32, int32)
	  IL_003b:  leave IL_004d

	} // end .try 0
	finally  { // 0
	  IL_0040:  ldloc.1 
	  IL_0041:  brfalse IL_004c

	  IL_0046:  ldloc.1 
	  IL_0047:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004c:  endfinally 
	} // end handler 0
	IL_004d:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Line
	IL_0052:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0057:  stloc.2 
	.try { // 1
	  IL_0058:  ldloc.0 
	  IL_0059:  ldloc.2 
	  IL_005a:  ldc.i4.0 
	  IL_005b:  ldarg.0 
	  IL_005c:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_0061:  ldc.i4.1 
	  IL_0062:  sub 
	  IL_0063:  ldarg.0 
	  IL_0064:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0069:  ldarg.0 
	  IL_006a:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_006f:  ldc.i4.1 
	  IL_0070:  sub 
	  IL_0071:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, int32, int32, int32, int32)
	  IL_0076:  leave IL_0088

	} // end .try 1
	finally  { // 1
	  IL_007b:  ldloc.2 
	  IL_007c:  brfalse IL_0087

	  IL_0081:  ldloc.2 
	  IL_0082:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0087:  endfinally 
	} // end handler 1
	IL_0088:  ldarg.0 
	IL_0089:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_008e:  ldc.i4.s 0x10
	IL_0090:  sub 
	IL_0091:  stloc.3 
	IL_0092:  ldc.i4.s 0x0e
	IL_0094:  stloc.s 4
	IL_0096:  ldarg.0 
	IL_0097:  ldfld class [System.Drawing]System.Drawing.Image Themed.HeaderPanel::badge
	IL_009c:  brfalse IL_00c1

	IL_00a1:  ldloc.0 
	IL_00a2:  ldarg.0 
	IL_00a3:  ldfld class [System.Drawing]System.Drawing.Image Themed.HeaderPanel::badge
	IL_00a8:  ldloc.s 4
	IL_00aa:  ldc.i4.s 0x09
	IL_00ac:  ldloc.3 
	IL_00ad:  ldloc.3 
	IL_00ae:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_00b3:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_00b8:  ldloc.s 4
	IL_00ba:  ldloc.3 
	IL_00bb:  ldc.i4.s 0x0c
	IL_00bd:  add 
	IL_00be:  add 
	IL_00bf:  stloc.s 4
	IL_00c1:  ldarg.0 
	IL_00c2:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_00c7:  callvirt instance class [System.Drawing]System.Drawing.FontFamily class [System.Drawing]System.Drawing.Font::get_FontFamily()
	IL_00cc:  ldc.r4 15.
	IL_00d1:  ldc.i4.1 
	IL_00d2:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.FontFamily, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_00d7:  stloc.s 5
	.try { // 2
	  IL_00d9:  ldloc.0 
	  IL_00da:  ldarg.0 
	  IL_00db:  ldfld string Themed.HeaderPanel::title
	  IL_00e0:  ldloc.s 5
	  IL_00e2:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font)
	  IL_00e7:  stloc.s 6
	  IL_00e9:  ldarg.0 
	  IL_00ea:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_00ef:  ldc.i4.4 
	  IL_00f0:  add 
	  IL_00f1:  ldc.i4.2 
	  IL_00f2:  div 
	  IL_00f3:  ldloca.s 6
	  IL_00f5:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_00fa:  sub 
	  IL_00fb:  ldc.i4.3 
	  IL_00fc:  add 
	  IL_00fd:  stloc.s 7
	  IL_00ff:  ldloc.0 
	  IL_0100:  ldarg.0 
	  IL_0101:  ldfld string Themed.HeaderPanel::title
	  IL_0106:  ldloc.s 5
	  IL_0108:  ldloc.s 4
	  IL_010a:  ldc.i4.4 
	  IL_010b:  sub 
	  IL_010c:  ldloc.s 7
	  IL_010e:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0113:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	  IL_0118:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_011d:  ldloc.0 
	  IL_011e:  ldarg.0 
	  IL_011f:  ldfld string Themed.HeaderPanel::'sub'
	  IL_0124:  ldarg.0 
	  IL_0125:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_012a:  ldloc.s 4
	  IL_012c:  ldc.i4.1 
	  IL_012d:  sub 
	  IL_012e:  ldloc.s 7
	  IL_0130:  ldloca.s 6
	  IL_0132:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_0137:  add 
	  IL_0138:  ldc.i4.2 
	  IL_0139:  sub 
	  IL_013a:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_013f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sub
	  IL_0144:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_0149:  leave IL_015d

	} // end .try 2
	finally  { // 2
	  IL_014e:  ldloc.s 5
	  IL_0150:  brfalse IL_015c

	  IL_0155:  ldloc.s 5
	  IL_0157:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_015c:  endfinally 
	} // end handler 2
	IL_015d:  ldloc.0 
	IL_015e:  ldarg.0 
	IL_015f:  ldfld string Themed.HeaderPanel::ver
	IL_0164:  ldarg.0 
	IL_0165:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_016a:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font)
	IL_016f:  stloc.s 8
	IL_0171:  ldloca.s 9
	IL_0173:  ldarg.0 
	IL_0174:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0179:  ldloca.s 8
	IL_017b:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_0180:  sub 
	IL_0181:  ldc.i4.s 0x1e
	IL_0183:  sub 
	IL_0184:  ldarg.0 
	IL_0185:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_018a:  ldc.i4.s 0x16
	IL_018c:  sub 
	IL_018d:  ldc.i4.2 
	IL_018e:  div 
	IL_018f:  ldc.i4.2 
	IL_0190:  add 
	IL_0191:  ldloca.s 8
	IL_0193:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_0198:  ldc.i4.s 0x10
	IL_019a:  add 
	IL_019b:  ldc.i4.s 0x16
	IL_019d:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_01a2:  ldloc.s 9
	IL_01a4:  call valuetype [System.Drawing]System.Drawing.RectangleF valuetype [System.Drawing]System.Drawing.RectangleF::op_Implicit(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_01a9:  ldc.r4 11.
	IL_01ae:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_01b3:  stloc.s 10
	.try { // 4
	  IL_01b5:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	  IL_01ba:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_01bf:  stloc.s 11
	  .try { // 3
	    IL_01c1:  ldloc.0 
	    IL_01c2:  ldloc.s 11
	    IL_01c4:  ldloc.s 10
	    IL_01c6:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_01cb:  leave IL_01df

	  } // end .try 3
	  finally  { // 3
	    IL_01d0:  ldloc.s 11
	    IL_01d2:  brfalse IL_01de

	    IL_01d7:  ldloc.s 11
	    IL_01d9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_01de:  endfinally 
	  } // end handler 3
	  IL_01df:  leave IL_01f3

	} // end .try 4
	finally  { // 4
	  IL_01e4:  ldloc.s 10
	  IL_01e6:  brfalse IL_01f2

	  IL_01eb:  ldloc.s 10
	  IL_01ed:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01f2:  endfinally 
	} // end handler 4
	IL_01f3:  ldloc.0 
	IL_01f4:  ldarg.0 
	IL_01f5:  ldfld string Themed.HeaderPanel::ver
	IL_01fa:  ldarg.0 
	IL_01fb:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0200:  ldloc.s 9
	IL_0202:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_0207:  ldc.i4.5 
	IL_0208:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_020d:  ret 
    } // end of method HeaderPanel::OnPaint

  } // end of class Themed.HeaderPanel
}

  .class private auto ansi abstract sealed beforefieldinit '<PrivateImplementationDetails>'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  assembly static initonly  valuetype '<PrivateImplementationDetails>'/'$ArrayType=20' '$field-7C0594637179C6375A1BCC143A19703A061463E2' at D_0001a000

  .class nested private sequential ansi sealed beforefieldinit '$ArrayType=20'
  	extends [mscorlib]System.ValueType
  {
    .pack 1
    .size 20

  } // end of class $ArrayType=20

  } // end of class <PrivateImplementationDetails>

.data D_0001a000 = bytearray (
	 5C 00 2F 00 3A 00 2A 00 3F 00 22 00 3C 00 3E 00
	 7C 00 00 00) // size: 20
