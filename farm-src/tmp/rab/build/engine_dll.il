.assembly extern mscorlib
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly extern System.Windows.Forms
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
.assembly 'SfrEngine'
{
  .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::'.ctor'(int32) =  (01 00 08 00 00 00 00 00 ) // ........

  .custom instance void class [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::'.ctor'() =  (
		01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
		63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01       ) // ceptionThrows.

  .custom instance void class [mscorlib]System.Diagnostics.DebuggableAttribute::'.ctor'(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) =  (01 00 02 00 00 00 00 00 ) // ........

  .custom instance void class [mscorlib]System.Reflection.AssemblyTitleAttribute::'.ctor'(string) =  (
		01 00 21 EC 9A A9 EB 9F 89 20 EB A7 9E EC B6 A4   // ..!...... ......
		20 EB B3 80 ED 99 98 20 ED 94 84 EB A1 9C EA B7   //  ...... ........
		B8 EB 9E A8 00 00                               ) // ......

  .custom instance void class [mscorlib]System.Reflection.AssemblyProductAttribute::'.ctor'(string) =  (
		01 00 21 EC 9A A9 EB 9F 89 20 EB A7 9E EC B6 A4   // ..!...... ......
		20 EB B3 80 ED 99 98 20 ED 94 84 EB A1 9C EA B7   //  ...... ........
		B8 EB 9E A8 00 00                               ) // ......

  .custom instance void class [mscorlib]System.Reflection.AssemblyDescriptionAttribute::'.ctor'(string) =  (
		01 00 61 EC A0 84 EC 9E 90 EC 82 AC EB A3 8C EA   // ..a.............
		B4 80 20 EC 97 85 EB A1 9C EB 93 9C EC 9A A9 20   // .. ............ 
		EC 82 AC EC A7 84 C2 B7 50 44 46 20 EC 9A A9 EB   // ........PDF ....
		9F 89 20 EB A7 9E EC B6 94 EA B8 B0 20 28 EA B5   // .. ......... (..
		AD EC 82 AC ED 8E B8 EC B0 AC EC 9C 84 EC 9B 90   // ................
		ED 9A 8C 20 EC 82 AC EB A3 8C EC A1 B0 EC 82 AC   // ... ............
		EC 8B A4 29 00 00                               ) // ...)..

  .custom instance void class [mscorlib]System.Reflection.AssemblyFileVersionAttribute::'.ctor'(string) =  (01 00 07 31 2E 38 2E 30 2E 30 00 00 ) // ...1.8.0.0..

  .custom instance void class [mscorlib]System.Runtime.Versioning.TargetFrameworkAttribute::'.ctor'(string) =  (
		01 00 1A 2E 4E 45 54 46 72 61 6D 65 77 6F 72 6B   // ....NETFramework
		2C 56 65 72 73 69 6F 6E 3D 76 34 2E 38 01 00 54   // ,Version=v4.8..T
		0E 14 46 72 61 6D 65 77 6F 72 6B 44 69 73 70 6C   // ..FrameworkDispl
		61 79 4E 61 6D 65 12 2E 4E 45 54 20 46 72 61 6D   // ayName..NET Fram
		65 77 6F 72 6B 20 34 2E 38                      ) // ework 4.8

  .custom instance void class [mscorlib]System.Reflection.AssemblyCompanyAttribute::'.ctor'(string) =  (01 00 03 42 59 43 00 00 ) // ...BYC..

  .custom instance void class [mscorlib]System.Reflection.AssemblyCopyrightAttribute::'.ctor'(string) =  (
		01 00 0D EB A7 8C EB 93 A0 EC 9D B4 20 42 59 43   // ............ BYC
		00 00                                           ) // ..

  .permissionset reqmin = {[mscorlib]System.Security.Permissions.SecurityPermissionAttribute = {property bool 'SkipVerification' = bool(true)}}
  .hash algorithm 0x00008004
  .ver  1:8:0:0
}
.mresource public 'SizeFitResizer.mascot.png'
{
}
.module SfrEngine.dll // GUID = {DCC907C0-8F0E-449C-BE65-57BF5B00DA48}

.custom instance void class [mscorlib]System.Security.UnverifiableCodeAttribute::'.ctor'() =  (01 00 00 00 ) // ....

.custom instance void class System.Runtime.CompilerServices.RefSafetyRulesAttribute::'.ctor'(int32) =  (01 00 0B 00 00 00 00 00 ) // ........


.namespace Microsoft.CodeAnalysis
{
  .class public auto ansi sealed beforefieldinit EmbeddedAttribute
  	extends [mscorlib]System.Attribute
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class Microsoft.CodeAnalysis.EmbeddedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 1
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x2050
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [mscorlib]System.Attribute::'.ctor'()
	IL_0006:  ret 
    } // end of method EmbeddedAttribute::.ctor

  } // end of class Microsoft.CodeAnalysis.EmbeddedAttribute
}

.namespace System.Runtime.CompilerServices
{
  .class public auto ansi sealed beforefieldinit RefSafetyRulesAttribute
  	extends [mscorlib]System.Attribute
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class Microsoft.CodeAnalysis.EmbeddedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class [mscorlib]System.AttributeUsageAttribute::'.ctor'(valuetype [mscorlib]System.AttributeTargets) =  (
		01 00 02 00 00 00 02 00 54 02 0D 41 6C 6C 6F 77   // ........T..Allow
		4D 75 6C 74 69 70 6C 65 00 54 02 09 49 6E 68 65   // Multiple.T..Inhe
		72 69 74 65 64 00                               ) // rited.

    .field  public initonly  int32 Version

    // method line 2
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (int32 A_1)  cil managed 
    {
        // Method begins at RVA 0x2058
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [mscorlib]System.Attribute::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 System.Runtime.CompilerServices.RefSafetyRulesAttribute::Version
	IL_000d:  ret 
    } // end of method RefSafetyRulesAttribute::.ctor

  } // end of class System.Runtime.CompilerServices.RefSafetyRulesAttribute
}

.namespace SizeFitResizer
{
  .class public auto ansi abstract sealed beforefieldinit Theme
  	extends [mscorlib]System.Object
  {
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Bg
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Card
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color CardBorder
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Text
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color SubText
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Pink
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color PinkHover
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color PinkSoft
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Mint
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color MintText
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Lilac
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color LilacText
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Gray
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color GrayText
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Peach
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color RowAlt
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color HeadRow
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color OkCopy
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color OkQuality
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color OkDown
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Warn
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.Color Err
    .field  public static  class [System.Drawing]System.Drawing.Image mascot

    // method line 42
    .method public static hidebysig specialname 
           default class [System.Drawing]System.Drawing.Image get_Mascot ()  cil managed 
    {
        // Method begins at RVA 0x5338
	// Code size 88 (0x58)
	.maxstack 2
	.locals init (
		class [mscorlib]System.IO.Stream	V_0,
		class [System.Drawing]System.Drawing.Image	V_1)
	IL_0000:  ldsfld class [System.Drawing]System.Drawing.Image SizeFitResizer.Theme::mascot
	IL_0005:  brtrue.s IL_0052

	.try { // 2
	  IL_0007:  call class [mscorlib]System.Reflection.Assembly class [mscorlib]System.Reflection.Assembly::GetExecutingAssembly()
	  IL_000c:  ldstr "SizeFitResizer.mascot.png"
	  IL_0011:  callvirt instance class [mscorlib]System.IO.Stream class [mscorlib]System.Reflection.Assembly::GetManifestResourceStream(string)
	  IL_0016:  stloc.0 
	  .try { // 1
	    IL_0017:  ldloc.0 
	    IL_0018:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream)
	    IL_001d:  stloc.1 
	    .try { // 0
	      IL_001e:  ldloc.1 
	      IL_001f:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(class [System.Drawing]System.Drawing.Image)
	      IL_0024:  stsfld class [System.Drawing]System.Drawing.Image SizeFitResizer.Theme::mascot
	      IL_0029:  leave.s IL_0035

	    } // end .try 0
	    finally  { // 0
	      IL_002b:  ldloc.1 
	      IL_002c:  brfalse.s IL_0034

	      IL_002e:  ldloc.1 
	      IL_002f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0034:  endfinally 
	    } // end handler 0
	    IL_0035:  leave.s IL_0041

	  } // end .try 1
	  finally  { // 1
	    IL_0037:  ldloc.0 
	    IL_0038:  brfalse.s IL_0040

	    IL_003a:  ldloc.0 
	    IL_003b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0040:  endfinally 
	  } // end handler 1
	  IL_0041:  leave.s IL_0052

	} // end .try 2
	catch class [mscorlib]System.Object { // 2
	  IL_0043:  pop 
	  IL_0044:  ldc.i4.1 
	  IL_0045:  ldc.i4.1 
	  IL_0046:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32)
	  IL_004b:  stsfld class [System.Drawing]System.Drawing.Image SizeFitResizer.Theme::mascot
	  IL_0050:  leave.s IL_0052

	} // end handler 2
	IL_0052:  ldsfld class [System.Drawing]System.Drawing.Image SizeFitResizer.Theme::mascot
	IL_0057:  ret 
    } // end of method Theme::get_Mascot

    // method line 43
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath Round (valuetype [System.Drawing]System.Drawing.RectangleF r, float32 rad)  cil managed 
    {
        // Method begins at RVA 0x53c4
	// Code size 199 (0xc7)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_0,
		float32	V_1)
	IL_0000:  newobj instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.1 
	IL_0007:  ldc.r4 2.
	IL_000c:  mul 
	IL_000d:  ldarga.s 0
	IL_000f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0014:  ldarga.s 0
	IL_0016:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_001b:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0020:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0025:  stloc.1 
	IL_0026:  ldloc.1 
	IL_0027:  ldc.r4 1.
	IL_002c:  bgt.un.s IL_0037

	IL_002e:  ldloc.0 
	IL_002f:  ldarg.0 
	IL_0030:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddRectangle(valuetype [System.Drawing]System.Drawing.RectangleF)
	IL_0035:  ldloc.0 
	IL_0036:  ret 
	IL_0037:  ldloc.0 
	IL_0038:  ldarga.s 0
	IL_003a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_003f:  ldarga.s 0
	IL_0041:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0046:  ldloc.1 
	IL_0047:  ldloc.1 
	IL_0048:  ldc.r4 180.
	IL_004d:  ldc.r4 90.
	IL_0052:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_0057:  ldloc.0 
	IL_0058:  ldarga.s 0
	IL_005a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_005f:  ldloc.1 
	IL_0060:  sub 
	IL_0061:  ldarga.s 0
	IL_0063:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0068:  ldloc.1 
	IL_0069:  ldloc.1 
	IL_006a:  ldc.r4 270.
	IL_006f:  ldc.r4 90.
	IL_0074:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_0079:  ldloc.0 
	IL_007a:  ldarga.s 0
	IL_007c:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_0081:  ldloc.1 
	IL_0082:  sub 
	IL_0083:  ldarga.s 0
	IL_0085:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_008a:  ldloc.1 
	IL_008b:  sub 
	IL_008c:  ldloc.1 
	IL_008d:  ldloc.1 
	IL_008e:  ldc.r4 0.
	IL_0093:  ldc.r4 90.
	IL_0098:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_009d:  ldloc.0 
	IL_009e:  ldarga.s 0
	IL_00a0:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_00a5:  ldarga.s 0
	IL_00a7:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Bottom()
	IL_00ac:  ldloc.1 
	IL_00ad:  sub 
	IL_00ae:  ldloc.1 
	IL_00af:  ldloc.1 
	IL_00b0:  ldc.r4 90.
	IL_00b5:  ldc.r4 90.
	IL_00ba:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddArc(float32, float32, float32, float32, float32, float32)
	IL_00bf:  ldloc.0 
	IL_00c0:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::CloseFigure()
	IL_00c5:  ldloc.0 
	IL_00c6:  ret 
    } // end of method Theme::Round

    // method line 44
    .method public static hidebysig 
           default void Smooth (class [System.Drawing]System.Drawing.Graphics g)  cil managed 
    {
        // Method begins at RVA 0x5497
	// Code size 22 (0x16)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.4 
	IL_0002:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.2 
	IL_0009:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_PixelOffsetMode(valuetype [System.Drawing]System.Drawing.Drawing2D.PixelOffsetMode)
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4.7 
	IL_0010:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	IL_0015:  ret 
    } // end of method Theme::Smooth

    // method line 45
    .method public static hidebysig 
           default float32 Dpi (class [System.Windows.Forms]System.Windows.Forms.Control c)  cil managed 
    {
        // Method begins at RVA 0x54b0
	// Code size 43 (0x2b)
	.maxstack 2
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		float32	V_1)
	.try { // 1
	  IL_0000:  ldarg.0 
	  IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.Control::CreateGraphics()
	  IL_0006:  stloc.0 
	  .try { // 0
	    IL_0007:  ldloc.0 
	    IL_0008:  callvirt instance float32 class [System.Drawing]System.Drawing.Graphics::get_DpiX()
	    IL_000d:  ldc.r4 96.
	    IL_0012:  div 
	    IL_0013:  stloc.1 
	    IL_0014:  leave.s IL_0029

	  } // end .try 0
	  finally  { // 0
	    IL_0016:  ldloc.0 
	    IL_0017:  brfalse.s IL_001f

	    IL_0019:  ldloc.0 
	    IL_001a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_001f:  endfinally 
	  } // end handler 0
	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0020:  pop 
	  IL_0021:  ldc.r4 1.
	  IL_0026:  stloc.1 
	  IL_0027:  leave.s IL_0029

	} // end handler 1
	IL_0029:  ldloc.1 
	IL_002a:  ret 
    } // end of method Theme::Dpi

    // method line 46
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.Color Mix (valuetype [System.Drawing]System.Drawing.Color a, valuetype [System.Drawing]System.Drawing.Color b, float32 t)  cil managed 
    {
        // Method begins at RVA 0x5504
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
    } // end of method Theme::Mix

    // method line 47
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x556c
	// Code size 464 (0x1d0)
	.maxstack 3
	IL_0000:  ldc.i4 250
	IL_0005:  ldc.i4 247
	IL_000a:  ldc.i4 242
	IL_000f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0014:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Bg
	IL_0019:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_001e:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Card
	IL_0023:  ldc.i4 234
	IL_0028:  ldc.i4 226
	IL_002d:  ldc.i4 217
	IL_0032:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0037:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::CardBorder
	IL_003c:  ldc.i4.s 0x3a
	IL_003e:  ldc.i4.s 0x34
	IL_0040:  ldc.i4.s 0x34
	IL_0042:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0047:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Text
	IL_004c:  ldc.i4 140
	IL_0051:  ldc.i4 130
	IL_0056:  ldc.i4.s 0x7c
	IL_0058:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_005d:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	IL_0062:  ldc.i4 196
	IL_0067:  ldc.i4 132
	IL_006c:  ldc.i4 141
	IL_0071:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0076:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Pink
	IL_007b:  ldc.i4 180
	IL_0080:  ldc.i4.s 0x72
	IL_0082:  ldc.i4.s 0x7c
	IL_0084:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0089:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::PinkHover
	IL_008e:  ldc.i4 246
	IL_0093:  ldc.i4 236
	IL_0098:  ldc.i4 234
	IL_009d:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00a2:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::PinkSoft
	IL_00a7:  ldc.i4 226
	IL_00ac:  ldc.i4 234
	IL_00b1:  ldc.i4 226
	IL_00b6:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00bb:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Mint
	IL_00c0:  ldc.i4.s 0x46
	IL_00c2:  ldc.i4.s 0x60
	IL_00c4:  ldc.i4.s 0x4e
	IL_00c6:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00cb:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::MintText
	IL_00d0:  ldc.i4 236
	IL_00d5:  ldc.i4 231
	IL_00da:  ldc.i4 225
	IL_00df:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00e4:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Lilac
	IL_00e9:  ldc.i4.s 0x60
	IL_00eb:  ldc.i4.s 0x56
	IL_00ed:  ldc.i4.s 0x50
	IL_00ef:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00f4:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::LilacText
	IL_00f9:  ldc.i4 240
	IL_00fe:  ldc.i4 236
	IL_0103:  ldc.i4 231
	IL_0108:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_010d:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Gray
	IL_0112:  ldc.i4.s 0x78
	IL_0114:  ldc.i4.s 0x6e
	IL_0116:  ldc.i4.s 0x68
	IL_0118:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_011d:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::GrayText
	IL_0122:  ldc.i4 214
	IL_0127:  ldc.i4 163
	IL_012c:  ldc.i4 169
	IL_0131:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0136:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Peach
	IL_013b:  ldc.i4 251
	IL_0140:  ldc.i4 249
	IL_0145:  ldc.i4 246
	IL_014a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_014f:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::RowAlt
	IL_0154:  ldc.i4 244
	IL_0159:  ldc.i4 239
	IL_015e:  ldc.i4 233
	IL_0163:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0168:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::HeadRow
	IL_016d:  ldc.i4 150
	IL_0172:  ldc.i4 140
	IL_0177:  ldc.i4 134
	IL_017c:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0181:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::OkCopy
	IL_0186:  ldc.i4.s 0x40
	IL_0188:  ldc.i4.s 0x7a
	IL_018a:  ldc.i4.s 0x5a
	IL_018c:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0191:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::OkQuality
	IL_0196:  ldc.i4.s 0x48
	IL_0198:  ldc.i4.s 0x62
	IL_019a:  ldc.i4 150
	IL_019f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_01a4:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::OkDown
	IL_01a9:  ldc.i4 196
	IL_01ae:  ldc.i4.s 0x74
	IL_01b0:  ldc.i4.s 0x28
	IL_01b2:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_01b7:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Warn
	IL_01bc:  ldc.i4 190
	IL_01c1:  ldc.i4.s 0x40
	IL_01c3:  ldc.i4.s 0x48
	IL_01c5:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_01ca:  stsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Err
	IL_01cf:  ret 
    } // end of method Theme::.cctor

	.property class [System.Drawing]System.Drawing.Image Mascot ()
	{
		.get default class [System.Drawing]System.Drawing.Image SizeFitResizer.Theme::get_Mascot () 
	}
  } // end of class SizeFitResizer.Theme
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed beforefieldinit RoundButton
  	extends [System.Windows.Forms]System.Windows.Forms.Button
  {
    .field  public  valuetype [System.Drawing]System.Drawing.Color Fill
    .field  public  valuetype [System.Drawing]System.Drawing.Color FillHover
    .field  public  valuetype [System.Drawing]System.Drawing.Color Fore
    .field  public  bool hover
    .field  public  bool down

    // method line 48
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5748
	// Code size 99 (0x63)
	.maxstack 5
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Mint
	IL_0006:  stfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fill
	IL_000b:  ldarg.0 
	IL_000c:  ldsfld valuetype [System.Drawing]System.Drawing.Color [System.Drawing]System.Drawing.Color::Empty
	IL_0011:  stfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::FillHover
	IL_0016:  ldarg.0 
	IL_0017:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::MintText
	IL_001c:  stfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fore
	IL_0021:  ldarg.0 
	IL_0022:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::'.ctor'()
	IL_0027:  ldarg.0 
	IL_0028:  ldc.i4 141330
	IL_002d:  ldc.i4.1 
	IL_002e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_0033:  ldarg.0 
	IL_0034:  ldc.i4.0 
	IL_0035:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::set_FlatStyle(valuetype [System.Windows.Forms]System.Windows.Forms.FlatStyle)
	IL_003a:  ldarg.0 
	IL_003b:  call instance class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance class [System.Windows.Forms]System.Windows.Forms.ButtonBase::get_FlatAppearance()
	IL_0040:  ldc.i4.0 
	IL_0041:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.FlatButtonAppearance::set_BorderSize(int32)
	IL_0046:  ldarg.0 
	IL_0047:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Hand()
	IL_004c:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_0051:  ldarg.0 
	IL_0052:  ldc.i4.s 0x0a
	IL_0054:  ldc.i4.0 
	IL_0055:  ldc.i4.s 0x0a
	IL_0057:  ldc.i4.0 
	IL_0058:  newobj instance void valuetype [System.Windows.Forms]System.Windows.Forms.Padding::'.ctor'(int32, int32, int32, int32)
	IL_005d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Padding(valuetype [System.Windows.Forms]System.Windows.Forms.Padding)
	IL_0062:  ret 
    } // end of method RoundButton::.ctor

    // method line 49
    .method public hidebysig 
           instance default class SizeFitResizer.RoundButton Style (valuetype [System.Drawing]System.Drawing.Color fill, valuetype [System.Drawing]System.Drawing.Color fore, [opt] valuetype [System.Drawing]System.Drawing.Color hover)  cil managed 
    {
	.param [3] = nullref
        // Method begins at RVA 0x57b7
	// Code size 23 (0x17)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fill
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.2 
	IL_0009:  stfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fore
	IL_000e:  ldarg.0 
	IL_000f:  ldarg.3 
	IL_0010:  stfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::FillHover
	IL_0015:  ldarg.0 
	IL_0016:  ret 
    } // end of method RoundButton::Style

    // method line 50
    .method public virtual hidebysig 
           instance default void OnMouseEnter (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x57cf
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  stfld bool SizeFitResizer.RoundButton::hover
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::OnMouseEnter(class [mscorlib]System.EventArgs)
	IL_0014:  ret 
    } // end of method RoundButton::OnMouseEnter

    // method line 51
    .method public virtual hidebysig 
           instance default void OnMouseLeave (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x57e5
	// Code size 28 (0x1c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  stfld bool SizeFitResizer.RoundButton::hover
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.0 
	IL_0009:  stfld bool SizeFitResizer.RoundButton::down
	IL_000e:  ldarg.0 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.1 
	IL_0016:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::OnMouseLeave(class [mscorlib]System.EventArgs)
	IL_001b:  ret 
    } // end of method RoundButton::OnMouseLeave

    // method line 52
    .method public virtual hidebysig 
           instance default void OnMouseDown (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5802
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  stfld bool SizeFitResizer.RoundButton::down
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::OnMouseDown(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0014:  ret 
    } // end of method RoundButton::OnMouseDown

    // method line 53
    .method public virtual hidebysig 
           instance default void OnMouseUp (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5818
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  stfld bool SizeFitResizer.RoundButton::down
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.1 
	IL_000f:  call instance void class [System.Windows.Forms]System.Windows.Forms.Button::OnMouseUp(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0014:  ret 
    } // end of method RoundButton::OnMouseUp

    // method line 54
    .method public virtual hidebysig 
           instance default void OnEnabledChanged (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x582e
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::OnEnabledChanged(class [mscorlib]System.EventArgs)
	IL_000d:  ret 
    } // end of method RoundButton::OnEnabledChanged

    // method line 55
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5840
	// Code size 552 (0x228)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		valuetype [System.Drawing]System.Drawing.Color	V_1,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_2,
		float32	V_3,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_4,
		class [System.Drawing]System.Drawing.SolidBrush	V_5,
		class [System.Drawing]System.Drawing.Pen	V_6,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_7,
		class [System.Drawing]System.Drawing.Pen	V_8)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000e:  dup 
	IL_000f:  brtrue.s IL_0019

	IL_0011:  pop 
	IL_0012:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Bg
	IL_0017:  br.s IL_001e

	IL_0019:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0023:  ldloc.0 
	IL_0024:  call void class SizeFitResizer.Theme::Smooth(class [System.Drawing]System.Drawing.Graphics)
	IL_0029:  ldarg.0 
	IL_002a:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fill
	IL_002f:  stloc.1 
	IL_0030:  ldarg.0 
	IL_0031:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Enabled()
	IL_0036:  brtrue.s IL_005f

	IL_0038:  ldarg.0 
	IL_0039:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fill
	IL_003e:  ldc.i4 240
	IL_0043:  ldc.i4 237
	IL_0048:  ldc.i4 233
	IL_004d:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_0052:  ldc.r4 0.69999998807907104
	IL_0057:  call valuetype [System.Drawing]System.Drawing.Color class SizeFitResizer.Theme::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_005c:  stloc.1 
	IL_005d:  br.s IL_00c7

	IL_005f:  ldarg.0 
	IL_0060:  ldfld bool SizeFitResizer.RoundButton::down
	IL_0065:  brfalse.s IL_0094

	IL_0067:  ldarg.0 
	IL_0068:  ldflda valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::FillHover
	IL_006d:  call instance bool valuetype [System.Drawing]System.Drawing.Color::get_IsEmpty()
	IL_0072:  brtrue.s IL_007c

	IL_0074:  ldarg.0 
	IL_0075:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::FillHover
	IL_007a:  br.s IL_0082

	IL_007c:  ldarg.0 
	IL_007d:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fill
	IL_0082:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Black()
	IL_0087:  ldc.r4 0.059999998658895493
	IL_008c:  call valuetype [System.Drawing]System.Drawing.Color class SizeFitResizer.Theme::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0091:  stloc.1 
	IL_0092:  br.s IL_00c7

	IL_0094:  ldarg.0 
	IL_0095:  ldfld bool SizeFitResizer.RoundButton::hover
	IL_009a:  brfalse.s IL_00c7

	IL_009c:  ldarg.0 
	IL_009d:  ldflda valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::FillHover
	IL_00a2:  call instance bool valuetype [System.Drawing]System.Drawing.Color::get_IsEmpty()
	IL_00a7:  brtrue.s IL_00b1

	IL_00a9:  ldarg.0 
	IL_00aa:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::FillHover
	IL_00af:  br.s IL_00c6

	IL_00b1:  ldarg.0 
	IL_00b2:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fill
	IL_00b7:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Black()
	IL_00bc:  ldc.r4 0.039999999105930328
	IL_00c1:  call valuetype [System.Drawing]System.Drawing.Color class SizeFitResizer.Theme::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00c6:  stloc.1 
	IL_00c7:  ldloca.s 2
	IL_00c9:  ldc.r4 0.5
	IL_00ce:  ldc.r4 0.5
	IL_00d3:  ldarg.0 
	IL_00d4:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_00d9:  ldc.i4.2 
	IL_00da:  sub 
	IL_00db:  conv.r4 
	IL_00dc:  ldarg.0 
	IL_00dd:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00e2:  ldc.i4.2 
	IL_00e3:  sub 
	IL_00e4:  conv.r4 
	IL_00e5:  call instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00ea:  ldc.r4 8.
	IL_00ef:  ldarg.0 
	IL_00f0:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00f5:  conv.r4 
	IL_00f6:  ldc.r4 2.
	IL_00fb:  div 
	IL_00fc:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0101:  stloc.3 
	IL_0102:  ldloc.2 
	IL_0103:  ldloc.3 
	IL_0104:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0109:  stloc.s 4
	.try { // 2
	  IL_010b:  ldloc.1 
	  IL_010c:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0111:  stloc.s 5
	  .try { // 0
	    IL_0113:  ldloc.0 
	    IL_0114:  ldloc.s 5
	    IL_0116:  ldloc.s 4
	    IL_0118:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_011d:  leave.s IL_012b

	  } // end .try 0
	  finally  { // 0
	    IL_011f:  ldloc.s 5
	    IL_0121:  brfalse.s IL_012a

	    IL_0123:  ldloc.s 5
	    IL_0125:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_012a:  endfinally 
	  } // end handler 0
	  IL_012b:  ldloc.1 
	  IL_012c:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Black()
	  IL_0131:  ldc.r4 0.070000000298023224
	  IL_0136:  call valuetype [System.Drawing]System.Drawing.Color class SizeFitResizer.Theme::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_013b:  ldc.r4 1.
	  IL_0140:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_0145:  stloc.s 6
	  .try { // 1
	    IL_0147:  ldloc.0 
	    IL_0148:  ldloc.s 6
	    IL_014a:  ldloc.s 4
	    IL_014c:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_0151:  leave.s IL_016b

	  } // end .try 1
	  finally  { // 1
	    IL_0153:  ldloc.s 6
	    IL_0155:  brfalse.s IL_015e

	    IL_0157:  ldloc.s 6
	    IL_0159:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_015e:  endfinally 
	  } // end handler 1
	} // end .try 2
	finally  { // 2
	  IL_015f:  ldloc.s 4
	  IL_0161:  brfalse.s IL_016a

	  IL_0163:  ldloc.s 4
	  IL_0165:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_016a:  endfinally 
	} // end handler 2
	IL_016b:  ldloc.0 
	IL_016c:  ldarg.0 
	IL_016d:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	IL_0172:  ldarg.0 
	IL_0173:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0178:  ldloc.2 
	IL_0179:  call valuetype [System.Drawing]System.Drawing.Rectangle valuetype [System.Drawing]System.Drawing.Rectangle::Round(valuetype [System.Drawing]System.Drawing.RectangleF)
	IL_017e:  ldarg.0 
	IL_017f:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Enabled()
	IL_0184:  brtrue.s IL_019c

	IL_0186:  ldc.i4 180
	IL_018b:  ldc.i4 172
	IL_0190:  ldc.i4 166
	IL_0195:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_019a:  br.s IL_01a2

	IL_019c:  ldarg.0 
	IL_019d:  ldfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.RoundButton::Fore
	IL_01a2:  ldc.i4.s 0x25
	IL_01a4:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_01a9:  ldarg.0 
	IL_01aa:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_Focused()
	IL_01af:  brfalse.s IL_0227

	IL_01b1:  ldarg.0 
	IL_01b2:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.Control::get_ShowFocusCues()
	IL_01b7:  brfalse.s IL_0227

	IL_01b9:  ldc.r4 3.
	IL_01be:  ldc.r4 3.
	IL_01c3:  ldarg.0 
	IL_01c4:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_01c9:  ldc.i4.7 
	IL_01ca:  sub 
	IL_01cb:  conv.r4 
	IL_01cc:  ldarg.0 
	IL_01cd:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_01d2:  ldc.i4.7 
	IL_01d3:  sub 
	IL_01d4:  conv.r4 
	IL_01d5:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_01da:  ldloc.3 
	IL_01db:  ldc.r4 2.
	IL_01e0:  sub 
	IL_01e1:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_01e6:  stloc.s 7
	.try { // 4
	  IL_01e8:  ldc.i4 140
	  IL_01ed:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	  IL_01f2:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, valuetype [System.Drawing]System.Drawing.Color)
	  IL_01f7:  ldc.r4 1.2000000476837158
	  IL_01fc:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_0201:  stloc.s 8
	  .try { // 3
	    IL_0203:  ldloc.0 
	    IL_0204:  ldloc.s 8
	    IL_0206:  ldloc.s 7
	    IL_0208:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_020d:  leave.s IL_0227

	  } // end .try 3
	  finally  { // 3
	    IL_020f:  ldloc.s 8
	    IL_0211:  brfalse.s IL_021a

	    IL_0213:  ldloc.s 8
	    IL_0215:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_021a:  endfinally 
	  } // end handler 3
	} // end .try 4
	finally  { // 4
	  IL_021b:  ldloc.s 7
	  IL_021d:  brfalse.s IL_0226

	  IL_021f:  ldloc.s 7
	  IL_0221:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0226:  endfinally 
	} // end handler 4
	IL_0227:  ret 
    } // end of method RoundButton::OnPaint

  } // end of class SizeFitResizer.RoundButton
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed beforefieldinit Card
  	extends [System.Windows.Forms]System.Windows.Forms.Panel
  {
    .field  public  string Title
    .field  public  string Note
    .field  public  int32 Radius

    // method line 56
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5ab4
	// Code size 38 (0x26)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.s 0x0a
	IL_0003:  stfld int32 SizeFitResizer.Card::Radius
	IL_0008:  ldarg.0 
	IL_0009:  call instance void class [System.Windows.Forms]System.Windows.Forms.Panel::'.ctor'()
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4 139282
	IL_0014:  ldc.i4.1 
	IL_0015:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_001a:  ldarg.0 
	IL_001b:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Card
	IL_0020:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_0025:  ret 
    } // end of method Card::.ctor

    // method line 57
    .method public hidebysig specialname 
           instance default int32 get_TitleHeight ()  cil managed 
    {
        // Method begins at RVA 0x5adb
	// Code size 30 (0x1e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SizeFitResizer.Card::Title
	IL_0006:  call bool string::IsNullOrEmpty(string)
	IL_000b:  brtrue.s IL_001c

	IL_000d:  ldarg.0 
	IL_000e:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0013:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	IL_0018:  ldc.i4.s 0x0a
	IL_001a:  add 
	IL_001b:  ret 
	IL_001c:  ldc.i4.0 
	IL_001d:  ret 
    } // end of method Card::get_TitleHeight

    // method line 58
    .method public virtual hidebysig 
           instance default void OnPaintBackground (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5afa
	// Code size 1 (0x1)
	.maxstack 8
	IL_0000:  ret 
    } // end of method Card::OnPaintBackground

    // method line 59
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5afc
	// Code size 423 (0x1a7)
	.maxstack 5
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_1,
		class [System.Drawing]System.Drawing.SolidBrush	V_2,
		class [System.Drawing]System.Drawing.Pen	V_3,
		float32	V_4,
		class [System.Drawing]System.Drawing.SolidBrush	V_5,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_6,
		class [System.Drawing]System.Drawing.Font	V_7,
		int32	V_8,
		int32	V_9,
		valuetype [System.Drawing]System.Drawing.Size	V_10)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000e:  dup 
	IL_000f:  brtrue.s IL_0019

	IL_0011:  pop 
	IL_0012:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Bg
	IL_0017:  br.s IL_001e

	IL_0019:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0023:  ldloc.0 
	IL_0024:  call void class SizeFitResizer.Theme::Smooth(class [System.Drawing]System.Drawing.Graphics)
	IL_0029:  ldc.r4 0.5
	IL_002e:  ldc.r4 0.5
	IL_0033:  ldarg.0 
	IL_0034:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0039:  ldc.i4.2 
	IL_003a:  sub 
	IL_003b:  conv.r4 
	IL_003c:  ldarg.0 
	IL_003d:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0042:  ldc.i4.2 
	IL_0043:  sub 
	IL_0044:  conv.r4 
	IL_0045:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_004a:  ldarg.0 
	IL_004b:  ldfld int32 SizeFitResizer.Card::Radius
	IL_0050:  conv.r4 
	IL_0051:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0056:  stloc.1 
	.try { // 2
	  IL_0057:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Card
	  IL_005c:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0061:  stloc.2 
	  .try { // 0
	    IL_0062:  ldloc.0 
	    IL_0063:  ldloc.2 
	    IL_0064:  ldloc.1 
	    IL_0065:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_006a:  leave.s IL_0076

	  } // end .try 0
	  finally  { // 0
	    IL_006c:  ldloc.2 
	    IL_006d:  brfalse.s IL_0075

	    IL_006f:  ldloc.2 
	    IL_0070:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0075:  endfinally 
	  } // end handler 0
	  IL_0076:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::CardBorder
	  IL_007b:  ldc.r4 1.2000000476837158
	  IL_0080:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_0085:  stloc.3 
	  .try { // 1
	    IL_0086:  ldloc.0 
	    IL_0087:  ldloc.3 
	    IL_0088:  ldloc.1 
	    IL_0089:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_008e:  leave.s IL_00a4

	  } // end .try 1
	  finally  { // 1
	    IL_0090:  ldloc.3 
	    IL_0091:  brfalse.s IL_0099

	    IL_0093:  ldloc.3 
	    IL_0094:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0099:  endfinally 
	  } // end handler 1
	} // end .try 2
	finally  { // 2
	  IL_009a:  ldloc.1 
	  IL_009b:  brfalse.s IL_00a3

	  IL_009d:  ldloc.1 
	  IL_009e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00a3:  endfinally 
	} // end handler 2
	IL_00a4:  ldarg.0 
	IL_00a5:  ldfld string SizeFitResizer.Card::Title
	IL_00aa:  call bool string::IsNullOrEmpty(string)
	IL_00af:  brtrue IL_01a6

	IL_00b4:  ldc.r4 4.
	IL_00b9:  stloc.s 4
	IL_00bb:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Pink
	IL_00c0:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_00c5:  stloc.s 5
	.try { // 4
	  IL_00c7:  ldc.r4 14.
	  IL_00cc:  ldc.r4 11.
	  IL_00d1:  ldc.r4 3.5
	  IL_00d6:  ldarg.0 
	  IL_00d7:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_00dc:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_00e1:  ldc.i4.2 
	  IL_00e2:  sub 
	  IL_00e3:  conv.r4 
	  IL_00e4:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	  IL_00e9:  ldc.r4 1.7000000476837158
	  IL_00ee:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	  IL_00f3:  stloc.s 6
	  .try { // 3
	    IL_00f5:  ldloc.0 
	    IL_00f6:  ldloc.s 5
	    IL_00f8:  ldloc.s 6
	    IL_00fa:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_00ff:  leave.s IL_0119

	  } // end .try 3
	  finally  { // 3
	    IL_0101:  ldloc.s 6
	    IL_0103:  brfalse.s IL_010c

	    IL_0105:  ldloc.s 6
	    IL_0107:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_010c:  endfinally 
	  } // end handler 3
	} // end .try 4
	finally  { // 4
	  IL_010d:  ldloc.s 5
	  IL_010f:  brfalse.s IL_0118

	  IL_0111:  ldloc.s 5
	  IL_0113:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0118:  endfinally 
	} // end handler 4
	IL_0119:  ldarg.0 
	IL_011a:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_011f:  ldc.i4.1 
	IL_0120:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0125:  stloc.s 7
	.try { // 5
	  IL_0127:  ldc.i4.s 0x0e
	  IL_0129:  ldloc.s 4
	  IL_012b:  conv.i4 
	  IL_012c:  add 
	  IL_012d:  ldc.i4.6 
	  IL_012e:  add 
	  IL_012f:  stloc.s 8
	  IL_0131:  ldloc.0 
	  IL_0132:  ldarg.0 
	  IL_0133:  ldfld string SizeFitResizer.Card::Title
	  IL_0138:  ldloc.s 7
	  IL_013a:  ldloc.s 8
	  IL_013c:  ldc.i4.s 0x09
	  IL_013e:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0143:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Text
	  IL_0148:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_014d:  ldarg.0 
	  IL_014e:  ldfld string SizeFitResizer.Card::Note
	  IL_0153:  call bool string::IsNullOrEmpty(string)
	  IL_0158:  brtrue.s IL_0198

	  IL_015a:  ldloc.0 
	  IL_015b:  ldarg.0 
	  IL_015c:  ldfld string SizeFitResizer.Card::Title
	  IL_0161:  ldloc.s 7
	  IL_0163:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font)
	  IL_0168:  stloc.s 10
	  IL_016a:  ldloca.s 10
	  IL_016c:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_0171:  stloc.s 9
	  IL_0173:  ldloc.0 
	  IL_0174:  ldarg.0 
	  IL_0175:  ldfld string SizeFitResizer.Card::Note
	  IL_017a:  ldarg.0 
	  IL_017b:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_0180:  ldloc.s 8
	  IL_0182:  ldloc.s 9
	  IL_0184:  add 
	  IL_0185:  ldc.i4.8 
	  IL_0186:  add 
	  IL_0187:  ldc.i4.s 0x09
	  IL_0189:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_018e:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	  IL_0193:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_0198:  leave.s IL_01a6

	} // end .try 5
	finally  { // 5
	  IL_019a:  ldloc.s 7
	  IL_019c:  brfalse.s IL_01a5

	  IL_019e:  ldloc.s 7
	  IL_01a0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01a5:  endfinally 
	} // end handler 5
	IL_01a6:  ret 
    } // end of method Card::OnPaint

	.property instance int32 TitleHeight ()
	{
		.get instance default int32 SizeFitResizer.Card::get_TitleHeight () 
	}
  } // end of class SizeFitResizer.Card
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed beforefieldinit CuteProgress
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  public  int32 'value'
    .field  public  int32 max

    // method line 60
    .method public hidebysig specialname 
           instance default int32 get_Value ()  cil managed 
    {
        // Method begins at RVA 0x5cfc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SizeFitResizer.CuteProgress::'value'
	IL_0006:  ret 
    } // end of method CuteProgress::get_Value

    // method line 61
    .method public hidebysig specialname 
           instance default void set_Value (int32 'value')  cil managed 
    {
        // Method begins at RVA 0x5d04
	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  ldarg.1 
	IL_0003:  ldarg.0 
	IL_0004:  ldfld int32 SizeFitResizer.CuteProgress::max
	IL_0009:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_000e:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0013:  stfld int32 SizeFitResizer.CuteProgress::'value'
	IL_0018:  ldarg.0 
	IL_0019:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_001e:  ret 
    } // end of method CuteProgress::set_Value

    // method line 62
    .method public hidebysig specialname 
           instance default int32 get_Maximum ()  cil managed 
    {
        // Method begins at RVA 0x5d24
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SizeFitResizer.CuteProgress::max
	IL_0006:  ret 
    } // end of method CuteProgress::get_Maximum

    // method line 63
    .method public hidebysig specialname 
           instance default void set_Maximum (int32 'value')  cil managed 
    {
        // Method begins at RVA 0x5d2c
	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  ldarg.1 
	IL_0003:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0008:  stfld int32 SizeFitResizer.CuteProgress::max
	IL_000d:  ldarg.0 
	IL_000e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0013:  ret 
    } // end of method CuteProgress::set_Maximum

    // method line 64
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5d41
	// Code size 27 (0x1b)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.s 0x64
	IL_0003:  stfld int32 SizeFitResizer.CuteProgress::max
	IL_0008:  ldarg.0 
	IL_0009:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4 139282
	IL_0014:  ldc.i4.1 
	IL_0015:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_001a:  ret 
    } // end of method CuteProgress::.ctor

    // method line 65
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5d60
	// Code size 402 (0x192)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		string	V_1,
		int32	V_2,
		float32	V_3,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_4,
		float32	V_5,
		int32	V_6,
		valuetype [System.Drawing]System.Drawing.Size	V_7,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_8,
		class [System.Drawing]System.Drawing.SolidBrush	V_9,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_10,
		class [System.Drawing]System.Drawing.SolidBrush	V_11)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000e:  dup 
	IL_000f:  brtrue.s IL_0019

	IL_0011:  pop 
	IL_0012:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Bg
	IL_0017:  br.s IL_001e

	IL_0019:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0023:  ldloc.0 
	IL_0024:  call void class SizeFitResizer.Theme::Smooth(class [System.Drawing]System.Drawing.Graphics)
	IL_0029:  ldarg.0 
	IL_002a:  ldfld int32 SizeFitResizer.CuteProgress::'value'
	IL_002f:  ldc.i4.0 
	IL_0030:  bgt.s IL_0039

	IL_0032:  ldstr ""
	IL_0037:  br.s IL_005c

	IL_0039:  ldc.i4.s 0x64
	IL_003b:  ldarg.0 
	IL_003c:  ldfld int32 SizeFitResizer.CuteProgress::'value'
	IL_0041:  mul 
	IL_0042:  ldarg.0 
	IL_0043:  ldfld int32 SizeFitResizer.CuteProgress::max
	IL_0048:  div 
	IL_0049:  stloc.s 6
	IL_004b:  ldloca.s 6
	IL_004d:  call instance string int32::ToString()
	IL_0052:  ldstr "%"
	IL_0057:  call string string::Concat(string, string)
	IL_005c:  stloc.1 
	IL_005d:  ldstr "100%"
	IL_0062:  ldarg.0 
	IL_0063:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0068:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(string, class [System.Drawing]System.Drawing.Font)
	IL_006d:  stloc.s 7
	IL_006f:  ldloca.s 7
	IL_0071:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_0076:  ldc.i4.8 
	IL_0077:  add 
	IL_0078:  stloc.2 
	IL_0079:  ldc.r4 8.
	IL_007e:  stloc.3 
	IL_007f:  ldloca.s 4
	IL_0081:  ldc.r4 1.
	IL_0086:  ldarg.0 
	IL_0087:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_008c:  conv.r4 
	IL_008d:  ldloc.3 
	IL_008e:  sub 
	IL_008f:  ldc.r4 2.
	IL_0094:  div 
	IL_0095:  ldarg.0 
	IL_0096:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_009b:  ldloc.2 
	IL_009c:  sub 
	IL_009d:  ldc.i4.3 
	IL_009e:  sub 
	IL_009f:  conv.r4 
	IL_00a0:  ldloc.3 
	IL_00a1:  call instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00a6:  ldloc.s 4
	IL_00a8:  ldloc.3 
	IL_00a9:  ldc.r4 2.
	IL_00ae:  div 
	IL_00af:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_00b4:  stloc.s 8
	.try { // 1
	  IL_00b6:  ldc.i4 236
	  IL_00bb:  ldc.i4 229
	  IL_00c0:  ldc.i4 222
	  IL_00c5:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	  IL_00ca:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_00cf:  stloc.s 9
	  .try { // 0
	    IL_00d1:  ldloc.0 
	    IL_00d2:  ldloc.s 9
	    IL_00d4:  ldloc.s 8
	    IL_00d6:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_00db:  leave.s IL_00f5

	  } // end .try 0
	  finally  { // 0
	    IL_00dd:  ldloc.s 9
	    IL_00df:  brfalse.s IL_00e8

	    IL_00e1:  ldloc.s 9
	    IL_00e3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00e8:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_00e9:  ldloc.s 8
	  IL_00eb:  brfalse.s IL_00f4

	  IL_00ed:  ldloc.s 8
	  IL_00ef:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00f4:  endfinally 
	} // end handler 1
	IL_00f5:  ldloca.s 4
	IL_00f7:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_00fc:  ldarg.0 
	IL_00fd:  ldfld int32 SizeFitResizer.CuteProgress::'value'
	IL_0102:  conv.r4 
	IL_0103:  mul 
	IL_0104:  ldarg.0 
	IL_0105:  ldfld int32 SizeFitResizer.CuteProgress::max
	IL_010a:  conv.r4 
	IL_010b:  div 
	IL_010c:  stloc.s 5
	IL_010e:  ldloc.s 5
	IL_0110:  ldloc.3 
	IL_0111:  blt.un.s IL_0167

	IL_0113:  ldloca.s 4
	IL_0115:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_011a:  ldloca.s 4
	IL_011c:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0121:  ldloc.s 5
	IL_0123:  ldloc.3 
	IL_0124:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_0129:  ldloc.3 
	IL_012a:  ldc.r4 2.
	IL_012f:  div 
	IL_0130:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0135:  stloc.s 10
	.try { // 3
	  IL_0137:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Pink
	  IL_013c:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0141:  stloc.s 11
	  .try { // 2
	    IL_0143:  ldloc.0 
	    IL_0144:  ldloc.s 11
	    IL_0146:  ldloc.s 10
	    IL_0148:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_014d:  leave.s IL_0167

	  } // end .try 2
	  finally  { // 2
	    IL_014f:  ldloc.s 11
	    IL_0151:  brfalse.s IL_015a

	    IL_0153:  ldloc.s 11
	    IL_0155:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_015a:  endfinally 
	  } // end handler 2
	} // end .try 3
	finally  { // 3
	  IL_015b:  ldloc.s 10
	  IL_015d:  brfalse.s IL_0166

	  IL_015f:  ldloc.s 10
	  IL_0161:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0166:  endfinally 
	} // end handler 3
	IL_0167:  ldloc.0 
	IL_0168:  ldloc.1 
	IL_0169:  ldarg.0 
	IL_016a:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_016f:  ldloca.s 4
	IL_0171:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Right()
	IL_0176:  conv.i4 
	IL_0177:  ldc.i4.6 
	IL_0178:  add 
	IL_0179:  ldc.i4.0 
	IL_017a:  ldloc.2 
	IL_017b:  ldarg.0 
	IL_017c:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0181:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0186:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	IL_018b:  ldc.i4.4 
	IL_018c:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0191:  ret 
    } // end of method CuteProgress::OnPaint

	.property instance int32 Value ()
	{
		.get instance default int32 SizeFitResizer.CuteProgress::get_Value () 
		.set instance default void SizeFitResizer.CuteProgress::set_Value (int32 'value') 
	}
	.property instance int32 Maximum ()
	{
		.get instance default int32 SizeFitResizer.CuteProgress::get_Maximum () 
		.set instance default void SizeFitResizer.CuteProgress::set_Maximum (int32 'value') 
	}
  } // end of class SizeFitResizer.CuteProgress
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed beforefieldinit DropZone
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  public  bool Hot

    // method line 66
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5f34
	// Code size 37 (0x25)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4 139282
	IL_000c:  ldc.i4.1 
	IL_000d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_0012:  ldarg.0 
	IL_0013:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Hand()
	IL_0018:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_001d:  ldarg.0 
	IL_001e:  ldc.i4.1 
	IL_001f:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_AllowDrop(bool)
	IL_0024:  ret 
    } // end of method DropZone::.ctor

    // method line 67
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x5f5c
	// Code size 790 (0x316)
	.maxstack 8
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		float32	V_1,
		string	V_2,
		string	V_3,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_4,
		class [System.Drawing]System.Drawing.SolidBrush	V_5,
		class [System.Drawing]System.Drawing.Pen	V_6,
		class [System.Drawing]System.Drawing.Pen	V_7,
		class [System.Drawing]System.Drawing.Font	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		int32	V_12,
		int32	V_13,
		int32	V_14,
		int32	V_15,
		int32	V_16,
		valuetype [System.Drawing]System.Drawing.Size	V_17)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  call instance class [System.Windows.Forms]System.Windows.Forms.Control class [System.Windows.Forms]System.Windows.Forms.Control::get_Parent()
	IL_000e:  dup 
	IL_000f:  brtrue.s IL_0019

	IL_0011:  pop 
	IL_0012:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Card
	IL_0017:  br.s IL_001e

	IL_0019:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_001e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0023:  ldloc.0 
	IL_0024:  call void class SizeFitResizer.Theme::Smooth(class [System.Drawing]System.Drawing.Graphics)
	IL_0029:  ldc.r4 6.
	IL_002e:  ldc.r4 6.
	IL_0033:  ldarg.0 
	IL_0034:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0039:  ldc.i4.s 0x0d
	IL_003b:  sub 
	IL_003c:  conv.r4 
	IL_003d:  ldarg.0 
	IL_003e:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0043:  ldc.i4.s 0x0d
	IL_0045:  sub 
	IL_0046:  conv.r4 
	IL_0047:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_004c:  ldc.r4 10.
	IL_0051:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class SizeFitResizer.Theme::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0056:  stloc.s 4
	.try { // 2
	  IL_0058:  ldarg.0 
	  IL_0059:  ldfld bool SizeFitResizer.DropZone::Hot
	  IL_005e:  brtrue.s IL_0076

	  IL_0060:  ldc.i4 252
	  IL_0065:  ldc.i4 250
	  IL_006a:  ldc.i4 247
	  IL_006f:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	  IL_0074:  br.s IL_007b

	  IL_0076:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::PinkSoft
	  IL_007b:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0080:  stloc.s 5
	  .try { // 0
	    IL_0082:  ldloc.0 
	    IL_0083:  ldloc.s 5
	    IL_0085:  ldloc.s 4
	    IL_0087:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_008c:  leave.s IL_009a

	  } // end .try 0
	  finally  { // 0
	    IL_008e:  ldloc.s 5
	    IL_0090:  brfalse.s IL_0099

	    IL_0092:  ldloc.s 5
	    IL_0094:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0099:  endfinally 
	  } // end handler 0
	  IL_009a:  ldarg.0 
	  IL_009b:  ldfld bool SizeFitResizer.DropZone::Hot
	  IL_00a0:  brtrue.s IL_00b8

	  IL_00a2:  ldc.i4 216
	  IL_00a7:  ldc.i4 204
	  IL_00ac:  ldc.i4 192
	  IL_00b1:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	  IL_00b6:  br.s IL_00bd

	  IL_00b8:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Pink
	  IL_00bd:  ldc.r4 1.5
	  IL_00c2:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_00c7:  stloc.s 7
	  IL_00c9:  ldloc.s 7
	  IL_00cb:  ldc.i4.1 
	  IL_00cc:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_DashStyle(valuetype [System.Drawing]System.Drawing.Drawing2D.DashStyle)
	  IL_00d1:  ldloc.s 7
	  IL_00d3:  ldc.i4.2 
	  IL_00d4:  newarr [mscorlib]System.Single
	  IL_00d9:  dup 
	  IL_00da:  ldc.i4.0 
	  IL_00db:  ldc.r4 5.
	  IL_00e0:  stelem.r4 
	  IL_00e1:  dup 
	  IL_00e2:  ldc.i4.1 
	  IL_00e3:  ldc.r4 4.
	  IL_00e8:  stelem.r4 
	  IL_00e9:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_DashPattern(float32[])
	  IL_00ee:  ldloc.s 7
	  IL_00f0:  stloc.s 6
	  .try { // 1
	    IL_00f2:  ldloc.0 
	    IL_00f3:  ldloc.s 6
	    IL_00f5:  ldloc.s 4
	    IL_00f7:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_00fc:  leave.s IL_0116

	  } // end .try 1
	  finally  { // 1
	    IL_00fe:  ldloc.s 6
	    IL_0100:  brfalse.s IL_0109

	    IL_0102:  ldloc.s 6
	    IL_0104:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0109:  endfinally 
	  } // end handler 1
	} // end .try 2
	finally  { // 2
	  IL_010a:  ldloc.s 4
	  IL_010c:  brfalse.s IL_0115

	  IL_010e:  ldloc.s 4
	  IL_0110:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0115:  endfinally 
	} // end handler 2
	IL_0116:  ldarg.0 
	IL_0117:  call float32 class SizeFitResizer.Theme::Dpi(class [System.Windows.Forms]System.Windows.Forms.Control)
	IL_011c:  stloc.1 
	IL_011d:  ldstr bytearray (
	ac c0 c4 c9 b7 00 50 00 44 00 46 00 20 00 f4 d3  // ......P.D.F. ...
	54 b3 7c b9 20 00 ec c5 30 ae d0 c5 20 00 4c b0  // T.|. ...0... .L.
	b4 c5 e4 b2 20 00 93 b1 3c c7 38 c1 94 c6 01 )   // .... ...<.8....
	
	IL_0122:  stloc.2 
	IL_0123:  ldstr bytearray (
	10 b6 94 b2 20 00 74 c7 f3 ac 44 c7 20 00 0c b2  // .... .t...D. ...
	ec b7 20 00 f4 d3 54 b3 7c b9 20 00 e0 ac 74 b9  // .. ...T.|. ...t.
	38 c1 94 c6 01 )                                 // 8....
	
	IL_0128:  stloc.3 
	IL_0129:  ldarg.0 
	IL_012a:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_012f:  callvirt instance class [System.Drawing]System.Drawing.FontFamily class [System.Drawing]System.Drawing.Font::get_FontFamily()
	IL_0134:  ldarg.0 
	IL_0135:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_013a:  callvirt instance float32 class [System.Drawing]System.Drawing.Font::get_Size()
	IL_013f:  ldc.r4 1.25
	IL_0144:  mul 
	IL_0145:  ldc.i4.1 
	IL_0146:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.FontFamily, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_014b:  stloc.s 8
	.try { // 3
	  IL_014d:  ldloc.s 8
	  IL_014f:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_0154:  ldc.i4.6 
	  IL_0155:  add 
	  IL_0156:  ldarg.0 
	  IL_0157:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_015c:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_0161:  add 
	  IL_0162:  stloc.s 9
	  IL_0164:  ldarg.0 
	  IL_0165:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_016a:  ldc.i4.s 0x1c
	  IL_016c:  sub 
	  IL_016d:  stloc.s 10
	  IL_016f:  ldloc.s 10
	  IL_0171:  conv.r4 
	  IL_0172:  ldloc.s 9
	  IL_0174:  conv.r4 
	  IL_0175:  ldc.r4 70.
	  IL_017a:  ldloc.1 
	  IL_017b:  mul 
	  IL_017c:  add 
	  IL_017d:  blt.un IL_0239

	  IL_0182:  ldc.r4 110.
	  IL_0187:  ldloc.1 
	  IL_0188:  mul 
	  IL_0189:  ldloc.s 10
	  IL_018b:  ldloc.s 9
	  IL_018d:  sub 
	  IL_018e:  ldc.i4.s 0x0a
	  IL_0190:  sub 
	  IL_0191:  conv.r4 
	  IL_0192:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	  IL_0197:  conv.i4 
	  IL_0198:  stloc.s 11
	  IL_019a:  ldarg.0 
	  IL_019b:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_01a0:  ldloc.s 11
	  IL_01a2:  ldc.i4.8 
	  IL_01a3:  add 
	  IL_01a4:  ldloc.s 9
	  IL_01a6:  add 
	  IL_01a7:  sub 
	  IL_01a8:  ldc.i4.2 
	  IL_01a9:  div 
	  IL_01aa:  stloc.s 12
	  IL_01ac:  ldloc.0 
	  IL_01ad:  call class [System.Drawing]System.Drawing.Image class SizeFitResizer.Theme::get_Mascot()
	  IL_01b2:  ldarg.0 
	  IL_01b3:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_01b8:  ldloc.s 11
	  IL_01ba:  sub 
	  IL_01bb:  ldc.i4.2 
	  IL_01bc:  div 
	  IL_01bd:  ldloc.s 12
	  IL_01bf:  ldloc.s 11
	  IL_01c1:  ldloc.s 11
	  IL_01c3:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_01c8:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle)
	  IL_01cd:  ldloc.0 
	  IL_01ce:  ldloc.2 
	  IL_01cf:  ldloc.s 8
	  IL_01d1:  ldc.i4.0 
	  IL_01d2:  ldloc.s 12
	  IL_01d4:  ldloc.s 11
	  IL_01d6:  add 
	  IL_01d7:  ldc.i4.8 
	  IL_01d8:  add 
	  IL_01d9:  ldarg.0 
	  IL_01da:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_01df:  ldloc.s 8
	  IL_01e1:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_01e6:  ldc.i4.2 
	  IL_01e7:  add 
	  IL_01e8:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_01ed:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Text
	  IL_01f2:  ldc.i4.1 
	  IL_01f3:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	  IL_01f8:  ldloc.0 
	  IL_01f9:  ldloc.3 
	  IL_01fa:  ldarg.0 
	  IL_01fb:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_0200:  ldc.i4.0 
	  IL_0201:  ldloc.s 12
	  IL_0203:  ldloc.s 11
	  IL_0205:  add 
	  IL_0206:  ldc.i4.s 0x0e
	  IL_0208:  add 
	  IL_0209:  ldloc.s 8
	  IL_020b:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_0210:  add 
	  IL_0211:  ldarg.0 
	  IL_0212:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0217:  ldarg.0 
	  IL_0218:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_021d:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_0222:  ldc.i4.2 
	  IL_0223:  add 
	  IL_0224:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_0229:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	  IL_022e:  ldc.i4.1 
	  IL_022f:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	  IL_0234:  leave IL_0315

	  IL_0239:  ldc.i4.s 0x18
	  IL_023b:  ldloc.s 10
	  IL_023d:  ldc.r4 90.
	  IL_0242:  ldloc.1 
	  IL_0243:  mul 
	  IL_0244:  conv.i4 
	  IL_0245:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_024a:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_024f:  stloc.s 13
	  IL_0251:  ldloc.2 
	  IL_0252:  ldloc.s 8
	  IL_0254:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(string, class [System.Drawing]System.Drawing.Font)
	  IL_0259:  stloc.s 17
	  IL_025b:  ldloca.s 17
	  IL_025d:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_0262:  ldloc.3 
	  IL_0263:  ldarg.0 
	  IL_0264:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_0269:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(string, class [System.Drawing]System.Drawing.Font)
	  IL_026e:  stloc.s 17
	  IL_0270:  ldloca.s 17
	  IL_0272:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_0277:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_027c:  stloc.s 14
	  IL_027e:  ldarg.0 
	  IL_027f:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0284:  ldloc.s 13
	  IL_0286:  ldc.i4.s 0x0e
	  IL_0288:  add 
	  IL_0289:  ldloc.s 14
	  IL_028b:  add 
	  IL_028c:  sub 
	  IL_028d:  ldc.i4.2 
	  IL_028e:  div 
	  IL_028f:  stloc.s 15
	  IL_0291:  ldloc.0 
	  IL_0292:  call class [System.Drawing]System.Drawing.Image class SizeFitResizer.Theme::get_Mascot()
	  IL_0297:  ldloc.s 15
	  IL_0299:  ldarg.0 
	  IL_029a:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_029f:  ldloc.s 13
	  IL_02a1:  sub 
	  IL_02a2:  ldc.i4.2 
	  IL_02a3:  div 
	  IL_02a4:  ldloc.s 13
	  IL_02a6:  ldloc.s 13
	  IL_02a8:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_02ad:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle)
	  IL_02b2:  ldarg.0 
	  IL_02b3:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_02b8:  ldloc.s 9
	  IL_02ba:  sub 
	  IL_02bb:  ldc.i4.2 
	  IL_02bc:  div 
	  IL_02bd:  stloc.s 16
	  IL_02bf:  ldloc.0 
	  IL_02c0:  ldloc.2 
	  IL_02c1:  ldloc.s 8
	  IL_02c3:  ldloc.s 15
	  IL_02c5:  ldloc.s 13
	  IL_02c7:  add 
	  IL_02c8:  ldc.i4.s 0x0e
	  IL_02ca:  add 
	  IL_02cb:  ldloc.s 16
	  IL_02cd:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_02d2:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Text
	  IL_02d7:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_02dc:  ldloc.0 
	  IL_02dd:  ldloc.3 
	  IL_02de:  ldarg.0 
	  IL_02df:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_02e4:  ldloc.s 15
	  IL_02e6:  ldloc.s 13
	  IL_02e8:  add 
	  IL_02e9:  ldc.i4.s 0x10
	  IL_02eb:  add 
	  IL_02ec:  ldloc.s 16
	  IL_02ee:  ldloc.s 8
	  IL_02f0:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_02f5:  add 
	  IL_02f6:  ldc.i4.6 
	  IL_02f7:  add 
	  IL_02f8:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_02fd:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	  IL_0302:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_0307:  leave.s IL_0315

	} // end .try 3
	finally  { // 3
	  IL_0309:  ldloc.s 8
	  IL_030b:  brfalse.s IL_0314

	  IL_030d:  ldloc.s 8
	  IL_030f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0314:  endfinally 
	} // end handler 3
	IL_0315:  ret 
    } // end of method DropZone::OnPaint

  } // end of class SizeFitResizer.DropZone
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed beforefieldinit Header
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  public  string Sub
    .field  public  string Corner

    // method line 68
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x62e4
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldstr ""
	IL_0006:  stfld string SizeFitResizer.Header::Sub
	IL_000b:  ldarg.0 
	IL_000c:  ldstr ""
	IL_0011:  stfld string SizeFitResizer.Header::Corner
	IL_0016:  ldarg.0 
	IL_0017:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_001c:  ldarg.0 
	IL_001d:  ldc.i4 139282
	IL_0022:  ldc.i4.1 
	IL_0023:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_0028:  ret 
    } // end of method Header::.ctor

    // method line 69
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x6310
	// Code size 484 (0x1e4)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		int32	V_1,
		int32	V_2,
		class [System.Drawing]System.Drawing.SolidBrush	V_3,
		class [System.Drawing]System.Drawing.Pen	V_4,
		class [System.Drawing]System.Drawing.SolidBrush	V_5,
		class [System.Drawing]System.Drawing.Font	V_6,
		int32	V_7,
		valuetype [System.Drawing]System.Drawing.Size	V_8)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  call void class SizeFitResizer.Theme::Smooth(class [System.Drawing]System.Drawing.Graphics)
	IL_000d:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0012:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0017:  stloc.3 
	.try { // 0
	  IL_0018:  ldloc.0 
	  IL_0019:  ldloc.3 
	  IL_001a:  ldarg.0 
	  IL_001b:  call instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Control::get_ClientRectangle()
	  IL_0020:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillRectangle(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.Rectangle)
	  IL_0025:  leave.s IL_0031

	} // end .try 0
	finally  { // 0
	  IL_0027:  ldloc.3 
	  IL_0028:  brfalse.s IL_0030

	  IL_002a:  ldloc.3 
	  IL_002b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0030:  endfinally 
	} // end handler 0
	IL_0031:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::CardBorder
	IL_0036:  ldc.r4 1.
	IL_003b:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0040:  stloc.s 4
	.try { // 1
	  IL_0042:  ldloc.0 
	  IL_0043:  ldloc.s 4
	  IL_0045:  ldc.i4.0 
	  IL_0046:  ldarg.0 
	  IL_0047:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_004c:  ldc.i4.1 
	  IL_004d:  sub 
	  IL_004e:  ldarg.0 
	  IL_004f:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0054:  ldarg.0 
	  IL_0055:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_005a:  ldc.i4.1 
	  IL_005b:  sub 
	  IL_005c:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, int32, int32, int32, int32)
	  IL_0061:  leave.s IL_006f

	} // end .try 1
	finally  { // 1
	  IL_0063:  ldloc.s 4
	  IL_0065:  brfalse.s IL_006e

	  IL_0067:  ldloc.s 4
	  IL_0069:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_006e:  endfinally 
	} // end handler 1
	IL_006f:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Pink
	IL_0074:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	IL_0079:  stloc.s 5
	.try { // 2
	  IL_007b:  ldloc.0 
	  IL_007c:  ldloc.s 5
	  IL_007e:  ldc.i4.0 
	  IL_007f:  ldc.i4.0 
	  IL_0080:  ldarg.0 
	  IL_0081:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	  IL_0086:  ldc.i4.3 
	  IL_0087:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillRectangle(class [System.Drawing]System.Drawing.Brush, int32, int32, int32, int32)
	  IL_008c:  leave.s IL_009a

	} // end .try 2
	finally  { // 2
	  IL_008e:  ldloc.s 5
	  IL_0090:  brfalse.s IL_0099

	  IL_0092:  ldloc.s 5
	  IL_0094:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0099:  endfinally 
	} // end handler 2
	IL_009a:  ldarg.0 
	IL_009b:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00a0:  ldarg.0 
	IL_00a1:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00a6:  ldc.i4.s 0x46
	IL_00a8:  blt.s IL_00ae

	IL_00aa:  ldc.i4.s 0x16
	IL_00ac:  br.s IL_00b0

	IL_00ae:  ldc.i4.s 0x0e
	IL_00b0:  sub 
	IL_00b1:  stloc.1 
	IL_00b2:  ldloc.0 
	IL_00b3:  call class [System.Drawing]System.Drawing.Image class SizeFitResizer.Theme::get_Mascot()
	IL_00b8:  ldc.i4.s 0x12
	IL_00ba:  ldarg.0 
	IL_00bb:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00c0:  ldloc.1 
	IL_00c1:  sub 
	IL_00c2:  ldc.i4.2 
	IL_00c3:  div 
	IL_00c4:  ldc.i4.1 
	IL_00c5:  add 
	IL_00c6:  ldloc.1 
	IL_00c7:  ldloc.1 
	IL_00c8:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_00cd:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_00d2:  ldc.i4.s 0x12
	IL_00d4:  ldloc.1 
	IL_00d5:  add 
	IL_00d6:  ldc.i4.s 0x0e
	IL_00d8:  add 
	IL_00d9:  stloc.2 
	IL_00da:  ldarg.0 
	IL_00db:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_00e0:  callvirt instance class [System.Drawing]System.Drawing.FontFamily class [System.Drawing]System.Drawing.Font::get_FontFamily()
	IL_00e5:  ldarg.0 
	IL_00e6:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_00eb:  callvirt instance float32 class [System.Drawing]System.Drawing.Font::get_Size()
	IL_00f0:  ldarg.0 
	IL_00f1:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00f6:  ldc.i4.s 0x46
	IL_00f8:  blt.s IL_0101

	IL_00fa:  ldc.r4 1.6000000238418579
	IL_00ff:  br.s IL_0106

	IL_0101:  ldc.r4 1.3500000238418579
	IL_0106:  mul 
	IL_0107:  ldc.i4.1 
	IL_0108:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(class [System.Drawing]System.Drawing.FontFamily, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_010d:  stloc.s 6
	.try { // 3
	  IL_010f:  ldarg.0 
	  IL_0110:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	  IL_0115:  ldloc.s 6
	  IL_0117:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_011c:  sub 
	  IL_011d:  ldarg.0 
	  IL_011e:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_0123:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_0128:  sub 
	  IL_0129:  ldc.i4.2 
	  IL_012a:  sub 
	  IL_012b:  ldc.i4.2 
	  IL_012c:  div 
	  IL_012d:  ldc.i4.1 
	  IL_012e:  add 
	  IL_012f:  stloc.s 7
	  IL_0131:  ldloc.0 
	  IL_0132:  ldarg.0 
	  IL_0133:  callvirt instance string class [System.Windows.Forms]System.Windows.Forms.Control::get_Text()
	  IL_0138:  ldloc.s 6
	  IL_013a:  ldloc.2 
	  IL_013b:  ldloc.s 7
	  IL_013d:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0142:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::Text
	  IL_0147:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_014c:  ldloc.0 
	  IL_014d:  ldarg.0 
	  IL_014e:  ldfld string SizeFitResizer.Header::Sub
	  IL_0153:  ldarg.0 
	  IL_0154:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_0159:  ldloc.2 
	  IL_015a:  ldc.i4.2 
	  IL_015b:  add 
	  IL_015c:  ldloc.s 7
	  IL_015e:  ldloc.s 6
	  IL_0160:  callvirt instance int32 class [System.Drawing]System.Drawing.Font::get_Height()
	  IL_0165:  add 
	  IL_0166:  ldc.i4.1 
	  IL_0167:  add 
	  IL_0168:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_016d:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	  IL_0172:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	  IL_0177:  leave.s IL_0185

	} // end .try 3
	finally  { // 3
	  IL_0179:  ldloc.s 6
	  IL_017b:  brfalse.s IL_0184

	  IL_017d:  ldloc.s 6
	  IL_017f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0184:  endfinally 
	} // end handler 3
	IL_0185:  ldarg.0 
	IL_0186:  ldfld string SizeFitResizer.Header::Corner
	IL_018b:  call bool string::IsNullOrEmpty(string)
	IL_0190:  brtrue.s IL_01e3

	IL_0192:  ldloc.0 
	IL_0193:  ldarg.0 
	IL_0194:  ldfld string SizeFitResizer.Header::Corner
	IL_0199:  ldarg.0 
	IL_019a:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_019f:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font)
	IL_01a4:  stloc.s 8
	IL_01a6:  ldloc.0 
	IL_01a7:  ldarg.0 
	IL_01a8:  ldfld string SizeFitResizer.Header::Corner
	IL_01ad:  ldarg.0 
	IL_01ae:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_01b3:  ldarg.0 
	IL_01b4:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_01b9:  ldloca.s 8
	IL_01bb:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_01c0:  sub 
	IL_01c1:  ldc.i4.s 0x12
	IL_01c3:  sub 
	IL_01c4:  ldarg.0 
	IL_01c5:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_01ca:  ldloca.s 8
	IL_01cc:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	IL_01d1:  sub 
	IL_01d2:  ldc.i4.2 
	IL_01d3:  div 
	IL_01d4:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	IL_01d9:  ldsfld valuetype [System.Drawing]System.Drawing.Color SizeFitResizer.Theme::SubText
	IL_01de:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color)
	IL_01e3:  ret 
    } // end of method Header::OnPaint

  } // end of class SizeFitResizer.Header
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed FitStatus
  	extends [mscorlib]System.Enum
  {
    .field  public specialname rtspecialname  int32 value__
    .field public static literal  valuetype SizeFitResizer.FitStatus Copied = int32(0x00000000)
    .field public static literal  valuetype SizeFitResizer.FitStatus QualityOnly = int32(0x00000001)
    .field public static literal  valuetype SizeFitResizer.FitStatus Downscaled = int32(0x00000002)
    .field public static literal  valuetype SizeFitResizer.FitStatus Error = int32(0x00000003)

  } // end of class SizeFitResizer.FitStatus
}

.namespace SizeFitResizer
{
  .class public auto ansi sealed beforefieldinit FitResult
  	extends [mscorlib]System.Object
  {
    .field  public  valuetype SizeFitResizer.FitStatus Status
    .field  public  string OutPath
    .field  public  int64 InBytes
    .field  public  int64 OutBytes
    .field  public  int32 OrigW
    .field  public  int32 OrigH
    .field  public  int32 W
    .field  public  int32 H
    .field  public  int32 Quality
    .field  public  string Error
    .field  public  bool IsPdf
    .field  public  int32 Pages
    .field  public  int32 ImgTotal
    .field  public  int32 ImgChanged
    .field  public  int32 QMin
    .field  public  int32 QMax
    .field  public  int32 MinScalePct
    .field  public  bool PerPage
    .field  public  int64 MaxPageBytes
    .field  public  int32 PagesOver
    .field  public  bool Over
    .field  public  string Note
    .field  public  bool IsMultiTiff
    .field  public  bool MetaStripped

    // method line 70
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method FitResult::.ctor

  } // end of class SizeFitResizer.FitResult
}

.namespace SizeFitResizer
{
  .class public auto ansi abstract sealed beforefieldinit ImageFitter
  	extends [mscorlib]System.Object
  {
    .field  public static initonly  class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo JpegCodec
    .field  public static initonly  string[] Extensions

    // method line 71
    .method public static hidebysig 
           default bool IsPdf (string path)  cil managed 
    {
        // Method begins at RVA 0x6534
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  ldstr ".pdf"
	IL_000b:  ldc.i4.5 
	IL_000c:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	IL_0011:  ret 
    } // end of method ImageFitter::IsPdf

    // method line 72
    .method public static hidebysig 
           default unsigned int8[] FitBitmap (class [System.Drawing]System.Drawing.Bitmap img, int64 maxBytes, int32 minQ, int32 maxQ, int32 minEdge, [out] int32& quality, [out] valuetype [System.Drawing]System.Drawing.Size& size, [out] int32& flag)  cil managed 
    {
        // Method begins at RVA 0x6547
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldarg.2 
	IL_0003:  ldarg.3 
	IL_0004:  ldarg.s 4
	IL_0006:  ldarg.s 5
	IL_0008:  ldarg.s 6
	IL_000a:  ldarg.s 7
	IL_000c:  call unsigned int8[] class SizeFitResizer.ImageFitter::Fit(class [System.Drawing]System.Drawing.Bitmap, int64, int32, int32, int32, [out] int32&, [out] valuetype [System.Drawing]System.Drawing.Size&, [out] int32&)
	IL_0011:  ret 
    } // end of method ImageFitter::FitBitmap

    // method line 73
    .method public static hidebysig 
           default bool IsSupported (string path)  cil managed 
    {
        // Method begins at RVA 0x655c
	// Code size 24 (0x18)
	.maxstack 2
	.locals init (
		string	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  callvirt instance string string::ToLowerInvariant()
	IL_000b:  stloc.0 
	IL_000c:  ldsfld string[] SizeFitResizer.ImageFitter::Extensions
	IL_0011:  ldloc.0 
	IL_0012:  call bool class [System.Core]System.Linq.Enumerable::Contains<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	IL_0017:  ret 
    } // end of method ImageFitter::IsSupported

    // method line 74
    .method public static hidebysig 
           default bool IsTiff (string p)  cil managed 
    {
        // Method begins at RVA 0x6580
	// Code size 39 (0x27)
	.maxstack 2
	.locals init (
		string	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  callvirt instance string string::ToLowerInvariant()
	IL_000b:  stloc.0 
	IL_000c:  ldloc.0 
	IL_000d:  ldstr ".tif"
	IL_0012:  call bool string::op_Equality(string, string)
	IL_0017:  brtrue.s IL_0025

	IL_0019:  ldloc.0 
	IL_001a:  ldstr ".tiff"
	IL_001f:  call bool string::op_Equality(string, string)
	IL_0024:  ret 
	IL_0025:  ldc.i4.1 
	IL_0026:  ret 
    } // end of method ImageFitter::IsTiff

    // method line 75
    .method public static hidebysig 
           default bool IsJpeg (string p)  cil managed 
    {
        // Method begins at RVA 0x65b4
	// Code size 39 (0x27)
	.maxstack 2
	.locals init (
		string	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  callvirt instance string string::ToLowerInvariant()
	IL_000b:  stloc.0 
	IL_000c:  ldloc.0 
	IL_000d:  ldstr ".jpg"
	IL_0012:  call bool string::op_Equality(string, string)
	IL_0017:  brtrue.s IL_0025

	IL_0019:  ldloc.0 
	IL_001a:  ldstr ".jpeg"
	IL_001f:  call bool string::op_Equality(string, string)
	IL_0024:  ret 
	IL_0025:  ldc.i4.1 
	IL_0026:  ret 
    } // end of method ImageFitter::IsJpeg

    // method line 76
    .method public static hidebysig 
           default bool IsPng (string p)  cil managed 
    {
        // Method begins at RVA 0x65e7
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  ldstr ".png"
	IL_000b:  ldc.i4.5 
	IL_000c:  callvirt instance bool string::Equals(string, valuetype [mscorlib]System.StringComparison)
	IL_0011:  ret 
    } // end of method ImageFitter::IsPng

    // method line 77
    .method public static hidebysig 
           default class SizeFitResizer.FitResult Process (string src, string dst, int64 maxBytes, int32 minQ, int32 maxQ, bool copyAsIs, [opt] int32 minEdge, [opt] bool stripMeta)  cil managed 
    {
	.param [7] = int32(0x00000000)
	.param [8] = bool(true)
        // Method begins at RVA 0x65fc
	// Code size 549 (0x225)
	.maxstack 9
	.locals init (
		class SizeFitResizer.FitResult	V_0,
		unsigned int8[]	V_1,
		int32	V_2,
		class SizeFitResizer.FitResult	V_3,
		valuetype [System.Drawing]System.Drawing.Size	V_4,
		int32	V_5,
		class [System.Drawing]System.Drawing.Bitmap	V_6,
		unsigned int8[]	V_7,
		int32	V_8,
		valuetype [System.Drawing]System.Drawing.Size	V_9,
		int32	V_10,
		class [mscorlib]System.Exception	V_11)
	IL_0000:  newobj instance void class SizeFitResizer.FitResult::'.ctor'()
	IL_0005:  dup 
	IL_0006:  ldarg.1 
	IL_0007:  stfld string SizeFitResizer.FitResult::OutPath
	IL_000c:  dup 
	IL_000d:  ldarg.0 
	IL_000e:  newobj instance void class [mscorlib]System.IO.FileInfo::'.ctor'(string)
	IL_0013:  call instance int64 class [mscorlib]System.IO.FileInfo::get_Length()
	IL_0018:  stfld int64 SizeFitResizer.FitResult::InBytes
	IL_001d:  stloc.0 
	.try { // 3
	  IL_001e:  ldarg.1 
	  IL_001f:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	  IL_0024:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	  IL_0029:  pop 
	  IL_002a:  ldarg.0 
	  IL_002b:  call unsigned int8[] class [mscorlib]System.IO.File::ReadAllBytes(string)
	  IL_0030:  stloc.1 
	  IL_0031:  ldarg.0 
	  IL_0032:  call bool class SizeFitResizer.ImageFitter::IsTiff(string)
	  IL_0037:  brtrue.s IL_003c

	  IL_0039:  ldc.i4.1 
	  IL_003a:  br.s IL_0042

	  IL_003c:  ldloc.1 
	  IL_003d:  call int32 class SizeFitResizer.ImageFitter::FrameCount(unsigned int8[])
	  IL_0042:  stloc.2 
	  IL_0043:  ldloc.2 
	  IL_0044:  ldc.i4.1 
	  IL_0045:  ble.s IL_005d

	  IL_0047:  ldloc.0 
	  IL_0048:  ldloc.1 
	  IL_0049:  ldarg.0 
	  IL_004a:  ldarg.1 
	  IL_004b:  ldloc.2 
	  IL_004c:  ldarg.2 
	  IL_004d:  ldarg.3 
	  IL_004e:  ldarg.s 4
	  IL_0050:  ldarg.s 6
	  IL_0052:  call class SizeFitResizer.FitResult class SizeFitResizer.ImageFitter::ProcessMultiTiff(class SizeFitResizer.FitResult, unsigned int8[], string, string, int32, int64, int32, int32, int32)
	  IL_0057:  stloc.3 
	  IL_0058:  leave IL_0223

	  IL_005d:  ldarg.s 5
	  IL_005f:  brfalse.s IL_00c5

	  IL_0061:  ldarg.s 7
	  IL_0063:  brfalse.s IL_007b

	  IL_0065:  ldarg.0 
	  IL_0066:  call bool class SizeFitResizer.ImageFitter::IsJpeg(string)
	  IL_006b:  brfalse.s IL_007b

	  IL_006d:  ldloc.1 
	  IL_006e:  call int32 class SizeFitResizer.ImageFitter::ReadJpegOrientation(unsigned int8[])
	  IL_0073:  ldc.i4.2 
	  IL_0074:  blt.s IL_007b

	  IL_0076:  ldc.i4.0 
	  IL_0077:  starg.s 5
	  IL_0079:  br.s IL_00c5

	  IL_007b:  ldarg.s 7
	  IL_007d:  brfalse.s IL_009c

	  IL_007f:  ldarg.0 
	  IL_0080:  call bool class SizeFitResizer.ImageFitter::IsJpeg(string)
	  IL_0085:  brfalse.s IL_009c

	  IL_0087:  ldarg.1 
	  IL_0088:  ldloc.1 
	  IL_0089:  call unsigned int8[] class SizeFitResizer.ImageFitter::StripJpeg(unsigned int8[])
	  IL_008e:  call void class [mscorlib]System.IO.File::WriteAllBytes(string, unsigned int8[])
	  IL_0093:  ldloc.0 
	  IL_0094:  ldc.i4.1 
	  IL_0095:  stfld bool SizeFitResizer.FitResult::MetaStripped
	  IL_009a:  br.s IL_00c5

	  IL_009c:  ldarg.s 7
	  IL_009e:  brfalse.s IL_00bd

	  IL_00a0:  ldarg.0 
	  IL_00a1:  call bool class SizeFitResizer.ImageFitter::IsPng(string)
	  IL_00a6:  brfalse.s IL_00bd

	  IL_00a8:  ldarg.1 
	  IL_00a9:  ldloc.1 
	  IL_00aa:  call unsigned int8[] class SizeFitResizer.ImageFitter::StripPng(unsigned int8[])
	  IL_00af:  call void class [mscorlib]System.IO.File::WriteAllBytes(string, unsigned int8[])
	  IL_00b4:  ldloc.0 
	  IL_00b5:  ldc.i4.1 
	  IL_00b6:  stfld bool SizeFitResizer.FitResult::MetaStripped
	  IL_00bb:  br.s IL_00c5

	  IL_00bd:  ldarg.0 
	  IL_00be:  ldarg.1 
	  IL_00bf:  ldc.i4.1 
	  IL_00c0:  call void class [mscorlib]System.IO.File::Copy(string, string, bool)
	  IL_00c5:  ldarg.s 5
	  IL_00c7:  brfalse.s IL_0131

	  .try { // 0
	    IL_00c9:  ldarg.1 
	    IL_00ca:  ldarg.0 
	    IL_00cb:  call valuetype [mscorlib]System.DateTime class [mscorlib]System.IO.File::GetLastWriteTime(string)
	    IL_00d0:  call void class [mscorlib]System.IO.File::SetLastWriteTime(string, valuetype [mscorlib]System.DateTime)
	    IL_00d5:  leave.s IL_00da

	  } // end .try 0
	  catch class [mscorlib]System.Object { // 0
	    IL_00d7:  pop 
	    IL_00d8:  leave.s IL_00da

	  } // end handler 0
	  IL_00da:  ldarg.0 
	  IL_00db:  call valuetype [System.Drawing]System.Drawing.Size class SizeFitResizer.ImageFitter::ReadSize(string)
	  IL_00e0:  stloc.s 4
	  IL_00e2:  ldloc.0 
	  IL_00e3:  ldloc.0 
	  IL_00e4:  ldloca.s 4
	  IL_00e6:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_00eb:  dup 
	  IL_00ec:  stloc.s 5
	  IL_00ee:  stfld int32 SizeFitResizer.FitResult::W
	  IL_00f3:  ldloc.s 5
	  IL_00f5:  stfld int32 SizeFitResizer.FitResult::OrigW
	  IL_00fa:  ldloc.0 
	  IL_00fb:  ldloc.0 
	  IL_00fc:  ldloca.s 4
	  IL_00fe:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_0103:  dup 
	  IL_0104:  stloc.s 5
	  IL_0106:  stfld int32 SizeFitResizer.FitResult::H
	  IL_010b:  ldloc.s 5
	  IL_010d:  stfld int32 SizeFitResizer.FitResult::OrigH
	  IL_0112:  ldloc.0 
	  IL_0113:  ldarg.1 
	  IL_0114:  newobj instance void class [mscorlib]System.IO.FileInfo::'.ctor'(string)
	  IL_0119:  call instance int64 class [mscorlib]System.IO.FileInfo::get_Length()
	  IL_011e:  stfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_0123:  ldloc.0 
	  IL_0124:  ldc.i4.0 
	  IL_0125:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_012a:  ldloc.0 
	  IL_012b:  stloc.3 
	  IL_012c:  leave IL_0223

	  IL_0131:  ldloc.1 
	  IL_0132:  ldc.i4.0 
	  IL_0133:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::LoadFrame(unsigned int8[], int32)
	  IL_0138:  stloc.s 6
	  .try { // 2
	    IL_013a:  ldloc.0 
	    IL_013b:  ldloc.s 6
	    IL_013d:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	    IL_0142:  stfld int32 SizeFitResizer.FitResult::OrigW
	    IL_0147:  ldloc.0 
	    IL_0148:  ldloc.s 6
	    IL_014a:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	    IL_014f:  stfld int32 SizeFitResizer.FitResult::OrigH
	    IL_0154:  ldloc.s 6
	    IL_0156:  ldarg.2 
	    IL_0157:  ldarg.3 
	    IL_0158:  ldarg.s 4
	    IL_015a:  ldarg.s 6
	    IL_015c:  ldloca.s 8
	    IL_015e:  ldloca.s 9
	    IL_0160:  ldloca.s 10
	    IL_0162:  call unsigned int8[] class SizeFitResizer.ImageFitter::Fit(class [System.Drawing]System.Drawing.Bitmap, int64, int32, int32, int32, [out] int32&, [out] valuetype [System.Drawing]System.Drawing.Size&, [out] int32&)
	    IL_0167:  stloc.s 7
	    IL_0169:  ldarg.1 
	    IL_016a:  ldloc.s 7
	    IL_016c:  call void class [mscorlib]System.IO.File::WriteAllBytes(string, unsigned int8[])
	    .try { // 1
	      IL_0171:  ldarg.1 
	      IL_0172:  ldarg.0 
	      IL_0173:  call valuetype [mscorlib]System.DateTime class [mscorlib]System.IO.File::GetLastWriteTime(string)
	      IL_0178:  call void class [mscorlib]System.IO.File::SetLastWriteTime(string, valuetype [mscorlib]System.DateTime)
	      IL_017d:  leave.s IL_0182

	    } // end .try 1
	    catch class [mscorlib]System.Object { // 1
	      IL_017f:  pop 
	      IL_0180:  leave.s IL_0182

	    } // end handler 1
	    IL_0182:  ldloc.0 
	    IL_0183:  ldloc.s 7
	    IL_0185:  ldlen 
	    IL_0186:  conv.i8 
	    IL_0187:  stfld int64 SizeFitResizer.FitResult::OutBytes
	    IL_018c:  ldloc.0 
	    IL_018d:  ldloca.s 9
	    IL_018f:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	    IL_0194:  stfld int32 SizeFitResizer.FitResult::W
	    IL_0199:  ldloc.0 
	    IL_019a:  ldloca.s 9
	    IL_019c:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	    IL_01a1:  stfld int32 SizeFitResizer.FitResult::H
	    IL_01a6:  ldloc.0 
	    IL_01a7:  ldloc.s 8
	    IL_01a9:  stfld int32 SizeFitResizer.FitResult::Quality
	    IL_01ae:  ldloc.0 
	    IL_01af:  ldloca.s 9
	    IL_01b1:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	    IL_01b6:  ldloc.s 6
	    IL_01b8:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	    IL_01bd:  bne.un.s IL_01cf

	    IL_01bf:  ldloca.s 9
	    IL_01c1:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	    IL_01c6:  ldloc.s 6
	    IL_01c8:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	    IL_01cd:  beq.s IL_01d2

	    IL_01cf:  ldc.i4.2 
	    IL_01d0:  br.s IL_01d3

	    IL_01d2:  ldc.i4.1 
	    IL_01d3:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	    IL_01d8:  ldloc.0 
	    IL_01d9:  ldloc.s 10
	    IL_01db:  ldloc.s 8
	    IL_01dd:  ldarg.s 6
	    IL_01df:  call void class SizeFitResizer.ImageFitter::ApplyFlag(class SizeFitResizer.FitResult, int32, int32, int32)
	    IL_01e4:  leave.s IL_01f2

	  } // end .try 2
	  finally  { // 2
	    IL_01e6:  ldloc.s 6
	    IL_01e8:  brfalse.s IL_01f1

	    IL_01ea:  ldloc.s 6
	    IL_01ec:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_01f1:  endfinally 
	  } // end handler 2
	  IL_01f2:  leave.s IL_0221

	} // end .try 3
	catch class [mscorlib]System.OutOfMemoryException { // 3
	  IL_01f4:  pop 
	  IL_01f5:  ldloc.0 
	  IL_01f6:  ldc.i4.3 
	  IL_01f7:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_01fc:  ldloc.0 
	  IL_01fd:  ldstr bytearray (
	74 c7 f8 bb c0 c9 7c b9 20 00 7d c7 44 c7 20 00  // t.....|. .}.D. .
	18 c2 20 00 c6 c5 4c c7 20 00 28 00 90 c1 c1 c0  // .. ...L. .(.....
	18 b4 c8 c5 70 ac 98 b0 20 00 c0 c9 d0 c6 58 d5  // ....p... .....X.
	c0 c9 20 00 4a c5 94 b2 20 00 15 d6 dd c2 29 00  // .. .J... .....).
	01 )                                             // .
	
	  IL_0202:  stfld string SizeFitResizer.FitResult::Error
	  IL_0207:  leave.s IL_0221

	} // end handler 3
	catch class [mscorlib]System.Exception { // 4
	  IL_0209:  stloc.s 11
	  IL_020b:  ldloc.0 
	  IL_020c:  ldc.i4.3 
	  IL_020d:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_0212:  ldloc.0 
	  IL_0213:  ldloc.s 11
	  IL_0215:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_021a:  stfld string SizeFitResizer.FitResult::Error
	  IL_021f:  leave.s IL_0221

	} // end handler 4
	IL_0221:  ldloc.0 
	IL_0222:  ret 
	IL_0223:  ldloc.3 
	IL_0224:  ret 
    } // end of method ImageFitter::Process

    // method line 78
    .method public static hidebysig 
           default void ApplyFlag (class SizeFitResizer.FitResult r, int32 flag, int32 q, int32 minEdge)  cil managed 
    {
        // Method begins at RVA 0x68ac
	// Code size 67 (0x43)
	.maxstack 4
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  bne.un.s IL_0021

	IL_0004:  ldarg.0 
	IL_0005:  ldstr bytearray (
	5c cd 8c c1 20 00 74 d5 c1 c0 c4 b3 28 00 34 ae  // \... .t.....(.4.
	20 00 c0 bc 20 00 7b 00 30 00 7d 00 70 00 78 00  //  ... .{.0.}.p.x.
	29 00 7c b9 20 00 c0 c9 a4 d0 24 b8 e0 ac 20 00  // ).|. .....$... .
	54 d6 c8 c9 20 00 7b 00 31 00 7d 00 4c ae c0 c9  // T... .{.1.}.L...
	20 00 ae b0 a4 cd 01 )                           //  ......
	
	IL_000a:  ldarg.3 
	IL_000b:  box [mscorlib]System.Int32
	IL_0010:  ldarg.2 
	IL_0011:  box [mscorlib]System.Int32
	IL_0016:  call string string::Format(string, object, object)
	IL_001b:  stfld string SizeFitResizer.FitResult::Note
	IL_0020:  ret 
	IL_0021:  ldarg.1 
	IL_0022:  ldc.i4.2 
	IL_0023:  bne.un.s IL_0042

	IL_0025:  ldarg.0 
	IL_0026:  ldc.i4.1 
	IL_0027:  stfld bool SizeFitResizer.FitResult::Over
	IL_002c:  ldarg.0 
	IL_002d:  ldstr bytearray (
	30 ae 00 c9 20 00 08 cd fc ac 20 00 14 20 20 00  // 0... ..... ..  .
	5c cd 8c c1 20 00 74 d5 c1 c0 c4 b3 28 00 34 ae  // \... .t.....(.4.
	20 00 c0 bc 20 00 7b 00 30 00 7d 00 70 00 78 00  //  ... .{.0.}.p.x.
	29 00 7c b9 20 00 c0 c9 a4 d0 90 b2 7c b7 20 00  // ).|. .......|. .
	54 b3 20 00 04 c9 74 c7 c0 c9 20 00 4a c5 4c c7  // T. ...t... .J.L.
	01 )                                             // .
	
	IL_0032:  ldarg.3 
	IL_0033:  box [mscorlib]System.Int32
	IL_0038:  call string string::Format(string, object)
	IL_003d:  stfld string SizeFitResizer.FitResult::Note
	IL_0042:  ret 
    } // end of method ImageFitter::ApplyFlag

    // method line 79
    .method public static hidebysig 
           default class SizeFitResizer.FitResult ProcessMultiTiff (class SizeFitResizer.FitResult r, unsigned int8[] bytes, string src, string dst, int32 frames, int64 maxBytes, int32 minQ, int32 maxQ, int32 minEdge)  cil managed 
    {
        // Method begins at RVA 0x68fc
	// Code size 543 (0x21f)
	.maxstack 8
	.locals init (
		string	V_0,
		string	V_1,
		int32	V_2,
		bool	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		string	V_8,
		int32	V_9,
		class [System.Drawing]System.Drawing.Bitmap	V_10,
		unsigned int8[]	V_11,
		int32	V_12,
		valuetype [System.Drawing]System.Drawing.Size	V_13,
		int32	V_14)
	IL_0000:  ldarg.3 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_0006:  stloc.0 
	IL_0007:  ldarg.3 
	IL_0008:  call string class [mscorlib]System.IO.Path::GetFileNameWithoutExtension(string)
	IL_000d:  stloc.1 
	IL_000e:  ldc.i4.3 
	IL_000f:  ldarga.s 4
	IL_0011:  call instance string int32::ToString()
	IL_0016:  callvirt instance int32 string::get_Length()
	IL_001b:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0020:  stloc.2 
	IL_0021:  ldarg.0 
	IL_0022:  ldc.i4.1 
	IL_0023:  stfld bool SizeFitResizer.FitResult::IsMultiTiff
	IL_0028:  ldarg.0 
	IL_0029:  ldarg.s 4
	IL_002b:  stfld int32 SizeFitResizer.FitResult::Pages
	IL_0030:  ldarg.0 
	IL_0031:  ldc.i4 2147483647
	IL_0036:  stfld int32 SizeFitResizer.FitResult::QMin
	IL_003b:  ldc.i4.0 
	IL_003c:  stloc.3 
	IL_003d:  ldc.i4.0 
	IL_003e:  stloc.s 4
	IL_0040:  ldc.i4.0 
	IL_0041:  stloc.s 5
	IL_0043:  ldc.i4.s 0x64
	IL_0045:  stloc.s 6
	IL_0047:  ldc.i4.0 
	IL_0048:  stloc.s 7
	IL_004a:  br IL_01ac

	IL_004f:  ldloc.0 
	IL_0050:  ldloc.1 
	IL_0051:  ldstr "_"
	IL_0056:  ldloc.s 7
	IL_0058:  ldc.i4.1 
	IL_0059:  add 
	IL_005a:  stloc.s 9
	IL_005c:  ldloca.s 9
	IL_005e:  ldstr "D"
	IL_0063:  ldloca.s 2
	IL_0065:  call instance string int32::ToString()
	IL_006a:  call string string::Concat(string, string)
	IL_006f:  call instance string int32::ToString(string)
	IL_0074:  ldstr ".jpg"
	IL_0079:  call string string::Concat(string, string, string, string)
	IL_007e:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0083:  stloc.s 8
	IL_0085:  ldloc.s 7
	IL_0087:  brtrue.s IL_0091

	IL_0089:  ldarg.0 
	IL_008a:  ldloc.s 8
	IL_008c:  stfld string SizeFitResizer.FitResult::OutPath
	IL_0091:  ldarg.1 
	IL_0092:  ldloc.s 7
	IL_0094:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::LoadFrame(unsigned int8[], int32)
	IL_0099:  stloc.s 10
	.try { // 1
	  IL_009b:  ldloc.s 7
	  IL_009d:  brtrue.s IL_00b9

	  IL_009f:  ldarg.0 
	  IL_00a0:  ldloc.s 10
	  IL_00a2:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_00a7:  stfld int32 SizeFitResizer.FitResult::OrigW
	  IL_00ac:  ldarg.0 
	  IL_00ad:  ldloc.s 10
	  IL_00af:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_00b4:  stfld int32 SizeFitResizer.FitResult::OrigH
	  IL_00b9:  ldloc.s 10
	  IL_00bb:  ldarg.s 5
	  IL_00bd:  ldarg.s 6
	  IL_00bf:  ldarg.s 7
	  IL_00c1:  ldarg.s 8
	  IL_00c3:  ldloca.s 12
	  IL_00c5:  ldloca.s 13
	  IL_00c7:  ldloca.s 14
	  IL_00c9:  call unsigned int8[] class SizeFitResizer.ImageFitter::Fit(class [System.Drawing]System.Drawing.Bitmap, int64, int32, int32, int32, [out] int32&, [out] valuetype [System.Drawing]System.Drawing.Size&, [out] int32&)
	  IL_00ce:  stloc.s 11
	  IL_00d0:  ldloc.s 8
	  IL_00d2:  ldloc.s 11
	  IL_00d4:  call void class [mscorlib]System.IO.File::WriteAllBytes(string, unsigned int8[])
	  .try { // 0
	    IL_00d9:  ldloc.s 8
	    IL_00db:  ldarg.2 
	    IL_00dc:  call valuetype [mscorlib]System.DateTime class [mscorlib]System.IO.File::GetLastWriteTime(string)
	    IL_00e1:  call void class [mscorlib]System.IO.File::SetLastWriteTime(string, valuetype [mscorlib]System.DateTime)
	    IL_00e6:  leave.s IL_00eb

	  } // end .try 0
	  catch class [mscorlib]System.Object { // 0
	    IL_00e8:  pop 
	    IL_00e9:  leave.s IL_00eb

	  } // end handler 0
	  IL_00eb:  ldarg.0 
	  IL_00ec:  dup 
	  IL_00ed:  ldfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_00f2:  ldloc.s 11
	  IL_00f4:  ldlen 
	  IL_00f5:  conv.i8 
	  IL_00f6:  add 
	  IL_00f7:  stfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_00fc:  ldarg.0 
	  IL_00fd:  ldarg.0 
	  IL_00fe:  ldfld int64 SizeFitResizer.FitResult::MaxPageBytes
	  IL_0103:  ldloc.s 11
	  IL_0105:  ldlen 
	  IL_0106:  conv.i8 
	  IL_0107:  call int64 class [mscorlib]System.Math::Max(int64, int64)
	  IL_010c:  stfld int64 SizeFitResizer.FitResult::MaxPageBytes
	  IL_0111:  ldarg.0 
	  IL_0112:  ldarg.0 
	  IL_0113:  ldfld int32 SizeFitResizer.FitResult::QMin
	  IL_0118:  ldloc.s 12
	  IL_011a:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_011f:  stfld int32 SizeFitResizer.FitResult::QMin
	  IL_0124:  ldarg.0 
	  IL_0125:  ldarg.0 
	  IL_0126:  ldfld int32 SizeFitResizer.FitResult::QMax
	  IL_012b:  ldloc.s 12
	  IL_012d:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_0132:  stfld int32 SizeFitResizer.FitResult::QMax
	  IL_0137:  ldloc.s 7
	  IL_0139:  brtrue.s IL_0155

	  IL_013b:  ldarg.0 
	  IL_013c:  ldloca.s 13
	  IL_013e:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_0143:  stfld int32 SizeFitResizer.FitResult::W
	  IL_0148:  ldarg.0 
	  IL_0149:  ldloca.s 13
	  IL_014b:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_0150:  stfld int32 SizeFitResizer.FitResult::H
	  IL_0155:  ldloca.s 13
	  IL_0157:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	  IL_015c:  ldloc.s 10
	  IL_015e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_0163:  bne.un.s IL_0175

	  IL_0165:  ldloca.s 13
	  IL_0167:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_016c:  ldloc.s 10
	  IL_016e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_0173:  beq.s IL_0177

	  IL_0175:  ldc.i4.1 
	  IL_0176:  stloc.3 
	  IL_0177:  ldloc.s 14
	  IL_0179:  ldc.i4.2 
	  IL_017a:  bne.un.s IL_0182

	  IL_017c:  ldloc.s 4
	  IL_017e:  ldc.i4.1 
	  IL_017f:  add 
	  IL_0180:  stloc.s 4
	  IL_0182:  ldloc.s 14
	  IL_0184:  ldc.i4.1 
	  IL_0185:  bne.un.s IL_0198

	  IL_0187:  ldloc.s 5
	  IL_0189:  ldc.i4.1 
	  IL_018a:  add 
	  IL_018b:  stloc.s 5
	  IL_018d:  ldloc.s 6
	  IL_018f:  ldloc.s 12
	  IL_0191:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_0196:  stloc.s 6
	  IL_0198:  leave.s IL_01a6

	} // end .try 1
	finally  { // 1
	  IL_019a:  ldloc.s 10
	  IL_019c:  brfalse.s IL_01a5

	  IL_019e:  ldloc.s 10
	  IL_01a0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01a5:  endfinally 
	} // end handler 1
	IL_01a6:  ldloc.s 7
	IL_01a8:  ldc.i4.1 
	IL_01a9:  add 
	IL_01aa:  stloc.s 7
	IL_01ac:  ldloc.s 7
	IL_01ae:  ldarg.s 4
	IL_01b0:  blt IL_004f

	IL_01b5:  ldarg.0 
	IL_01b6:  ldarg.0 
	IL_01b7:  ldfld int32 SizeFitResizer.FitResult::QMin
	IL_01bc:  stfld int32 SizeFitResizer.FitResult::Quality
	IL_01c1:  ldarg.0 
	IL_01c2:  ldloc.3 
	IL_01c3:  brtrue.s IL_01c8

	IL_01c5:  ldc.i4.1 
	IL_01c6:  br.s IL_01c9

	IL_01c8:  ldc.i4.2 
	IL_01c9:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	IL_01ce:  ldloc.s 4
	IL_01d0:  ldc.i4.0 
	IL_01d1:  ble.s IL_01fa

	IL_01d3:  ldarg.0 
	IL_01d4:  ldc.i4.1 
	IL_01d5:  stfld bool SizeFitResizer.FitResult::Over
	IL_01da:  ldarg.0 
	IL_01db:  ldstr bytearray (
	7b 00 30 00 7d 00 a5 c7 40 c7 20 00 30 ae 00 c9  // {.0.}...@. .0...
	20 00 08 cd fc ac 20 00 14 20 20 00 5c cd 8c c1  //  ..... ..  .\...
	20 00 74 d5 c1 c0 c4 b3 28 00 34 ae 20 00 c0 bc  //  .t.....(.4. ...
	20 00 7b 00 31 00 7d 00 70 00 78 00 29 00 7c b9  //  .{.1.}.p.x.).|.
	20 00 c0 c9 a4 d0 90 b2 7c b7 20 00 54 b3 20 00  //  .......|. .T. .
	04 c9 74 c7 c0 c9 20 00 4a c5 4c c7 01 )         // ..t... .J.L..
	
	IL_01e0:  ldloc.s 4
	IL_01e2:  box [mscorlib]System.Int32
	IL_01e7:  ldarg.s 8
	IL_01e9:  box [mscorlib]System.Int32
	IL_01ee:  call string string::Format(string, object, object)
	IL_01f3:  stfld string SizeFitResizer.FitResult::Note
	IL_01f8:  br.s IL_021d

	IL_01fa:  ldloc.s 5
	IL_01fc:  ldc.i4.0 
	IL_01fd:  ble.s IL_021d

	IL_01ff:  ldarg.0 
	IL_0200:  ldstr bytearray (
	7b 00 30 00 7d 00 a5 c7 40 c7 20 00 5c cd 8c c1  // {.0.}...@. .\...
	20 00 74 d5 c1 c0 c4 b3 7c b9 20 00 c0 c9 a4 d0  //  .t.....|. .....
	24 b8 e0 ac 20 00 54 d6 c8 c9 20 00 7b 00 31 00  // $... .T... .{.1.
	7d 00 4c ae c0 c9 20 00 ae b0 a4 cd 01 )         // }.L... ......
	
	IL_0205:  ldloc.s 5
	IL_0207:  box [mscorlib]System.Int32
	IL_020c:  ldloc.s 6
	IL_020e:  box [mscorlib]System.Int32
	IL_0213:  call string string::Format(string, object, object)
	IL_0218:  stfld string SizeFitResizer.FitResult::Note
	IL_021d:  ldarg.0 
	IL_021e:  ret 
    } // end of method ImageFitter::ProcessMultiTiff

    // method line 80
    .method public static hidebysig 
           default int32 FrameCount (unsigned int8[] bytes)  cil managed 
    {
        // Method begins at RVA 0x6b44
	// Code size 83 (0x53)
	.maxstack 3
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		class [System.Drawing]System.Drawing.Image	V_1,
		int32	V_2)
	.try { // 2
	  IL_0000:  ldarg.0 
	  IL_0001:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[])
	  IL_0006:  stloc.0 
	  .try { // 1
	    IL_0007:  ldloc.0 
	    IL_0008:  ldc.i4.0 
	    IL_0009:  ldc.i4.0 
	    IL_000a:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream, bool, bool)
	    IL_000f:  stloc.1 
	    .try { // 0
	      IL_0010:  ldloc.1 
	      IL_0011:  callvirt instance valuetype [mscorlib]System.Guid[] class [System.Drawing]System.Drawing.Image::get_FrameDimensionsList()
	      IL_0016:  call class [System.Drawing]System.Drawing.Imaging.FrameDimension class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Page()
	      IL_001b:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Guid()
	      IL_0020:  call bool class [System.Core]System.Linq.Enumerable::Contains<valuetype [mscorlib]System.Guid> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	      IL_0025:  brtrue.s IL_002a

	      IL_0027:  ldc.i4.1 
	      IL_0028:  br.s IL_0035

	      IL_002a:  ldloc.1 
	      IL_002b:  call class [System.Drawing]System.Drawing.Imaging.FrameDimension class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Page()
	      IL_0030:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::GetFrameCount(class [System.Drawing]System.Drawing.Imaging.FrameDimension)
	      IL_0035:  stloc.2 
	      IL_0036:  leave.s IL_0051

	    } // end .try 0
	    finally  { // 0
	      IL_0038:  ldloc.1 
	      IL_0039:  brfalse.s IL_0041

	      IL_003b:  ldloc.1 
	      IL_003c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0041:  endfinally 
	    } // end handler 0
	  } // end .try 1
	  finally  { // 1
	    IL_0042:  ldloc.0 
	    IL_0043:  brfalse.s IL_004b

	    IL_0045:  ldloc.0 
	    IL_0046:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_004b:  endfinally 
	  } // end handler 1
	} // end .try 2
	catch class [mscorlib]System.Object { // 2
	  IL_004c:  pop 
	  IL_004d:  ldc.i4.1 
	  IL_004e:  stloc.2 
	  IL_004f:  leave.s IL_0051

	} // end handler 2
	IL_0051:  ldloc.2 
	IL_0052:  ret 
    } // end of method ImageFitter::FrameCount

    // method line 81
    .method public static hidebysig 
           default unsigned int8[] Fit (class [System.Drawing]System.Drawing.Bitmap img, int64 maxBytes, int32 minQ, int32 maxQ, int32 minEdge, [out] int32& quality, [out] valuetype [System.Drawing]System.Drawing.Size& size, [out] int32& flag)  cil managed 
    {
        // Method begins at RVA 0x6bcc
	// Code size 633 (0x279)
	.maxstack 6
	.locals init (
		unsigned int8[]	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		unsigned int8[]	V_4,
		valuetype [System.Drawing]System.Drawing.Size	V_5,
		class [System.Drawing]System.Drawing.Bitmap	V_6,
		unsigned int8[]	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		unsigned int8[]	V_12,
		int32	V_13,
		int32	V_14,
		int32	V_15,
		int32	V_16,
		unsigned int8[]	V_17,
		valuetype [System.Drawing]System.Drawing.Size	V_18,
		float64[]	V_19,
		int32	V_20,
		float64	V_21,
		int32	V_22,
		unsigned int8[]	V_23,
		valuetype [System.Drawing]System.Drawing.Size	V_24,
		int32	V_25,
		unsigned int8[]	V_26,
		valuetype [System.Drawing]System.Drawing.Size	V_27,
		unsigned int8[]	V_28,
		int32	V_29,
		int32	V_30,
		int32	V_31,
		int32	V_32,
		unsigned int8[]	V_33,
		unsigned int8[]	V_34)
	IL_0000:  ldarg.s 7
	IL_0002:  ldc.i4.0 
	IL_0003:  stind.i4 
	IL_0004:  ldarg.0 
	IL_0005:  ldarg.2 
	IL_0006:  call unsigned int8[] class SizeFitResizer.ImageFitter::Encode(class [System.Drawing]System.Drawing.Bitmap, int32)
	IL_000b:  stloc.0 
	IL_000c:  ldloc.0 
	IL_000d:  ldlen 
	IL_000e:  conv.i8 
	IL_000f:  ldarg.1 
	IL_0010:  bge.s IL_006d

	IL_0012:  ldloc.0 
	IL_0013:  stloc.s 7
	IL_0015:  ldarg.2 
	IL_0016:  stloc.s 8
	IL_0018:  ldarg.2 
	IL_0019:  ldc.i4.1 
	IL_001a:  add 
	IL_001b:  stloc.s 9
	IL_001d:  ldarg.3 
	IL_001e:  stloc.s 10
	IL_0020:  br.s IL_0052

	IL_0022:  ldloc.s 9
	IL_0024:  ldloc.s 10
	IL_0026:  add 
	IL_0027:  ldc.i4.2 
	IL_0028:  div 
	IL_0029:  stloc.s 11
	IL_002b:  ldarg.0 
	IL_002c:  ldloc.s 11
	IL_002e:  call unsigned int8[] class SizeFitResizer.ImageFitter::Encode(class [System.Drawing]System.Drawing.Bitmap, int32)
	IL_0033:  stloc.s 12
	IL_0035:  ldloc.s 12
	IL_0037:  ldlen 
	IL_0038:  conv.i8 
	IL_0039:  ldarg.1 
	IL_003a:  bge.s IL_004c

	IL_003c:  ldloc.s 12
	IL_003e:  stloc.s 7
	IL_0040:  ldloc.s 11
	IL_0042:  stloc.s 8
	IL_0044:  ldloc.s 11
	IL_0046:  ldc.i4.1 
	IL_0047:  add 
	IL_0048:  stloc.s 9
	IL_004a:  br.s IL_0052

	IL_004c:  ldloc.s 11
	IL_004e:  ldc.i4.1 
	IL_004f:  sub 
	IL_0050:  stloc.s 10
	IL_0052:  ldloc.s 9
	IL_0054:  ldloc.s 10
	IL_0056:  ble.s IL_0022

	IL_0058:  ldarg.s 5
	IL_005a:  ldloc.s 8
	IL_005c:  stind.i4 
	IL_005d:  ldarg.s 6
	IL_005f:  ldarg.0 
	IL_0060:  callvirt instance valuetype [System.Drawing]System.Drawing.Size class [System.Drawing]System.Drawing.Image::get_Size()
	IL_0065:  stobj [System.Drawing]System.Drawing.Size
	IL_006a:  ldloc.s 7
	IL_006c:  ret 
	IL_006d:  ldarg.0 
	IL_006e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0073:  ldarg.0 
	IL_0074:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0079:  stloc.1 
	IL_007a:  ldloc.1 
	IL_007b:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0080:  stloc.2 
	IL_0081:  ldarg.s 4
	IL_0083:  ldc.i4.0 
	IL_0084:  bgt.s IL_008a

	IL_0086:  ldc.i4.s 0x10
	IL_0088:  br.s IL_0092

	IL_008a:  ldarg.s 4
	IL_008c:  ldloc.2 
	IL_008d:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0092:  stloc.3 
	IL_0093:  ldnull 
	IL_0094:  stloc.s 4
	IL_0096:  ldsfld valuetype [System.Drawing]System.Drawing.Size [System.Drawing]System.Drawing.Size::Empty
	IL_009b:  stloc.s 5
	IL_009d:  ldloc.3 
	IL_009e:  ldloc.2 
	IL_009f:  bge IL_01b6

	IL_00a4:  ldc.i4.s 0x10
	IL_00a6:  ldloc.3 
	IL_00a7:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_00ac:  stloc.s 13
	IL_00ae:  ldloc.2 
	IL_00af:  ldc.i4.1 
	IL_00b0:  sub 
	IL_00b1:  stloc.s 14
	IL_00b3:  ldloc.2 
	IL_00b4:  conv.r8 
	IL_00b5:  ldarg.1 
	IL_00b6:  conv.r8 
	IL_00b7:  ldloc.0 
	IL_00b8:  ldlen 
	IL_00b9:  conv.i8 
	IL_00ba:  conv.r8 
	IL_00bb:  div 
	IL_00bc:  call float64 class [mscorlib]System.Math::Sqrt(float64)
	IL_00c1:  mul 
	IL_00c2:  conv.i4 
	IL_00c3:  stloc.s 15
	IL_00c5:  ldc.i4.2 
	IL_00c6:  newarr [mscorlib]System.Double
	IL_00cb:  dup 
	IL_00cc:  ldc.i4.0 
	IL_00cd:  ldc.r8 1.05
	IL_00d6:  stelem.r8 
	IL_00d7:  dup 
	IL_00d8:  ldc.i4.1 
	IL_00d9:  ldc.r8 0.90000000000000002
	IL_00e2:  stelem.r8 
	IL_00e3:  stloc.s 19
	IL_00e5:  ldc.i4.0 
	IL_00e6:  stloc.s 20
	IL_00e8:  br.s IL_0143

	IL_00ea:  ldloc.s 19
	IL_00ec:  ldloc.s 20
	IL_00ee:  ldelem.r8 
	IL_00ef:  stloc.s 21
	IL_00f1:  ldloc.s 13
	IL_00f3:  ldloc.s 14
	IL_00f5:  bgt.s IL_014b

	IL_00f7:  ldloc.s 15
	IL_00f9:  conv.r8 
	IL_00fa:  ldloc.s 21
	IL_00fc:  mul 
	IL_00fd:  conv.i4 
	IL_00fe:  ldloc.s 13
	IL_0100:  ldloc.s 14
	IL_0102:  call int32 class SizeFitResizer.ImageFitter::Clamp(int32, int32, int32)
	IL_0107:  stloc.s 22
	IL_0109:  ldarg.0 
	IL_010a:  ldloc.s 22
	IL_010c:  ldarg.2 
	IL_010d:  ldarg.1 
	IL_010e:  ldloca.s 23
	IL_0110:  ldloca.s 24
	IL_0112:  call bool class SizeFitResizer.ImageFitter::TryEdge(class [System.Drawing]System.Drawing.Bitmap, int32, int32, int64, [out] unsigned int8[]&, [out] valuetype [System.Drawing]System.Drawing.Size&)
	IL_0117:  brfalse.s IL_0130

	IL_0119:  ldloc.s 23
	IL_011b:  stloc.s 4
	IL_011d:  ldloc.s 24
	IL_011f:  stloc.s 5
	IL_0121:  ldloc.s 13
	IL_0123:  ldloc.s 22
	IL_0125:  ldc.i4.1 
	IL_0126:  add 
	IL_0127:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_012c:  stloc.s 13
	IL_012e:  br.s IL_013d

	IL_0130:  ldloc.s 14
	IL_0132:  ldloc.s 22
	IL_0134:  ldc.i4.1 
	IL_0135:  sub 
	IL_0136:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_013b:  stloc.s 14
	IL_013d:  ldloc.s 20
	IL_013f:  ldc.i4.1 
	IL_0140:  add 
	IL_0141:  stloc.s 20
	IL_0143:  ldloc.s 20
	IL_0145:  ldloc.s 19
	IL_0147:  ldlen 
	IL_0148:  conv.i4 
	IL_0149:  blt.s IL_00ea

	IL_014b:  ldc.i4.8 
	IL_014c:  ldloc.2 
	IL_014d:  ldc.i4 200
	IL_0152:  div 
	IL_0153:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0158:  stloc.s 16
	IL_015a:  br.s IL_018b

	IL_015c:  ldloc.s 13
	IL_015e:  ldloc.s 14
	IL_0160:  add 
	IL_0161:  ldc.i4.2 
	IL_0162:  div 
	IL_0163:  stloc.s 25
	IL_0165:  ldarg.0 
	IL_0166:  ldloc.s 25
	IL_0168:  ldarg.2 
	IL_0169:  ldarg.1 
	IL_016a:  ldloca.s 26
	IL_016c:  ldloca.s 27
	IL_016e:  call bool class SizeFitResizer.ImageFitter::TryEdge(class [System.Drawing]System.Drawing.Bitmap, int32, int32, int64, [out] unsigned int8[]&, [out] valuetype [System.Drawing]System.Drawing.Size&)
	IL_0173:  brfalse.s IL_0185

	IL_0175:  ldloc.s 26
	IL_0177:  stloc.s 4
	IL_0179:  ldloc.s 27
	IL_017b:  stloc.s 5
	IL_017d:  ldloc.s 25
	IL_017f:  ldc.i4.1 
	IL_0180:  add 
	IL_0181:  stloc.s 13
	IL_0183:  br.s IL_018b

	IL_0185:  ldloc.s 25
	IL_0187:  ldc.i4.1 
	IL_0188:  sub 
	IL_0189:  stloc.s 14
	IL_018b:  ldloc.s 14
	IL_018d:  ldloc.s 13
	IL_018f:  sub 
	IL_0190:  ldloc.s 16
	IL_0192:  bgt.s IL_015c

	IL_0194:  ldloc.s 4
	IL_0196:  brtrue.s IL_01b6

	IL_0198:  ldarg.0 
	IL_0199:  ldc.i4.s 0x10
	IL_019b:  ldloc.3 
	IL_019c:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_01a1:  ldarg.2 
	IL_01a2:  ldarg.1 
	IL_01a3:  ldloca.s 17
	IL_01a5:  ldloca.s 18
	IL_01a7:  call bool class SizeFitResizer.ImageFitter::TryEdge(class [System.Drawing]System.Drawing.Bitmap, int32, int32, int64, [out] unsigned int8[]&, [out] valuetype [System.Drawing]System.Drawing.Size&)
	IL_01ac:  brfalse.s IL_01b6

	IL_01ae:  ldloc.s 17
	IL_01b0:  stloc.s 4
	IL_01b2:  ldloc.s 18
	IL_01b4:  stloc.s 5
	IL_01b6:  ldloc.s 4
	IL_01b8:  brfalse.s IL_01ca

	IL_01ba:  ldarg.s 5
	IL_01bc:  ldarg.2 
	IL_01bd:  stind.i4 
	IL_01be:  ldarg.s 6
	IL_01c0:  ldloc.s 5
	IL_01c2:  stobj [System.Drawing]System.Drawing.Size
	IL_01c7:  ldloc.s 4
	IL_01c9:  ret 
	IL_01ca:  ldarg.s 4
	IL_01cc:  ldc.i4.0 
	IL_01cd:  bgt.s IL_01da

	IL_01cf:  ldstr bytearray (
	5c cd 00 b3 20 00 a9 c6 c9 b7 74 c7 20 00 08 b1  // \... .....t. ...
	34 bb 20 00 91 c7 44 c5 1c c1 20 00 de b9 9c cd  // 4. ...D... .....
	20 00 18 c2 20 00 c6 c5 4c c7 01 )               //  ... ...L..
	
	IL_01d4:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	IL_01d9:  throw 
	IL_01da:  ldloc.3 
	IL_01db:  ldloc.2 
	IL_01dc:  blt.s IL_01e1

	IL_01de:  ldarg.0 
	IL_01df:  br.s IL_01e8

	IL_01e1:  ldarg.0 
	IL_01e2:  ldloc.3 
	IL_01e3:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::ResizeToEdge(class [System.Drawing]System.Drawing.Bitmap, int32)
	IL_01e8:  stloc.s 6
	.try { // 0
	  IL_01ea:  ldnull 
	  IL_01eb:  stloc.s 28
	  IL_01ed:  ldc.i4.0 
	  IL_01ee:  stloc.s 29
	  IL_01f0:  ldc.i4.s 0x32
	  IL_01f2:  stloc.s 30
	  IL_01f4:  ldarg.2 
	  IL_01f5:  ldc.i4.1 
	  IL_01f6:  sub 
	  IL_01f7:  stloc.s 31
	  IL_01f9:  br.s IL_022c

	  IL_01fb:  ldloc.s 30
	  IL_01fd:  ldloc.s 31
	  IL_01ff:  add 
	  IL_0200:  ldc.i4.2 
	  IL_0201:  div 
	  IL_0202:  stloc.s 32
	  IL_0204:  ldloc.s 6
	  IL_0206:  ldloc.s 32
	  IL_0208:  call unsigned int8[] class SizeFitResizer.ImageFitter::Encode(class [System.Drawing]System.Drawing.Bitmap, int32)
	  IL_020d:  stloc.s 33
	  IL_020f:  ldloc.s 33
	  IL_0211:  ldlen 
	  IL_0212:  conv.i8 
	  IL_0213:  ldarg.1 
	  IL_0214:  bge.s IL_0226

	  IL_0216:  ldloc.s 33
	  IL_0218:  stloc.s 28
	  IL_021a:  ldloc.s 32
	  IL_021c:  stloc.s 29
	  IL_021e:  ldloc.s 32
	  IL_0220:  ldc.i4.1 
	  IL_0221:  add 
	  IL_0222:  stloc.s 30
	  IL_0224:  br.s IL_022c

	  IL_0226:  ldloc.s 32
	  IL_0228:  ldc.i4.1 
	  IL_0229:  sub 
	  IL_022a:  stloc.s 31
	  IL_022c:  ldloc.s 30
	  IL_022e:  ldloc.s 31
	  IL_0230:  ble.s IL_01fb

	  IL_0232:  ldarg.s 6
	  IL_0234:  ldloc.s 6
	  IL_0236:  callvirt instance valuetype [System.Drawing]System.Drawing.Size class [System.Drawing]System.Drawing.Image::get_Size()
	  IL_023b:  stobj [System.Drawing]System.Drawing.Size
	  IL_0240:  ldloc.s 28
	  IL_0242:  brfalse.s IL_0253

	  IL_0244:  ldarg.s 5
	  IL_0246:  ldloc.s 29
	  IL_0248:  stind.i4 
	  IL_0249:  ldarg.s 7
	  IL_024b:  ldc.i4.1 
	  IL_024c:  stind.i4 
	  IL_024d:  ldloc.s 28
	  IL_024f:  stloc.s 34
	  IL_0251:  leave.s IL_0276

	  IL_0253:  ldarg.s 5
	  IL_0255:  ldc.i4.s 0x32
	  IL_0257:  stind.i4 
	  IL_0258:  ldarg.s 7
	  IL_025a:  ldc.i4.2 
	  IL_025b:  stind.i4 
	  IL_025c:  ldloc.s 6
	  IL_025e:  ldc.i4.s 0x32
	  IL_0260:  call unsigned int8[] class SizeFitResizer.ImageFitter::Encode(class [System.Drawing]System.Drawing.Bitmap, int32)
	  IL_0265:  stloc.s 34
	  IL_0267:  leave.s IL_0276

	} // end .try 0
	finally  { // 0
	  IL_0269:  ldloc.s 6
	  IL_026b:  ldarg.0 
	  IL_026c:  beq.s IL_0275

	  IL_026e:  ldloc.s 6
	  IL_0270:  callvirt instance void class [System.Drawing]System.Drawing.Image::Dispose()
	  IL_0275:  endfinally 
	} // end handler 0
	IL_0276:  ldloc.s 34
	IL_0278:  ret 
    } // end of method ImageFitter::Fit

    // method line 82
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap ResizeToEdge (class [System.Drawing]System.Drawing.Bitmap img, int32 edge)  cil managed 
    {
        // Method begins at RVA 0x6e64
	// Code size 72 (0x48)
	.maxstack 5
	.locals init (
		float64	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  conv.r8 
	IL_0002:  ldarg.0 
	IL_0003:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0008:  ldarg.0 
	IL_0009:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_000e:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0013:  conv.r8 
	IL_0014:  div 
	IL_0015:  stloc.0 
	IL_0016:  ldarg.0 
	IL_0017:  ldc.i4.1 
	IL_0018:  ldarg.0 
	IL_0019:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_001e:  conv.r8 
	IL_001f:  ldloc.0 
	IL_0020:  mul 
	IL_0021:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0026:  conv.i4 
	IL_0027:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_002c:  ldc.i4.1 
	IL_002d:  ldarg.0 
	IL_002e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0033:  conv.r8 
	IL_0034:  ldloc.0 
	IL_0035:  mul 
	IL_0036:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_003b:  conv.i4 
	IL_003c:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0041:  ldloc.0 
	IL_0042:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::Resize(class [System.Drawing]System.Drawing.Bitmap, int32, int32, float64)
	IL_0047:  ret 
    } // end of method ImageFitter::ResizeToEdge

    // method line 83
    .method public static hidebysig 
           default unsigned int8[] StripJpeg (unsigned int8[] b)  cil managed 
    {
        // Method begins at RVA 0x6eb8
	// Code size 366 (0x16e)
	.maxstack 5
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		bool	V_5,
		bool	V_6,
		int32	V_7)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ldc.i4.4 
	IL_0004:  blt.s IL_001a

	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelem.u1 
	IL_0009:  ldc.i4 255
	IL_000e:  bne.un.s IL_001a

	IL_0010:  ldarg.0 
	IL_0011:  ldc.i4.1 
	IL_0012:  ldelem.u1 
	IL_0013:  ldc.i4 216
	IL_0018:  beq.s IL_001c

	IL_001a:  ldarg.0 
	IL_001b:  ret 
	IL_001c:  ldarg.0 
	IL_001d:  ldlen 
	IL_001e:  conv.i4 
	IL_001f:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(int32)
	IL_0024:  stloc.0 
	IL_0025:  ldloc.0 
	IL_0026:  ldarg.0 
	IL_0027:  ldc.i4.0 
	IL_0028:  ldc.i4.2 
	IL_0029:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_002e:  ldc.i4.2 
	IL_002f:  stloc.1 
	IL_0030:  br IL_0118

	IL_0035:  ldarg.0 
	IL_0036:  ldloc.1 
	IL_0037:  ldelem.u1 
	IL_0038:  ldc.i4 255
	IL_003d:  bne.un IL_0123

	IL_0042:  ldarg.0 
	IL_0043:  ldloc.1 
	IL_0044:  ldc.i4.1 
	IL_0045:  add 
	IL_0046:  ldelem.u1 
	IL_0047:  stloc.3 
	IL_0048:  ldloc.3 
	IL_0049:  ldc.i4 255
	IL_004e:  bne.un.s IL_0059

	IL_0050:  ldloc.1 
	IL_0051:  ldc.i4.1 
	IL_0052:  add 
	IL_0053:  stloc.1 
	IL_0054:  br IL_0118

	IL_0059:  ldloc.3 
	IL_005a:  ldc.i4 218
	IL_005f:  beq IL_0123

	IL_0064:  ldloc.3 
	IL_0065:  ldc.i4 208
	IL_006a:  blt.s IL_0074

	IL_006c:  ldloc.3 
	IL_006d:  ldc.i4 215
	IL_0072:  ble.s IL_0078

	IL_0074:  ldloc.3 
	IL_0075:  ldc.i4.1 
	IL_0076:  bne.un.s IL_008a

	IL_0078:  ldloc.0 
	IL_0079:  ldarg.0 
	IL_007a:  ldloc.1 
	IL_007b:  ldc.i4.2 
	IL_007c:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0081:  ldloc.1 
	IL_0082:  ldc.i4.2 
	IL_0083:  add 
	IL_0084:  stloc.1 
	IL_0085:  br IL_0118

	IL_008a:  ldarg.0 
	IL_008b:  ldloc.1 
	IL_008c:  ldc.i4.2 
	IL_008d:  add 
	IL_008e:  ldelem.u1 
	IL_008f:  ldc.i4.8 
	IL_0090:  shl 
	IL_0091:  ldarg.0 
	IL_0092:  ldloc.1 
	IL_0093:  ldc.i4.3 
	IL_0094:  add 
	IL_0095:  ldelem.u1 
	IL_0096:  or 
	IL_0097:  stloc.s 4
	IL_0099:  ldloc.1 
	IL_009a:  ldc.i4.2 
	IL_009b:  add 
	IL_009c:  ldloc.s 4
	IL_009e:  add 
	IL_009f:  ldarg.0 
	IL_00a0:  ldlen 
	IL_00a1:  conv.i4 
	IL_00a2:  bgt.s IL_0123

	IL_00a4:  ldloc.3 
	IL_00a5:  ldc.i4 226
	IL_00aa:  bne.un.s IL_00ce

	IL_00ac:  ldloc.s 4
	IL_00ae:  ldc.i4.s 0x0e
	IL_00b0:  ble.s IL_00ce

	IL_00b2:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_00b7:  ldarg.0 
	IL_00b8:  ldloc.1 
	IL_00b9:  ldc.i4.4 
	IL_00ba:  add 
	IL_00bb:  ldc.i4.s 0x0b
	IL_00bd:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[], int32, int32)
	IL_00c2:  ldstr "ICC_PROFILE"
	IL_00c7:  call bool string::op_Equality(string, string)
	IL_00cc:  br.s IL_00cf

	IL_00ce:  ldc.i4.0 
	IL_00cf:  stloc.s 5
	IL_00d1:  ldloc.3 
	IL_00d2:  ldc.i4 224
	IL_00d7:  beq.s IL_00e3

	IL_00d9:  ldloc.3 
	IL_00da:  ldc.i4 238
	IL_00df:  ceq 
	IL_00e1:  br.s IL_00e4

	IL_00e3:  ldc.i4.1 
	IL_00e4:  ldloc.s 5
	IL_00e6:  or 
	IL_00e7:  brtrue.s IL_00f3

	IL_00e9:  ldloc.3 
	IL_00ea:  ldc.i4 224
	IL_00ef:  clt 
	IL_00f1:  br.s IL_00f4

	IL_00f3:  ldc.i4.1 
	IL_00f4:  stloc.s 6
	IL_00f6:  ldloc.3 
	IL_00f7:  ldc.i4 254
	IL_00fc:  bne.un.s IL_0101

	IL_00fe:  ldc.i4.0 
	IL_00ff:  stloc.s 6
	IL_0101:  ldloc.s 6
	IL_0103:  brfalse.s IL_0111

	IL_0105:  ldloc.0 
	IL_0106:  ldarg.0 
	IL_0107:  ldloc.1 
	IL_0108:  ldc.i4.2 
	IL_0109:  ldloc.s 4
	IL_010b:  add 
	IL_010c:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0111:  ldloc.1 
	IL_0112:  ldc.i4.2 
	IL_0113:  ldloc.s 4
	IL_0115:  add 
	IL_0116:  add 
	IL_0117:  stloc.1 
	IL_0118:  ldloc.1 
	IL_0119:  ldc.i4.4 
	IL_011a:  add 
	IL_011b:  ldarg.0 
	IL_011c:  ldlen 
	IL_011d:  conv.i4 
	IL_011e:  ble IL_0035

	IL_0123:  ldarg.0 
	IL_0124:  ldlen 
	IL_0125:  conv.i4 
	IL_0126:  stloc.2 
	IL_0127:  ldloc.1 
	IL_0128:  ldc.i4.2 
	IL_0129:  add 
	IL_012a:  stloc.s 7
	IL_012c:  br.s IL_0153

	IL_012e:  ldarg.0 
	IL_012f:  ldloc.s 7
	IL_0131:  ldelem.u1 
	IL_0132:  ldc.i4 255
	IL_0137:  bne.un.s IL_014d

	IL_0139:  ldarg.0 
	IL_013a:  ldloc.s 7
	IL_013c:  ldc.i4.1 
	IL_013d:  add 
	IL_013e:  ldelem.u1 
	IL_013f:  ldc.i4 217
	IL_0144:  bne.un.s IL_014d

	IL_0146:  ldloc.s 7
	IL_0148:  ldc.i4.2 
	IL_0149:  add 
	IL_014a:  stloc.2 
	IL_014b:  br.s IL_015c

	IL_014d:  ldloc.s 7
	IL_014f:  ldc.i4.1 
	IL_0150:  add 
	IL_0151:  stloc.s 7
	IL_0153:  ldloc.s 7
	IL_0155:  ldc.i4.1 
	IL_0156:  add 
	IL_0157:  ldarg.0 
	IL_0158:  ldlen 
	IL_0159:  conv.i4 
	IL_015a:  blt.s IL_012e

	IL_015c:  ldloc.0 
	IL_015d:  ldarg.0 
	IL_015e:  ldloc.1 
	IL_015f:  ldloc.2 
	IL_0160:  ldloc.1 
	IL_0161:  sub 
	IL_0162:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0167:  ldloc.0 
	IL_0168:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	IL_016d:  ret 
    } // end of method ImageFitter::StripJpeg

    // method line 84
    .method public static hidebysig 
           default unsigned int8[] StripPng (unsigned int8[] b)  cil managed 
    {
        // Method begins at RVA 0x7034
	// Code size 250 (0xfa)
	.maxstack 5
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		int32	V_1,
		int32	V_2,
		string	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ldc.i4.8 
	IL_0004:  blt.s IL_0017

	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelem.u1 
	IL_0009:  ldc.i4 137
	IL_000e:  bne.un.s IL_0017

	IL_0010:  ldarg.0 
	IL_0011:  ldc.i4.1 
	IL_0012:  ldelem.u1 
	IL_0013:  ldc.i4.s 0x50
	IL_0015:  beq.s IL_0019

	IL_0017:  ldarg.0 
	IL_0018:  ret 
	IL_0019:  ldarg.0 
	IL_001a:  ldlen 
	IL_001b:  conv.i4 
	IL_001c:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(int32)
	IL_0021:  stloc.0 
	IL_0022:  ldloc.0 
	IL_0023:  ldarg.0 
	IL_0024:  ldc.i4.0 
	IL_0025:  ldc.i4.8 
	IL_0026:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_002b:  ldc.i4.8 
	IL_002c:  stloc.1 
	IL_002d:  br IL_00e7

	IL_0032:  ldarg.0 
	IL_0033:  ldloc.1 
	IL_0034:  ldelem.u1 
	IL_0035:  ldc.i4.s 0x18
	IL_0037:  shl 
	IL_0038:  ldarg.0 
	IL_0039:  ldloc.1 
	IL_003a:  ldc.i4.1 
	IL_003b:  add 
	IL_003c:  ldelem.u1 
	IL_003d:  ldc.i4.s 0x10
	IL_003f:  shl 
	IL_0040:  or 
	IL_0041:  ldarg.0 
	IL_0042:  ldloc.1 
	IL_0043:  ldc.i4.2 
	IL_0044:  add 
	IL_0045:  ldelem.u1 
	IL_0046:  ldc.i4.8 
	IL_0047:  shl 
	IL_0048:  or 
	IL_0049:  ldarg.0 
	IL_004a:  ldloc.1 
	IL_004b:  ldc.i4.3 
	IL_004c:  add 
	IL_004d:  ldelem.u1 
	IL_004e:  or 
	IL_004f:  stloc.2 
	IL_0050:  ldloc.2 
	IL_0051:  ldc.i4.0 
	IL_0052:  blt.s IL_005f

	IL_0054:  ldloc.1 
	IL_0055:  ldc.i4.s 0x0c
	IL_0057:  add 
	IL_0058:  ldloc.2 
	IL_0059:  add 
	IL_005a:  ldarg.0 
	IL_005b:  ldlen 
	IL_005c:  conv.i4 
	IL_005d:  ble.s IL_0073

	IL_005f:  ldloc.0 
	IL_0060:  ldarg.0 
	IL_0061:  ldloc.1 
	IL_0062:  ldarg.0 
	IL_0063:  ldlen 
	IL_0064:  conv.i4 
	IL_0065:  ldloc.1 
	IL_0066:  sub 
	IL_0067:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_006c:  ldloc.0 
	IL_006d:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	IL_0072:  ret 
	IL_0073:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0078:  ldarg.0 
	IL_0079:  ldloc.1 
	IL_007a:  ldc.i4.4 
	IL_007b:  add 
	IL_007c:  ldc.i4.4 
	IL_007d:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[], int32, int32)
	IL_0082:  stloc.3 
	IL_0083:  ldloc.3 
	IL_0084:  ldstr "eXIf"
	IL_0089:  call bool string::op_Equality(string, string)
	IL_008e:  brtrue.s IL_00c4

	IL_0090:  ldloc.3 
	IL_0091:  ldstr "tEXt"
	IL_0096:  call bool string::op_Equality(string, string)
	IL_009b:  brtrue.s IL_00c4

	IL_009d:  ldloc.3 
	IL_009e:  ldstr "zTXt"
	IL_00a3:  call bool string::op_Equality(string, string)
	IL_00a8:  brtrue.s IL_00c4

	IL_00aa:  ldloc.3 
	IL_00ab:  ldstr "iTXt"
	IL_00b0:  call bool string::op_Equality(string, string)
	IL_00b5:  brtrue.s IL_00c4

	IL_00b7:  ldloc.3 
	IL_00b8:  ldstr "tIME"
	IL_00bd:  call bool string::op_Equality(string, string)
	IL_00c2:  br.s IL_00c5

	IL_00c4:  ldc.i4.1 
	IL_00c5:  brtrue.s IL_00d3

	IL_00c7:  ldloc.0 
	IL_00c8:  ldarg.0 
	IL_00c9:  ldloc.1 
	IL_00ca:  ldc.i4.s 0x0c
	IL_00cc:  ldloc.2 
	IL_00cd:  add 
	IL_00ce:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_00d3:  ldloc.1 
	IL_00d4:  ldc.i4.s 0x0c
	IL_00d6:  ldloc.2 
	IL_00d7:  add 
	IL_00d8:  add 
	IL_00d9:  stloc.1 
	IL_00da:  ldloc.3 
	IL_00db:  ldstr "IEND"
	IL_00e0:  call bool string::op_Equality(string, string)
	IL_00e5:  brtrue.s IL_00f3

	IL_00e7:  ldloc.1 
	IL_00e8:  ldc.i4.s 0x0c
	IL_00ea:  add 
	IL_00eb:  ldarg.0 
	IL_00ec:  ldlen 
	IL_00ed:  conv.i4 
	IL_00ee:  ble IL_0032

	IL_00f3:  ldloc.0 
	IL_00f4:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	IL_00f9:  ret 
    } // end of method ImageFitter::StripPng

    // method line 85
    .method public static hidebysig 
           default bool TryEdge (class [System.Drawing]System.Drawing.Bitmap img, int32 edge, int32 q, int64 maxBytes, [out] unsigned int8[]& data, [out] valuetype [System.Drawing]System.Drawing.Size& size)  cil managed 
    {
        // Method begins at RVA 0x713c
	// Code size 120 (0x78)
	.maxstack 4
	.locals init (
		float64	V_0,
		int32	V_1,
		int32	V_2,
		class [System.Drawing]System.Drawing.Bitmap	V_3)
	IL_0000:  ldarg.1 
	IL_0001:  conv.r8 
	IL_0002:  ldarg.0 
	IL_0003:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0008:  ldarg.0 
	IL_0009:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_000e:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0013:  conv.r8 
	IL_0014:  div 
	IL_0015:  stloc.0 
	IL_0016:  ldc.i4.1 
	IL_0017:  ldarg.0 
	IL_0018:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_001d:  conv.r8 
	IL_001e:  ldloc.0 
	IL_001f:  mul 
	IL_0020:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0025:  conv.i4 
	IL_0026:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_002b:  stloc.1 
	IL_002c:  ldc.i4.1 
	IL_002d:  ldarg.0 
	IL_002e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0033:  conv.r8 
	IL_0034:  ldloc.0 
	IL_0035:  mul 
	IL_0036:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_003b:  conv.i4 
	IL_003c:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0041:  stloc.2 
	IL_0042:  ldarg.0 
	IL_0043:  ldloc.1 
	IL_0044:  ldloc.2 
	IL_0045:  ldloc.0 
	IL_0046:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::Resize(class [System.Drawing]System.Drawing.Bitmap, int32, int32, float64)
	IL_004b:  stloc.3 
	.try { // 0
	  IL_004c:  ldarg.s 4
	  IL_004e:  ldloc.3 
	  IL_004f:  ldarg.2 
	  IL_0050:  call unsigned int8[] class SizeFitResizer.ImageFitter::Encode(class [System.Drawing]System.Drawing.Bitmap, int32)
	  IL_0055:  stind.ref 
	  IL_0056:  ldarg.s 5
	  IL_0058:  ldloc.3 
	  IL_0059:  callvirt instance valuetype [System.Drawing]System.Drawing.Size class [System.Drawing]System.Drawing.Image::get_Size()
	  IL_005e:  stobj [System.Drawing]System.Drawing.Size
	  IL_0063:  leave.s IL_006f

	} // end .try 0
	finally  { // 0
	  IL_0065:  ldloc.3 
	  IL_0066:  brfalse.s IL_006e

	  IL_0068:  ldloc.3 
	  IL_0069:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_006e:  endfinally 
	} // end handler 0
	IL_006f:  ldarg.s 4
	IL_0071:  ldind.ref 
	IL_0072:  ldlen 
	IL_0073:  conv.i8 
	IL_0074:  ldarg.3 
	IL_0075:  clt 
	IL_0077:  ret 
    } // end of method ImageFitter::TryEdge

    // method line 86
    .method public static hidebysig 
           default int32 Clamp (int32 v, int32 lo, int32 hi)  cil managed 
    {
        // Method begins at RVA 0x71d0
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  blt.s IL_000c

	IL_0004:  ldarg.0 
	IL_0005:  ldarg.2 
	IL_0006:  bgt.s IL_000a

	IL_0008:  ldarg.0 
	IL_0009:  ret 
	IL_000a:  ldarg.2 
	IL_000b:  ret 
	IL_000c:  ldarg.1 
	IL_000d:  ret 
    } // end of method ImageFitter::Clamp

    // method line 87
    .method public static hidebysig 
           default unsigned int8[] Encode (class [System.Drawing]System.Drawing.Bitmap bmp, int32 quality)  cil managed 
    {
        // Method begins at RVA 0x71e0
	// Code size 77 (0x4d)
	.maxstack 4
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		class [System.Drawing]System.Drawing.Imaging.EncoderParameters	V_1,
		unsigned int8[]	V_2)
	IL_0000:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	IL_0005:  stloc.0 
	.try { // 1
	  IL_0006:  ldc.i4.1 
	  IL_0007:  newobj instance void class [System.Drawing]System.Drawing.Imaging.EncoderParameters::'.ctor'(int32)
	  IL_000c:  stloc.1 
	  .try { // 0
	    IL_000d:  ldloc.1 
	    IL_000e:  callvirt instance class [System.Drawing]System.Drawing.Imaging.EncoderParameter[] class [System.Drawing]System.Drawing.Imaging.EncoderParameters::get_Param()
	    IL_0013:  ldc.i4.0 
	    IL_0014:  ldsfld class [System.Drawing]System.Drawing.Imaging.Encoder [System.Drawing]System.Drawing.Imaging.Encoder::Quality
	    IL_0019:  ldarg.1 
	    IL_001a:  conv.i8 
	    IL_001b:  newobj instance void class [System.Drawing]System.Drawing.Imaging.EncoderParameter::'.ctor'(class [System.Drawing]System.Drawing.Imaging.Encoder, int64)
	    IL_0020:  stelem.ref 
	    IL_0021:  ldarg.0 
	    IL_0022:  ldloc.0 
	    IL_0023:  ldsfld class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo SizeFitResizer.ImageFitter::JpegCodec
	    IL_0028:  ldloc.1 
	    IL_0029:  callvirt instance void class [System.Drawing]System.Drawing.Image::Save(class [mscorlib]System.IO.Stream, class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo, class [System.Drawing]System.Drawing.Imaging.EncoderParameters)
	    IL_002e:  ldloc.0 
	    IL_002f:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	    IL_0034:  stloc.2 
	    IL_0035:  leave.s IL_004b

	  } // end .try 0
	  finally  { // 0
	    IL_0037:  ldloc.1 
	    IL_0038:  brfalse.s IL_0040

	    IL_003a:  ldloc.1 
	    IL_003b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0040:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_0041:  ldloc.0 
	  IL_0042:  brfalse.s IL_004a

	  IL_0044:  ldloc.0 
	  IL_0045:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004a:  endfinally 
	} // end handler 1
	IL_004b:  ldloc.2 
	IL_004c:  ret 
    } // end of method ImageFitter::Encode

    // method line 88
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap Resize (class [System.Drawing]System.Drawing.Bitmap src, int32 w, int32 h, float64 ratio)  cil managed 
    {
        // Method begins at RVA 0x7258
	// Code size 178 (0xb2)
	.maxstack 9
	.locals init (
		class [System.Drawing]System.Drawing.Bitmap	V_0,
		class [System.Drawing]System.Drawing.Graphics	V_1,
		class [System.Drawing]System.Drawing.Imaging.ImageAttributes	V_2)
	IL_0000:  ldarg.1 
	IL_0001:  ldarg.2 
	IL_0002:  ldc.i4 137224
	IL_0007:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  ldc.r8 1.
	IL_0017:  ldarg.0 
	IL_0018:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_HorizontalResolution()
	IL_001d:  conv.r8 
	IL_001e:  ldarg.3 
	IL_001f:  mul 
	IL_0020:  call float64 class [mscorlib]System.Math::Max(float64, float64)
	IL_0025:  conv.r4 
	IL_0026:  ldc.r8 1.
	IL_002f:  ldarg.0 
	IL_0030:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_VerticalResolution()
	IL_0035:  conv.r8 
	IL_0036:  ldarg.3 
	IL_0037:  mul 
	IL_0038:  call float64 class [mscorlib]System.Math::Max(float64, float64)
	IL_003d:  conv.r4 
	IL_003e:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::SetResolution(float32, float32)
	IL_0043:  ldloc.0 
	IL_0044:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	IL_0049:  stloc.1 
	.try { // 1
	  IL_004a:  newobj instance void class [System.Drawing]System.Drawing.Imaging.ImageAttributes::'.ctor'()
	  IL_004f:  stloc.2 
	  .try { // 0
	    IL_0050:  ldloc.1 
	    IL_0051:  ldc.i4.1 
	    IL_0052:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_CompositingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.CompositingMode)
	    IL_0057:  ldloc.1 
	    IL_0058:  ldc.i4.2 
	    IL_0059:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_CompositingQuality(valuetype [System.Drawing]System.Drawing.Drawing2D.CompositingQuality)
	    IL_005e:  ldloc.1 
	    IL_005f:  ldc.i4.7 
	    IL_0060:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	    IL_0065:  ldloc.1 
	    IL_0066:  ldc.i4.2 
	    IL_0067:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_PixelOffsetMode(valuetype [System.Drawing]System.Drawing.Drawing2D.PixelOffsetMode)
	    IL_006c:  ldloc.1 
	    IL_006d:  ldc.i4.2 
	    IL_006e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	    IL_0073:  ldloc.2 
	    IL_0074:  ldc.i4.3 
	    IL_0075:  callvirt instance void class [System.Drawing]System.Drawing.Imaging.ImageAttributes::SetWrapMode(valuetype [System.Drawing]System.Drawing.Drawing2D.WrapMode)
	    IL_007a:  ldloc.1 
	    IL_007b:  ldarg.0 
	    IL_007c:  ldc.i4.0 
	    IL_007d:  ldc.i4.0 
	    IL_007e:  ldarg.1 
	    IL_007f:  ldarg.2 
	    IL_0080:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	    IL_0085:  ldc.i4.0 
	    IL_0086:  ldc.i4.0 
	    IL_0087:  ldarg.0 
	    IL_0088:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	    IL_008d:  ldarg.0 
	    IL_008e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	    IL_0093:  ldc.i4.2 
	    IL_0094:  ldloc.2 
	    IL_0095:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle, int32, int32, int32, int32, valuetype [System.Drawing]System.Drawing.GraphicsUnit, class [System.Drawing]System.Drawing.Imaging.ImageAttributes)
	    IL_009a:  leave.s IL_00b0

	  } // end .try 0
	  finally  { // 0
	    IL_009c:  ldloc.2 
	    IL_009d:  brfalse.s IL_00a5

	    IL_009f:  ldloc.2 
	    IL_00a0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00a5:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_00a6:  ldloc.1 
	  IL_00a7:  brfalse.s IL_00af

	  IL_00a9:  ldloc.1 
	  IL_00aa:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00af:  endfinally 
	} // end handler 1
	IL_00b0:  ldloc.0 
	IL_00b1:  ret 
    } // end of method ImageFitter::Resize

    // method line 89
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap LoadNormalized (string path)  cil managed 
    {
        // Method begins at RVA 0x7334
	// Code size 13 (0xd)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call unsigned int8[] class [mscorlib]System.IO.File::ReadAllBytes(string)
	IL_0006:  ldc.i4.0 
	IL_0007:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::LoadFrame(unsigned int8[], int32)
	IL_000c:  ret 
    } // end of method ImageFitter::LoadNormalized

    // method line 90
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap LoadFrame (unsigned int8[] bytes, int32 frame)  cil managed 
    {
        // Method begins at RVA 0x7344
	// Code size 395 (0x18b)
	.maxstack 8
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		class [System.Drawing]System.Drawing.Image	V_1,
		int32	V_2,
		class [System.Drawing]System.Drawing.Bitmap	V_3,
		class [System.Drawing]System.Drawing.Bitmap	V_4,
		float32	V_5,
		float32	V_6,
		class [System.Drawing]System.Drawing.Graphics	V_7,
		class [System.Drawing]System.Drawing.Bitmap	V_8,
		class [System.Drawing]System.Drawing.Bitmap	V_9)
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[])
	IL_0006:  stloc.0 
	.try { // 4
	  IL_0007:  ldloc.0 
	  IL_0008:  ldc.i4.1 
	  IL_0009:  ldc.i4.0 
	  IL_000a:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream, bool, bool)
	  IL_000f:  stloc.1 
	  .try { // 3
	    .try { // 0
	      IL_0010:  ldloc.1 
	      IL_0011:  callvirt instance valuetype [mscorlib]System.Guid[] class [System.Drawing]System.Drawing.Image::get_FrameDimensionsList()
	      IL_0016:  call class [System.Drawing]System.Drawing.Imaging.FrameDimension class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Page()
	      IL_001b:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Guid()
	      IL_0020:  call bool class [System.Core]System.Linq.Enumerable::Contains<valuetype [mscorlib]System.Guid> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	      IL_0025:  brfalse.s IL_0042

	      IL_0027:  ldloc.1 
	      IL_0028:  call class [System.Drawing]System.Drawing.Imaging.FrameDimension class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Page()
	      IL_002d:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::GetFrameCount(class [System.Drawing]System.Drawing.Imaging.FrameDimension)
	      IL_0032:  ldc.i4.1 
	      IL_0033:  ble.s IL_0042

	      IL_0035:  ldloc.1 
	      IL_0036:  call class [System.Drawing]System.Drawing.Imaging.FrameDimension class [System.Drawing]System.Drawing.Imaging.FrameDimension::get_Page()
	      IL_003b:  ldarg.1 
	      IL_003c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::SelectActiveFrame(class [System.Drawing]System.Drawing.Imaging.FrameDimension, int32)
	      IL_0041:  pop 
	      IL_0042:  leave.s IL_0047

	    } // end .try 0
	    catch class [mscorlib]System.Object { // 0
	      IL_0044:  pop 
	      IL_0045:  leave.s IL_0047

	    } // end handler 0
	    IL_0047:  ldarg.0 
	    IL_0048:  call int32 class SizeFitResizer.ImageFitter::ReadJpegOrientation(unsigned int8[])
	    IL_004d:  stloc.2 
	    IL_004e:  ldloc.2 
	    IL_004f:  brtrue.s IL_0081

	    IL_0051:  ldc.i4.1 
	    IL_0052:  stloc.2 
	    .try { // 1
	      IL_0053:  ldloc.1 
	      IL_0054:  callvirt instance int32[] class [System.Drawing]System.Drawing.Image::get_PropertyIdList()
	      IL_0059:  ldc.i4 274
	      IL_005e:  call bool class [System.Core]System.Linq.Enumerable::Contains<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	      IL_0063:  brfalse.s IL_007c

	      IL_0065:  ldloc.1 
	      IL_0066:  ldc.i4 274
	      IL_006b:  callvirt instance class [System.Drawing]System.Drawing.Imaging.PropertyItem class [System.Drawing]System.Drawing.Image::GetPropertyItem(int32)
	      IL_0070:  callvirt instance unsigned int8[] class [System.Drawing]System.Drawing.Imaging.PropertyItem::get_Value()
	      IL_0075:  ldc.i4.0 
	      IL_0076:  call unsigned int16 class [mscorlib]System.BitConverter::ToUInt16(unsigned int8[], int32)
	      IL_007b:  stloc.2 
	      IL_007c:  leave.s IL_0081

	    } // end .try 1
	    catch class [mscorlib]System.Object { // 1
	      IL_007e:  pop 
	      IL_007f:  leave.s IL_0081

	    } // end handler 1
	    IL_0081:  ldnull 
	    IL_0082:  stloc.3 
	    IL_0083:  ldloc.1 
	    IL_0084:  callvirt instance valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat class [System.Drawing]System.Drawing.Image::get_PixelFormat()
	    IL_0089:  ldc.i4 65536
	    IL_008e:  and 
	    IL_008f:  brfalse.s IL_00a5

	    IL_0091:  ldloc.1 
	    IL_0092:  isinst [System.Drawing]System.Drawing.Bitmap
	    IL_0097:  stloc.s 4
	    IL_0099:  ldloc.s 4
	    IL_009b:  brfalse.s IL_00a5

	    IL_009d:  ldloc.s 4
	    IL_009f:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::TryConvertIndexed(class [System.Drawing]System.Drawing.Bitmap)
	    IL_00a4:  stloc.3 
	    IL_00a5:  ldloc.3 
	    IL_00a6:  brtrue.s IL_011b

	    IL_00a8:  ldloc.1 
	    IL_00a9:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	    IL_00ae:  ldloc.1 
	    IL_00af:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	    IL_00b4:  ldc.i4 137224
	    IL_00b9:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	    IL_00be:  stloc.3 
	    IL_00bf:  ldloc.3 
	    IL_00c0:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	    IL_00c5:  stloc.s 7
	    .try { // 2
	      IL_00c7:  ldloc.s 7
	      IL_00c9:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	      IL_00ce:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	      IL_00d3:  ldloc.s 7
	      IL_00d5:  ldc.i4.5 
	      IL_00d6:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	      IL_00db:  ldloc.s 7
	      IL_00dd:  ldc.i4.4 
	      IL_00de:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_PixelOffsetMode(valuetype [System.Drawing]System.Drawing.Drawing2D.PixelOffsetMode)
	      IL_00e3:  ldloc.s 7
	      IL_00e5:  ldloc.1 
	      IL_00e6:  ldc.i4.0 
	      IL_00e7:  ldc.i4.0 
	      IL_00e8:  ldloc.1 
	      IL_00e9:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	      IL_00ee:  ldloc.1 
	      IL_00ef:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	      IL_00f4:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	      IL_00f9:  ldc.i4.0 
	      IL_00fa:  ldc.i4.0 
	      IL_00fb:  ldloc.1 
	      IL_00fc:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	      IL_0101:  ldloc.1 
	      IL_0102:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	      IL_0107:  ldc.i4.2 
	      IL_0108:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle, int32, int32, int32, int32, valuetype [System.Drawing]System.Drawing.GraphicsUnit)
	      IL_010d:  leave.s IL_011b

	    } // end .try 2
	    finally  { // 2
	      IL_010f:  ldloc.s 7
	      IL_0111:  brfalse.s IL_011a

	      IL_0113:  ldloc.s 7
	      IL_0115:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_011a:  endfinally 
	    } // end handler 2
	    IL_011b:  ldloc.1 
	    IL_011c:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_HorizontalResolution()
	    IL_0121:  stloc.s 5
	    IL_0123:  ldloc.1 
	    IL_0124:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_VerticalResolution()
	    IL_0129:  stloc.s 6
	    IL_012b:  ldloc.3 
	    IL_012c:  ldloc.s 5
	    IL_012e:  ldc.r4 1.
	    IL_0133:  bgt.s IL_013c

	    IL_0135:  ldc.r4 96.
	    IL_013a:  br.s IL_013e

	    IL_013c:  ldloc.s 5
	    IL_013e:  ldloc.s 6
	    IL_0140:  ldc.r4 1.
	    IL_0145:  bgt.s IL_014e

	    IL_0147:  ldc.r4 96.
	    IL_014c:  br.s IL_0150

	    IL_014e:  ldloc.s 6
	    IL_0150:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::SetResolution(float32, float32)
	    IL_0155:  ldloc.2 
	    IL_0156:  ldc.i4.2 
	    IL_0157:  blt.s IL_016f

	    IL_0159:  ldloc.2 
	    IL_015a:  ldc.i4.8 
	    IL_015b:  bgt.s IL_016f

	    IL_015d:  ldloc.3 
	    IL_015e:  ldloc.2 
	    IL_015f:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::Orient(class [System.Drawing]System.Drawing.Bitmap, int32)
	    IL_0164:  stloc.s 8
	    IL_0166:  ldloc.3 
	    IL_0167:  callvirt instance void class [System.Drawing]System.Drawing.Image::Dispose()
	    IL_016c:  ldloc.s 8
	    IL_016e:  stloc.3 
	    IL_016f:  ldloc.3 
	    IL_0170:  stloc.s 9
	    IL_0172:  leave.s IL_0188

	  } // end .try 3
	  finally  { // 3
	    IL_0174:  ldloc.1 
	    IL_0175:  brfalse.s IL_017d

	    IL_0177:  ldloc.1 
	    IL_0178:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_017d:  endfinally 
	  } // end handler 3
	} // end .try 4
	finally  { // 4
	  IL_017e:  ldloc.0 
	  IL_017f:  brfalse.s IL_0187

	  IL_0181:  ldloc.0 
	  IL_0182:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0187:  endfinally 
	} // end handler 4
	IL_0188:  ldloc.s 9
	IL_018a:  ret 
    } // end of method ImageFitter::LoadFrame

    // method line 91
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap Orient (class [System.Drawing]System.Drawing.Bitmap src, int32 o)  cil managed 
    {
        // Method begins at RVA 0x7558
	// Code size 447 (0x1bf)
	.maxstack 5
	.locals init (
		int32	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		class [System.Drawing]System.Drawing.Bitmap	V_4,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_5,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_6,
		unsigned int8*	V_7,
		unsigned int8*	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		unsigned int8*	V_12,
		int32	V_13,
		int32	V_14,
		int32	V_15,
		unsigned int8*	V_16)
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_000d:  stloc.1 
	IL_000e:  ldarg.1 
	IL_000f:  ldc.i4.5 
	IL_0010:  clt 
	IL_0012:  ldc.i4.0 
	IL_0013:  ceq 
	IL_0015:  dup 
	IL_0016:  brtrue.s IL_001b

	IL_0018:  ldloc.0 
	IL_0019:  br.s IL_001c

	IL_001b:  ldloc.1 
	IL_001c:  stloc.2 
	IL_001d:  dup 
	IL_001e:  brtrue.s IL_0023

	IL_0020:  ldloc.1 
	IL_0021:  br.s IL_0024

	IL_0023:  ldloc.0 
	IL_0024:  stloc.3 
	IL_0025:  ldloc.2 
	IL_0026:  ldloc.3 
	IL_0027:  ldc.i4 137224
	IL_002c:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0031:  stloc.s 4
	IL_0033:  brfalse.s IL_004a

	IL_0035:  ldloc.s 4
	IL_0037:  ldarg.0 
	IL_0038:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_VerticalResolution()
	IL_003d:  ldarg.0 
	IL_003e:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_HorizontalResolution()
	IL_0043:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::SetResolution(float32, float32)
	IL_0048:  br.s IL_005d

	IL_004a:  ldloc.s 4
	IL_004c:  ldarg.0 
	IL_004d:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_HorizontalResolution()
	IL_0052:  ldarg.0 
	IL_0053:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_VerticalResolution()
	IL_0058:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::SetResolution(float32, float32)
	IL_005d:  ldarg.0 
	IL_005e:  ldc.i4.0 
	IL_005f:  ldc.i4.0 
	IL_0060:  ldloc.0 
	IL_0061:  ldloc.1 
	IL_0062:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0067:  ldc.i4.1 
	IL_0068:  ldc.i4 137224
	IL_006d:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0072:  stloc.s 5
	IL_0074:  ldloc.s 4
	IL_0076:  ldc.i4.0 
	IL_0077:  ldc.i4.0 
	IL_0078:  ldloc.2 
	IL_0079:  ldloc.3 
	IL_007a:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_007f:  ldc.i4.2 
	IL_0080:  ldc.i4 137224
	IL_0085:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_008a:  stloc.s 6
	.try { // 0
	  IL_008c:  ldloc.s 5
	  IL_008e:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	  IL_0093:  call void* native int::op_Explicit(native int)
	  IL_0098:  stloc.s 7
	  IL_009a:  ldloc.s 6
	  IL_009c:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	  IL_00a1:  call void* native int::op_Explicit(native int)
	  IL_00a6:  stloc.s 8
	  IL_00a8:  ldloc.s 5
	  IL_00aa:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_00af:  stloc.s 9
	  IL_00b1:  ldloc.s 6
	  IL_00b3:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_00b8:  stloc.s 10
	  IL_00ba:  ldc.i4.0 
	  IL_00bb:  stloc.s 11
	  IL_00bd:  br IL_01a0

	  IL_00c2:  ldloc.s 8
	  IL_00c4:  ldloc.s 11
	  IL_00c6:  conv.i8 
	  IL_00c7:  ldloc.s 10
	  IL_00c9:  conv.i8 
	  IL_00ca:  mul 
	  IL_00cb:  conv.i 
	  IL_00cc:  add 
	  IL_00cd:  stloc.s 12
	  IL_00cf:  ldc.i4.0 
	  IL_00d0:  stloc.s 13
	  IL_00d2:  br IL_0192

	  IL_00d7:  ldarg.1 
	  IL_00d8:  ldc.i4.2 
	  IL_00d9:  sub 
	  IL_00da:  switch (
	    IL_00f9,
	    IL_0107,
	    IL_0119,
	    IL_0127,
	    IL_0131,
	    IL_013f)
	  IL_00f7:  br.s IL_0151

	  IL_00f9:  ldloc.0 
	  IL_00fa:  ldc.i4.1 
	  IL_00fb:  sub 
	  IL_00fc:  ldloc.s 13
	  IL_00fe:  sub 
	  IL_00ff:  stloc.s 14
	  IL_0101:  ldloc.s 11
	  IL_0103:  stloc.s 15
	  IL_0105:  br.s IL_015d

	  IL_0107:  ldloc.0 
	  IL_0108:  ldc.i4.1 
	  IL_0109:  sub 
	  IL_010a:  ldloc.s 13
	  IL_010c:  sub 
	  IL_010d:  stloc.s 14
	  IL_010f:  ldloc.1 
	  IL_0110:  ldc.i4.1 
	  IL_0111:  sub 
	  IL_0112:  ldloc.s 11
	  IL_0114:  sub 
	  IL_0115:  stloc.s 15
	  IL_0117:  br.s IL_015d

	  IL_0119:  ldloc.s 13
	  IL_011b:  stloc.s 14
	  IL_011d:  ldloc.1 
	  IL_011e:  ldc.i4.1 
	  IL_011f:  sub 
	  IL_0120:  ldloc.s 11
	  IL_0122:  sub 
	  IL_0123:  stloc.s 15
	  IL_0125:  br.s IL_015d

	  IL_0127:  ldloc.s 11
	  IL_0129:  stloc.s 14
	  IL_012b:  ldloc.s 13
	  IL_012d:  stloc.s 15
	  IL_012f:  br.s IL_015d

	  IL_0131:  ldloc.s 11
	  IL_0133:  stloc.s 14
	  IL_0135:  ldloc.1 
	  IL_0136:  ldc.i4.1 
	  IL_0137:  sub 
	  IL_0138:  ldloc.s 13
	  IL_013a:  sub 
	  IL_013b:  stloc.s 15
	  IL_013d:  br.s IL_015d

	  IL_013f:  ldloc.0 
	  IL_0140:  ldc.i4.1 
	  IL_0141:  sub 
	  IL_0142:  ldloc.s 11
	  IL_0144:  sub 
	  IL_0145:  stloc.s 14
	  IL_0147:  ldloc.1 
	  IL_0148:  ldc.i4.1 
	  IL_0149:  sub 
	  IL_014a:  ldloc.s 13
	  IL_014c:  sub 
	  IL_014d:  stloc.s 15
	  IL_014f:  br.s IL_015d

	  IL_0151:  ldloc.0 
	  IL_0152:  ldc.i4.1 
	  IL_0153:  sub 
	  IL_0154:  ldloc.s 11
	  IL_0156:  sub 
	  IL_0157:  stloc.s 14
	  IL_0159:  ldloc.s 13
	  IL_015b:  stloc.s 15
	  IL_015d:  ldloc.s 7
	  IL_015f:  ldloc.s 15
	  IL_0161:  conv.i8 
	  IL_0162:  ldloc.s 9
	  IL_0164:  conv.i8 
	  IL_0165:  mul 
	  IL_0166:  conv.i 
	  IL_0167:  add 
	  IL_0168:  ldloc.s 14
	  IL_016a:  ldc.i4.3 
	  IL_016b:  mul 
	  IL_016c:  add 
	  IL_016d:  stloc.s 16
	  IL_016f:  ldloc.s 12
	  IL_0171:  ldloc.s 13
	  IL_0173:  ldc.i4.3 
	  IL_0174:  mul 
	  IL_0175:  add 
	  IL_0176:  dup 
	  IL_0177:  ldloc.s 16
	  IL_0179:  ldind.u1 
	  IL_017a:  stind.i1 
	  IL_017b:  dup 
	  IL_017c:  ldc.i4.1 
	  IL_017d:  add 
	  IL_017e:  ldloc.s 16
	  IL_0180:  ldc.i4.1 
	  IL_0181:  add 
	  IL_0182:  ldind.u1 
	  IL_0183:  stind.i1 
	  IL_0184:  ldc.i4.2 
	  IL_0185:  add 
	  IL_0186:  ldloc.s 16
	  IL_0188:  ldc.i4.2 
	  IL_0189:  add 
	  IL_018a:  ldind.u1 
	  IL_018b:  stind.i1 
	  IL_018c:  ldloc.s 13
	  IL_018e:  ldc.i4.1 
	  IL_018f:  add 
	  IL_0190:  stloc.s 13
	  IL_0192:  ldloc.s 13
	  IL_0194:  ldloc.2 
	  IL_0195:  blt IL_00d7

	  IL_019a:  ldloc.s 11
	  IL_019c:  ldc.i4.1 
	  IL_019d:  add 
	  IL_019e:  stloc.s 11
	  IL_01a0:  ldloc.s 11
	  IL_01a2:  ldloc.3 
	  IL_01a3:  blt IL_00c2

	  IL_01a8:  leave.s IL_01bc

	} // end .try 0
	finally  { // 0
	  IL_01aa:  ldarg.0 
	  IL_01ab:  ldloc.s 5
	  IL_01ad:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	  IL_01b2:  ldloc.s 4
	  IL_01b4:  ldloc.s 6
	  IL_01b6:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	  IL_01bb:  endfinally 
	} // end handler 0
	IL_01bc:  ldloc.s 4
	IL_01be:  ret 
    } // end of method ImageFitter::Orient

    // method line 92
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap ConvertIndexed (class [System.Drawing]System.Drawing.Bitmap src)  cil managed 
    {
        // Method begins at RVA 0x7740
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::TryConvertIndexed(class [System.Drawing]System.Drawing.Bitmap)
	IL_0006:  ret 
    } // end of method ImageFitter::ConvertIndexed

    // method line 93
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap TryConvertIndexed (class [System.Drawing]System.Drawing.Bitmap src)  cil managed 
    {
        // Method begins at RVA 0x7748
	// Code size 609 (0x261)
	.maxstack 6
	.locals init (
		int32	V_0,
		valuetype [System.Drawing]System.Drawing.Color[]	V_1,
		unsigned int8[]	V_2,
		int32	V_3,
		int32	V_4,
		valuetype [System.Drawing]System.Drawing.Rectangle	V_5,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_6,
		class [System.Drawing]System.Drawing.Bitmap	V_7,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_8,
		class [System.Drawing]System.Drawing.Bitmap	V_9,
		int32	V_10,
		valuetype [System.Drawing]System.Drawing.Color	V_11,
		int32	V_12,
		unsigned int8[]	V_13,
		unsigned int8[]	V_14,
		int32	V_15,
		int32	V_16,
		int32	V_17)
	.try { // 1
	  IL_0000:  ldarg.0 
	  IL_0001:  callvirt instance valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat class [System.Drawing]System.Drawing.Image::get_PixelFormat()
	  IL_0006:  call int32 class [System.Drawing]System.Drawing.Image::GetPixelFormatSize(valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	  IL_000b:  stloc.0 
	  IL_000c:  ldloc.0 
	  IL_000d:  ldc.i4.1 
	  IL_000e:  beq.s IL_0020

	  IL_0010:  ldloc.0 
	  IL_0011:  ldc.i4.4 
	  IL_0012:  beq.s IL_0020

	  IL_0014:  ldloc.0 
	  IL_0015:  ldc.i4.8 
	  IL_0016:  beq.s IL_0020

	  IL_0018:  ldnull 
	  IL_0019:  stloc.s 9
	  IL_001b:  leave IL_025e

	  IL_0020:  ldarg.0 
	  IL_0021:  callvirt instance class [System.Drawing]System.Drawing.Imaging.ColorPalette class [System.Drawing]System.Drawing.Image::get_Palette()
	  IL_0026:  callvirt instance valuetype [System.Drawing]System.Drawing.Color[] class [System.Drawing]System.Drawing.Imaging.ColorPalette::get_Entries()
	  IL_002b:  stloc.1 
	  IL_002c:  ldloc.1 
	  IL_002d:  ldlen 
	  IL_002e:  brtrue.s IL_0038

	  IL_0030:  ldnull 
	  IL_0031:  stloc.s 9
	  IL_0033:  leave IL_025e

	  IL_0038:  ldc.i4 768
	  IL_003d:  newarr [mscorlib]System.Byte
	  IL_0042:  stloc.2 
	  IL_0043:  ldc.i4.0 
	  IL_0044:  stloc.s 10
	  IL_0046:  br IL_00e8

	  IL_004b:  ldloc.s 10
	  IL_004d:  ldloc.1 
	  IL_004e:  ldlen 
	  IL_004f:  conv.i4 
	  IL_0050:  blt.s IL_0059

	  IL_0052:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Black()
	  IL_0057:  br.s IL_0061

	  IL_0059:  ldloc.1 
	  IL_005a:  ldloc.s 10
	  IL_005c:  ldelem [System.Drawing]System.Drawing.Color
	  IL_0061:  stloc.s 11
	  IL_0063:  ldloca.s 11
	  IL_0065:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_A()
	  IL_006a:  stloc.s 12
	  IL_006c:  ldloc.2 
	  IL_006d:  ldloc.s 10
	  IL_006f:  ldc.i4.3 
	  IL_0070:  mul 
	  IL_0071:  ldloca.s 11
	  IL_0073:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_B()
	  IL_0078:  ldloc.s 12
	  IL_007a:  mul 
	  IL_007b:  ldc.i4 255
	  IL_0080:  ldc.i4 255
	  IL_0085:  ldloc.s 12
	  IL_0087:  sub 
	  IL_0088:  mul 
	  IL_0089:  add 
	  IL_008a:  ldc.i4 255
	  IL_008f:  div 
	  IL_0090:  conv.u1 
	  IL_0091:  stelem.i1 
	  IL_0092:  ldloc.2 
	  IL_0093:  ldloc.s 10
	  IL_0095:  ldc.i4.3 
	  IL_0096:  mul 
	  IL_0097:  ldc.i4.1 
	  IL_0098:  add 
	  IL_0099:  ldloca.s 11
	  IL_009b:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_G()
	  IL_00a0:  ldloc.s 12
	  IL_00a2:  mul 
	  IL_00a3:  ldc.i4 255
	  IL_00a8:  ldc.i4 255
	  IL_00ad:  ldloc.s 12
	  IL_00af:  sub 
	  IL_00b0:  mul 
	  IL_00b1:  add 
	  IL_00b2:  ldc.i4 255
	  IL_00b7:  div 
	  IL_00b8:  conv.u1 
	  IL_00b9:  stelem.i1 
	  IL_00ba:  ldloc.2 
	  IL_00bb:  ldloc.s 10
	  IL_00bd:  ldc.i4.3 
	  IL_00be:  mul 
	  IL_00bf:  ldc.i4.2 
	  IL_00c0:  add 
	  IL_00c1:  ldloca.s 11
	  IL_00c3:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_R()
	  IL_00c8:  ldloc.s 12
	  IL_00ca:  mul 
	  IL_00cb:  ldc.i4 255
	  IL_00d0:  ldc.i4 255
	  IL_00d5:  ldloc.s 12
	  IL_00d7:  sub 
	  IL_00d8:  mul 
	  IL_00d9:  add 
	  IL_00da:  ldc.i4 255
	  IL_00df:  div 
	  IL_00e0:  conv.u1 
	  IL_00e1:  stelem.i1 
	  IL_00e2:  ldloc.s 10
	  IL_00e4:  ldc.i4.1 
	  IL_00e5:  add 
	  IL_00e6:  stloc.s 10
	  IL_00e8:  ldloc.s 10
	  IL_00ea:  ldc.i4 256
	  IL_00ef:  blt IL_004b

	  IL_00f4:  ldarg.0 
	  IL_00f5:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_00fa:  stloc.3 
	  IL_00fb:  ldarg.0 
	  IL_00fc:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_0101:  stloc.s 4
	  IL_0103:  ldloca.s 5
	  IL_0105:  ldc.i4.0 
	  IL_0106:  ldc.i4.0 
	  IL_0107:  ldloc.3 
	  IL_0108:  ldloc.s 4
	  IL_010a:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_010f:  ldarg.0 
	  IL_0110:  ldloc.s 5
	  IL_0112:  ldc.i4.1 
	  IL_0113:  ldarg.0 
	  IL_0114:  callvirt instance valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat class [System.Drawing]System.Drawing.Image::get_PixelFormat()
	  IL_0119:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	  IL_011e:  stloc.s 6
	  IL_0120:  ldloc.3 
	  IL_0121:  ldloc.s 4
	  IL_0123:  ldc.i4 137224
	  IL_0128:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	  IL_012d:  stloc.s 7
	  IL_012f:  ldloc.s 7
	  IL_0131:  ldloc.s 5
	  IL_0133:  ldc.i4.2 
	  IL_0134:  ldc.i4 137224
	  IL_0139:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	  IL_013e:  stloc.s 8
	  .try { // 0
	    IL_0140:  ldloc.s 6
	    IL_0142:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	    IL_0147:  call int32 class [mscorlib]System.Math::Abs(int32)
	    IL_014c:  newarr [mscorlib]System.Byte
	    IL_0151:  stloc.s 13
	    IL_0153:  ldloc.s 8
	    IL_0155:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	    IL_015a:  call int32 class [mscorlib]System.Math::Abs(int32)
	    IL_015f:  newarr [mscorlib]System.Byte
	    IL_0164:  stloc.s 14
	    IL_0166:  ldc.i4.0 
	    IL_0167:  stloc.s 15
	    IL_0169:  br IL_0235

	    IL_016e:  ldloc.s 6
	    IL_0170:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	    IL_0175:  ldloc.s 15
	    IL_0177:  ldloc.s 6
	    IL_0179:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	    IL_017e:  mul 
	    IL_017f:  call native int native int::op_Addition(native int, int32)
	    IL_0184:  ldloc.s 13
	    IL_0186:  ldc.i4.0 
	    IL_0187:  ldloc.s 13
	    IL_0189:  ldlen 
	    IL_018a:  conv.i4 
	    IL_018b:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(native int, unsigned int8[], int32, int32)
	    IL_0190:  ldc.i4.0 
	    IL_0191:  stloc.s 16
	    IL_0193:  br.s IL_0208

	    IL_0195:  ldloc.0 
	    IL_0196:  ldc.i4.8 
	    IL_0197:  beq.s IL_01cc

	    IL_0199:  ldloc.0 
	    IL_019a:  ldc.i4.4 
	    IL_019b:  beq.s IL_01b2

	    IL_019d:  ldloc.s 13
	    IL_019f:  ldloc.s 16
	    IL_01a1:  ldc.i4.3 
	    IL_01a2:  shr 
	    IL_01a3:  ldelem.u1 
	    IL_01a4:  ldc.i4.7 
	    IL_01a5:  ldloc.s 16
	    IL_01a7:  ldc.i4.7 
	    IL_01a8:  and 
	    IL_01a9:  sub 
	    IL_01aa:  ldc.i4.s 0x1f
	    IL_01ac:  and 
	    IL_01ad:  shr 
	    IL_01ae:  ldc.i4.1 
	    IL_01af:  and 
	    IL_01b0:  br.s IL_01d1

	    IL_01b2:  ldloc.s 13
	    IL_01b4:  ldloc.s 16
	    IL_01b6:  ldc.i4.1 
	    IL_01b7:  shr 
	    IL_01b8:  ldelem.u1 
	    IL_01b9:  ldloc.s 16
	    IL_01bb:  ldc.i4.1 
	    IL_01bc:  and 
	    IL_01bd:  brfalse.s IL_01c2

	    IL_01bf:  ldc.i4.0 
	    IL_01c0:  br.s IL_01c3

	    IL_01c2:  ldc.i4.4 
	    IL_01c3:  ldc.i4.s 0x1f
	    IL_01c5:  and 
	    IL_01c6:  shr 
	    IL_01c7:  ldc.i4.s 0x0f
	    IL_01c9:  and 
	    IL_01ca:  br.s IL_01d1

	    IL_01cc:  ldloc.s 13
	    IL_01ce:  ldloc.s 16
	    IL_01d0:  ldelem.u1 
	    IL_01d1:  stloc.s 17
	    IL_01d3:  ldloc.s 14
	    IL_01d5:  ldloc.s 16
	    IL_01d7:  ldc.i4.3 
	    IL_01d8:  mul 
	    IL_01d9:  ldloc.2 
	    IL_01da:  ldloc.s 17
	    IL_01dc:  ldc.i4.3 
	    IL_01dd:  mul 
	    IL_01de:  ldelem.u1 
	    IL_01df:  stelem.i1 
	    IL_01e0:  ldloc.s 14
	    IL_01e2:  ldloc.s 16
	    IL_01e4:  ldc.i4.3 
	    IL_01e5:  mul 
	    IL_01e6:  ldc.i4.1 
	    IL_01e7:  add 
	    IL_01e8:  ldloc.2 
	    IL_01e9:  ldloc.s 17
	    IL_01eb:  ldc.i4.3 
	    IL_01ec:  mul 
	    IL_01ed:  ldc.i4.1 
	    IL_01ee:  add 
	    IL_01ef:  ldelem.u1 
	    IL_01f0:  stelem.i1 
	    IL_01f1:  ldloc.s 14
	    IL_01f3:  ldloc.s 16
	    IL_01f5:  ldc.i4.3 
	    IL_01f6:  mul 
	    IL_01f7:  ldc.i4.2 
	    IL_01f8:  add 
	    IL_01f9:  ldloc.2 
	    IL_01fa:  ldloc.s 17
	    IL_01fc:  ldc.i4.3 
	    IL_01fd:  mul 
	    IL_01fe:  ldc.i4.2 
	    IL_01ff:  add 
	    IL_0200:  ldelem.u1 
	    IL_0201:  stelem.i1 
	    IL_0202:  ldloc.s 16
	    IL_0204:  ldc.i4.1 
	    IL_0205:  add 
	    IL_0206:  stloc.s 16
	    IL_0208:  ldloc.s 16
	    IL_020a:  ldloc.3 
	    IL_020b:  blt.s IL_0195

	    IL_020d:  ldloc.s 14
	    IL_020f:  ldc.i4.0 
	    IL_0210:  ldloc.s 8
	    IL_0212:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	    IL_0217:  ldloc.s 15
	    IL_0219:  ldloc.s 8
	    IL_021b:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	    IL_0220:  mul 
	    IL_0221:  call native int native int::op_Addition(native int, int32)
	    IL_0226:  ldloc.s 14
	    IL_0228:  ldlen 
	    IL_0229:  conv.i4 
	    IL_022a:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(unsigned int8[], int32, native int, int32)
	    IL_022f:  ldloc.s 15
	    IL_0231:  ldc.i4.1 
	    IL_0232:  add 
	    IL_0233:  stloc.s 15
	    IL_0235:  ldloc.s 15
	    IL_0237:  ldloc.s 4
	    IL_0239:  blt IL_016e

	    IL_023e:  leave.s IL_0252

	  } // end .try 0
	  finally  { // 0
	    IL_0240:  ldarg.0 
	    IL_0241:  ldloc.s 6
	    IL_0243:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	    IL_0248:  ldloc.s 7
	    IL_024a:  ldloc.s 8
	    IL_024c:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	    IL_0251:  endfinally 
	  } // end handler 0
	  IL_0252:  ldloc.s 7
	  IL_0254:  stloc.s 9
	  IL_0256:  leave.s IL_025e

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0258:  pop 
	  IL_0259:  ldnull 
	  IL_025a:  stloc.s 9
	  IL_025c:  leave.s IL_025e

	} // end handler 1
	IL_025e:  ldloc.s 9
	IL_0260:  ret 
    } // end of method ImageFitter::TryConvertIndexed

    // method line 94
    .method public static hidebysig 
           default int32 ReadJpegOrientation (unsigned int8[] b)  cil managed 
    {
        // Method begins at RVA 0x79ec
	// Code size 438 (0x1b6)
	.maxstack 4
	.locals init (
		class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		class [mscorlib]System.Func`2<int32, int32>	V_6,
		class [mscorlib]System.Func`2<int32, int32>	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		int32	V_12)
	IL_0000:  newobj instance void class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	.try { // 0
	  IL_000d:  ldloc.0 
	  IL_000e:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_0013:  ldlen 
	  IL_0014:  conv.i4 
	  IL_0015:  ldc.i4.4 
	  IL_0016:  blt.s IL_0036

	  IL_0018:  ldloc.0 
	  IL_0019:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_001e:  ldc.i4.0 
	  IL_001f:  ldelem.u1 
	  IL_0020:  ldc.i4 255
	  IL_0025:  bne.un.s IL_0036

	  IL_0027:  ldloc.0 
	  IL_0028:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_002d:  ldc.i4.1 
	  IL_002e:  ldelem.u1 
	  IL_002f:  ldc.i4 216
	  IL_0034:  beq.s IL_003d

	  IL_0036:  ldc.i4.0 
	  IL_0037:  stloc.2 
	  IL_0038:  leave IL_01b4

	  IL_003d:  ldc.i4.2 
	  IL_003e:  stloc.1 
	  IL_003f:  br IL_018c

	  IL_0044:  ldloc.0 
	  IL_0045:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_004a:  ldloc.1 
	  IL_004b:  ldc.i4.1 
	  IL_004c:  add 
	  IL_004d:  ldelem.u1 
	  IL_004e:  stloc.3 
	  IL_004f:  ldloc.3 
	  IL_0050:  ldc.i4 218
	  IL_0055:  beq IL_01ab

	  IL_005a:  ldloc.3 
	  IL_005b:  ldc.i4 217
	  IL_0060:  beq IL_01ab

	  IL_0065:  ldloc.0 
	  IL_0066:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_006b:  ldloc.1 
	  IL_006c:  ldc.i4.2 
	  IL_006d:  add 
	  IL_006e:  ldelem.u1 
	  IL_006f:  ldc.i4.8 
	  IL_0070:  shl 
	  IL_0071:  ldloc.0 
	  IL_0072:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_0077:  ldloc.1 
	  IL_0078:  ldc.i4.3 
	  IL_0079:  add 
	  IL_007a:  ldelem.u1 
	  IL_007b:  or 
	  IL_007c:  stloc.s 4
	  IL_007e:  ldloc.3 
	  IL_007f:  ldc.i4 225
	  IL_0084:  bne.un IL_0185

	  IL_0089:  ldloc.s 4
	  IL_008b:  ldc.i4.8 
	  IL_008c:  ble IL_0185

	  IL_0091:  ldloc.0 
	  IL_0092:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_0097:  ldloc.1 
	  IL_0098:  ldc.i4.4 
	  IL_0099:  add 
	  IL_009a:  ldelem.u1 
	  IL_009b:  ldc.i4.s 0x45
	  IL_009d:  bne.un IL_0185

	  IL_00a2:  ldloc.0 
	  IL_00a3:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_00a8:  ldloc.1 
	  IL_00a9:  ldc.i4.5 
	  IL_00aa:  add 
	  IL_00ab:  ldelem.u1 
	  IL_00ac:  ldc.i4.s 0x78
	  IL_00ae:  bne.un IL_0185

	  IL_00b3:  ldloc.0 
	  IL_00b4:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_00b9:  ldloc.1 
	  IL_00ba:  ldc.i4.6 
	  IL_00bb:  add 
	  IL_00bc:  ldelem.u1 
	  IL_00bd:  ldc.i4.s 0x69
	  IL_00bf:  bne.un IL_0185

	  IL_00c4:  ldloc.0 
	  IL_00c5:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_00ca:  ldloc.1 
	  IL_00cb:  ldc.i4.7 
	  IL_00cc:  add 
	  IL_00cd:  ldelem.u1 
	  IL_00ce:  ldc.i4.s 0x66
	  IL_00d0:  bne.un IL_0185

	  IL_00d5:  newobj instance void class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'.ctor'()
	  IL_00da:  dup 
	  IL_00db:  ldloc.0 
	  IL_00dc:  stfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	  IL_00e1:  ldloc.1 
	  IL_00e2:  ldc.i4.s 0x0a
	  IL_00e4:  add 
	  IL_00e5:  stloc.s 5
	  IL_00e7:  dup 
	  IL_00e8:  dup 
	  IL_00e9:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	  IL_00ee:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_00f3:  ldloc.s 5
	  IL_00f5:  ldelem.u1 
	  IL_00f6:  ldc.i4.s 0x49
	  IL_00f8:  ceq 
	  IL_00fa:  stfld bool SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::le
	  IL_00ff:  dup 
	  IL_0100:  ldftn instance int32 class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'<ReadJpegOrientation>b__0'(int32)
	  IL_0106:  newobj instance void class [mscorlib]System.Func`2<int32, int32>::'.ctor'(object, native int)
	  IL_010b:  stloc.s 6
	  IL_010d:  ldftn instance int32 class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'<ReadJpegOrientation>b__1'(int32)
	  IL_0113:  newobj instance void class [mscorlib]System.Func`2<int32, int32>::'.ctor'(object, native int)
	  IL_0118:  stloc.s 7
	  IL_011a:  ldloc.s 5
	  IL_011c:  ldloc.s 7
	  IL_011e:  ldloc.s 5
	  IL_0120:  ldc.i4.4 
	  IL_0121:  add 
	  IL_0122:  callvirt instance !1 class [mscorlib]System.Func`2<int32, int32>::Invoke(!0)
	  IL_0127:  add 
	  IL_0128:  stloc.s 8
	  IL_012a:  ldloc.s 6
	  IL_012c:  ldloc.s 8
	  IL_012e:  callvirt instance !1 class [mscorlib]System.Func`2<int32, int32>::Invoke(!0)
	  IL_0133:  stloc.s 9
	  IL_0135:  ldc.i4.0 
	  IL_0136:  stloc.s 10
	  IL_0138:  br.s IL_017b

	  IL_013a:  ldloc.s 8
	  IL_013c:  ldc.i4.2 
	  IL_013d:  add 
	  IL_013e:  ldloc.s 10
	  IL_0140:  ldc.i4.s 0x0c
	  IL_0142:  mul 
	  IL_0143:  add 
	  IL_0144:  stloc.s 11
	  IL_0146:  ldloc.s 6
	  IL_0148:  ldloc.s 11
	  IL_014a:  callvirt instance !1 class [mscorlib]System.Func`2<int32, int32>::Invoke(!0)
	  IL_014f:  ldc.i4 274
	  IL_0154:  bne.un.s IL_0175

	  IL_0156:  ldloc.s 6
	  IL_0158:  ldloc.s 11
	  IL_015a:  ldc.i4.8 
	  IL_015b:  add 
	  IL_015c:  callvirt instance !1 class [mscorlib]System.Func`2<int32, int32>::Invoke(!0)
	  IL_0161:  stloc.s 12
	  IL_0163:  ldloc.s 12
	  IL_0165:  ldc.i4.1 
	  IL_0166:  blt.s IL_016d

	  IL_0168:  ldloc.s 12
	  IL_016a:  ldc.i4.8 
	  IL_016b:  ble.s IL_0170

	  IL_016d:  ldc.i4.1 
	  IL_016e:  br.s IL_0172

	  IL_0170:  ldloc.s 12
	  IL_0172:  stloc.2 
	  IL_0173:  leave.s IL_01b4

	  IL_0175:  ldloc.s 10
	  IL_0177:  ldc.i4.1 
	  IL_0178:  add 
	  IL_0179:  stloc.s 10
	  IL_017b:  ldloc.s 10
	  IL_017d:  ldloc.s 9
	  IL_017f:  blt.s IL_013a

	  IL_0181:  ldc.i4.1 
	  IL_0182:  stloc.2 
	  IL_0183:  leave.s IL_01b4

	  IL_0185:  ldloc.1 
	  IL_0186:  ldc.i4.2 
	  IL_0187:  ldloc.s 4
	  IL_0189:  add 
	  IL_018a:  add 
	  IL_018b:  stloc.1 
	  IL_018c:  ldloc.1 
	  IL_018d:  ldc.i4.4 
	  IL_018e:  add 
	  IL_018f:  ldloc.0 
	  IL_0190:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_0195:  ldlen 
	  IL_0196:  conv.i4 
	  IL_0197:  bgt.s IL_01ab

	  IL_0199:  ldloc.0 
	  IL_019a:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	  IL_019f:  ldloc.1 
	  IL_01a0:  ldelem.u1 
	  IL_01a1:  ldc.i4 255
	  IL_01a6:  beq IL_0044

	  IL_01ab:  ldc.i4.1 
	  IL_01ac:  stloc.2 
	  IL_01ad:  leave.s IL_01b4

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_01af:  pop 
	  IL_01b0:  ldc.i4.0 
	  IL_01b1:  stloc.2 
	  IL_01b2:  leave.s IL_01b4

	} // end handler 0
	IL_01b4:  ldloc.2 
	IL_01b5:  ret 
    } // end of method ImageFitter::ReadJpegOrientation

    // method line 95
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.Size ReadSize (string path)  cil managed 
    {
        // Method begins at RVA 0x7bcc
	// Code size 59 (0x3b)
	.maxstack 4
	.locals init (
		class [mscorlib]System.IO.FileStream	V_0,
		class [System.Drawing]System.Drawing.Image	V_1,
		valuetype [System.Drawing]System.Drawing.Size	V_2)
	.try { // 2
	  IL_0000:  ldarg.0 
	  IL_0001:  ldc.i4.3 
	  IL_0002:  ldc.i4.1 
	  IL_0003:  ldc.i4.3 
	  IL_0004:  newobj instance void class [mscorlib]System.IO.FileStream::'.ctor'(string, valuetype [mscorlib]System.IO.FileMode, valuetype [mscorlib]System.IO.FileAccess, valuetype [mscorlib]System.IO.FileShare)
	  IL_0009:  stloc.0 
	  .try { // 1
	    IL_000a:  ldloc.0 
	    IL_000b:  ldc.i4.0 
	    IL_000c:  ldc.i4.0 
	    IL_000d:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream, bool, bool)
	    IL_0012:  stloc.1 
	    .try { // 0
	      IL_0013:  ldloc.1 
	      IL_0014:  callvirt instance valuetype [System.Drawing]System.Drawing.Size class [System.Drawing]System.Drawing.Image::get_Size()
	      IL_0019:  stloc.2 
	      IL_001a:  leave.s IL_0039

	    } // end .try 0
	    finally  { // 0
	      IL_001c:  ldloc.1 
	      IL_001d:  brfalse.s IL_0025

	      IL_001f:  ldloc.1 
	      IL_0020:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0025:  endfinally 
	    } // end handler 0
	  } // end .try 1
	  finally  { // 1
	    IL_0026:  ldloc.0 
	    IL_0027:  brfalse.s IL_002f

	    IL_0029:  ldloc.0 
	    IL_002a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_002f:  endfinally 
	  } // end handler 1
	} // end .try 2
	catch class [mscorlib]System.Object { // 2
	  IL_0030:  pop 
	  IL_0031:  ldsfld valuetype [System.Drawing]System.Drawing.Size [System.Drawing]System.Drawing.Size::Empty
	  IL_0036:  stloc.2 
	  IL_0037:  leave.s IL_0039

	} // end handler 2
	IL_0039:  ldloc.2 
	IL_003a:  ret 
    } // end of method ImageFitter::ReadSize

    // method line 96
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x7c3c
	// Code size 107 (0x6b)
	.maxstack 4
	IL_0000:  call class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo[] class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo::GetImageEncoders()
	IL_0005:  ldsfld class SizeFitResizer.ImageFitter/'<>c' SizeFitResizer.ImageFitter/'<>c'::'<>9'
	IL_000a:  ldftn instance bool class SizeFitResizer.ImageFitter/'<>c'::'<.cctor>b__27_0'(class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo)
	IL_0010:  newobj instance void class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo, bool>::'.ctor'(object, native int)
	IL_0015:  call !!0 class [System.Core]System.Linq.Enumerable::First<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_001a:  stsfld class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo SizeFitResizer.ImageFitter::JpegCodec
	IL_001f:  ldc.i4.8 
	IL_0020:  newarr [mscorlib]System.String
	IL_0025:  dup 
	IL_0026:  ldc.i4.0 
	IL_0027:  ldstr ".jpg"
	IL_002c:  stelem.ref 
	IL_002d:  dup 
	IL_002e:  ldc.i4.1 
	IL_002f:  ldstr ".jpeg"
	IL_0034:  stelem.ref 
	IL_0035:  dup 
	IL_0036:  ldc.i4.2 
	IL_0037:  ldstr ".png"
	IL_003c:  stelem.ref 
	IL_003d:  dup 
	IL_003e:  ldc.i4.3 
	IL_003f:  ldstr ".tif"
	IL_0044:  stelem.ref 
	IL_0045:  dup 
	IL_0046:  ldc.i4.4 
	IL_0047:  ldstr ".tiff"
	IL_004c:  stelem.ref 
	IL_004d:  dup 
	IL_004e:  ldc.i4.5 
	IL_004f:  ldstr ".bmp"
	IL_0054:  stelem.ref 
	IL_0055:  dup 
	IL_0056:  ldc.i4.6 
	IL_0057:  ldstr ".gif"
	IL_005c:  stelem.ref 
	IL_005d:  dup 
	IL_005e:  ldc.i4.7 
	IL_005f:  ldstr ".pdf"
	IL_0064:  stelem.ref 
	IL_0065:  stsfld string[] SizeFitResizer.ImageFitter::Extensions
	IL_006a:  ret 
    } // end of method ImageFitter::.cctor

  .class nested public auto ansi sealed serializable beforefieldinit '<>c'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static initonly  class SizeFitResizer.ImageFitter/'<>c' '<>9'

    // method line 253
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0xe636
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class SizeFitResizer.ImageFitter/'<>c'::'.ctor'()
	IL_0005:  stsfld class SizeFitResizer.ImageFitter/'<>c' SizeFitResizer.ImageFitter/'<>c'::'<>9'
	IL_000a:  ret 
    } // end of method <>c::.cctor

    // method line 254
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c::.ctor

    // method line 255
    .method public hidebysig 
           instance default bool '<.cctor>b__27_0' (class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo c)  cil managed 
    {
        // Method begins at RVA 0xe642
	// Code size 22 (0x16)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo::get_FormatID()
	IL_0006:  call class [System.Drawing]System.Drawing.Imaging.ImageFormat class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Jpeg()
	IL_000b:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Guid()
	IL_0010:  call bool valuetype [mscorlib]System.Guid::op_Equality(valuetype [mscorlib]System.Guid, valuetype [mscorlib]System.Guid)
	IL_0015:  ret 
    } // end of method <>c::<.cctor>b__27_0

  } // end of class <>c

  .class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass25_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  unsigned int8[] b

    // method line 256
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass25_0::.ctor

  } // end of class <>c__DisplayClass25_0

  .class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass25_1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  bool le
    .field  public  class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' 'CS$<>8__locals1'

    // method line 257
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass25_1::.ctor

    // method line 258
    .method public hidebysig 
           instance default int32 '<ReadJpegOrientation>b__0' (int32 o)  cil managed 
    {
        // Method begins at RVA 0xe65c
	// Code size 72 (0x48)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::le
	IL_0006:  brtrue.s IL_0028

	IL_0008:  ldarg.0 
	IL_0009:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_000e:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0013:  ldarg.1 
	IL_0014:  ldelem.u1 
	IL_0015:  ldc.i4.8 
	IL_0016:  shl 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_001d:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0022:  ldarg.1 
	IL_0023:  ldc.i4.1 
	IL_0024:  add 
	IL_0025:  ldelem.u1 
	IL_0026:  or 
	IL_0027:  ret 
	IL_0028:  ldarg.0 
	IL_0029:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_002e:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0033:  ldarg.1 
	IL_0034:  ldelem.u1 
	IL_0035:  ldarg.0 
	IL_0036:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_003b:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0040:  ldarg.1 
	IL_0041:  ldc.i4.1 
	IL_0042:  add 
	IL_0043:  ldelem.u1 
	IL_0044:  ldc.i4.8 
	IL_0045:  shl 
	IL_0046:  or 
	IL_0047:  ret 
    } // end of method <>c__DisplayClass25_1::<ReadJpegOrientation>b__0

    // method line 259
    .method public hidebysig 
           instance default int32 '<ReadJpegOrientation>b__1' (int32 o)  cil managed 
    {
        // Method begins at RVA 0xe6b0
	// Code size 148 (0x94)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::le
	IL_0006:  brtrue.s IL_004e

	IL_0008:  ldarg.0 
	IL_0009:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_000e:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0013:  ldarg.1 
	IL_0014:  ldelem.u1 
	IL_0015:  ldc.i4.s 0x18
	IL_0017:  shl 
	IL_0018:  ldarg.0 
	IL_0019:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_001e:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0023:  ldarg.1 
	IL_0024:  ldc.i4.1 
	IL_0025:  add 
	IL_0026:  ldelem.u1 
	IL_0027:  ldc.i4.s 0x10
	IL_0029:  shl 
	IL_002a:  or 
	IL_002b:  ldarg.0 
	IL_002c:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_0031:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0036:  ldarg.1 
	IL_0037:  ldc.i4.2 
	IL_0038:  add 
	IL_0039:  ldelem.u1 
	IL_003a:  ldc.i4.8 
	IL_003b:  shl 
	IL_003c:  or 
	IL_003d:  ldarg.0 
	IL_003e:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_0043:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0048:  ldarg.1 
	IL_0049:  ldc.i4.3 
	IL_004a:  add 
	IL_004b:  ldelem.u1 
	IL_004c:  or 
	IL_004d:  ret 
	IL_004e:  ldarg.0 
	IL_004f:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_0054:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0059:  ldarg.1 
	IL_005a:  ldelem.u1 
	IL_005b:  ldarg.0 
	IL_005c:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_0061:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0066:  ldarg.1 
	IL_0067:  ldc.i4.1 
	IL_0068:  add 
	IL_0069:  ldelem.u1 
	IL_006a:  ldc.i4.8 
	IL_006b:  shl 
	IL_006c:  or 
	IL_006d:  ldarg.0 
	IL_006e:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_0073:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_0078:  ldarg.1 
	IL_0079:  ldc.i4.2 
	IL_007a:  add 
	IL_007b:  ldelem.u1 
	IL_007c:  ldc.i4.s 0x10
	IL_007e:  shl 
	IL_007f:  or 
	IL_0080:  ldarg.0 
	IL_0081:  ldfld class SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0' SizeFitResizer.ImageFitter/'<>c__DisplayClass25_1'::'CS$<>8__locals1'
	IL_0086:  ldfld unsigned int8[] SizeFitResizer.ImageFitter/'<>c__DisplayClass25_0'::b
	IL_008b:  ldarg.1 
	IL_008c:  ldc.i4.3 
	IL_008d:  add 
	IL_008e:  ldelem.u1 
	IL_008f:  ldc.i4.s 0x18
	IL_0091:  shl 
	IL_0092:  or 
	IL_0093:  ret 
    } // end of method <>c__DisplayClass25_1::<ReadJpegOrientation>b__1

  } // end of class <>c__DisplayClass25_1

  } // end of class SizeFitResizer.ImageFitter
}

.namespace SizeFitResizer
{
  .class public auto ansi abstract sealed beforefieldinit PdfShrinker
  	extends [mscorlib]System.Object
  {

    // method line 97
    .method public static hidebysig 
           default int64 Cur (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0x7cb3
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0006:  brtrue.s IL_000f

	IL_0008:  ldarg.0 
	IL_0009:  ldfld int64 SizeFitResizer.PdfShrinker/Img::OrigLen
	IL_000e:  ret 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0015:  ldlen 
	IL_0016:  conv.i8 
	IL_0017:  ret 
    } // end of method PdfShrinker::Cur

    // method line 98
    .method public static hidebysig 
           default void PageStats (class SizeFitResizer.FitResult r, class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo> pages, class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img> cand, int64 limit)  cil managed 
    {
        // Method begins at RVA 0x7ccc
	// Code size 171 (0xab)
	.maxstack 5
	.locals init (
		class SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'	V_0,
		int64	V_1,
		int32	V_2,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>	V_3,
		class SizeFitResizer.PdfShrinker/PageInfo	V_4,
		int64	V_5,
		class [mscorlib]System.Func`2<int32, int64>	V_6)
	IL_0000:  newobj instance void class SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.2 
	IL_0008:  stfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::cand
	IL_000d:  ldc.i4.0 
	IL_000e:  conv.i8 
	IL_000f:  stloc.1 
	IL_0010:  ldc.i4.0 
	IL_0011:  stloc.2 
	IL_0012:  ldarg.1 
	IL_0013:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>::GetEnumerator()
	IL_0018:  stloc.3 
	.try { // 0
	  IL_0019:  br.s IL_0083

	  IL_001b:  ldloca.s 3
	  IL_001d:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>::get_Current()
	  IL_0022:  stloc.s 4
	  IL_0024:  ldloc.s 4
	  IL_0026:  ldfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	  IL_002b:  ldloc.s 4
	  IL_002d:  ldfld class [mscorlib]System.Collections.Generic.List`1<int32> SizeFitResizer.PdfShrinker/PageInfo::ImageNums
	  IL_0032:  ldloc.0 
	  IL_0033:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::cand
	  IL_0038:  dup 
	  IL_0039:  ldvirtftn instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::ContainsKey(!0)
	  IL_003f:  newobj instance void class [mscorlib]System.Func`2<int32, bool>::'.ctor'(object, native int)
	  IL_0044:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0049:  ldloc.0 
	  IL_004a:  ldfld class [mscorlib]System.Func`2<int32,int64> SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::'<>9__0'
	  IL_004f:  dup 
	  IL_0050:  brtrue.s IL_006a

	  IL_0052:  pop 
	  IL_0053:  ldloc.0 
	  IL_0054:  ldloc.0 
	  IL_0055:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::'<PageStats>b__0'(int32)
	  IL_005b:  newobj instance void class [mscorlib]System.Func`2<int32, int64>::'.ctor'(object, native int)
	  IL_0060:  dup 
	  IL_0061:  stloc.s 6
	  IL_0063:  stfld class [mscorlib]System.Func`2<int32,int64> SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::'<>9__0'
	  IL_0068:  ldloc.s 6
	  IL_006a:  call int64 class [System.Core]System.Linq.Enumerable::Sum<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	  IL_006f:  add 
	  IL_0070:  stloc.s 5
	  IL_0072:  ldloc.s 5
	  IL_0074:  ldloc.1 
	  IL_0075:  ble.s IL_007a

	  IL_0077:  ldloc.s 5
	  IL_0079:  stloc.1 
	  IL_007a:  ldloc.s 5
	  IL_007c:  ldarg.3 
	  IL_007d:  blt.s IL_0083

	  IL_007f:  ldloc.2 
	  IL_0080:  ldc.i4.1 
	  IL_0081:  add 
	  IL_0082:  stloc.2 
	  IL_0083:  ldloca.s 3
	  IL_0085:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>::MoveNext()
	  IL_008a:  brtrue.s IL_001b

	  IL_008c:  leave.s IL_009c

	} // end .try 0
	finally  { // 0
	  IL_008e:  ldloca.s 3
	  IL_0090:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>
	  IL_0096:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_009b:  endfinally 
	} // end handler 0
	IL_009c:  ldarg.0 
	IL_009d:  ldloc.1 
	IL_009e:  stfld int64 SizeFitResizer.FitResult::MaxPageBytes
	IL_00a3:  ldarg.0 
	IL_00a4:  ldloc.2 
	IL_00a5:  stfld int32 SizeFitResizer.FitResult::PagesOver
	IL_00aa:  ret 
    } // end of method PdfShrinker::PageStats

    // method line 99
    .method public static hidebysig 
           default string MB (int64 b)  cil managed 
    {
        // Method begins at RVA 0x7d94
	// Code size 81 (0x51)
	.maxstack 2
	.locals init (
		float64	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4 1000000
	IL_0006:  conv.i8 
	IL_0007:  bge.s IL_002d

	IL_0009:  ldarg.0 
	IL_000a:  conv.r8 
	IL_000b:  ldc.r8 1000.
	IL_0014:  div 
	IL_0015:  call float64 class [mscorlib]System.Math::Ceiling(float64)
	IL_001a:  stloc.0 
	IL_001b:  ldloca.s 0
	IL_001d:  call instance string float64::ToString()
	IL_0022:  ldstr "KB"
	IL_0027:  call string string::Concat(string, string)
	IL_002c:  ret 
	IL_002d:  ldarg.0 
	IL_002e:  conv.r8 
	IL_002f:  ldc.r8 1000000.
	IL_0038:  div 
	IL_0039:  stloc.0 
	IL_003a:  ldloca.s 0
	IL_003c:  ldstr "0.#"
	IL_0041:  call instance string float64::ToString(string)
	IL_0046:  ldstr "MB"
	IL_004b:  call string string::Concat(string, string)
	IL_0050:  ret 
    } // end of method PdfShrinker::MB

    // method line 100
    .method public static hidebysig 
           default string SkippedText (class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]> skipped)  cil managed 
    {
        // Method begins at RVA 0x7df4
	// Code size 98 (0x62)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]>::get_Count()
	IL_0006:  brtrue.s IL_000e

	IL_0008:  ldstr ""
	IL_000d:  ret 
	IL_000e:  ldstr ", "
	IL_0013:  ldarg.0 
	IL_0014:  ldsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__6_0'
	IL_0019:  dup 
	IL_001a:  brtrue.s IL_0033

	IL_001c:  pop 
	IL_001d:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	IL_0022:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<SkippedText>b__6_0'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>)
	IL_0028:  newobj instance void class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]>, int64>::'.ctor'(object, native int)
	IL_002d:  dup 
	IL_002e:  stsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__6_0'
	IL_0033:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderByDescending<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>, int64> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0038:  ldsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>,string> SizeFitResizer.PdfShrinker/'<>c'::'<>9__6_1'
	IL_003d:  dup 
	IL_003e:  brtrue.s IL_0057

	IL_0040:  pop 
	IL_0041:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	IL_0046:  ldftn instance string class SizeFitResizer.PdfShrinker/'<>c'::'<SkippedText>b__6_1'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>)
	IL_004c:  newobj instance void class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]>, string>::'.ctor'(object, native int)
	IL_0051:  dup 
	IL_0052:  stsfld class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>,string> SizeFitResizer.PdfShrinker/'<>c'::'<>9__6_1'
	IL_0057:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>, string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_005c:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	IL_0061:  ret 
    } // end of method PdfShrinker::SkippedText

    // method line 101
    .method public static hidebysig 
           default class SizeFitResizer.FitResult Process (string src, string dst, int64 maxBytes, bool perPage, int32 minQ, int32 maxQ, bool copyAsIs, class [mscorlib]System.Action`1<string> progress, valuetype [mscorlib]System.Threading.CancellationToken ct, [opt] int32 minEdge)  cil managed 
    {
	.param [10] = int32(0x00000000)
        // Method begins at RVA 0x7e64
	// Code size 3657 (0xe49)
	.maxstack 6
	.locals init (
		class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'	V_0,
		class SizeFitResizer.FitResult	V_1,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_2,
		class [System.Core]System.Collections.Generic.HashSet`1<int32>	V_3,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_4,
		class [System.Core]System.Collections.Generic.HashSet`1<int32>	V_5,
		class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>	V_6,
		class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]>	V_7,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>	V_8,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>	V_9,
		string	V_10,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Group>	V_11,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_12,
		class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>	V_13,
		int32	V_14,
		int32	V_15,
		class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>	V_16,
		string	V_17,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>	V_18,
		class SizeFitResizer.FitResult	V_19,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>	V_20,
		int32	V_21,
		class SizeFitResizer.Pdf.PObj	V_22,
		class SizeFitResizer.Pdf.PStream	V_23,
		string	V_24,
		class SizeFitResizer.Pdf.PRef	V_25,
		class SizeFitResizer.Pdf.PRef	V_26,
		class SizeFitResizer.Pdf.PDict	V_27,
		int32	V_28,
		class SizeFitResizer.Pdf.PStream	V_29,
		string	V_30,
		class SizeFitResizer.PdfShrinker/Img	V_31,
		int64[]	V_32,
		class SizeFitResizer.Pdf.PdfWriter	V_33,
		int64	V_34,
		class SizeFitResizer.PdfShrinker/Group	V_35,
		int64	V_36,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>	V_37,
		class SizeFitResizer.PdfShrinker/PageInfo	V_38,
		class SizeFitResizer.PdfShrinker/Group	V_39,
		int32	V_40,
		class SizeFitResizer.PdfShrinker/Img	V_41,
		class SizeFitResizer.Pdf.PStream	V_42,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>	V_43,
		class SizeFitResizer.PdfShrinker/Group	V_44,
		valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<class SizeFitResizer.PdfShrinker/Img, int64>	V_45,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.PdfShrinker/Img, int64>	V_46,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>	V_47,
		class SizeFitResizer.PdfShrinker/Img	V_48,
		class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'	V_49,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>	V_50,
		int32	V_51,
		bool	V_52,
		bool	V_53,
		class SizeFitResizer.PdfShrinker/Group	V_54,
		int64	V_55,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>	V_56,
		int64	V_57,
		float64	V_58,
		class SizeFitResizer.PdfShrinker/Img	V_59,
		int32	V_60,
		class [mscorlib]System.IO.FileStream	V_61,
		class [mscorlib]System.Exception	V_62)
	IL_0000:  newobj instance void class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.s 4
	IL_0009:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::minQ
	IL_000e:  ldloc.0 
	IL_000f:  ldarg.s 5
	IL_0011:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::maxQ
	IL_0016:  ldloc.0 
	IL_0017:  ldarg.s 9
	IL_0019:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::minEdge
	IL_001e:  ldloc.0 
	IL_001f:  ldarg.s 7
	IL_0021:  stfld class [mscorlib]System.Action`1<string> SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::progress
	IL_0026:  newobj instance void class SizeFitResizer.FitResult::'.ctor'()
	IL_002b:  dup 
	IL_002c:  ldarg.1 
	IL_002d:  stfld string SizeFitResizer.FitResult::OutPath
	IL_0032:  dup 
	IL_0033:  ldarg.0 
	IL_0034:  newobj instance void class [mscorlib]System.IO.FileInfo::'.ctor'(string)
	IL_0039:  call instance int64 class [mscorlib]System.IO.FileInfo::get_Length()
	IL_003e:  stfld int64 SizeFitResizer.FitResult::InBytes
	IL_0043:  dup 
	IL_0044:  ldc.i4.1 
	IL_0045:  stfld bool SizeFitResizer.FitResult::IsPdf
	IL_004a:  dup 
	IL_004b:  ldarg.3 
	IL_004c:  stfld bool SizeFitResizer.FitResult::PerPage
	IL_0051:  stloc.1 
	.try { // 12
	  IL_0052:  ldarg.1 
	  IL_0053:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	  IL_0058:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	  IL_005d:  pop 
	  IL_005e:  ldarg.s 6
	  IL_0060:  brfalse.s IL_0085

	  IL_0062:  ldarg.0 
	  IL_0063:  ldarg.1 
	  IL_0064:  ldc.i4.1 
	  IL_0065:  call void class [mscorlib]System.IO.File::Copy(string, string, bool)
	  IL_006a:  ldloc.1 
	  IL_006b:  ldloc.1 
	  IL_006c:  ldfld int64 SizeFitResizer.FitResult::InBytes
	  IL_0071:  stfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_0076:  ldloc.1 
	  IL_0077:  ldc.i4.0 
	  IL_0078:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_007d:  ldloc.1 
	  IL_007e:  stloc.s 19
	  IL_0080:  leave IL_0e46

	  IL_0085:  ldloc.1 
	  IL_0086:  ldfld int64 SizeFitResizer.FitResult::InBytes
	  IL_008b:  ldc.i4 2147483583
	  IL_0090:  conv.i8 
	  IL_0091:  ble.s IL_009e

	  IL_0093:  ldstr bytearray (
	32 00 47 00 42 00 00 ac 20 00 18 b1 94 b2 20 00  // 2.G.B... ..... .
	50 00 44 00 46 00 94 b2 20 00 98 cc ac b9 60 d5  // P.D.F... .....`.
	20 00 18 c2 20 00 c6 c5 4c c7 01 )               //  ... ...L..
	
	  IL_0098:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	  IL_009d:  throw 
	  IL_009e:  ldloc.0 
	  IL_009f:  ldfld class [mscorlib]System.Action`1<string> SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::progress
	  IL_00a4:  dup 
	  IL_00a5:  brtrue.s IL_00aa

	  IL_00a7:  pop 
	  IL_00a8:  br.s IL_00b4

	  IL_00aa:  ldstr bytearray (
	50 00 44 00 46 00 20 00 7d c7 94 b2 20 00 11 c9  // P.D.F. .}... ...
	26 20 01 )                                       // & .
	
	  IL_00af:  callvirt instance void class [mscorlib]System.Action`1<string>::Invoke(!0)
	  IL_00b4:  ldloc.0 
	  IL_00b5:  ldarg.0 
	  IL_00b6:  call unsigned int8[] class [mscorlib]System.IO.File::ReadAllBytes(string)
	  IL_00bb:  newobj instance void class SizeFitResizer.Pdf.PdfDoc::'.ctor'(unsigned int8[])
	  IL_00c0:  stfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	  IL_00c5:  ldloc.0 
	  IL_00c6:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	  IL_00cb:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	  IL_00d0:  ldstr "Encrypt"
	  IL_00d5:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	  IL_00da:  brfalse.s IL_00e7

	  IL_00dc:  ldstr bytearray (
	54 c5 38 d6 00 ac 20 00 78 ac b0 b9 20 00 50 00  // T.8... .x... .P.
	44 00 46 00 94 b2 20 00 98 cc ac b9 60 d5 20 00  // D.F... .....`. .
	18 c2 20 00 c6 c5 4c c7 01 )                     // .. ...L..
	
	  IL_00e1:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	  IL_00e6:  throw 
	  IL_00e7:  ldloc.0 
	  IL_00e8:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	  IL_00ed:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> class SizeFitResizer.Pdf.PdfDoc::get_ObjectNumbers()
	  IL_00f2:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_00f7:  stloc.2 
	  IL_00f8:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<int32>::'.ctor'()
	  IL_00fd:  stloc.3 
	  IL_00fe:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'()
	  IL_0103:  stloc.s 4
	  IL_0105:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<int32>::'.ctor'()
	  IL_010a:  stloc.s 5
	  IL_010c:  ldloc.2 
	  IL_010d:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	  IL_0112:  stloc.s 20
	  .try { // 1
	    IL_0114:  br IL_022b

	    IL_0119:  ldloca.s 20
	    IL_011b:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	    IL_0120:  stloc.s 21
	    .try { // 0
	      IL_0122:  ldloc.0 
	      IL_0123:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	      IL_0128:  ldloc.s 21
	      IL_012a:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	      IL_012f:  stloc.s 22
	      IL_0131:  leave.s IL_0139

	    } // end .try 0
	    catch class [mscorlib]System.Object { // 0
	      IL_0133:  pop 
	      IL_0134:  leave IL_022b

	    } // end handler 0
	    IL_0139:  ldloc.s 22
	    IL_013b:  isinst SizeFitResizer.Pdf.PStream
	    IL_0140:  stloc.s 23
	    IL_0142:  ldloc.s 23
	    IL_0144:  brfalse IL_0207

	    IL_0149:  ldloc.s 23
	    IL_014b:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	    IL_0150:  ldstr "Type"
	    IL_0155:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	    IL_015a:  stloc.s 24
	    IL_015c:  ldloc.s 24
	    IL_015e:  ldstr "XRef"
	    IL_0163:  call bool string::op_Equality(string, string)
	    IL_0168:  brtrue.s IL_0178

	    IL_016a:  ldloc.s 24
	    IL_016c:  ldstr "ObjStm"
	    IL_0171:  call bool string::op_Equality(string, string)
	    IL_0176:  brfalse.s IL_0186

	    IL_0178:  ldloc.3 
	    IL_0179:  ldloc.s 21
	    IL_017b:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Add(!0)
	    IL_0180:  pop 
	    IL_0181:  br IL_022b

	    IL_0186:  ldloc.s 23
	    IL_0188:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	    IL_018d:  ldstr "Subtype"
	    IL_0192:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	    IL_0197:  ldstr "Image"
	    IL_019c:  call bool string::op_Equality(string, string)
	    IL_01a1:  brfalse IL_022b

	    IL_01a6:  ldloc.s 4
	    IL_01a8:  ldloc.s 21
	    IL_01aa:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	    IL_01af:  ldloc.s 23
	    IL_01b1:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	    IL_01b6:  ldstr "SMask"
	    IL_01bb:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	    IL_01c0:  isinst SizeFitResizer.Pdf.PRef
	    IL_01c5:  stloc.s 25
	    IL_01c7:  ldloc.s 25
	    IL_01c9:  brfalse.s IL_01da

	    IL_01cb:  ldloc.s 5
	    IL_01cd:  ldloc.s 25
	    IL_01cf:  ldfld int32 SizeFitResizer.Pdf.PRef::Num
	    IL_01d4:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Add(!0)
	    IL_01d9:  pop 
	    IL_01da:  ldloc.s 23
	    IL_01dc:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	    IL_01e1:  ldstr "Mask"
	    IL_01e6:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	    IL_01eb:  isinst SizeFitResizer.Pdf.PRef
	    IL_01f0:  stloc.s 26
	    IL_01f2:  ldloc.s 26
	    IL_01f4:  brfalse.s IL_022b

	    IL_01f6:  ldloc.s 5
	    IL_01f8:  ldloc.s 26
	    IL_01fa:  ldfld int32 SizeFitResizer.Pdf.PRef::Num
	    IL_01ff:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Add(!0)
	    IL_0204:  pop 
	    IL_0205:  br.s IL_022b

	    IL_0207:  ldloc.s 22
	    IL_0209:  isinst SizeFitResizer.Pdf.PDict
	    IL_020e:  stloc.s 27
	    IL_0210:  ldloc.s 27
	    IL_0212:  brfalse.s IL_022b

	    IL_0214:  ldloc.s 27
	    IL_0216:  ldstr "Linearized"
	    IL_021b:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	    IL_0220:  brfalse.s IL_022b

	    IL_0222:  ldloc.3 
	    IL_0223:  ldloc.s 21
	    IL_0225:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Add(!0)
	    IL_022a:  pop 
	    IL_022b:  ldloca.s 20
	    IL_022d:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	    IL_0232:  brtrue IL_0119

	    IL_0237:  leave.s IL_0247

	  } // end .try 1
	  finally  { // 1
	    IL_0239:  ldloca.s 20
	    IL_023b:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	    IL_0241:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0246:  endfinally 
	  } // end handler 1
	  IL_0247:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::'.ctor'()
	  IL_024c:  stloc.s 6
	  IL_024e:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]>::'.ctor'()
	  IL_0253:  stloc.s 7
	  IL_0255:  ldloc.s 4
	  IL_0257:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	  IL_025c:  stloc.s 20
	  .try { // 2
	    IL_025e:  br IL_031a

	    IL_0263:  ldloca.s 20
	    IL_0265:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	    IL_026a:  stloc.s 28
	    IL_026c:  ldloc.0 
	    IL_026d:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	    IL_0272:  ldloc.s 28
	    IL_0274:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	    IL_0279:  castclass SizeFitResizer.Pdf.PStream
	    IL_027e:  stloc.s 29
	    IL_0280:  ldnull 
	    IL_0281:  stloc.s 30
	    IL_0283:  ldloc.s 5
	    IL_0285:  ldloc.s 28
	    IL_0287:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Contains(!0)
	    IL_028c:  brtrue.s IL_02a1

	    IL_028e:  ldloc.0 
	    IL_028f:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	    IL_0294:  ldloc.s 28
	    IL_0296:  ldloc.s 29
	    IL_0298:  ldloca.s 30
	    IL_029a:  call class SizeFitResizer.PdfShrinker/Img class SizeFitResizer.PdfShrinker::Candidate(class SizeFitResizer.Pdf.PdfDoc, int32, class SizeFitResizer.Pdf.PStream, [out] string&)
	    IL_029f:  br.s IL_02a2

	    IL_02a1:  ldnull 
	    IL_02a2:  stloc.s 31
	    IL_02a4:  ldloc.s 5
	    IL_02a6:  ldloc.s 28
	    IL_02a8:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Contains(!0)
	    IL_02ad:  brfalse.s IL_02b6

	    IL_02af:  ldstr bytearray (
	2c d2 85 ba c4 b3 20 00 c8 b9 a4 c2 6c d0 01 )   // ,..... .....l..
	
	    IL_02b4:  stloc.s 30
	    IL_02b6:  ldloc.s 31
	    IL_02b8:  brfalse.s IL_02c7

	    IL_02ba:  ldloc.s 6
	    IL_02bc:  ldloc.s 28
	    IL_02be:  ldloc.s 31
	    IL_02c0:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::set_Item(!0, !1)
	    IL_02c5:  br.s IL_031a

	    IL_02c7:  ldloc.s 30
	    IL_02c9:  brfalse.s IL_031a

	    IL_02cb:  ldloc.s 29
	    IL_02cd:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	    IL_02d2:  ldc.i4 4096
	    IL_02d7:  ble.s IL_031a

	    IL_02d9:  ldloc.s 7
	    IL_02db:  ldloc.s 30
	    IL_02dd:  ldloca.s 32
	    IL_02df:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]>::TryGetValue(!0, [out] !1&)
	    IL_02e4:  brtrue.s IL_02f8

	    IL_02e6:  ldloc.s 7
	    IL_02e8:  ldloc.s 30
	    IL_02ea:  ldc.i4.2 
	    IL_02eb:  newarr [mscorlib]System.Int64
	    IL_02f0:  dup 
	    IL_02f1:  stloc.s 32
	    IL_02f3:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]>::set_Item(!0, !1)
	    IL_02f8:  ldloc.s 32
	    IL_02fa:  ldc.i4.0 
	    IL_02fb:  ldelema [mscorlib]System.Int64
	    IL_0300:  dup 
	    IL_0301:  ldind.i8 
	    IL_0302:  ldc.i4.1 
	    IL_0303:  conv.i8 
	    IL_0304:  add 
	    IL_0305:  stind.i8 
	    IL_0306:  ldloc.s 32
	    IL_0308:  ldc.i4.1 
	    IL_0309:  ldelema [mscorlib]System.Int64
	    IL_030e:  dup 
	    IL_030f:  ldind.i8 
	    IL_0310:  ldloc.s 29
	    IL_0312:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	    IL_0317:  conv.i8 
	    IL_0318:  add 
	    IL_0319:  stind.i8 
	    IL_031a:  ldloca.s 20
	    IL_031c:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	    IL_0321:  brtrue IL_0263

	    IL_0326:  leave.s IL_0336

	  } // end .try 2
	  finally  { // 2
	    IL_0328:  ldloca.s 20
	    IL_032a:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	    IL_0330:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0335:  endfinally 
	  } // end handler 2
	  IL_0336:  ldloc.0 
	  IL_0337:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	  IL_033c:  call class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo> class SizeFitResizer.PdfShrinker::PageList(class SizeFitResizer.Pdf.PdfDoc)
	  IL_0341:  stloc.s 8
	  IL_0343:  ldloc.1 
	  IL_0344:  ldloc.s 8
	  IL_0346:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>::get_Count()
	  IL_034b:  stfld int32 SizeFitResizer.FitResult::Pages
	  IL_0350:  ldloc.1 
	  IL_0351:  ldloc.s 4
	  IL_0353:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	  IL_0358:  stfld int32 SizeFitResizer.FitResult::ImgTotal
	  IL_035d:  ldloc.s 6
	  IL_035f:  callvirt instance class [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::get_Values()
	  IL_0364:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_0369:  stloc.s 9
	  IL_036b:  ldloc.s 7
	  IL_036d:  call string class SizeFitResizer.PdfShrinker::SkippedText(class [mscorlib]System.Collections.Generic.Dictionary`2<string,int64[]>)
	  IL_0372:  stloc.s 10
	  IL_0374:  ldloc.s 9
	  IL_0376:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_037b:  brtrue.s IL_03aa

	  IL_037d:  ldstr bytearray (
	e4 b2 dc c2 20 00 55 c5 95 cd 60 d5 20 00 18 c2  // .... .U...`. ...
	20 00 88 c7 94 b2 20 00 74 c7 f8 bb c0 c9 00 ac  //  ..... .t.......
	20 00 c6 c5 4c c7 01 )                           //  ...L..
	
	  IL_0382:  ldloc.s 10
	  IL_0384:  callvirt instance int32 string::get_Length()
	  IL_0389:  ldc.i4.0 
	  IL_038a:  bgt.s IL_0393

	  IL_038c:  ldstr bytearray (
	20 00 28 00 a4 c2 94 ce f8 bc 74 c7 20 00 44 c5  //  .(.......t. .D.
	cc b2 20 00 38 bb 1c c1 29 00 01 )               // .. .8...)..
	
	  IL_0391:  br.s IL_039f

	  IL_0393:  ldstr bytearray (
	20 00 14 20 20 00 04 c9 7c c7 20 00 18 c2 20 00  //  ..  ...|. ... .
	c6 c5 94 b2 20 00 74 c7 f8 bb c0 c9 3a 00 20 00  // .... .t.....:. .
	01 )                                             // .
	
	  IL_0398:  ldloc.s 10
	  IL_039a:  call string string::Concat(string, string)
	  IL_039f:  call string string::Concat(string, string)
	  IL_03a4:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	  IL_03a9:  throw 
	  IL_03aa:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Group>::'.ctor'()
	  IL_03af:  stloc.s 11
	  IL_03b1:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	  IL_03b6:  stloc.s 12
	  IL_03b8:  ldarg.3 
	  IL_03b9:  brtrue IL_0566

	  IL_03be:  ldnull 
	  IL_03bf:  newobj instance void class SizeFitResizer.Pdf.PdfWriter::'.ctor'(class [mscorlib]System.IO.Stream)
	  IL_03c4:  stloc.s 33
	  IL_03c6:  ldloc.s 33
	  IL_03c8:  ldloc.0 
	  IL_03c9:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	  IL_03ce:  ldloc.2 
	  IL_03cf:  ldloc.3 
	  IL_03d0:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::'.ctor'()
	  IL_03d5:  ldstr "1.4"
	  IL_03da:  call void class SizeFitResizer.PdfShrinker::WriteAll(class SizeFitResizer.Pdf.PdfWriter, class SizeFitResizer.Pdf.PdfDoc, class [mscorlib]System.Collections.Generic.List`1<int32>, class [System.Core]System.Collections.Generic.HashSet`1<int32>, class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img>, string)
	  IL_03df:  ldloc.s 7
	  IL_03e1:  callvirt instance class [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string, int64[]>::get_Values()
	  IL_03e6:  ldsfld class [mscorlib]System.Func`2<int64[],int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_11'
	  IL_03eb:  dup 
	  IL_03ec:  brtrue.s IL_0405

	  IL_03ee:  pop 
	  IL_03ef:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_03f4:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_11'(int64[])
	  IL_03fa:  newobj instance void class [mscorlib]System.Func`2<int64[], int64>::'.ctor'(object, native int)
	  IL_03ff:  dup 
	  IL_0400:  stsfld class [mscorlib]System.Func`2<int64[],int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_11'
	  IL_0405:  call int64 class [System.Core]System.Linq.Enumerable::Sum<int64[]> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	  IL_040a:  stloc.s 34
	  IL_040c:  newobj instance void class SizeFitResizer.PdfShrinker/Group::'.ctor'()
	  IL_0411:  dup 
	  IL_0412:  ldloc.s 9
	  IL_0414:  stfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	  IL_0419:  dup 
	  IL_041a:  ldloc.s 33
	  IL_041c:  ldfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	  IL_0421:  ldloc.s 9
	  IL_0423:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_12'
	  IL_0428:  dup 
	  IL_0429:  brtrue.s IL_0442

	  IL_042b:  pop 
	  IL_042c:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0431:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_12'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0437:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'(object, native int)
	  IL_043c:  dup 
	  IL_043d:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_12'
	  IL_0442:  call int64 class [System.Core]System.Linq.Enumerable::Sum<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	  IL_0447:  sub 
	  IL_0448:  ldloc.s 9
	  IL_044a:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_044f:  conv.i8 
	  IL_0450:  ldc.i4.s 0x78
	  IL_0452:  conv.i8 
	  IL_0453:  mul 
	  IL_0454:  add 
	  IL_0455:  stfld int64 SizeFitResizer.PdfShrinker/Group::Fixed
	  IL_045a:  stloc.s 35
	  IL_045c:  ldloc.s 35
	  IL_045e:  ldarg.2 
	  IL_045f:  conv.r8 
	  IL_0460:  ldc.r8 0.995
	  IL_0469:  mul 
	  IL_046a:  conv.i8 
	  IL_046b:  ldloc.s 35
	  IL_046d:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Fixed
	  IL_0472:  sub 
	  IL_0473:  stfld int64 SizeFitResizer.PdfShrinker/Group::Target
	  IL_0478:  ldloc.s 35
	  IL_047a:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Target
	  IL_047f:  ldloc.s 9
	  IL_0481:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_0486:  conv.i8 
	  IL_0487:  ldc.i4 800
	  IL_048c:  conv.i8 
	  IL_048d:  mul 
	  IL_048e:  bge IL_0558

	  IL_0493:  ldc.i4.0 
	  IL_0494:  conv.i8 
	  IL_0495:  ldloc.s 35
	  IL_0497:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Fixed
	  IL_049c:  ldloc.s 34
	  IL_049e:  sub 
	  IL_049f:  call int64 class [mscorlib]System.Math::Max(int64, int64)
	  IL_04a4:  stloc.s 36
	  IL_04a6:  ldloc.s 35
	  IL_04a8:  ldarg.2 
	  IL_04a9:  conv.r8 
	  IL_04aa:  ldc.r8 0.995
	  IL_04b3:  mul 
	  IL_04b4:  conv.i8 
	  IL_04b5:  ldloc.s 36
	  IL_04b7:  sub 
	  IL_04b8:  stfld int64 SizeFitResizer.PdfShrinker/Group::Target
	  IL_04bd:  ldloc.s 12
	  IL_04bf:  ldstr bytearray (
	04 c9 7c c7 20 00 18 c2 20 00 c6 c5 94 b2 20 00  // ..|. ... ..... .
	80 bd 84 bd 74 c7 20 00 01 )                     // ....t. ..
	
	  IL_04c4:  ldloc.s 35
	  IL_04c6:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Fixed
	  IL_04cb:  call string class SizeFitResizer.PdfShrinker::MB(int64)
	  IL_04d0:  ldloc.s 10
	  IL_04d2:  callvirt instance int32 string::get_Length()
	  IL_04d7:  ldc.i4.0 
	  IL_04d8:  bgt.s IL_04e1

	  IL_04da:  ldstr ""
	  IL_04df:  br.s IL_04f2

	  IL_04e1:  ldstr bytearray (
	20 00 28 00 74 c7 f8 bb c0 c9 3a 00 20 00 01 )   //  .(.t.....:. ..
	
	  IL_04e6:  ldloc.s 10
	  IL_04e8:  ldstr ")"
	  IL_04ed:  call string string::Concat(string, string, string)
	  IL_04f2:  call string string::Concat(string, string, string)
	  IL_04f7:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_04fc:  ldloc.s 35
	  IL_04fe:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Target
	  IL_0503:  ldloc.s 9
	  IL_0505:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_050a:  conv.i8 
	  IL_050b:  ldc.i4 800
	  IL_0510:  conv.i8 
	  IL_0511:  mul 
	  IL_0512:  bge.s IL_0558

	  IL_0514:  ldstr bytearray (
	74 c7 f8 bb c0 c9 20 00 7b 00 30 00 7d 00 1c ac  // t..... .{.0.}...
	7c b9 20 00 7b 00 31 00 7d 00 20 00 48 c5 d0 c5  // |. .{.1.}. .H...
	20 00 f4 b2 30 ae d0 c5 94 b2 20 00 30 ae 00 c9  //  ...0..... .0...
	74 c7 20 00 08 b1 34 bb 20 00 91 c7 4c c7 20 00  // t. ...4. ...L. .
	28 00 74 c7 f8 bb c0 c9 20 00 31 00 1c ac f9 b2  // (.t..... .1.....
	20 00 5c cd 8c c1 20 00 7d c5 20 00 31 00 4b 00  //  .\... .}. .1.K.
	42 00 20 00 44 d5 94 c6 29 00 01 )               // B. .D...)..
	
	  IL_0519:  ldloc.s 9
	  IL_051b:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_0520:  box [mscorlib]System.Int32
	  IL_0525:  ldarg.2 
	  IL_0526:  call string class SizeFitResizer.PdfShrinker::MB(int64)
	  IL_052b:  call string string::Format(string, object, object)
	  IL_0530:  ldloc.s 10
	  IL_0532:  callvirt instance int32 string::get_Length()
	  IL_0537:  ldc.i4.0 
	  IL_0538:  bgt.s IL_0541

	  IL_053a:  ldstr ""
	  IL_053f:  br.s IL_054d

	  IL_0541:  ldstr bytearray (
	20 00 14 20 20 00 04 c9 7c c7 20 00 18 c2 20 00  //  ..  ...|. ... .
	c6 c5 94 b2 20 00 74 c7 f8 bb c0 c9 3a 00 20 00  // .... .t.....:. .
	01 )                                             // .
	
	  IL_0546:  ldloc.s 10
	  IL_0548:  call string string::Concat(string, string)
	  IL_054d:  call string string::Concat(string, string)
	  IL_0552:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	  IL_0557:  throw 
	  IL_0558:  ldloc.s 11
	  IL_055a:  ldloc.s 35
	  IL_055c:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Group>::Add(!0)
	  IL_0561:  br IL_06a8

	  IL_0566:  ldloc.s 8
	  IL_0568:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>::get_Count()
	  IL_056d:  brtrue.s IL_057a

	  IL_056f:  ldstr bytearray (
	98 d3 74 c7 c0 c9 20 00 6c ad 70 c8 7c b9 20 00  // ..t... .l.p.|. .
	7d c7 44 c7 20 00 18 c2 20 00 c6 c5 4c c7 01 )   // }.D. ... ...L..
	
	  IL_0574:  newobj instance void class [mscorlib]System.Exception::'.ctor'(string)
	  IL_0579:  throw 
	  IL_057a:  ldloc.s 8
	  IL_057c:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>::GetEnumerator()
	  IL_0581:  stloc.s 37
	  .try { // 4
	    IL_0583:  br IL_068c

	    IL_0588:  ldloca.s 37
	    IL_058a:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>::get_Current()
	    IL_058f:  stloc.s 38
	    IL_0591:  newobj instance void class SizeFitResizer.PdfShrinker/Group::'.ctor'()
	    IL_0596:  stloc.s 39
	    IL_0598:  ldloc.s 38
	    IL_059a:  ldfld class [mscorlib]System.Collections.Generic.List`1<int32> SizeFitResizer.PdfShrinker/PageInfo::ImageNums
	    IL_059f:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	    IL_05a4:  stloc.s 20
	    .try { // 3
	      IL_05a6:  br.s IL_05fc

	      IL_05a8:  ldloca.s 20
	      IL_05aa:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	      IL_05af:  stloc.s 40
	      IL_05b1:  ldloc.s 6
	      IL_05b3:  ldloc.s 40
	      IL_05b5:  ldloca.s 41
	      IL_05b7:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::TryGetValue(!0, [out] !1&)
	      IL_05bc:  brfalse.s IL_05ce

	      IL_05be:  ldloc.s 39
	      IL_05c0:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	      IL_05c5:  ldloc.s 41
	      IL_05c7:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::Add(!0)
	      IL_05cc:  br.s IL_05fc

	      IL_05ce:  ldloc.0 
	      IL_05cf:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	      IL_05d4:  ldloc.s 40
	      IL_05d6:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	      IL_05db:  isinst SizeFitResizer.Pdf.PStream
	      IL_05e0:  stloc.s 42
	      IL_05e2:  ldloc.s 42
	      IL_05e4:  brfalse.s IL_05fc

	      IL_05e6:  ldloc.s 38
	      IL_05e8:  dup 
	      IL_05e9:  ldfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	      IL_05ee:  ldloc.s 42
	      IL_05f0:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	      IL_05f5:  conv.i8 
	      IL_05f6:  add 
	      IL_05f7:  stfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	      IL_05fc:  ldloca.s 20
	      IL_05fe:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	      IL_0603:  brtrue.s IL_05a8

	      IL_0605:  leave.s IL_0615

	    } // end .try 3
	    finally  { // 3
	      IL_0607:  ldloca.s 20
	      IL_0609:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	      IL_060f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0614:  endfinally 
	    } // end handler 3
	    IL_0615:  ldloc.s 39
	    IL_0617:  ldloc.s 38
	    IL_0619:  ldfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	    IL_061e:  ldc.i4 1500
	    IL_0623:  conv.i8 
	    IL_0624:  add 
	    IL_0625:  ldloc.s 39
	    IL_0627:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	    IL_062c:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	    IL_0631:  conv.i8 
	    IL_0632:  ldc.i4.s 0x78
	    IL_0634:  conv.i8 
	    IL_0635:  mul 
	    IL_0636:  add 
	    IL_0637:  stfld int64 SizeFitResizer.PdfShrinker/Group::Fixed
	    IL_063c:  ldloc.s 39
	    IL_063e:  ldarg.2 
	    IL_063f:  conv.r8 
	    IL_0640:  ldc.r8 0.98999999999999999
	    IL_0649:  mul 
	    IL_064a:  conv.i8 
	    IL_064b:  ldloc.s 39
	    IL_064d:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Fixed
	    IL_0652:  sub 
	    IL_0653:  stfld int64 SizeFitResizer.PdfShrinker/Group::Target
	    IL_0658:  ldloc.s 39
	    IL_065a:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	    IL_065f:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	    IL_0664:  brfalse.s IL_068c

	    IL_0666:  ldloc.s 39
	    IL_0668:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Target
	    IL_066d:  ldloc.s 39
	    IL_066f:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	    IL_0674:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	    IL_0679:  conv.i8 
	    IL_067a:  ldc.i4 800
	    IL_067f:  conv.i8 
	    IL_0680:  mul 
	    IL_0681:  blt.s IL_068c

	    IL_0683:  ldloc.s 11
	    IL_0685:  ldloc.s 39
	    IL_0687:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Group>::Add(!0)
	    IL_068c:  ldloca.s 37
	    IL_068e:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>::MoveNext()
	    IL_0693:  brtrue IL_0588

	    IL_0698:  leave.s IL_06a8

	  } // end .try 4
	  finally  { // 4
	    IL_069a:  ldloca.s 37
	    IL_069c:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/PageInfo>
	    IL_06a2:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_06a7:  endfinally 
	  } // end handler 4
	  IL_06a8:  ldloc.s 9
	  IL_06aa:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_0'
	  IL_06af:  dup 
	  IL_06b0:  brtrue.s IL_06c9

	  IL_06b2:  pop 
	  IL_06b3:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_06b8:  ldftn instance class SizeFitResizer.PdfShrinker/Img class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_0'(class SizeFitResizer.PdfShrinker/Img)
	  IL_06be:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, class SizeFitResizer.PdfShrinker/Img>::'.ctor'(object, native int)
	  IL_06c3:  dup 
	  IL_06c4:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_0'
	  IL_06c9:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_1'
	  IL_06ce:  dup 
	  IL_06cf:  brtrue.s IL_06e8

	  IL_06d1:  pop 
	  IL_06d2:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_06d7:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_1'(class SizeFitResizer.PdfShrinker/Img)
	  IL_06dd:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'(object, native int)
	  IL_06e2:  dup 
	  IL_06e3:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_1'
	  IL_06e8:  call class [mscorlib]System.Collections.Generic.Dictionary`2<!!1,!!2> class [System.Core]System.Linq.Enumerable::ToDictionary<class SizeFitResizer.PdfShrinker/Img, class SizeFitResizer.PdfShrinker/Img, int64> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>, class [mscorlib]System.Func`2<!!0,!!2>)
	  IL_06ed:  stloc.s 13
	  IL_06ef:  ldloc.s 11
	  IL_06f1:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Group>::GetEnumerator()
	  IL_06f6:  stloc.s 43
	  .try { // 6
	    IL_06f8:  br.s IL_076d

	    IL_06fa:  ldloca.s 43
	    IL_06fc:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>::get_Current()
	    IL_0701:  stloc.s 44
	    IL_0703:  ldloc.s 44
	    IL_0705:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	    IL_070a:  ldloc.s 44
	    IL_070c:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Target
	    IL_0711:  call class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img,int64> class SizeFitResizer.PdfShrinker::Shares(class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>, int64)
	    IL_0716:  callvirt instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::GetEnumerator()
	    IL_071b:  stloc.s 45
	    .try { // 5
	      IL_071d:  br.s IL_0754

	      IL_071f:  ldloca.s 45
	      IL_0721:  call instance valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<!0,!1> valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<class SizeFitResizer.PdfShrinker/Img, int64>::get_Current()
	      IL_0726:  stloc.s 46
	      IL_0728:  ldloca.s 46
	      IL_072a:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Value()
	      IL_072f:  ldloc.s 13
	      IL_0731:  ldloca.s 46
	      IL_0733:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Key()
	      IL_0738:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Item(!0)
	      IL_073d:  bge.s IL_0754

	      IL_073f:  ldloc.s 13
	      IL_0741:  ldloca.s 46
	      IL_0743:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Key()
	      IL_0748:  ldloca.s 46
	      IL_074a:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Value()
	      IL_074f:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::set_Item(!0, !1)
	      IL_0754:  ldloca.s 45
	      IL_0756:  call instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<class SizeFitResizer.PdfShrinker/Img, int64>::MoveNext()
	      IL_075b:  brtrue.s IL_071f

	      IL_075d:  leave.s IL_076d

	    } // end .try 5
	    finally  { // 5
	      IL_075f:  ldloca.s 45
	      IL_0761:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<class SizeFitResizer.PdfShrinker/Img,int64>
	      IL_0767:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_076c:  endfinally 
	    } // end handler 5
	    IL_076d:  ldloca.s 43
	    IL_076f:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>::MoveNext()
	    IL_0774:  brtrue.s IL_06fa

	    IL_0776:  leave.s IL_0786

	  } // end .try 6
	  finally  { // 6
	    IL_0778:  ldloca.s 43
	    IL_077a:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>
	    IL_0780:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0785:  endfinally 
	  } // end handler 6
	  IL_0786:  ldloc.s 9
	  IL_0788:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::GetEnumerator()
	  IL_078d:  stloc.s 47
	  .try { // 7
	    IL_078f:  br.s IL_07cb

	    IL_0791:  ldloca.s 47
	    IL_0793:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::get_Current()
	    IL_0798:  stloc.s 48
	    IL_079a:  ldloc.s 48
	    IL_079c:  ldloc.s 13
	    IL_079e:  ldloc.s 48
	    IL_07a0:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Item(!0)
	    IL_07a5:  ldloc.s 48
	    IL_07a7:  ldfld int64 SizeFitResizer.PdfShrinker/Img::OrigLen
	    IL_07ac:  bge.s IL_07c4

	    IL_07ae:  ldc.i4 700
	    IL_07b3:  conv.i8 
	    IL_07b4:  ldloc.s 13
	    IL_07b6:  ldloc.s 48
	    IL_07b8:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::get_Item(!0)
	    IL_07bd:  call int64 class [mscorlib]System.Math::Max(int64, int64)
	    IL_07c2:  br.s IL_07c6

	    IL_07c4:  ldc.i4.0 
	    IL_07c5:  conv.i8 
	    IL_07c6:  stfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	    IL_07cb:  ldloca.s 47
	    IL_07cd:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::MoveNext()
	    IL_07d2:  brtrue.s IL_0791

	    IL_07d4:  leave.s IL_07e4

	  } // end .try 7
	  finally  { // 7
	    IL_07d6:  ldloca.s 47
	    IL_07d8:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>
	    IL_07de:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_07e3:  endfinally 
	  } // end handler 7
	  IL_07e4:  ldloc.s 9
	  IL_07e6:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_2'
	  IL_07eb:  dup 
	  IL_07ec:  brtrue.s IL_0805

	  IL_07ee:  pop 
	  IL_07ef:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_07f4:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_2'(class SizeFitResizer.PdfShrinker/Img)
	  IL_07fa:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_07ff:  dup 
	  IL_0800:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_2'
	  IL_0805:  call bool class [System.Core]System.Linq.Enumerable::All<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_080a:  brfalse IL_08aa

	  IL_080f:  ldarg.0 
	  IL_0810:  ldarg.1 
	  IL_0811:  ldc.i4.1 
	  IL_0812:  call void class [mscorlib]System.IO.File::Copy(string, string, bool)
	  IL_0817:  ldloc.1 
	  IL_0818:  ldloc.1 
	  IL_0819:  ldfld int64 SizeFitResizer.FitResult::InBytes
	  IL_081e:  stfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_0823:  ldloc.1 
	  IL_0824:  ldc.i4.0 
	  IL_0825:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_082a:  ldarg.3 
	  IL_082b:  brfalse.s IL_0838

	  IL_082d:  ldloc.1 
	  IL_082e:  ldloc.s 8
	  IL_0830:  ldloc.s 6
	  IL_0832:  ldarg.2 
	  IL_0833:  call void class SizeFitResizer.PdfShrinker::PageStats(class SizeFitResizer.FitResult, class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>, class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img>, int64)
	  IL_0838:  ldarg.3 
	  IL_0839:  brfalse.s IL_0860

	  IL_083b:  ldloc.1 
	  IL_083c:  ldfld int32 SizeFitResizer.FitResult::PagesOver
	  IL_0841:  ldc.i4.0 
	  IL_0842:  ble.s IL_0860

	  IL_0844:  ldloc.s 10
	  IL_0846:  callvirt instance int32 string::get_Length()
	  IL_084b:  ldc.i4.0 
	  IL_084c:  ble.s IL_0860

	  IL_084e:  ldloc.1 
	  IL_084f:  ldstr bytearray (
	04 c9 7c c7 20 00 18 c2 20 00 c6 c5 94 b2 20 00  // ..|. ... ..... .
	74 c7 f8 bb c0 c9 3a 00 20 00 01 )               // t.....:. ..
	
	  IL_0854:  ldloc.s 10
	  IL_0856:  call string string::Concat(string, string)
	  IL_085b:  stfld string SizeFitResizer.FitResult::Note
	  IL_0860:  ldarg.3 
	  IL_0861:  brtrue.s IL_08a2

	  IL_0863:  ldloc.1 
	  IL_0864:  ldfld int64 SizeFitResizer.FitResult::InBytes
	  IL_0869:  ldarg.2 
	  IL_086a:  blt.s IL_08a2

	  IL_086c:  ldloc.1 
	  IL_086d:  ldc.i4.1 
	  IL_086e:  stfld bool SizeFitResizer.FitResult::Over
	  IL_0873:  ldloc.s 12
	  IL_0875:  ldc.i4.0 
	  IL_0876:  ldstr bytearray (
	a9 ba 5c d4 20 00 f8 bb ec b2 3a 00 20 00 b0 ac  // ..\. .....:. ...
	fc ac 20 00 01 )                                 // .. ..
	
	  IL_087b:  ldloc.1 
	  IL_087c:  ldfld int64 SizeFitResizer.FitResult::InBytes
	  IL_0881:  call string class SizeFitResizer.PdfShrinker::MB(int64)
	  IL_0886:  call string string::Concat(string, string)
	  IL_088b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Insert(int32, !0)
	  IL_0890:  ldloc.1 
	  IL_0891:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	  IL_0896:  ldloc.s 12
	  IL_0898:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	  IL_089d:  stfld string SizeFitResizer.FitResult::Note
	  IL_08a2:  ldloc.1 
	  IL_08a3:  stloc.s 19
	  IL_08a5:  leave IL_0e46

	  IL_08aa:  ldloc.0 
	  IL_08ab:  ldc.i4.0 
	  IL_08ac:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::round
	  IL_08b1:  br IL_0af4

	  IL_08b6:  newobj instance void class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'.ctor'()
	  IL_08bb:  stloc.s 49
	  IL_08bd:  ldloc.s 49
	  IL_08bf:  ldloc.0 
	  IL_08c0:  stfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	  IL_08c5:  ldloc.s 9
	  IL_08c7:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_13'
	  IL_08cc:  dup 
	  IL_08cd:  brtrue.s IL_08e6

	  IL_08cf:  pop 
	  IL_08d0:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_08d5:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_13'(class SizeFitResizer.PdfShrinker/Img)
	  IL_08db:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_08e0:  dup 
	  IL_08e1:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_13'
	  IL_08e6:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_08eb:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_08f0:  stloc.s 50
	  IL_08f2:  ldloc.s 49
	  IL_08f4:  ldc.i4.0 
	  IL_08f5:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::done
	  IL_08fa:  ldloc.s 49
	  IL_08fc:  ldloc.s 50
	  IL_08fe:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_0903:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::total
	  IL_0908:  ldc.i4.1 
	  IL_0909:  ldc.i4.4 
	  IL_090a:  call int32 class [mscorlib]System.Environment::get_ProcessorCount()
	  IL_090f:  ldc.i4.2 
	  IL_0910:  div 
	  IL_0911:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_0916:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	  IL_091b:  stloc.s 51
	  IL_091d:  ldloc.s 50
	  IL_091f:  newobj instance void class [mscorlib]System.Threading.Tasks.ParallelOptions::'.ctor'()
	  IL_0924:  dup 
	  IL_0925:  ldloc.s 51
	  IL_0927:  callvirt instance void class [mscorlib]System.Threading.Tasks.ParallelOptions::set_MaxDegreeOfParallelism(int32)
	  IL_092c:  dup 
	  IL_092d:  ldarg.s 8
	  IL_092f:  callvirt instance void class [mscorlib]System.Threading.Tasks.ParallelOptions::set_CancellationToken(valuetype [mscorlib]System.Threading.CancellationToken)
	  IL_0934:  ldloc.s 49
	  IL_0936:  ldftn instance void class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'<Process>b__14'(class SizeFitResizer.PdfShrinker/Img)
	  IL_093c:  newobj instance void class [mscorlib]System.Action`1<class SizeFitResizer.PdfShrinker/Img>::'.ctor'(object, native int)
	  IL_0941:  call valuetype [mscorlib]System.Threading.Tasks.ParallelLoopResult class [mscorlib]System.Threading.Tasks.Parallel::ForEach<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Threading.Tasks.ParallelOptions, class [mscorlib]System.Action`1<!!0>)
	  IL_0946:  pop 
	  IL_0947:  ldc.i4.1 
	  IL_0948:  stloc.s 52
	  IL_094a:  ldc.i4.0 
	  IL_094b:  stloc.s 53
	  IL_094d:  ldloc.s 11
	  IL_094f:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Group>::GetEnumerator()
	  IL_0954:  stloc.s 43
	  .try { // 9
	    IL_0956:  br IL_0a96

	    IL_095b:  ldloca.s 43
	    IL_095d:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>::get_Current()
	    IL_0962:  stloc.s 54
	    IL_0964:  ldloc.s 54
	    IL_0966:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	    IL_096b:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>O'::'<0>__Cur'
	    IL_0970:  dup 
	    IL_0971:  brtrue.s IL_0986

	    IL_0973:  pop 
	    IL_0974:  ldnull 
	    IL_0975:  ldftn int64 class SizeFitResizer.PdfShrinker::Cur(class SizeFitResizer.PdfShrinker/Img)
	    IL_097b:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'(object, native int)
	    IL_0980:  dup 
	    IL_0981:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>O'::'<0>__Cur'
	    IL_0986:  call int64 class [System.Core]System.Linq.Enumerable::Sum<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	    IL_098b:  ldloc.s 54
	    IL_098d:  ldfld int64 SizeFitResizer.PdfShrinker/Group::Target
	    IL_0992:  sub 
	    IL_0993:  stloc.s 55
	    IL_0995:  ldloc.s 55
	    IL_0997:  ldc.i4.0 
	    IL_0998:  conv.i8 
	    IL_0999:  ble IL_0a96

	    IL_099e:  ldc.i4.0 
	    IL_099f:  stloc.s 52
	    IL_09a1:  ldloc.s 54
	    IL_09a3:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	    IL_09a8:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_16'
	    IL_09ad:  dup 
	    IL_09ae:  brtrue.s IL_09c7

	    IL_09b0:  pop 
	    IL_09b1:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	    IL_09b6:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_16'(class SizeFitResizer.PdfShrinker/Img)
	    IL_09bc:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	    IL_09c1:  dup 
	    IL_09c2:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_16'
	    IL_09c7:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	    IL_09cc:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	    IL_09d1:  stloc.s 56
	    IL_09d3:  ldloc.s 56
	    IL_09d5:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_17'
	    IL_09da:  dup 
	    IL_09db:  brtrue.s IL_09f4

	    IL_09dd:  pop 
	    IL_09de:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	    IL_09e3:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_17'(class SizeFitResizer.PdfShrinker/Img)
	    IL_09e9:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'(object, native int)
	    IL_09ee:  dup 
	    IL_09ef:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_17'
	    IL_09f4:  call int64 class [System.Core]System.Linq.Enumerable::Sum<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	    IL_09f9:  stloc.s 57
	    IL_09fb:  ldloc.s 56
	    IL_09fd:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	    IL_0a02:  brfalse.s IL_0a1a

	    IL_0a04:  ldloc.s 57
	    IL_0a06:  ldloc.s 55
	    IL_0a08:  sub 
	    IL_0a09:  ldloc.s 56
	    IL_0a0b:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	    IL_0a10:  conv.i8 
	    IL_0a11:  ldc.i4 700
	    IL_0a16:  conv.i8 
	    IL_0a17:  mul 
	    IL_0a18:  bge.s IL_0a1f

	    IL_0a1a:  ldc.i4.1 
	    IL_0a1b:  stloc.s 53
	    IL_0a1d:  br.s IL_0a96

	    IL_0a1f:  ldloc.s 57
	    IL_0a21:  ldloc.s 55
	    IL_0a23:  sub 
	    IL_0a24:  conv.r8 
	    IL_0a25:  ldloc.s 57
	    IL_0a27:  conv.r8 
	    IL_0a28:  div 
	    IL_0a29:  ldc.r8 0.97999999999999998
	    IL_0a32:  mul 
	    IL_0a33:  stloc.s 58
	    IL_0a35:  ldloc.s 56
	    IL_0a37:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::GetEnumerator()
	    IL_0a3c:  stloc.s 47
	    .try { // 8
	      IL_0a3e:  br.s IL_0a7d

	      IL_0a40:  ldloca.s 47
	      IL_0a42:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::get_Current()
	      IL_0a47:  stloc.s 59
	      IL_0a49:  ldloc.s 59
	      IL_0a4b:  ldc.i4 700
	      IL_0a50:  conv.i8 
	      IL_0a51:  ldloc.s 59
	      IL_0a53:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	      IL_0a58:  ldloc.s 59
	      IL_0a5a:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	      IL_0a5f:  ldlen 
	      IL_0a60:  conv.i8 
	      IL_0a61:  conv.r8 
	      IL_0a62:  ldloc.s 58
	      IL_0a64:  mul 
	      IL_0a65:  conv.i8 
	      IL_0a66:  call int64 class [mscorlib]System.Math::Min(int64, int64)
	      IL_0a6b:  call int64 class [mscorlib]System.Math::Max(int64, int64)
	      IL_0a70:  stfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	      IL_0a75:  ldloc.s 59
	      IL_0a77:  ldnull 
	      IL_0a78:  stfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	      IL_0a7d:  ldloca.s 47
	      IL_0a7f:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::MoveNext()
	      IL_0a84:  brtrue.s IL_0a40

	      IL_0a86:  leave.s IL_0a96

	    } // end .try 8
	    finally  { // 8
	      IL_0a88:  ldloca.s 47
	      IL_0a8a:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>
	      IL_0a90:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0a95:  endfinally 
	    } // end handler 8
	    IL_0a96:  ldloca.s 43
	    IL_0a98:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>::MoveNext()
	    IL_0a9d:  brtrue IL_095b

	    IL_0aa2:  leave.s IL_0ab2

	  } // end .try 9
	  finally  { // 9
	    IL_0aa4:  ldloca.s 43
	    IL_0aa6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Group>
	    IL_0aac:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0ab1:  endfinally 
	  } // end handler 9
	  IL_0ab2:  ldloc.s 52
	  IL_0ab4:  brtrue.s IL_0b00

	  IL_0ab6:  ldloc.s 53
	  IL_0ab8:  brfalse.s IL_0ae2

	  IL_0aba:  ldloc.s 9
	  IL_0abc:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_15'
	  IL_0ac1:  dup 
	  IL_0ac2:  brtrue.s IL_0adb

	  IL_0ac4:  pop 
	  IL_0ac5:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0aca:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_15'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0ad0:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_0ad5:  dup 
	  IL_0ad6:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_15'
	  IL_0adb:  call bool class [System.Core]System.Linq.Enumerable::All<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0ae0:  brtrue.s IL_0b00

	  IL_0ae2:  ldloc.0 
	  IL_0ae3:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::round
	  IL_0ae8:  stloc.s 60
	  IL_0aea:  ldloc.0 
	  IL_0aeb:  ldloc.s 60
	  IL_0aed:  ldc.i4.1 
	  IL_0aee:  add 
	  IL_0aef:  stfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::round
	  IL_0af4:  ldloc.0 
	  IL_0af5:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::round
	  IL_0afa:  ldc.i4.5 
	  IL_0afb:  blt IL_08b6

	  IL_0b00:  ldloc.s 9
	  IL_0b02:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_3'
	  IL_0b07:  dup 
	  IL_0b08:  brtrue.s IL_0b21

	  IL_0b0a:  pop 
	  IL_0b0b:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0b10:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_3'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0b16:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_0b1b:  dup 
	  IL_0b1c:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_3'
	  IL_0b21:  call int32 class [System.Core]System.Linq.Enumerable::Count<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0b26:  stloc.s 14
	  IL_0b28:  ldloc.s 14
	  IL_0b2a:  ldc.i4.0 
	  IL_0b2b:  ble.s IL_0b45

	  IL_0b2d:  ldloc.s 12
	  IL_0b2f:  ldstr bytearray (
	7d c7 c0 c9 20 00 bb ba 5c d5 20 00 74 c7 f8 bb  // }... ...\. .t...
	c0 c9 20 00 7b 00 30 00 7d 00 1c ac 94 b2 20 00  // .. .{.0.}..... .
	d0 c6 f8 bc 20 00 20 c7 c0 c9 01 )               // .... . ....
	
	  IL_0b34:  ldloc.s 14
	  IL_0b36:  box [mscorlib]System.Int32
	  IL_0b3b:  call string string::Format(string, object)
	  IL_0b40:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_0b45:  ldloc.s 9
	  IL_0b47:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_4'
	  IL_0b4c:  dup 
	  IL_0b4d:  brtrue.s IL_0b66

	  IL_0b4f:  pop 
	  IL_0b50:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0b55:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_4'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0b5b:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_0b60:  dup 
	  IL_0b61:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_4'
	  IL_0b66:  call int32 class [System.Core]System.Linq.Enumerable::Count<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0b6b:  stloc.s 15
	  IL_0b6d:  ldloc.s 15
	  IL_0b6f:  ldc.i4.0 
	  IL_0b70:  ble.s IL_0b95

	  IL_0b72:  ldloc.s 12
	  IL_0b74:  ldstr bytearray (
	74 c7 f8 bb c0 c9 20 00 7b 00 30 00 7d 00 1c ac  // t..... .{.0.}...
	94 b2 20 00 5c cd 8c c1 20 00 74 d5 c1 c0 c4 b3  // .. .\... .t.....
	28 00 34 ae 20 00 c0 bc 20 00 7b 00 31 00 7d 00  // (.4. ... .{.1.}.
	70 00 78 00 29 00 7c b9 20 00 c0 c9 a4 d0 90 b2  // p.x.).|. .......
	7c b7 20 00 54 b3 20 00 04 c9 74 c7 c0 c9 20 00  // |. .T. ...t... .
	4a c5 4c c7 01 )                                 // J.L..
	
	  IL_0b79:  ldloc.s 15
	  IL_0b7b:  box [mscorlib]System.Int32
	  IL_0b80:  ldloc.0 
	  IL_0b81:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::minEdge
	  IL_0b86:  box [mscorlib]System.Int32
	  IL_0b8b:  call string string::Format(string, object, object)
	  IL_0b90:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_0b95:  ldloc.0 
	  IL_0b96:  ldfld class [mscorlib]System.Action`1<string> SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::progress
	  IL_0b9b:  dup 
	  IL_0b9c:  brtrue.s IL_0ba1

	  IL_0b9e:  pop 
	  IL_0b9f:  br.s IL_0bab

	  IL_0ba1:  ldstr bytearray (
	50 00 44 00 46 00 20 00 00 c8 a5 c7 20 00 11 c9  // P.D.F. ..... ...
	26 20 01 )                                       // & .
	
	  IL_0ba6:  callvirt instance void class [mscorlib]System.Action`1<string>::Invoke(!0)
	  IL_0bab:  ldloc.s 9
	  IL_0bad:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_5'
	  IL_0bb2:  dup 
	  IL_0bb3:  brtrue.s IL_0bcc

	  IL_0bb5:  pop 
	  IL_0bb6:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0bbb:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_5'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0bc1:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_0bc6:  dup 
	  IL_0bc7:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_5'
	  IL_0bcc:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0bd1:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_6'
	  IL_0bd6:  dup 
	  IL_0bd7:  brtrue.s IL_0bf0

	  IL_0bd9:  pop 
	  IL_0bda:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0bdf:  ldftn instance int32 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_6'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0be5:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int32>::'.ctor'(object, native int)
	  IL_0bea:  dup 
	  IL_0beb:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_6'
	  IL_0bf0:  call class [mscorlib]System.Collections.Generic.Dictionary`2<!!1,!!0> class [System.Core]System.Linq.Enumerable::ToDictionary<class SizeFitResizer.PdfShrinker/Img, int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	  IL_0bf5:  stloc.s 16
	  IL_0bf7:  ldarg.1 
	  IL_0bf8:  ldstr ".tmp"
	  IL_0bfd:  call string string::Concat(string, string)
	  IL_0c02:  stloc.s 17
	  IL_0c04:  ldloc.s 17
	  IL_0c06:  ldc.i4.2 
	  IL_0c07:  ldc.i4.2 
	  IL_0c08:  ldc.i4.0 
	  IL_0c09:  ldc.i4 1048576
	  IL_0c0e:  newobj instance void class [mscorlib]System.IO.FileStream::'.ctor'(string, valuetype [mscorlib]System.IO.FileMode, valuetype [mscorlib]System.IO.FileAccess, valuetype [mscorlib]System.IO.FileShare, int32)
	  IL_0c13:  stloc.s 61
	  .try { // 10
	    IL_0c15:  ldloc.s 61
	    IL_0c17:  newobj instance void class SizeFitResizer.Pdf.PdfWriter::'.ctor'(class [mscorlib]System.IO.Stream)
	    IL_0c1c:  ldloc.0 
	    IL_0c1d:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	    IL_0c22:  ldloc.2 
	    IL_0c23:  ldloc.3 
	    IL_0c24:  ldloc.s 16
	    IL_0c26:  ldloc.0 
	    IL_0c27:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	    IL_0c2c:  ldfld string SizeFitResizer.Pdf.PdfDoc::Version
	    IL_0c31:  call void class SizeFitResizer.PdfShrinker::WriteAll(class SizeFitResizer.Pdf.PdfWriter, class SizeFitResizer.Pdf.PdfDoc, class [mscorlib]System.Collections.Generic.List`1<int32>, class [System.Core]System.Collections.Generic.HashSet`1<int32>, class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img>, string)
	    IL_0c36:  leave.s IL_0c44

	  } // end .try 10
	  finally  { // 10
	    IL_0c38:  ldloc.s 61
	    IL_0c3a:  brfalse.s IL_0c43

	    IL_0c3c:  ldloc.s 61
	    IL_0c3e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0c43:  endfinally 
	  } // end handler 10
	  IL_0c44:  ldarg.1 
	  IL_0c45:  call bool class [mscorlib]System.IO.File::Exists(string)
	  IL_0c4a:  brfalse.s IL_0c52

	  IL_0c4c:  ldarg.1 
	  IL_0c4d:  call void class [mscorlib]System.IO.File::Delete(string)
	  IL_0c52:  ldloc.s 17
	  IL_0c54:  ldarg.1 
	  IL_0c55:  call void class [mscorlib]System.IO.File::Move(string, string)
	  .try { // 11
	    IL_0c5a:  ldarg.1 
	    IL_0c5b:  ldarg.0 
	    IL_0c5c:  call valuetype [mscorlib]System.DateTime class [mscorlib]System.IO.File::GetLastWriteTime(string)
	    IL_0c61:  call void class [mscorlib]System.IO.File::SetLastWriteTime(string, valuetype [mscorlib]System.DateTime)
	    IL_0c66:  leave.s IL_0c6b

	  } // end .try 11
	  catch class [mscorlib]System.Object { // 11
	    IL_0c68:  pop 
	    IL_0c69:  leave.s IL_0c6b

	  } // end handler 11
	  IL_0c6b:  ldloc.1 
	  IL_0c6c:  ldarg.1 
	  IL_0c6d:  newobj instance void class [mscorlib]System.IO.FileInfo::'.ctor'(string)
	  IL_0c72:  call instance int64 class [mscorlib]System.IO.FileInfo::get_Length()
	  IL_0c77:  stfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_0c7c:  ldloc.s 16
	  IL_0c7e:  callvirt instance class [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::get_Values()
	  IL_0c83:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	  IL_0c88:  stloc.s 18
	  IL_0c8a:  ldloc.1 
	  IL_0c8b:  ldloc.s 18
	  IL_0c8d:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_0c92:  stfld int32 SizeFitResizer.FitResult::ImgChanged
	  IL_0c97:  ldloc.s 18
	  IL_0c99:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	  IL_0c9e:  ldc.i4.0 
	  IL_0c9f:  ble IL_0d34

	  IL_0ca4:  ldloc.1 
	  IL_0ca5:  ldloc.s 18
	  IL_0ca7:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_7'
	  IL_0cac:  dup 
	  IL_0cad:  brtrue.s IL_0cc6

	  IL_0caf:  pop 
	  IL_0cb0:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0cb5:  ldftn instance int32 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_7'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0cbb:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int32>::'.ctor'(object, native int)
	  IL_0cc0:  dup 
	  IL_0cc1:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_7'
	  IL_0cc6:  call int32 class [System.Core]System.Linq.Enumerable::Min<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	  IL_0ccb:  stfld int32 SizeFitResizer.FitResult::QMin
	  IL_0cd0:  ldloc.1 
	  IL_0cd1:  ldloc.s 18
	  IL_0cd3:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_8'
	  IL_0cd8:  dup 
	  IL_0cd9:  brtrue.s IL_0cf2

	  IL_0cdb:  pop 
	  IL_0cdc:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0ce1:  ldftn instance int32 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_8'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0ce7:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int32>::'.ctor'(object, native int)
	  IL_0cec:  dup 
	  IL_0ced:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_8'
	  IL_0cf2:  call int32 class [System.Core]System.Linq.Enumerable::Max<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	  IL_0cf7:  stfld int32 SizeFitResizer.FitResult::QMax
	  IL_0cfc:  ldloc.1 
	  IL_0cfd:  ldloc.1 
	  IL_0cfe:  ldfld int32 SizeFitResizer.FitResult::QMin
	  IL_0d03:  stfld int32 SizeFitResizer.FitResult::Quality
	  IL_0d08:  ldloc.1 
	  IL_0d09:  ldloc.s 18
	  IL_0d0b:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_9'
	  IL_0d10:  dup 
	  IL_0d11:  brtrue.s IL_0d2a

	  IL_0d13:  pop 
	  IL_0d14:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0d19:  ldftn instance int32 class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_9'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0d1f:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int32>::'.ctor'(object, native int)
	  IL_0d24:  dup 
	  IL_0d25:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_9'
	  IL_0d2a:  call int32 class [System.Core]System.Linq.Enumerable::Min<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	  IL_0d2f:  stfld int32 SizeFitResizer.FitResult::MinScalePct
	  IL_0d34:  ldloc.1 
	  IL_0d35:  ldloc.s 18
	  IL_0d37:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_10'
	  IL_0d3c:  dup 
	  IL_0d3d:  brtrue.s IL_0d56

	  IL_0d3f:  pop 
	  IL_0d40:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	  IL_0d45:  ldftn instance bool class SizeFitResizer.PdfShrinker/'<>c'::'<Process>b__7_10'(class SizeFitResizer.PdfShrinker/Img)
	  IL_0d4b:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, bool>::'.ctor'(object, native int)
	  IL_0d50:  dup 
	  IL_0d51:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> SizeFitResizer.PdfShrinker/'<>c'::'<>9__7_10'
	  IL_0d56:  call bool class [System.Core]System.Linq.Enumerable::Any<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	  IL_0d5b:  brtrue.s IL_0d60

	  IL_0d5d:  ldc.i4.1 
	  IL_0d5e:  br.s IL_0d61

	  IL_0d60:  ldc.i4.2 
	  IL_0d61:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_0d66:  ldarg.3 
	  IL_0d67:  brfalse.s IL_0d9c

	  IL_0d69:  ldloc.1 
	  IL_0d6a:  ldloc.s 8
	  IL_0d6c:  ldloc.s 6
	  IL_0d6e:  ldarg.2 
	  IL_0d6f:  call void class SizeFitResizer.PdfShrinker::PageStats(class SizeFitResizer.FitResult, class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>, class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img>, int64)
	  IL_0d74:  ldloc.1 
	  IL_0d75:  ldfld int32 SizeFitResizer.FitResult::PagesOver
	  IL_0d7a:  ldc.i4.0 
	  IL_0d7b:  ble.s IL_0dc9

	  IL_0d7d:  ldloc.s 10
	  IL_0d7f:  callvirt instance int32 string::get_Length()
	  IL_0d84:  ldc.i4.0 
	  IL_0d85:  ble.s IL_0dc9

	  IL_0d87:  ldloc.s 12
	  IL_0d89:  ldstr bytearray (
	04 c9 7c c7 20 00 18 c2 20 00 c6 c5 94 b2 20 00  // ..|. ... ..... .
	74 c7 f8 bb c0 c9 3a 00 20 00 01 )               // t.....:. ..
	
	  IL_0d8e:  ldloc.s 10
	  IL_0d90:  call string string::Concat(string, string)
	  IL_0d95:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_0d9a:  br.s IL_0dc9

	  IL_0d9c:  ldloc.1 
	  IL_0d9d:  ldfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_0da2:  ldarg.2 
	  IL_0da3:  blt.s IL_0dc9

	  IL_0da5:  ldloc.s 12
	  IL_0da7:  ldc.i4.0 
	  IL_0da8:  ldstr bytearray (
	a9 ba 5c d4 20 00 f8 bb ec b2 3a 00 20 00 b0 ac  // ..\. .....:. ...
	fc ac 20 00 01 )                                 // .. ..
	
	  IL_0dad:  ldloc.1 
	  IL_0dae:  ldfld int64 SizeFitResizer.FitResult::OutBytes
	  IL_0db3:  call string class SizeFitResizer.PdfShrinker::MB(int64)
	  IL_0db8:  call string string::Concat(string, string)
	  IL_0dbd:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Insert(int32, !0)
	  IL_0dc2:  ldloc.1 
	  IL_0dc3:  ldc.i4.1 
	  IL_0dc4:  stfld bool SizeFitResizer.FitResult::Over
	  IL_0dc9:  ldloc.s 12
	  IL_0dcb:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	  IL_0dd0:  ldc.i4.0 
	  IL_0dd1:  ble.s IL_0e00

	  IL_0dd3:  ldloc.1 
	  IL_0dd4:  ldfld bool SizeFitResizer.FitResult::Over
	  IL_0dd9:  brtrue.s IL_0dee

	  IL_0ddb:  ldloc.1 
	  IL_0ddc:  ldfld int32 SizeFitResizer.FitResult::PagesOver
	  IL_0de1:  ldc.i4.0 
	  IL_0de2:  bgt.s IL_0dee

	  IL_0de4:  ldloc.s 14
	  IL_0de6:  ldc.i4.0 
	  IL_0de7:  bgt.s IL_0dee

	  IL_0de9:  ldloc.s 15
	  IL_0deb:  ldc.i4.0 
	  IL_0dec:  ble.s IL_0e00

	  IL_0dee:  ldloc.1 
	  IL_0def:  ldstr bytearray (
	20 00 b7 00 20 00 01 )                           //  ... ..
	
	  IL_0df4:  ldloc.s 12
	  IL_0df6:  call string string::Join(string, class [mscorlib]System.Collections.Generic.IEnumerable`1<string>)
	  IL_0dfb:  stfld string SizeFitResizer.FitResult::Note
	  IL_0e00:  leave.s IL_0e44

	} // end .try 12
	catch class [mscorlib]System.OperationCanceledException { // 12
	  IL_0e02:  pop 
	  IL_0e03:  rethrow 
	} // end handler 12
	catch class [mscorlib]System.Exception { // 14
	  IL_0e05:  stloc.s 62
	  IL_0e07:  ldloc.1 
	  IL_0e08:  ldc.i4.3 
	  IL_0e09:  stfld valuetype SizeFitResizer.FitStatus SizeFitResizer.FitResult::Status
	  IL_0e0e:  ldloc.1 
	  IL_0e0f:  ldloc.s 62
	  IL_0e11:  callvirt instance string class [mscorlib]System.Exception::get_Message()
	  IL_0e16:  stfld string SizeFitResizer.FitResult::Error
	  .try { // 13
	    IL_0e1b:  ldarg.1 
	    IL_0e1c:  ldstr ".tmp"
	    IL_0e21:  call string string::Concat(string, string)
	    IL_0e26:  call bool class [mscorlib]System.IO.File::Exists(string)
	    IL_0e2b:  brfalse.s IL_0e3d

	    IL_0e2d:  ldarg.1 
	    IL_0e2e:  ldstr ".tmp"
	    IL_0e33:  call string string::Concat(string, string)
	    IL_0e38:  call void class [mscorlib]System.IO.File::Delete(string)
	    IL_0e3d:  leave.s IL_0e42

	  } // end .try 13
	  catch class [mscorlib]System.Object { // 13
	    IL_0e3f:  pop 
	    IL_0e40:  leave.s IL_0e42

	  } // end handler 13
	  IL_0e42:  leave.s IL_0e44

	} // end handler 14
	IL_0e44:  ldloc.1 
	IL_0e45:  ret 
	IL_0e46:  ldloc.s 19
	IL_0e48:  ret 
    } // end of method PdfShrinker::Process

    // method line 102
    .method public static hidebysig 
           default int32 PNumOf (class SizeFitResizer.Pdf.PDict d, string k)  cil managed 
    {
        // Method begins at RVA 0x8e28
	// Code size 26 (0x1a)
	.maxstack 2
	.locals init (
		class SizeFitResizer.Pdf.PNum	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0007:  isinst SizeFitResizer.Pdf.PNum
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  brtrue.s IL_0012

	IL_0010:  ldc.i4.0 
	IL_0011:  ret 
	IL_0012:  ldloc.0 
	IL_0013:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_0018:  conv.i4 
	IL_0019:  ret 
    } // end of method PdfShrinker::PNumOf

    // method line 103
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64> Shares (class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> imgs, int64 target)  cil managed 
    {
        // Method begins at RVA 0x8e50
	// Code size 320 (0x140)
	.maxstack 4
	.locals init (
		class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>	V_0,
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>	V_1,
		int64	V_2,
		bool	V_3,
		float64	V_4,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>	V_5,
		class SizeFitResizer.PdfShrinker/Img	V_6,
		float64	V_7,
		class SizeFitResizer.PdfShrinker/Img	V_8)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Distinct<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_000c:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0011:  stloc.1 
	IL_0012:  ldarg.1 
	IL_0013:  stloc.2 
	IL_0014:  ldc.i4.1 
	IL_0015:  stloc.3 
	IL_0016:  br IL_00b4

	IL_001b:  ldc.i4.0 
	IL_001c:  stloc.3 
	IL_001d:  ldloc.2 
	IL_001e:  conv.r8 
	IL_001f:  ldloc.1 
	IL_0020:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__9_0'
	IL_0025:  dup 
	IL_0026:  brtrue.s IL_003f

	IL_0028:  pop 
	IL_0029:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	IL_002e:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<Shares>b__9_0'(class SizeFitResizer.PdfShrinker/Img)
	IL_0034:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'(object, native int)
	IL_0039:  dup 
	IL_003a:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__9_0'
	IL_003f:  call int64 class [System.Core]System.Linq.Enumerable::Sum<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	IL_0044:  conv.r8 
	IL_0045:  div 
	IL_0046:  stloc.s 4
	IL_0048:  ldloc.1 
	IL_0049:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_004e:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::GetEnumerator()
	IL_0053:  stloc.s 5
	.try { // 0
	  IL_0055:  br.s IL_009b

	  IL_0057:  ldloca.s 5
	  IL_0059:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::get_Current()
	  IL_005e:  stloc.s 6
	  IL_0060:  ldloc.s 6
	  IL_0062:  ldfld int64 SizeFitResizer.PdfShrinker/Img::OrigLen
	  IL_0067:  conv.r8 
	  IL_0068:  ldloc.s 4
	  IL_006a:  ldloc.s 6
	  IL_006c:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Area
	  IL_0071:  conv.r8 
	  IL_0072:  mul 
	  IL_0073:  bgt.un.s IL_009b

	  IL_0075:  ldloc.0 
	  IL_0076:  ldloc.s 6
	  IL_0078:  ldc.i8 0x7fffffffffffffff
	  IL_0081:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::set_Item(!0, !1)
	  IL_0086:  ldloc.2 
	  IL_0087:  ldloc.s 6
	  IL_0089:  ldfld int64 SizeFitResizer.PdfShrinker/Img::OrigLen
	  IL_008e:  sub 
	  IL_008f:  stloc.2 
	  IL_0090:  ldloc.1 
	  IL_0091:  ldloc.s 6
	  IL_0093:  callvirt instance bool class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::Remove(!0)
	  IL_0098:  pop 
	  IL_0099:  ldc.i4.1 
	  IL_009a:  stloc.3 
	  IL_009b:  ldloca.s 5
	  IL_009d:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::MoveNext()
	  IL_00a2:  brtrue.s IL_0057

	  IL_00a4:  leave.s IL_00b4

	} // end .try 0
	finally  { // 0
	  IL_00a6:  ldloca.s 5
	  IL_00a8:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>
	  IL_00ae:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00b3:  endfinally 
	} // end handler 0
	IL_00b4:  ldloc.3 
	IL_00b5:  brfalse.s IL_00c3

	IL_00b7:  ldloc.1 
	IL_00b8:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	IL_00bd:  ldc.i4.0 
	IL_00be:  bgt IL_001b

	IL_00c3:  ldloc.1 
	IL_00c4:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::get_Count()
	IL_00c9:  ldc.i4.0 
	IL_00ca:  ble.s IL_013e

	IL_00cc:  ldc.i4.0 
	IL_00cd:  conv.i8 
	IL_00ce:  ldloc.2 
	IL_00cf:  call int64 class [mscorlib]System.Math::Max(int64, int64)
	IL_00d4:  conv.r8 
	IL_00d5:  ldloc.1 
	IL_00d6:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__9_1'
	IL_00db:  dup 
	IL_00dc:  brtrue.s IL_00f5

	IL_00de:  pop 
	IL_00df:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	IL_00e4:  ldftn instance int64 class SizeFitResizer.PdfShrinker/'<>c'::'<Shares>b__9_1'(class SizeFitResizer.PdfShrinker/Img)
	IL_00ea:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img, int64>::'.ctor'(object, native int)
	IL_00ef:  dup 
	IL_00f0:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__9_1'
	IL_00f5:  call int64 class [System.Core]System.Linq.Enumerable::Sum<class SizeFitResizer.PdfShrinker/Img> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int64>)
	IL_00fa:  conv.r8 
	IL_00fb:  div 
	IL_00fc:  stloc.s 7
	IL_00fe:  ldloc.1 
	IL_00ff:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::GetEnumerator()
	IL_0104:  stloc.s 5
	.try { // 1
	  IL_0106:  br.s IL_0125

	  IL_0108:  ldloca.s 5
	  IL_010a:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::get_Current()
	  IL_010f:  stloc.s 8
	  IL_0111:  ldloc.0 
	  IL_0112:  ldloc.s 8
	  IL_0114:  ldloc.s 7
	  IL_0116:  ldloc.s 8
	  IL_0118:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Area
	  IL_011d:  conv.r8 
	  IL_011e:  mul 
	  IL_011f:  conv.i8 
	  IL_0120:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<class SizeFitResizer.PdfShrinker/Img, int64>::set_Item(!0, !1)
	  IL_0125:  ldloca.s 5
	  IL_0127:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>::MoveNext()
	  IL_012c:  brtrue.s IL_0108

	  IL_012e:  leave.s IL_013e

	} // end .try 1
	finally  { // 1
	  IL_0130:  ldloca.s 5
	  IL_0132:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.PdfShrinker/Img>
	  IL_0138:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_013d:  endfinally 
	} // end handler 1
	IL_013e:  ldloc.0 
	IL_013f:  ret 
    } // end of method PdfShrinker::Shares

    // method line 104
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo> PageList (class SizeFitResizer.Pdf.PdfDoc doc)  cil managed 
    {
        // Method begins at RVA 0x8fb8
	// Code size 87 (0x57)
	.maxstack 6
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>	V_0,
		class SizeFitResizer.Pdf.PDict	V_1,
		class SizeFitResizer.Pdf.PDict	V_2,
		class [System.Core]System.Collections.Generic.HashSet`1<object>	V_3)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>::'.ctor'()
	IL_0005:  stloc.0 
	.try { // 0
	  IL_0006:  ldarg.0 
	  IL_0007:  ldarg.0 
	  IL_0008:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	  IL_000d:  ldstr "Root"
	  IL_0012:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	  IL_0017:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	  IL_001c:  isinst SizeFitResizer.Pdf.PDict
	  IL_0021:  stloc.1 
	  IL_0022:  ldarg.0 
	  IL_0023:  ldloc.1 
	  IL_0024:  brtrue.s IL_0029

	  IL_0026:  ldnull 
	  IL_0027:  br.s IL_0034

	  IL_0029:  ldloc.1 
	  IL_002a:  ldstr "Pages"
	  IL_002f:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	  IL_0034:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	  IL_0039:  isinst SizeFitResizer.Pdf.PDict
	  IL_003e:  stloc.2 
	  IL_003f:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<object>::'.ctor'()
	  IL_0044:  stloc.3 
	  IL_0045:  ldarg.0 
	  IL_0046:  ldloc.2 
	  IL_0047:  ldnull 
	  IL_0048:  ldloc.0 
	  IL_0049:  ldloc.3 
	  IL_004a:  ldc.i4.0 
	  IL_004b:  call void class SizeFitResizer.PdfShrinker::WalkPages(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.Pdf.PDict, class SizeFitResizer.Pdf.PObj, class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>, class [System.Core]System.Collections.Generic.HashSet`1<object>, int32)
	  IL_0050:  leave.s IL_0055

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0052:  pop 
	  IL_0053:  leave.s IL_0055

	} // end handler 0
	IL_0055:  ldloc.0 
	IL_0056:  ret 
    } // end of method PdfShrinker::PageList

    // method line 105
    .method public static hidebysig 
           default void WalkPages (class SizeFitResizer.Pdf.PdfDoc doc, class SizeFitResizer.Pdf.PDict node, class SizeFitResizer.Pdf.PObj inheritedRes, class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo> list, class [System.Core]System.Collections.Generic.HashSet`1<object> seen, int32 depth)  cil managed 
    {
        // Method begins at RVA 0x902c
	// Code size 368 (0x170)
	.maxstack 7
	.locals init (
		class SizeFitResizer.Pdf.PObj	V_0,
		class SizeFitResizer.Pdf.PArr	V_1,
		class SizeFitResizer.PdfShrinker/PageInfo	V_2,
		class SizeFitResizer.Pdf.PObj	V_3,
		class SizeFitResizer.Pdf.PStream	V_4,
		class [System.Core]System.Collections.Generic.HashSet`1<int32>	V_5,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>	V_6,
		class SizeFitResizer.Pdf.PObj	V_7,
		class SizeFitResizer.Pdf.PArr	V_8,
		class SizeFitResizer.Pdf.PObj	V_9,
		class SizeFitResizer.Pdf.PStream	V_10)
	IL_0000:  ldarg.1 
	IL_0001:  brfalse.s IL_0013

	IL_0003:  ldarg.s 5
	IL_0005:  ldc.i4.s 0x40
	IL_0007:  bgt.s IL_0013

	IL_0009:  ldarg.s 4
	IL_000b:  ldarg.1 
	IL_000c:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<object>::Add(!0)
	IL_0011:  brtrue.s IL_0014

	IL_0013:  ret 
	IL_0014:  ldarg.1 
	IL_0015:  ldstr "Resources"
	IL_001a:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_001f:  dup 
	IL_0020:  brtrue.s IL_0024

	IL_0022:  pop 
	IL_0023:  ldarg.2 
	IL_0024:  stloc.0 
	IL_0025:  ldarg.0 
	IL_0026:  ldarg.1 
	IL_0027:  ldstr "Kids"
	IL_002c:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0031:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_0036:  isinst SizeFitResizer.Pdf.PArr
	IL_003b:  stloc.1 
	IL_003c:  ldloc.1 
	IL_003d:  brfalse.s IL_00a3

	IL_003f:  ldarg.1 
	IL_0040:  ldstr "Type"
	IL_0045:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	IL_004a:  ldstr "Page"
	IL_004f:  call bool string::op_Inequality(string, string)
	IL_0054:  brfalse.s IL_00a3

	IL_0056:  ldloc.1 
	IL_0057:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_005c:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::GetEnumerator()
	IL_0061:  stloc.s 6
	.try { // 0
	  IL_0063:  br.s IL_0089

	  IL_0065:  ldloca.s 6
	  IL_0067:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::get_Current()
	  IL_006c:  stloc.s 7
	  IL_006e:  ldarg.0 
	  IL_006f:  ldarg.0 
	  IL_0070:  ldloc.s 7
	  IL_0072:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	  IL_0077:  isinst SizeFitResizer.Pdf.PDict
	  IL_007c:  ldloc.0 
	  IL_007d:  ldarg.3 
	  IL_007e:  ldarg.s 4
	  IL_0080:  ldarg.s 5
	  IL_0082:  ldc.i4.1 
	  IL_0083:  add 
	  IL_0084:  call void class SizeFitResizer.PdfShrinker::WalkPages(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.Pdf.PDict, class SizeFitResizer.Pdf.PObj, class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>, class [System.Core]System.Collections.Generic.HashSet`1<object>, int32)
	  IL_0089:  ldloca.s 6
	  IL_008b:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::MoveNext()
	  IL_0090:  brtrue.s IL_0065

	  IL_0092:  leave.s IL_00a2

	} // end .try 0
	finally  { // 0
	  IL_0094:  ldloca.s 6
	  IL_0096:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>
	  IL_009c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00a1:  endfinally 
	} // end handler 0
	IL_00a2:  ret 
	IL_00a3:  newobj instance void class SizeFitResizer.PdfShrinker/PageInfo::'.ctor'()
	IL_00a8:  stloc.2 
	IL_00a9:  ldarg.0 
	IL_00aa:  ldarg.1 
	IL_00ab:  ldstr "Contents"
	IL_00b0:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_00b5:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_00ba:  stloc.3 
	IL_00bb:  ldloc.3 
	IL_00bc:  isinst SizeFitResizer.Pdf.PStream
	IL_00c1:  stloc.s 4
	IL_00c3:  ldloc.s 4
	IL_00c5:  brfalse.s IL_00de

	IL_00c7:  ldloc.2 
	IL_00c8:  dup 
	IL_00c9:  ldfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	IL_00ce:  ldloc.s 4
	IL_00d0:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_00d5:  conv.i8 
	IL_00d6:  add 
	IL_00d7:  stfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	IL_00dc:  br.s IL_0144

	IL_00de:  ldloc.3 
	IL_00df:  isinst SizeFitResizer.Pdf.PArr
	IL_00e4:  stloc.s 8
	IL_00e6:  ldloc.s 8
	IL_00e8:  brfalse.s IL_0144

	IL_00ea:  ldloc.s 8
	IL_00ec:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_00f1:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::GetEnumerator()
	IL_00f6:  stloc.s 6
	.try { // 1
	  IL_00f8:  br.s IL_012b

	  IL_00fa:  ldloca.s 6
	  IL_00fc:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::get_Current()
	  IL_0101:  stloc.s 9
	  IL_0103:  ldarg.0 
	  IL_0104:  ldloc.s 9
	  IL_0106:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	  IL_010b:  isinst SizeFitResizer.Pdf.PStream
	  IL_0110:  stloc.s 10
	  IL_0112:  ldloc.s 10
	  IL_0114:  brfalse.s IL_012b

	  IL_0116:  ldloc.2 
	  IL_0117:  dup 
	  IL_0118:  ldfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	  IL_011d:  ldloc.s 10
	  IL_011f:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	  IL_0124:  conv.i8 
	  IL_0125:  add 
	  IL_0126:  stfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	  IL_012b:  ldloca.s 6
	  IL_012d:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::MoveNext()
	  IL_0132:  brtrue.s IL_00fa

	  IL_0134:  leave.s IL_0144

	} // end .try 1
	finally  { // 1
	  IL_0136:  ldloca.s 6
	  IL_0138:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>
	  IL_013e:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0143:  endfinally 
	} // end handler 1
	IL_0144:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<int32>::'.ctor'()
	IL_0149:  stloc.s 5
	IL_014b:  ldarg.0 
	IL_014c:  ldloc.0 
	IL_014d:  ldloc.2 
	IL_014e:  ldloc.s 5
	IL_0150:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<int32>::'.ctor'()
	IL_0155:  ldc.i4.0 
	IL_0156:  call void class SizeFitResizer.PdfShrinker::CollectXObjects(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.Pdf.PObj, class SizeFitResizer.PdfShrinker/PageInfo, class [System.Core]System.Collections.Generic.HashSet`1<int32>, class [System.Core]System.Collections.Generic.HashSet`1<int32>, int32)
	IL_015b:  ldloc.2 
	IL_015c:  ldfld class [mscorlib]System.Collections.Generic.List`1<int32> SizeFitResizer.PdfShrinker/PageInfo::ImageNums
	IL_0161:  ldloc.s 5
	IL_0163:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::AddRange(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>)
	IL_0168:  ldarg.3 
	IL_0169:  ldloc.2 
	IL_016a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/PageInfo>::Add(!0)
	IL_016f:  ret 
    } // end of method PdfShrinker::WalkPages

    // method line 106
    .method public static hidebysig 
           default void CollectXObjects (class SizeFitResizer.Pdf.PdfDoc doc, class SizeFitResizer.Pdf.PObj resObj, class SizeFitResizer.PdfShrinker/PageInfo pg, class [System.Core]System.Collections.Generic.HashSet`1<int32> imgs, class [System.Core]System.Collections.Generic.HashSet`1<int32> forms, int32 depth)  cil managed 
    {
        // Method begins at RVA 0x91c4
	// Code size 291 (0x123)
	.maxstack 7
	.locals init (
		class SizeFitResizer.Pdf.PDict	V_0,
		class SizeFitResizer.Pdf.PDict	V_1,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>	V_2,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>	V_3,
		class SizeFitResizer.Pdf.PRef	V_4,
		class SizeFitResizer.Pdf.PStream	V_5,
		string	V_6)
	IL_0000:  ldarg.s 5
	IL_0002:  ldc.i4.s 0x10
	IL_0004:  ble.s IL_0007

	IL_0006:  ret 
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.1 
	IL_0009:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_000e:  isinst SizeFitResizer.Pdf.PDict
	IL_0013:  stloc.0 
	IL_0014:  ldarg.0 
	IL_0015:  ldloc.0 
	IL_0016:  brtrue.s IL_001b

	IL_0018:  ldnull 
	IL_0019:  br.s IL_0026

	IL_001b:  ldloc.0 
	IL_001c:  ldstr "XObject"
	IL_0021:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0026:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_002b:  isinst SizeFitResizer.Pdf.PDict
	IL_0030:  stloc.1 
	IL_0031:  ldloc.1 
	IL_0032:  brtrue.s IL_0035

	IL_0034:  ret 
	IL_0035:  ldloc.1 
	IL_0036:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_003b:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::GetEnumerator()
	IL_0040:  stloc.2 
	.try { // 0
	  IL_0041:  br IL_0106

	  IL_0046:  ldloca.s 2
	  IL_0048:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Current()
	  IL_004d:  stloc.3 
	  IL_004e:  ldloca.s 3
	  IL_0050:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Value()
	  IL_0055:  isinst SizeFitResizer.Pdf.PRef
	  IL_005a:  stloc.s 4
	  IL_005c:  ldloc.s 4
	  IL_005e:  brfalse IL_0106

	  IL_0063:  ldarg.0 
	  IL_0064:  ldloc.s 4
	  IL_0066:  ldfld int32 SizeFitResizer.Pdf.PRef::Num
	  IL_006b:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	  IL_0070:  isinst SizeFitResizer.Pdf.PStream
	  IL_0075:  stloc.s 5
	  IL_0077:  ldloc.s 5
	  IL_0079:  brfalse IL_0106

	  IL_007e:  ldloc.s 5
	  IL_0080:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	  IL_0085:  ldstr "Subtype"
	  IL_008a:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	  IL_008f:  stloc.s 6
	  IL_0091:  ldloc.s 6
	  IL_0093:  ldstr "Image"
	  IL_0098:  call bool string::op_Equality(string, string)
	  IL_009d:  brfalse.s IL_00af

	  IL_009f:  ldarg.3 
	  IL_00a0:  ldloc.s 4
	  IL_00a2:  ldfld int32 SizeFitResizer.Pdf.PRef::Num
	  IL_00a7:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Add(!0)
	  IL_00ac:  pop 
	  IL_00ad:  br.s IL_0106

	  IL_00af:  ldloc.s 6
	  IL_00b1:  ldstr "Form"
	  IL_00b6:  call bool string::op_Equality(string, string)
	  IL_00bb:  brfalse.s IL_0106

	  IL_00bd:  ldarg.s 4
	  IL_00bf:  ldloc.s 4
	  IL_00c1:  ldfld int32 SizeFitResizer.Pdf.PRef::Num
	  IL_00c6:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Add(!0)
	  IL_00cb:  brfalse.s IL_0106

	  IL_00cd:  ldarg.2 
	  IL_00ce:  dup 
	  IL_00cf:  ldfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	  IL_00d4:  ldloc.s 5
	  IL_00d6:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	  IL_00db:  conv.i8 
	  IL_00dc:  add 
	  IL_00dd:  stfld int64 SizeFitResizer.PdfShrinker/PageInfo::Fixed
	  IL_00e2:  ldarg.0 
	  IL_00e3:  ldloc.s 5
	  IL_00e5:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	  IL_00ea:  ldstr "Resources"
	  IL_00ef:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	  IL_00f4:  dup 
	  IL_00f5:  brtrue.s IL_00f9

	  IL_00f7:  pop 
	  IL_00f8:  ldarg.1 
	  IL_00f9:  ldarg.2 
	  IL_00fa:  ldarg.3 
	  IL_00fb:  ldarg.s 4
	  IL_00fd:  ldarg.s 5
	  IL_00ff:  ldc.i4.1 
	  IL_0100:  add 
	  IL_0101:  call void class SizeFitResizer.PdfShrinker::CollectXObjects(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.Pdf.PObj, class SizeFitResizer.PdfShrinker/PageInfo, class [System.Core]System.Collections.Generic.HashSet`1<int32>, class [System.Core]System.Collections.Generic.HashSet`1<int32>, int32)
	  IL_0106:  ldloca.s 2
	  IL_0108:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::MoveNext()
	  IL_010d:  brtrue IL_0046

	  IL_0112:  leave.s IL_0122

	} // end .try 0
	finally  { // 0
	  IL_0114:  ldloca.s 2
	  IL_0116:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>>
	  IL_011c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0121:  endfinally 
	} // end handler 0
	IL_0122:  ret 
    } // end of method PdfShrinker::CollectXObjects

    // method line 107
    .method public static hidebysig 
           default class SizeFitResizer.PdfShrinker/Img Candidate (class SizeFitResizer.Pdf.PdfDoc doc, int32 num, class SizeFitResizer.Pdf.PStream s, [out] string& why)  cil managed 
    {
        // Method begins at RVA 0x9304
	// Code size 1641 (0x669)
	.maxstack 5
	.locals init (
		class SizeFitResizer.Pdf.PDict	V_0,
		class SizeFitResizer.Pdf.PRaw	V_1,
		int32	V_2,
		int32	V_3,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_4,
		string	V_5,
		valuetype SizeFitResizer.PdfShrinker/Kind	V_6,
		class SizeFitResizer.PdfShrinker/Img	V_7,
		int32	V_8,
		class SizeFitResizer.Pdf.PObj	V_9,
		int32	V_10,
		bool	V_11,
		string	V_12,
		class SizeFitResizer.Pdf.PArr	V_13,
		class SizeFitResizer.Pdf.PName	V_14,
		class SizeFitResizer.Pdf.PArr	V_15,
		int32	V_16,
		int32	V_17,
		class SizeFitResizer.Pdf.PNum	V_18,
		unsigned int8[]	V_19,
		class SizeFitResizer.Pdf.PObj	V_20,
		class SizeFitResizer.Pdf.PRaw	V_21,
		unsigned int8[]	V_22,
		bool	V_23,
		string	V_24,
		class SizeFitResizer.Pdf.PStream	V_25,
		int32	V_26,
		int32	V_27,
		int32	V_28,
		class [mscorlib]System.Collections.Generic.List`1<float64>	V_29,
		bool	V_30,
		bool	V_31,
		int32	V_32,
		class SizeFitResizer.Pdf.PDict	V_33,
		class SizeFitResizer.Pdf.PNum	V_34,
		class SizeFitResizer.Pdf.PRaw	V_35,
		bool	V_36,
		class SizeFitResizer.Pdf.PRaw	V_37)
	IL_0000:  ldarg.3 
	IL_0001:  ldnull 
	IL_0002:  stind.ref 
	IL_0003:  ldarg.2 
	IL_0004:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_0009:  stloc.0 
	IL_000a:  ldloc.0 
	IL_000b:  ldstr "ImageMask"
	IL_0010:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0015:  isinst SizeFitResizer.Pdf.PRaw
	IL_001a:  stloc.1 
	IL_001b:  ldloc.1 
	IL_001c:  brfalse.s IL_0043

	IL_001e:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0023:  ldloc.1 
	IL_0024:  ldfld unsigned int8[] SizeFitResizer.Pdf.PRaw::B
	IL_0029:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	IL_002e:  ldstr "true"
	IL_0033:  call bool string::op_Equality(string, string)
	IL_0038:  brfalse.s IL_0043

	IL_003a:  ldarg.3 
	IL_003b:  ldstr bytearray (
	51 d7 31 bc 20 00 c8 b9 a4 c2 6c d0 01 )         // Q.1. .....l..
	
	IL_0040:  stind.ref 
	IL_0041:  ldnull 
	IL_0042:  ret 
	IL_0043:  ldarg.0 
	IL_0044:  ldloc.0 
	IL_0045:  ldstr "Mask"
	IL_004a:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_004f:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_0054:  isinst SizeFitResizer.Pdf.PArr
	IL_0059:  brfalse.s IL_0064

	IL_005b:  ldarg.3 
	IL_005c:  ldstr bytearray (
	c9 c0 c1 c0 20 00 a4 d0 20 00 c8 b9 a4 c2 6c d0  // .... ... .....l.
	01 )                                             // .
	
	IL_0061:  stind.ref 
	IL_0062:  ldnull 
	IL_0063:  ret 
	IL_0064:  ldloc.0 
	IL_0065:  ldstr "Width"
	IL_006a:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_006f:  stloc.2 
	IL_0070:  ldloc.0 
	IL_0071:  ldstr "Height"
	IL_0076:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_007b:  stloc.3 
	IL_007c:  ldloc.2 
	IL_007d:  ldc.i4.s 0x10
	IL_007f:  blt.s IL_0086

	IL_0081:  ldloc.3 
	IL_0082:  ldc.i4.s 0x10
	IL_0084:  bge.s IL_0088

	IL_0086:  ldnull 
	IL_0087:  ret 
	IL_0088:  ldloc.0 
	IL_0089:  call class [mscorlib]System.Collections.Generic.List`1<string> class SizeFitResizer.Pdf.Filters::Names(class SizeFitResizer.Pdf.PDict)
	IL_008e:  stloc.s 4
	IL_0090:  ldloc.s 4
	IL_0092:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0097:  ldc.i4.0 
	IL_0098:  bgt.s IL_00a1

	IL_009a:  ldstr ""
	IL_009f:  br.s IL_00a8

	IL_00a1:  ldloc.s 4
	IL_00a3:  call !!0 class [System.Core]System.Linq.Enumerable::Last<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_00a8:  stloc.s 5
	IL_00aa:  ldloc.s 4
	IL_00ac:  ldc.i4.0 
	IL_00ad:  ldloc.s 4
	IL_00af:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_00b4:  ldc.i4.1 
	IL_00b5:  sub 
	IL_00b6:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_00bb:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Take<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, int32)
	IL_00c0:  ldsfld class [mscorlib]System.Func`2<string,bool> SizeFitResizer.PdfShrinker/'<>O'::'<1>__IsSimple'
	IL_00c5:  dup 
	IL_00c6:  brtrue.s IL_00db

	IL_00c8:  pop 
	IL_00c9:  ldnull 
	IL_00ca:  ldftn bool class SizeFitResizer.Pdf.Filters::IsSimple(string)
	IL_00d0:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_00d5:  dup 
	IL_00d6:  stsfld class [mscorlib]System.Func`2<string,bool> SizeFitResizer.PdfShrinker/'<>O'::'<1>__IsSimple'
	IL_00db:  call bool class [System.Core]System.Linq.Enumerable::All<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_00e0:  brtrue.s IL_00eb

	IL_00e2:  ldarg.3 
	IL_00e3:  ldstr bytearray (
	30 ae c0 d0 20 00 55 c5 95 cd 20 00 15 d6 dd c2  // 0... .U... .....
	01 )                                             // .
	
	IL_00e8:  stind.ref 
	IL_00e9:  ldnull 
	IL_00ea:  ret 
	IL_00eb:  ldloc.s 5
	IL_00ed:  ldstr "DCTDecode"
	IL_00f2:  call bool string::op_Equality(string, string)
	IL_00f7:  brtrue.s IL_0107

	IL_00f9:  ldloc.s 5
	IL_00fb:  ldstr "DCT"
	IL_0100:  call bool string::op_Equality(string, string)
	IL_0105:  brfalse.s IL_010f

	IL_0107:  ldc.i4.0 
	IL_0108:  stloc.s 6
	IL_010a:  br IL_019c

	IL_010f:  ldloc.s 5
	IL_0111:  ldstr "CCITTFaxDecode"
	IL_0116:  call bool string::op_Equality(string, string)
	IL_011b:  brtrue.s IL_012b

	IL_011d:  ldloc.s 5
	IL_011f:  ldstr "CCF"
	IL_0124:  call bool string::op_Equality(string, string)
	IL_0129:  brfalse.s IL_0130

	IL_012b:  ldc.i4.2 
	IL_012c:  stloc.s 6
	IL_012e:  br.s IL_019c

	IL_0130:  ldloc.s 5
	IL_0132:  ldstr "JPXDecode"
	IL_0137:  call bool string::op_Equality(string, string)
	IL_013c:  brfalse.s IL_0147

	IL_013e:  ldarg.3 
	IL_013f:  ldstr "JPEG2000"
	IL_0144:  stind.ref 
	IL_0145:  ldnull 
	IL_0146:  ret 
	IL_0147:  ldloc.s 5
	IL_0149:  ldstr "JBIG2Decode"
	IL_014e:  call bool string::op_Equality(string, string)
	IL_0153:  brfalse.s IL_015e

	IL_0155:  ldarg.3 
	IL_0156:  ldstr bytearray (
	4a 00 42 00 49 00 47 00 32 00 28 00 51 d7 31 bc  // J.B.I.G.2.(.Q.1.
	29 00 01 )                                       // )..
	
	IL_015b:  stind.ref 
	IL_015c:  ldnull 
	IL_015d:  ret 
	IL_015e:  ldloc.s 4
	IL_0160:  ldsfld class [mscorlib]System.Func`2<string,bool> SizeFitResizer.PdfShrinker/'<>O'::'<1>__IsSimple'
	IL_0165:  dup 
	IL_0166:  brtrue.s IL_017b

	IL_0168:  pop 
	IL_0169:  ldnull 
	IL_016a:  ldftn bool class SizeFitResizer.Pdf.Filters::IsSimple(string)
	IL_0170:  newobj instance void class [mscorlib]System.Func`2<string, bool>::'.ctor'(object, native int)
	IL_0175:  dup 
	IL_0176:  stsfld class [mscorlib]System.Func`2<string,bool> SizeFitResizer.PdfShrinker/'<>O'::'<1>__IsSimple'
	IL_017b:  call bool class [System.Core]System.Linq.Enumerable::All<string> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0180:  brfalse.s IL_0187

	IL_0182:  ldc.i4.1 
	IL_0183:  stloc.s 6
	IL_0185:  br.s IL_019c

	IL_0187:  ldarg.3 
	IL_0188:  ldstr bytearray (
	30 ae c0 d0 20 00 55 c5 95 cd 20 00 15 d6 dd c2  // 0... .U... .....
	28 00 01 )                                       // (..
	
	IL_018d:  ldloc.s 5
	IL_018f:  ldstr ")"
	IL_0194:  call string string::Concat(string, string, string)
	IL_0199:  stind.ref 
	IL_019a:  ldnull 
	IL_019b:  ret 
	IL_019c:  newobj instance void class SizeFitResizer.PdfShrinker/Img::'.ctor'()
	IL_01a1:  dup 
	IL_01a2:  ldarg.1 
	IL_01a3:  stfld int32 SizeFitResizer.PdfShrinker/Img::Num
	IL_01a8:  dup 
	IL_01a9:  ldarg.2 
	IL_01aa:  stfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_01af:  dup 
	IL_01b0:  ldloc.s 6
	IL_01b2:  stfld valuetype SizeFitResizer.PdfShrinker/Kind SizeFitResizer.PdfShrinker/Img::Kind
	IL_01b7:  dup 
	IL_01b8:  ldloc.2 
	IL_01b9:  conv.i8 
	IL_01ba:  ldloc.3 
	IL_01bb:  conv.i8 
	IL_01bc:  mul 
	IL_01bd:  stfld int64 SizeFitResizer.PdfShrinker/Img::Area
	IL_01c2:  dup 
	IL_01c3:  ldarg.2 
	IL_01c4:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_01c9:  conv.i8 
	IL_01ca:  stfld int64 SizeFitResizer.PdfShrinker/Img::OrigLen
	IL_01cf:  stloc.s 7
	IL_01d1:  ldloc.0 
	IL_01d2:  ldstr "BitsPerComponent"
	IL_01d7:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_01dc:  stloc.s 8
	IL_01de:  ldloc.s 7
	IL_01e0:  ldloc.s 8
	IL_01e2:  brfalse.s IL_01e8

	IL_01e4:  ldloc.s 8
	IL_01e6:  br.s IL_01f1

	IL_01e8:  ldloc.s 6
	IL_01ea:  ldc.i4.2 
	IL_01eb:  beq.s IL_01f0

	IL_01ed:  ldc.i4.8 
	IL_01ee:  br.s IL_01f1

	IL_01f0:  ldc.i4.1 
	IL_01f1:  stfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_01f6:  ldarg.0 
	IL_01f7:  ldloc.0 
	IL_01f8:  ldstr "ColorSpace"
	IL_01fd:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0202:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_0207:  stloc.s 9
	IL_0209:  ldloc.s 6
	IL_020b:  ldc.i4.2 
	IL_020c:  bne.un.s IL_021e

	IL_020e:  ldloc.s 9
	IL_0210:  brtrue.s IL_021e

	IL_0212:  ldstr "DeviceGray"
	IL_0217:  call class SizeFitResizer.Pdf.PName class SizeFitResizer.Pdf.PName::Of(string)
	IL_021c:  stloc.s 9
	IL_021e:  ldarg.0 
	IL_021f:  ldloc.s 9
	IL_0221:  ldloca.s 11
	IL_0223:  ldloca.s 12
	IL_0225:  call int32 class SizeFitResizer.PdfShrinker::ComponentsOf(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.Pdf.PObj, [out] bool&, [out] string&)
	IL_022a:  stloc.s 10
	IL_022c:  ldloc.s 9
	IL_022e:  isinst SizeFitResizer.Pdf.PArr
	IL_0233:  stloc.s 13
	IL_0235:  ldloc.s 13
	IL_0237:  brfalse IL_03d0

	IL_023c:  ldloc.s 13
	IL_023e:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0243:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Count()
	IL_0248:  ldc.i4.4 
	IL_0249:  blt IL_03d0

	IL_024e:  ldloc.s 13
	IL_0250:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0255:  ldc.i4.0 
	IL_0256:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_025b:  isinst SizeFitResizer.Pdf.PName
	IL_0260:  stloc.s 14
	IL_0262:  ldloc.s 14
	IL_0264:  brfalse IL_03d0

	IL_0269:  ldloc.s 14
	IL_026b:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0270:  ldstr "Indexed"
	IL_0275:  call bool string::op_Equality(string, string)
	IL_027a:  brtrue.s IL_0292

	IL_027c:  ldloc.s 14
	IL_027e:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0283:  ldstr "I"
	IL_0288:  call bool string::op_Equality(string, string)
	IL_028d:  brfalse IL_03d0

	IL_0292:  ldloc.s 6
	IL_0294:  ldc.i4.1 
	IL_0295:  beq.s IL_02a0

	IL_0297:  ldarg.3 
	IL_0298:  ldstr bytearray (
	30 ae c0 d0 20 00 c9 c0 20 00 15 d6 dd c2 01 )   // 0... ... ......
	
	IL_029d:  stind.ref 
	IL_029e:  ldnull 
	IL_029f:  ret 
	IL_02a0:  ldarg.0 
	IL_02a1:  ldarg.0 
	IL_02a2:  ldloc.s 13
	IL_02a4:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_02a9:  ldc.i4.1 
	IL_02aa:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_02af:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_02b4:  ldloca.s 23
	IL_02b6:  ldloca.s 24
	IL_02b8:  call int32 class SizeFitResizer.PdfShrinker::ComponentsOf(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.Pdf.PObj, [out] bool&, [out] string&)
	IL_02bd:  stloc.s 16
	IL_02bf:  ldloc.s 16
	IL_02c1:  ldc.i4.1 
	IL_02c2:  beq.s IL_02d2

	IL_02c4:  ldloc.s 16
	IL_02c6:  ldc.i4.3 
	IL_02c7:  beq.s IL_02d2

	IL_02c9:  ldarg.3 
	IL_02ca:  ldstr bytearray (
	43 00 4d 00 59 00 4b 00 20 00 f1 b4 20 00 14 d3  // C.M.Y.K. ... ...
	08 b8 b8 d2 01 )                                 // .....
	
	IL_02cf:  stind.ref 
	IL_02d0:  ldnull 
	IL_02d1:  ret 
	IL_02d2:  ldloc.s 13
	IL_02d4:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_02d9:  ldc.i4.2 
	IL_02da:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_02df:  isinst SizeFitResizer.Pdf.PNum
	IL_02e4:  stloc.s 18
	IL_02e6:  ldloc.s 18
	IL_02e8:  brtrue.s IL_02f1

	IL_02ea:  ldc.i4 255
	IL_02ef:  br.s IL_02f9

	IL_02f1:  ldloc.s 18
	IL_02f3:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_02f8:  conv.i4 
	IL_02f9:  stloc.s 17
	IL_02fb:  ldnull 
	IL_02fc:  stloc.s 19
	IL_02fe:  ldarg.0 
	IL_02ff:  ldloc.s 13
	IL_0301:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0306:  ldc.i4.3 
	IL_0307:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_030c:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_0311:  stloc.s 20
	IL_0313:  ldloc.s 20
	IL_0315:  isinst SizeFitResizer.Pdf.PRaw
	IL_031a:  stloc.s 21
	IL_031c:  ldloc.s 21
	IL_031e:  brfalse.s IL_0330

	IL_0320:  ldloc.s 21
	IL_0322:  ldfld unsigned int8[] SizeFitResizer.Pdf.PRaw::B
	IL_0327:  call unsigned int8[] class SizeFitResizer.PdfShrinker::StringBytes(unsigned int8[])
	IL_032c:  stloc.s 19
	IL_032e:  br.s IL_034d

	IL_0330:  ldloc.s 20
	IL_0332:  isinst SizeFitResizer.Pdf.PStream
	IL_0337:  stloc.s 25
	IL_0339:  ldloc.s 25
	IL_033b:  brfalse.s IL_034d

	.try { // 0
	  IL_033d:  ldloc.s 25
	  IL_033f:  ldarg.0 
	  IL_0340:  ldc.i4.m1 
	  IL_0341:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	  IL_0346:  stloc.s 19
	  IL_0348:  leave.s IL_034d

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_034a:  pop 
	  IL_034b:  leave.s IL_034d

	} // end handler 0
	IL_034d:  ldloc.s 19
	IL_034f:  brtrue.s IL_035a

	IL_0351:  ldarg.3 
	IL_0352:  ldstr bytearray (
	30 ae c0 d0 20 00 c9 c0 20 00 15 d6 dd c2 01 )   // 0... ... ......
	
	IL_0357:  stind.ref 
	IL_0358:  ldnull 
	IL_0359:  ret 
	IL_035a:  ldc.i4 768
	IL_035f:  newarr [mscorlib]System.Byte
	IL_0364:  stloc.s 22
	IL_0366:  ldc.i4.0 
	IL_0367:  stloc.s 26
	IL_0369:  br.s IL_03ad

	IL_036b:  ldc.i4.0 
	IL_036c:  stloc.s 27
	IL_036e:  br.s IL_03a2

	IL_0370:  ldloc.s 26
	IL_0372:  ldloc.s 16
	IL_0374:  mul 
	IL_0375:  ldloc.s 16
	IL_0377:  ldc.i4.1 
	IL_0378:  beq.s IL_037e

	IL_037a:  ldloc.s 27
	IL_037c:  br.s IL_037f

	IL_037e:  ldc.i4.0 
	IL_037f:  add 
	IL_0380:  stloc.s 28
	IL_0382:  ldloc.s 22
	IL_0384:  ldloc.s 26
	IL_0386:  ldc.i4.3 
	IL_0387:  mul 
	IL_0388:  ldloc.s 27
	IL_038a:  add 
	IL_038b:  ldloc.s 28
	IL_038d:  ldloc.s 19
	IL_038f:  ldlen 
	IL_0390:  conv.i4 
	IL_0391:  blt.s IL_0396

	IL_0393:  ldc.i4.0 
	IL_0394:  br.s IL_039b

	IL_0396:  ldloc.s 19
	IL_0398:  ldloc.s 28
	IL_039a:  ldelem.u1 
	IL_039b:  stelem.i1 
	IL_039c:  ldloc.s 27
	IL_039e:  ldc.i4.1 
	IL_039f:  add 
	IL_03a0:  stloc.s 27
	IL_03a2:  ldloc.s 27
	IL_03a4:  ldc.i4.3 
	IL_03a5:  blt.s IL_0370

	IL_03a7:  ldloc.s 26
	IL_03a9:  ldc.i4.1 
	IL_03aa:  add 
	IL_03ab:  stloc.s 26
	IL_03ad:  ldloc.s 26
	IL_03af:  ldc.i4 255
	IL_03b4:  ldloc.s 17
	IL_03b6:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_03bb:  ble.s IL_036b

	IL_03bd:  ldloc.s 7
	IL_03bf:  ldloc.s 22
	IL_03c1:  stfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::Palette
	IL_03c6:  ldloc.s 7
	IL_03c8:  ldc.i4.1 
	IL_03c9:  stfld int32 SizeFitResizer.PdfShrinker/Img::Comps
	IL_03ce:  br.s IL_0401

	IL_03d0:  ldloc.s 10
	IL_03d2:  ldc.i4.1 
	IL_03d3:  beq.s IL_03e9

	IL_03d5:  ldloc.s 10
	IL_03d7:  ldc.i4.3 
	IL_03d8:  beq.s IL_03e9

	IL_03da:  ldarg.3 
	IL_03db:  ldloc.s 12
	IL_03dd:  dup 
	IL_03de:  brtrue.s IL_03e6

	IL_03e0:  pop 
	IL_03e1:  ldstr bytearray (
	43 00 4d 00 59 00 4b 00 20 00 f1 b4 20 00 c9 c0  // C.M.Y.K. ... ...
	20 00 15 d6 dd c2 01 )                           //  ......
	
	IL_03e6:  stind.ref 
	IL_03e7:  ldnull 
	IL_03e8:  ret 
	IL_03e9:  ldloc.s 7
	IL_03eb:  ldloc.s 10
	IL_03ed:  stfld int32 SizeFitResizer.PdfShrinker/Img::Comps
	IL_03f2:  ldloc.s 7
	IL_03f4:  ldloc.s 10
	IL_03f6:  ldc.i4.3 
	IL_03f7:  ceq 
	IL_03f9:  ldloc.s 11
	IL_03fb:  and 
	IL_03fc:  stfld bool SizeFitResizer.PdfShrinker/Img::KeepCs
	IL_0401:  ldloc.s 6
	IL_0403:  ldc.i4.1 
	IL_0404:  bne.un.s IL_0442

	IL_0406:  ldloc.s 7
	IL_0408:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_040d:  ldc.i4.1 
	IL_040e:  beq.s IL_0442

	IL_0410:  ldloc.s 7
	IL_0412:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_0417:  ldc.i4.2 
	IL_0418:  beq.s IL_0442

	IL_041a:  ldloc.s 7
	IL_041c:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_0421:  ldc.i4.4 
	IL_0422:  beq.s IL_0442

	IL_0424:  ldloc.s 7
	IL_0426:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_042b:  ldc.i4.8 
	IL_042c:  beq.s IL_0442

	IL_042e:  ldloc.s 7
	IL_0430:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_0435:  ldc.i4.s 0x10
	IL_0437:  beq.s IL_0442

	IL_0439:  ldarg.3 
	IL_043a:  ldstr bytearray (
	30 ae c0 d0 20 00 44 be b8 d2 20 00 4a ae 74 c7  // 0... .D... .J.t.
	01 )                                             // .
	
	IL_043f:  stind.ref 
	IL_0440:  ldnull 
	IL_0441:  ret 
	IL_0442:  ldloc.0 
	IL_0443:  ldstr "Decode"
	IL_0448:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_044d:  isinst SizeFitResizer.Pdf.PArr
	IL_0452:  stloc.s 15
	IL_0454:  ldloc.s 15
	IL_0456:  brfalse IL_057f

	IL_045b:  ldloc.s 15
	IL_045d:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0462:  ldsfld class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PObj,float64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__14_0'
	IL_0467:  dup 
	IL_0468:  brtrue.s IL_0481

	IL_046a:  pop 
	IL_046b:  ldsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	IL_0470:  ldftn instance float64 class SizeFitResizer.PdfShrinker/'<>c'::'<Candidate>b__14_0'(class SizeFitResizer.Pdf.PObj)
	IL_0476:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PObj, float64>::'.ctor'(object, native int)
	IL_047b:  dup 
	IL_047c:  stsfld class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PObj,float64> SizeFitResizer.PdfShrinker/'<>c'::'<>9__14_0'
	IL_0481:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<class SizeFitResizer.Pdf.PObj, float64> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0486:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<float64> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_048b:  stloc.s 29
	IL_048d:  ldc.i4.1 
	IL_048e:  stloc.s 30
	IL_0490:  ldc.i4.1 
	IL_0491:  stloc.s 31
	IL_0493:  ldc.i4.0 
	IL_0494:  stloc.s 32
	IL_0496:  br IL_054b

	IL_049b:  ldloc.s 7
	IL_049d:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::Palette
	IL_04a2:  brfalse.s IL_04e1

	IL_04a4:  ldloc.s 30
	IL_04a6:  ldloc.s 29
	IL_04a8:  ldloc.s 32
	IL_04aa:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Item(int32)
	IL_04af:  ldc.r8 0.
	IL_04b8:  bne.un.s IL_04d8

	IL_04ba:  ldloc.s 29
	IL_04bc:  ldloc.s 32
	IL_04be:  ldc.i4.1 
	IL_04bf:  add 
	IL_04c0:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Item(int32)
	IL_04c5:  ldc.i4.1 
	IL_04c6:  ldloc.s 7
	IL_04c8:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_04cd:  ldc.i4.s 0x1f
	IL_04cf:  and 
	IL_04d0:  shl 
	IL_04d1:  ldc.i4.1 
	IL_04d2:  sub 
	IL_04d3:  conv.r8 
	IL_04d4:  ceq 
	IL_04d6:  br.s IL_04d9

	IL_04d8:  ldc.i4.0 
	IL_04d9:  and 
	IL_04da:  stloc.s 30
	IL_04dc:  ldc.i4.0 
	IL_04dd:  stloc.s 31
	IL_04df:  br.s IL_0545

	IL_04e1:  ldloc.s 30
	IL_04e3:  ldloc.s 29
	IL_04e5:  ldloc.s 32
	IL_04e7:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Item(int32)
	IL_04ec:  ldc.r8 0.
	IL_04f5:  bne.un.s IL_050f

	IL_04f7:  ldloc.s 29
	IL_04f9:  ldloc.s 32
	IL_04fb:  ldc.i4.1 
	IL_04fc:  add 
	IL_04fd:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Item(int32)
	IL_0502:  ldc.r8 1.
	IL_050b:  ceq 
	IL_050d:  br.s IL_0510

	IL_050f:  ldc.i4.0 
	IL_0510:  and 
	IL_0511:  stloc.s 30
	IL_0513:  ldloc.s 31
	IL_0515:  ldloc.s 29
	IL_0517:  ldloc.s 32
	IL_0519:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Item(int32)
	IL_051e:  ldc.r8 1.
	IL_0527:  bne.un.s IL_0541

	IL_0529:  ldloc.s 29
	IL_052b:  ldloc.s 32
	IL_052d:  ldc.i4.1 
	IL_052e:  add 
	IL_052f:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Item(int32)
	IL_0534:  ldc.r8 0.
	IL_053d:  ceq 
	IL_053f:  br.s IL_0542

	IL_0541:  ldc.i4.0 
	IL_0542:  and 
	IL_0543:  stloc.s 31
	IL_0545:  ldloc.s 32
	IL_0547:  ldc.i4.2 
	IL_0548:  add 
	IL_0549:  stloc.s 32
	IL_054b:  ldloc.s 32
	IL_054d:  ldc.i4.1 
	IL_054e:  add 
	IL_054f:  ldloc.s 29
	IL_0551:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<float64>::get_Count()
	IL_0556:  blt IL_049b

	IL_055b:  ldloc.s 30
	IL_055d:  brtrue.s IL_056c

	IL_055f:  ldloc.s 31
	IL_0561:  brtrue.s IL_056c

	IL_0563:  ldarg.3 
	IL_0564:  ldstr bytearray (
	30 ae c0 d0 20 00 c9 c0 20 00 f4 bc 15 c8 28 00  // 0... ... .....(.
	44 00 65 00 63 00 6f 00 64 00 65 00 29 00 01 )   // D.e.c.o.d.e.)..
	
	IL_0569:  stind.ref 
	IL_056a:  ldnull 
	IL_056b:  ret 
	IL_056c:  ldloc.s 7
	IL_056e:  ldloc.s 31
	IL_0570:  brfalse.s IL_0579

	IL_0572:  ldloc.s 30
	IL_0574:  ldc.i4.0 
	IL_0575:  ceq 
	IL_0577:  br.s IL_057a

	IL_0579:  ldc.i4.0 
	IL_057a:  stfld bool SizeFitResizer.PdfShrinker/Img::Invert
	IL_057f:  ldloc.s 6
	IL_0581:  ldc.i4.2 
	IL_0582:  bne.un IL_0666

	IL_0587:  ldarg.0 
	IL_0588:  ldloc.0 
	IL_0589:  ldloc.s 4
	IL_058b:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_0590:  ldc.i4.1 
	IL_0591:  sub 
	IL_0592:  call class SizeFitResizer.Pdf.PObj class SizeFitResizer.PdfShrinker::DecodeParmsAt(class SizeFitResizer.Pdf.PDict, int32)
	IL_0597:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_059c:  isinst SizeFitResizer.Pdf.PDict
	IL_05a1:  stloc.s 33
	IL_05a3:  ldloc.s 7
	IL_05a5:  ldloc.s 33
	IL_05a7:  brfalse.s IL_05c0

	IL_05a9:  ldloc.s 33
	IL_05ab:  ldstr "K"
	IL_05b0:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_05b5:  isinst SizeFitResizer.Pdf.PNum
	IL_05ba:  stloc.s 34
	IL_05bc:  ldloc.s 34
	IL_05be:  brtrue.s IL_05c3

	IL_05c0:  ldc.i4.0 
	IL_05c1:  br.s IL_05cb

	IL_05c3:  ldloc.s 34
	IL_05c5:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_05ca:  conv.i4 
	IL_05cb:  stfld int32 SizeFitResizer.PdfShrinker/Img::CcittK
	IL_05d0:  ldloc.s 7
	IL_05d2:  ldloc.s 33
	IL_05d4:  brfalse.s IL_060a

	IL_05d6:  ldloc.s 33
	IL_05d8:  ldstr "BlackIs1"
	IL_05dd:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_05e2:  isinst SizeFitResizer.Pdf.PRaw
	IL_05e7:  stloc.s 35
	IL_05e9:  ldloc.s 35
	IL_05eb:  brfalse.s IL_060a

	IL_05ed:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_05f2:  ldloc.s 35
	IL_05f4:  ldfld unsigned int8[] SizeFitResizer.Pdf.PRaw::B
	IL_05f9:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	IL_05fe:  ldstr "true"
	IL_0603:  call bool string::op_Equality(string, string)
	IL_0608:  br.s IL_060b

	IL_060a:  ldc.i4.0 
	IL_060b:  stfld bool SizeFitResizer.PdfShrinker/Img::BlackIs1
	IL_0610:  ldloc.s 33
	IL_0612:  brfalse.s IL_0648

	IL_0614:  ldloc.s 33
	IL_0616:  ldstr "EncodedByteAlign"
	IL_061b:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0620:  isinst SizeFitResizer.Pdf.PRaw
	IL_0625:  stloc.s 37
	IL_0627:  ldloc.s 37
	IL_0629:  brfalse.s IL_0648

	IL_062b:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0630:  ldloc.s 37
	IL_0632:  ldfld unsigned int8[] SizeFitResizer.Pdf.PRaw::B
	IL_0637:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	IL_063c:  ldstr "true"
	IL_0641:  call bool string::op_Equality(string, string)
	IL_0646:  br.s IL_0649

	IL_0648:  ldc.i4.0 
	IL_0649:  stloc.s 36
	IL_064b:  ldloc.s 7
	IL_064d:  ldfld int32 SizeFitResizer.PdfShrinker/Img::CcittK
	IL_0652:  ldc.i4.0 
	IL_0653:  clt 
	IL_0655:  ldc.i4.0 
	IL_0656:  ceq 
	IL_0658:  ldloc.s 36
	IL_065a:  or 
	IL_065b:  brfalse.s IL_0666

	IL_065d:  ldarg.3 
	IL_065e:  ldstr bytearray (
	51 d7 31 bc 20 00 29 d3 a4 c2 28 00 47 00 33 00  // Q.1. .)...(.G.3.
	29 00 01 )                                       // )..
	
	IL_0663:  stind.ref 
	IL_0664:  ldnull 
	IL_0665:  ret 
	IL_0666:  ldloc.s 7
	IL_0668:  ret 
    } // end of method PdfShrinker::Candidate

    // method line 108
    .method public static hidebysig 
           default class SizeFitResizer.Pdf.PObj DecodeParmsAt (class SizeFitResizer.Pdf.PDict d, int32 i)  cil managed 
    {
        // Method begins at RVA 0x998c
	// Code size 72 (0x48)
	.maxstack 2
	.locals init (
		class SizeFitResizer.Pdf.PObj	V_0,
		class SizeFitResizer.Pdf.PArr	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldstr "DecodeParms"
	IL_0006:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_000b:  dup 
	IL_000c:  brtrue.s IL_001a

	IL_000e:  pop 
	IL_000f:  ldarg.0 
	IL_0010:  ldstr "DP"
	IL_0015:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_001a:  stloc.0 
	IL_001b:  ldloc.0 
	IL_001c:  isinst SizeFitResizer.Pdf.PArr
	IL_0021:  stloc.1 
	IL_0022:  ldloc.1 
	IL_0023:  brfalse.s IL_0046

	IL_0025:  ldarg.1 
	IL_0026:  ldc.i4.0 
	IL_0027:  blt.s IL_0037

	IL_0029:  ldarg.1 
	IL_002a:  ldloc.1 
	IL_002b:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0030:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Count()
	IL_0035:  blt.s IL_0039

	IL_0037:  ldnull 
	IL_0038:  ret 
	IL_0039:  ldloc.1 
	IL_003a:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_003f:  ldarg.1 
	IL_0040:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_0045:  ret 
	IL_0046:  ldloc.0 
	IL_0047:  ret 
    } // end of method PdfShrinker::DecodeParmsAt

    // method line 109
    .method public static hidebysig 
           default int32 ComponentsOf (class SizeFitResizer.Pdf.PdfDoc doc, class SizeFitResizer.Pdf.PObj cs, [out] bool& iccRgb, [out] string& why)  cil managed 
    {
        // Method begins at RVA 0x99e0
	// Code size 556 (0x22c)
	.maxstack 3
	.locals init (
		class SizeFitResizer.Pdf.PName	V_0,
		class SizeFitResizer.Pdf.PArr	V_1,
		class SizeFitResizer.Pdf.PName	V_2,
		string	V_3,
		int32	V_4,
		char	V_5,
		class SizeFitResizer.Pdf.PStream	V_6,
		class SizeFitResizer.Pdf.PNum	V_7,
		int32	V_8)
	IL_0000:  ldarg.2 
	IL_0001:  ldc.i4.0 
	IL_0002:  stind.i1 
	IL_0003:  ldarg.3 
	IL_0004:  ldnull 
	IL_0005:  stind.ref 
	IL_0006:  ldarg.1 
	IL_0007:  isinst SizeFitResizer.Pdf.PName
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  brfalse IL_0104

	IL_0013:  ldloc.0 
	IL_0014:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0019:  stloc.3 
	IL_001a:  ldloc.3 
	IL_001b:  brfalse IL_00fb

	IL_0020:  ldloc.3 
	IL_0021:  call instance int32 string::get_Length()
	IL_0026:  stloc.s 4
	IL_0028:  ldloc.s 4
	IL_002a:  ldc.i4.1 
	IL_002b:  sub 
	IL_002c:  switch (
	  IL_0094,
	  IL_00fb,
	  IL_00c1,
	  IL_00df,
	  IL_00fb,
	  IL_00d0,
	  IL_00a3,
	  IL_00fb,
	  IL_00b2,
	  IL_005e)
	IL_0059:  br IL_00fb

	IL_005e:  ldloc.3 
	IL_005f:  ldc.i4.6 
	IL_0060:  call instance char string::get_Chars(int32)
	IL_0065:  stloc.s 5
	IL_0067:  ldloc.s 5
	IL_0069:  ldc.i4.s 0x43
	IL_006b:  beq.s IL_0085

	IL_006d:  ldloc.s 5
	IL_006f:  ldc.i4.s 0x47
	IL_0071:  bne.un IL_00fb

	IL_0076:  ldloc.3 
	IL_0077:  ldstr "DeviceGray"
	IL_007c:  call bool string::op_Equality(string, string)
	IL_0081:  brtrue.s IL_00ee

	IL_0083:  br.s IL_00fb

	IL_0085:  ldloc.3 
	IL_0086:  ldstr "DeviceCMYK"
	IL_008b:  call bool string::op_Equality(string, string)
	IL_0090:  brtrue.s IL_00f2

	IL_0092:  br.s IL_00fb

	IL_0094:  ldloc.3 
	IL_0095:  ldstr "G"
	IL_009a:  call bool string::op_Equality(string, string)
	IL_009f:  brtrue.s IL_00ee

	IL_00a1:  br.s IL_00fb

	IL_00a3:  ldloc.3 
	IL_00a4:  ldstr "CalGray"
	IL_00a9:  call bool string::op_Equality(string, string)
	IL_00ae:  brtrue.s IL_00ee

	IL_00b0:  br.s IL_00fb

	IL_00b2:  ldloc.3 
	IL_00b3:  ldstr "DeviceRGB"
	IL_00b8:  call bool string::op_Equality(string, string)
	IL_00bd:  brtrue.s IL_00f0

	IL_00bf:  br.s IL_00fb

	IL_00c1:  ldloc.3 
	IL_00c2:  ldstr "RGB"
	IL_00c7:  call bool string::op_Equality(string, string)
	IL_00cc:  brtrue.s IL_00f0

	IL_00ce:  br.s IL_00fb

	IL_00d0:  ldloc.3 
	IL_00d1:  ldstr "CalRGB"
	IL_00d6:  call bool string::op_Equality(string, string)
	IL_00db:  brtrue.s IL_00f0

	IL_00dd:  br.s IL_00fb

	IL_00df:  ldloc.3 
	IL_00e0:  ldstr "CMYK"
	IL_00e5:  call bool string::op_Equality(string, string)
	IL_00ea:  brtrue.s IL_00f2

	IL_00ec:  br.s IL_00fb

	IL_00ee:  ldc.i4.1 
	IL_00ef:  ret 
	IL_00f0:  ldc.i4.3 
	IL_00f1:  ret 
	IL_00f2:  ldarg.3 
	IL_00f3:  ldstr "CMYK"
	IL_00f8:  stind.ref 
	IL_00f9:  ldc.i4.4 
	IL_00fa:  ret 
	IL_00fb:  ldarg.3 
	IL_00fc:  ldstr bytearray (
	30 ae c0 d0 20 00 c9 c0 20 00 15 d6 dd c2 01 )   // 0... ... ......
	
	IL_0101:  stind.ref 
	IL_0102:  ldc.i4.0 
	IL_0103:  ret 
	IL_0104:  ldarg.1 
	IL_0105:  isinst SizeFitResizer.Pdf.PArr
	IL_010a:  stloc.1 
	IL_010b:  ldloc.1 
	IL_010c:  brfalse IL_0223

	IL_0111:  ldloc.1 
	IL_0112:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0117:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Count()
	IL_011c:  ldc.i4.1 
	IL_011d:  blt IL_0223

	IL_0122:  ldloc.1 
	IL_0123:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0128:  ldc.i4.0 
	IL_0129:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_012e:  isinst SizeFitResizer.Pdf.PName
	IL_0133:  stloc.2 
	IL_0134:  ldloc.2 
	IL_0135:  brfalse IL_0223

	IL_013a:  ldloc.2 
	IL_013b:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0140:  ldstr "ICCBased"
	IL_0145:  call bool string::op_Equality(string, string)
	IL_014a:  brfalse.s IL_01b3

	IL_014c:  ldloc.1 
	IL_014d:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0152:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Count()
	IL_0157:  ldc.i4.2 
	IL_0158:  blt.s IL_01b3

	IL_015a:  ldarg.0 
	IL_015b:  ldloc.1 
	IL_015c:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0161:  ldc.i4.1 
	IL_0162:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_0167:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_016c:  isinst SizeFitResizer.Pdf.PStream
	IL_0171:  stloc.s 6
	IL_0173:  ldloc.s 6
	IL_0175:  brfalse.s IL_01b3

	IL_0177:  ldloc.s 6
	IL_0179:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_017e:  ldstr "N"
	IL_0183:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0188:  isinst SizeFitResizer.Pdf.PNum
	IL_018d:  stloc.s 7
	IL_018f:  ldloc.s 7
	IL_0191:  brfalse.s IL_01b3

	IL_0193:  ldloc.s 7
	IL_0195:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_019a:  conv.i4 
	IL_019b:  stloc.s 8
	IL_019d:  ldarg.2 
	IL_019e:  ldloc.s 8
	IL_01a0:  ldc.i4.3 
	IL_01a1:  ceq 
	IL_01a3:  stind.i1 
	IL_01a4:  ldloc.s 8
	IL_01a6:  ldc.i4.4 
	IL_01a7:  bne.un.s IL_01b0

	IL_01a9:  ldarg.3 
	IL_01aa:  ldstr "CMYK"
	IL_01af:  stind.ref 
	IL_01b0:  ldloc.s 8
	IL_01b2:  ret 
	IL_01b3:  ldloc.2 
	IL_01b4:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_01b9:  ldstr "CalGray"
	IL_01be:  call bool string::op_Equality(string, string)
	IL_01c3:  brfalse.s IL_01c7

	IL_01c5:  ldc.i4.1 
	IL_01c6:  ret 
	IL_01c7:  ldloc.2 
	IL_01c8:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_01cd:  ldstr "CalRGB"
	IL_01d2:  call bool string::op_Equality(string, string)
	IL_01d7:  brfalse.s IL_01db

	IL_01d9:  ldc.i4.3 
	IL_01da:  ret 
	IL_01db:  ldloc.2 
	IL_01dc:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_01e1:  ldstr "Indexed"
	IL_01e6:  call bool string::op_Equality(string, string)
	IL_01eb:  brtrue.s IL_01ff

	IL_01ed:  ldloc.2 
	IL_01ee:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_01f3:  ldstr "I"
	IL_01f8:  call bool string::op_Equality(string, string)
	IL_01fd:  brfalse.s IL_0201

	IL_01ff:  ldc.i4.1 
	IL_0200:  ret 
	IL_0201:  ldarg.3 
	IL_0202:  ldloc.2 
	IL_0203:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0208:  ldstr "Lab"
	IL_020d:  call bool string::op_Equality(string, string)
	IL_0212:  brtrue.s IL_021b

	IL_0214:  ldstr bytearray (
	c4 bc c9 c0 28 00 53 00 65 00 70 00 61 00 72 00  // ....(.S.e.p.a.r.
	61 00 74 00 69 00 6f 00 6e 00 20 00 f1 b4 29 00  // a.t.i.o.n. ...).
	01 )                                             // .
	
	IL_0219:  br.s IL_0220

	IL_021b:  ldstr bytearray (
	4c 00 61 00 62 00 20 00 c9 c0 01 )               // L.a.b. ....
	
	IL_0220:  stind.ref 
	IL_0221:  ldc.i4.0 
	IL_0222:  ret 
	IL_0223:  ldarg.3 
	IL_0224:  ldstr bytearray (
	c9 c0 20 00 15 c8 f4 bc 20 00 c6 c5 4c c7 01 )   // .. ..... ...L..
	
	IL_0229:  stind.ref 
	IL_022a:  ldc.i4.0 
	IL_022b:  ret 
    } // end of method PdfShrinker::ComponentsOf

    // method line 110
    .method public static hidebysig 
           default unsigned int8[] StringBytes (unsigned int8[] t)  cil managed 
    {
        // Method begins at RVA 0x9c18
	// Code size 496 (0x1f0)
	.maxstack 4
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<unsigned int8>	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		unsigned int8	V_7,
		int32	V_8,
		int32	V_9)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::'.ctor'(int32)
	IL_0008:  stloc.0 
	IL_0009:  ldarg.0 
	IL_000a:  ldlen 
	IL_000b:  conv.i4 
	IL_000c:  ldc.i4.2 
	IL_000d:  blt IL_00a8

	IL_0012:  ldarg.0 
	IL_0013:  ldc.i4.0 
	IL_0014:  ldelem.u1 
	IL_0015:  ldc.i4.s 0x3c
	IL_0017:  bne.un IL_00a8

	IL_001c:  ldc.i4.m1 
	IL_001d:  stloc.2 
	IL_001e:  ldc.i4.1 
	IL_001f:  stloc.3 
	IL_0020:  br.s IL_0085

	IL_0022:  ldarg.0 
	IL_0023:  ldloc.3 
	IL_0024:  ldelem.u1 
	IL_0025:  stloc.s 4
	IL_0027:  ldloc.s 4
	IL_0029:  ldc.i4.s 0x30
	IL_002b:  blt.s IL_0033

	IL_002d:  ldloc.s 4
	IL_002f:  ldc.i4.s 0x39
	IL_0031:  ble.s IL_005c

	IL_0033:  ldloc.s 4
	IL_0035:  ldc.i4.s 0x61
	IL_0037:  blt.s IL_003f

	IL_0039:  ldloc.s 4
	IL_003b:  ldc.i4.s 0x66
	IL_003d:  ble.s IL_0055

	IL_003f:  ldloc.s 4
	IL_0041:  ldc.i4.s 0x41
	IL_0043:  blt.s IL_004b

	IL_0045:  ldloc.s 4
	IL_0047:  ldc.i4.s 0x46
	IL_0049:  ble.s IL_004e

	IL_004b:  ldc.i4.m1 
	IL_004c:  br.s IL_0061

	IL_004e:  ldloc.s 4
	IL_0050:  ldc.i4.s 0x37
	IL_0052:  sub 
	IL_0053:  br.s IL_0061

	IL_0055:  ldloc.s 4
	IL_0057:  ldc.i4.s 0x57
	IL_0059:  sub 
	IL_005a:  br.s IL_0061

	IL_005c:  ldloc.s 4
	IL_005e:  ldc.i4.s 0x30
	IL_0060:  sub 
	IL_0061:  stloc.s 5
	IL_0063:  ldloc.s 5
	IL_0065:  ldc.i4.0 
	IL_0066:  blt.s IL_0081

	IL_0068:  ldloc.2 
	IL_0069:  ldc.i4.0 
	IL_006a:  bge.s IL_0071

	IL_006c:  ldloc.s 5
	IL_006e:  stloc.2 
	IL_006f:  br.s IL_0081

	IL_0071:  ldloc.0 
	IL_0072:  ldloc.2 
	IL_0073:  ldc.i4.s 0x10
	IL_0075:  mul 
	IL_0076:  ldloc.s 5
	IL_0078:  add 
	IL_0079:  conv.u1 
	IL_007a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_007f:  ldc.i4.m1 
	IL_0080:  stloc.2 
	IL_0081:  ldloc.3 
	IL_0082:  ldc.i4.1 
	IL_0083:  add 
	IL_0084:  stloc.3 
	IL_0085:  ldloc.3 
	IL_0086:  ldarg.0 
	IL_0087:  ldlen 
	IL_0088:  conv.i4 
	IL_0089:  bge.s IL_0092

	IL_008b:  ldarg.0 
	IL_008c:  ldloc.3 
	IL_008d:  ldelem.u1 
	IL_008e:  ldc.i4.s 0x3e
	IL_0090:  bne.un.s IL_0022

	IL_0092:  ldloc.2 
	IL_0093:  ldc.i4.0 
	IL_0094:  blt.s IL_00a1

	IL_0096:  ldloc.0 
	IL_0097:  ldloc.2 
	IL_0098:  ldc.i4.s 0x10
	IL_009a:  mul 
	IL_009b:  conv.u1 
	IL_009c:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_00a1:  ldloc.0 
	IL_00a2:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::ToArray()
	IL_00a7:  ret 
	IL_00a8:  ldarg.0 
	IL_00a9:  ldlen 
	IL_00aa:  conv.i4 
	IL_00ab:  ldc.i4.1 
	IL_00ac:  sub 
	IL_00ad:  stloc.1 
	IL_00ae:  ldc.i4.1 
	IL_00af:  stloc.s 6
	IL_00b1:  br IL_01e1

	IL_00b6:  ldarg.0 
	IL_00b7:  ldloc.s 6
	IL_00b9:  ldelem.u1 
	IL_00ba:  stloc.s 7
	IL_00bc:  ldloc.s 7
	IL_00be:  ldc.i4.s 0x5c
	IL_00c0:  beq.s IL_00cf

	IL_00c2:  ldloc.0 
	IL_00c3:  ldloc.s 7
	IL_00c5:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_00ca:  br IL_01db

	IL_00cf:  ldloc.s 6
	IL_00d1:  ldc.i4.1 
	IL_00d2:  add 
	IL_00d3:  dup 
	IL_00d4:  stloc.s 6
	IL_00d6:  ldloc.1 
	IL_00d7:  bge IL_01e9

	IL_00dc:  ldarg.0 
	IL_00dd:  ldloc.s 6
	IL_00df:  ldelem.u1 
	IL_00e0:  stloc.s 7
	IL_00e2:  ldloc.s 7
	IL_00e4:  ldc.i4.s 0x62
	IL_00e6:  bgt.un.s IL_00ff

	IL_00e8:  ldloc.s 7
	IL_00ea:  ldc.i4.s 0x0a
	IL_00ec:  beq IL_01db

	IL_00f1:  ldloc.s 7
	IL_00f3:  ldc.i4.s 0x0d
	IL_00f5:  beq.s IL_015e

	IL_00f7:  ldloc.s 7
	IL_00f9:  ldc.i4.s 0x62
	IL_00fb:  beq.s IL_0148

	IL_00fd:  br.s IL_0177

	IL_00ff:  ldloc.s 7
	IL_0101:  ldc.i4.s 0x6e
	IL_0103:  bgt.un.s IL_0113

	IL_0105:  ldloc.s 7
	IL_0107:  ldc.i4.s 0x66
	IL_0109:  beq.s IL_0154

	IL_010b:  ldloc.s 7
	IL_010d:  ldc.i4.s 0x6e
	IL_010f:  beq.s IL_0121

	IL_0111:  br.s IL_0177

	IL_0113:  ldloc.s 7
	IL_0115:  ldc.i4.s 0x72
	IL_0117:  beq.s IL_012e

	IL_0119:  ldloc.s 7
	IL_011b:  ldc.i4.s 0x74
	IL_011d:  beq.s IL_013b

	IL_011f:  br.s IL_0177

	IL_0121:  ldloc.0 
	IL_0122:  ldc.i4.s 0x0a
	IL_0124:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_0129:  br IL_01db

	IL_012e:  ldloc.0 
	IL_012f:  ldc.i4.s 0x0d
	IL_0131:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_0136:  br IL_01db

	IL_013b:  ldloc.0 
	IL_013c:  ldc.i4.s 0x09
	IL_013e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_0143:  br IL_01db

	IL_0148:  ldloc.0 
	IL_0149:  ldc.i4.8 
	IL_014a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_014f:  br IL_01db

	IL_0154:  ldloc.0 
	IL_0155:  ldc.i4.s 0x0c
	IL_0157:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_015c:  br.s IL_01db

	IL_015e:  ldloc.s 6
	IL_0160:  ldc.i4.1 
	IL_0161:  add 
	IL_0162:  ldloc.1 
	IL_0163:  bge.s IL_01db

	IL_0165:  ldarg.0 
	IL_0166:  ldloc.s 6
	IL_0168:  ldc.i4.1 
	IL_0169:  add 
	IL_016a:  ldelem.u1 
	IL_016b:  ldc.i4.s 0x0a
	IL_016d:  bne.un.s IL_01db

	IL_016f:  ldloc.s 6
	IL_0171:  ldc.i4.1 
	IL_0172:  add 
	IL_0173:  stloc.s 6
	IL_0175:  br.s IL_01db

	IL_0177:  ldloc.s 7
	IL_0179:  ldc.i4.s 0x30
	IL_017b:  blt.s IL_01d3

	IL_017d:  ldloc.s 7
	IL_017f:  ldc.i4.s 0x37
	IL_0181:  bgt.s IL_01d3

	IL_0183:  ldloc.s 7
	IL_0185:  ldc.i4.s 0x30
	IL_0187:  sub 
	IL_0188:  stloc.s 8
	IL_018a:  ldc.i4.1 
	IL_018b:  stloc.s 9
	IL_018d:  br.s IL_01a8

	IL_018f:  ldloc.s 8
	IL_0191:  ldc.i4.8 
	IL_0192:  mul 
	IL_0193:  ldarg.0 
	IL_0194:  ldloc.s 6
	IL_0196:  ldc.i4.1 
	IL_0197:  add 
	IL_0198:  dup 
	IL_0199:  stloc.s 6
	IL_019b:  ldelem.u1 
	IL_019c:  ldc.i4.s 0x30
	IL_019e:  sub 
	IL_019f:  add 
	IL_01a0:  stloc.s 8
	IL_01a2:  ldloc.s 9
	IL_01a4:  ldc.i4.1 
	IL_01a5:  add 
	IL_01a6:  stloc.s 9
	IL_01a8:  ldloc.s 9
	IL_01aa:  ldc.i4.3 
	IL_01ab:  bge.s IL_01c8

	IL_01ad:  ldloc.s 6
	IL_01af:  ldc.i4.1 
	IL_01b0:  add 
	IL_01b1:  ldloc.1 
	IL_01b2:  bge.s IL_01c8

	IL_01b4:  ldarg.0 
	IL_01b5:  ldloc.s 6
	IL_01b7:  ldc.i4.1 
	IL_01b8:  add 
	IL_01b9:  ldelem.u1 
	IL_01ba:  ldc.i4.s 0x30
	IL_01bc:  blt.s IL_01c8

	IL_01be:  ldarg.0 
	IL_01bf:  ldloc.s 6
	IL_01c1:  ldc.i4.1 
	IL_01c2:  add 
	IL_01c3:  ldelem.u1 
	IL_01c4:  ldc.i4.s 0x37
	IL_01c6:  ble.s IL_018f

	IL_01c8:  ldloc.0 
	IL_01c9:  ldloc.s 8
	IL_01cb:  conv.u1 
	IL_01cc:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_01d1:  br.s IL_01db

	IL_01d3:  ldloc.0 
	IL_01d4:  ldloc.s 7
	IL_01d6:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::Add(!0)
	IL_01db:  ldloc.s 6
	IL_01dd:  ldc.i4.1 
	IL_01de:  add 
	IL_01df:  stloc.s 6
	IL_01e1:  ldloc.s 6
	IL_01e3:  ldloc.1 
	IL_01e4:  blt IL_00b6

	IL_01e9:  ldloc.0 
	IL_01ea:  callvirt instance !0[] class [mscorlib]System.Collections.Generic.List`1<unsigned int8>::ToArray()
	IL_01ef:  ret 
    } // end of method PdfShrinker::StringBytes

    // method line 111
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap DecodeImage (class SizeFitResizer.Pdf.PdfDoc doc, class SizeFitResizer.PdfShrinker/Img im)  cil managed 
    {
        // Method begins at RVA 0x9e14
	// Code size 766 (0x2fe)
	.maxstack 5
	.locals init (
		int32	V_0,
		int32	V_1,
		int32	V_2,
		unsigned int8[]	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		class [System.Drawing]System.Drawing.Bitmap	V_8,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_9,
		class [System.Drawing]System.Drawing.Bitmap	V_10,
		class [mscorlib]System.IO.MemoryStream	V_11,
		class [System.Drawing]System.Drawing.Image	V_12,
		class [System.Drawing]System.Drawing.Bitmap	V_13,
		class [mscorlib]System.IO.MemoryStream	V_14,
		class [System.Drawing]System.Drawing.Image	V_15,
		unsigned int8[]	V_16,
		unsigned int8[]	V_17,
		int32	V_18,
		int32	V_19,
		int32	V_20,
		int32	V_21,
		unsigned int8	V_22,
		unsigned int8	V_23,
		unsigned int8	V_24,
		int32	V_25,
		int32	V_26,
		int32	V_27,
		int32	V_28,
		int32	V_29)
	IL_0000:  ldarg.1 
	IL_0001:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_0006:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_000b:  dup 
	IL_000c:  ldstr "Width"
	IL_0011:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_0016:  stloc.0 
	IL_0017:  dup 
	IL_0018:  ldstr "Height"
	IL_001d:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_0022:  stloc.1 
	IL_0023:  call class [mscorlib]System.Collections.Generic.List`1<string> class SizeFitResizer.Pdf.Filters::Names(class SizeFitResizer.Pdf.PDict)
	IL_0028:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_002d:  stloc.2 
	IL_002e:  ldarg.1 
	IL_002f:  ldfld valuetype SizeFitResizer.PdfShrinker/Kind SizeFitResizer.PdfShrinker/Img::Kind
	IL_0034:  brtrue.s IL_00a5

	IL_0036:  ldarg.1 
	IL_0037:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_003c:  ldarg.0 
	IL_003d:  ldloc.2 
	IL_003e:  ldc.i4.1 
	IL_003f:  sub 
	IL_0040:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	IL_0045:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[])
	IL_004a:  stloc.s 11
	.try { // 1
	  IL_004c:  ldloc.s 11
	  IL_004e:  ldc.i4.0 
	  IL_004f:  ldc.i4.0 
	  IL_0050:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream, bool, bool)
	  IL_0055:  stloc.s 12
	  .try { // 0
	    IL_0057:  ldloc.s 12
	    IL_0059:  callvirt instance valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat class [System.Drawing]System.Drawing.Image::get_PixelFormat()
	    IL_005e:  ldc.i4 8207
	    IL_0063:  bne.un.s IL_0070

	    IL_0065:  ldstr "CMYK"
	    IL_006a:  newobj instance void class [mscorlib]System.NotSupportedException::'.ctor'(string)
	    IL_006f:  throw 
	    IL_0070:  ldloc.s 12
	    IL_0072:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.PdfShrinker::To24(class [System.Drawing]System.Drawing.Image)
	    IL_0077:  stloc.s 10
	    IL_0079:  leave.s IL_0093

	  } // end .try 0
	  finally  { // 0
	    IL_007b:  ldloc.s 12
	    IL_007d:  brfalse.s IL_0086

	    IL_007f:  ldloc.s 12
	    IL_0081:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0086:  endfinally 
	  } // end handler 0
	} // end .try 1
	finally  { // 1
	  IL_0087:  ldloc.s 11
	  IL_0089:  brfalse.s IL_0092

	  IL_008b:  ldloc.s 11
	  IL_008d:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0092:  endfinally 
	} // end handler 1
	IL_0093:  ldarg.1 
	IL_0094:  ldfld bool SizeFitResizer.PdfShrinker/Img::Invert
	IL_0099:  brfalse.s IL_00a2

	IL_009b:  ldloc.s 10
	IL_009d:  call void class SizeFitResizer.PdfShrinker::InvertBitmap(class [System.Drawing]System.Drawing.Bitmap)
	IL_00a2:  ldloc.s 10
	IL_00a4:  ret 
	IL_00a5:  ldarg.1 
	IL_00a6:  ldfld valuetype SizeFitResizer.PdfShrinker/Kind SizeFitResizer.PdfShrinker/Img::Kind
	IL_00ab:  ldc.i4.2 
	IL_00ac:  bne.un.s IL_0112

	IL_00ae:  ldarg.1 
	IL_00af:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_00b4:  ldarg.0 
	IL_00b5:  ldloc.2 
	IL_00b6:  ldc.i4.1 
	IL_00b7:  sub 
	IL_00b8:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	IL_00bd:  ldloc.0 
	IL_00be:  ldloc.1 
	IL_00bf:  call unsigned int8[] class SizeFitResizer.PdfShrinker::CcittTiff(unsigned int8[], int32, int32)
	IL_00c4:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[])
	IL_00c9:  stloc.s 14
	.try { // 3
	  IL_00cb:  ldloc.s 14
	  IL_00cd:  ldc.i4.0 
	  IL_00ce:  ldc.i4.0 
	  IL_00cf:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream, bool, bool)
	  IL_00d4:  stloc.s 15
	  .try { // 2
	    IL_00d6:  ldloc.s 15
	    IL_00d8:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.PdfShrinker::To24(class [System.Drawing]System.Drawing.Image)
	    IL_00dd:  stloc.s 13
	    IL_00df:  leave.s IL_00f9

	  } // end .try 2
	  finally  { // 2
	    IL_00e1:  ldloc.s 15
	    IL_00e3:  brfalse.s IL_00ec

	    IL_00e5:  ldloc.s 15
	    IL_00e7:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00ec:  endfinally 
	  } // end handler 2
	} // end .try 3
	finally  { // 3
	  IL_00ed:  ldloc.s 14
	  IL_00ef:  brfalse.s IL_00f8

	  IL_00f1:  ldloc.s 14
	  IL_00f3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00f8:  endfinally 
	} // end handler 3
	IL_00f9:  ldarg.1 
	IL_00fa:  ldfld bool SizeFitResizer.PdfShrinker/Img::BlackIs1
	IL_00ff:  ldarg.1 
	IL_0100:  ldfld bool SizeFitResizer.PdfShrinker/Img::Invert
	IL_0105:  xor 
	IL_0106:  brfalse.s IL_010f

	IL_0108:  ldloc.s 13
	IL_010a:  call void class SizeFitResizer.PdfShrinker::InvertBitmap(class [System.Drawing]System.Drawing.Bitmap)
	IL_010f:  ldloc.s 13
	IL_0111:  ret 
	IL_0112:  ldarg.1 
	IL_0113:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_0118:  ldarg.0 
	IL_0119:  ldc.i4.m1 
	IL_011a:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	IL_011f:  stloc.3 
	IL_0120:  ldarg.1 
	IL_0121:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Comps
	IL_0126:  stloc.s 4
	IL_0128:  ldarg.1 
	IL_0129:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Bpc
	IL_012e:  stloc.s 5
	IL_0130:  ldloc.0 
	IL_0131:  ldloc.s 4
	IL_0133:  mul 
	IL_0134:  ldloc.s 5
	IL_0136:  mul 
	IL_0137:  ldc.i4.7 
	IL_0138:  add 
	IL_0139:  ldc.i4.8 
	IL_013a:  div 
	IL_013b:  stloc.s 6
	IL_013d:  ldloc.3 
	IL_013e:  ldlen 
	IL_013f:  conv.i8 
	IL_0140:  ldloc.s 6
	IL_0142:  conv.i8 
	IL_0143:  ldloc.1 
	IL_0144:  conv.i8 
	IL_0145:  mul 
	IL_0146:  bge.s IL_0153

	IL_0148:  ldstr bytearray (
	74 c7 f8 bb c0 c9 20 00 70 b3 74 c7 30 d1 20 00  // t..... .p.t.0. .
	80 bd 71 c8 01 )                                 // ..q..
	
	IL_014d:  newobj instance void class [System]System.IO.InvalidDataException::'.ctor'(string)
	IL_0152:  throw 
	IL_0153:  ldc.i4.1 
	IL_0154:  ldloc.s 5
	IL_0156:  ldc.i4.8 
	IL_0157:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_015c:  ldc.i4.s 0x1f
	IL_015e:  and 
	IL_015f:  shl 
	IL_0160:  ldc.i4.1 
	IL_0161:  sub 
	IL_0162:  stloc.s 7
	IL_0164:  ldloc.0 
	IL_0165:  ldloc.1 
	IL_0166:  ldc.i4 137224
	IL_016b:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0170:  stloc.s 8
	IL_0172:  ldloc.s 8
	IL_0174:  ldc.i4.0 
	IL_0175:  ldc.i4.0 
	IL_0176:  ldloc.0 
	IL_0177:  ldloc.1 
	IL_0178:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_017d:  ldc.i4.2 
	IL_017e:  ldc.i4 137224
	IL_0183:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0188:  stloc.s 9
	.try { // 4
	  IL_018a:  ldloc.s 9
	  IL_018c:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_0191:  call int32 class [mscorlib]System.Math::Abs(int32)
	  IL_0196:  newarr [mscorlib]System.Byte
	  IL_019b:  stloc.s 16
	  IL_019d:  ldarg.1 
	  IL_019e:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::Palette
	  IL_01a3:  stloc.s 17
	  IL_01a5:  ldc.i4.0 
	  IL_01a6:  stloc.s 18
	  IL_01a8:  br IL_02e7

	  IL_01ad:  ldloc.s 18
	  IL_01af:  ldloc.s 6
	  IL_01b1:  mul 
	  IL_01b2:  stloc.s 19
	  IL_01b4:  ldc.i4.0 
	  IL_01b5:  stloc.s 20
	  IL_01b7:  br IL_02b7

	  IL_01bc:  ldloc.s 4
	  IL_01be:  ldc.i4.1 
	  IL_01bf:  bne.un IL_0256

	  IL_01c4:  ldloc.3 
	  IL_01c5:  ldloc.s 19
	  IL_01c7:  ldloc.s 20
	  IL_01c9:  ldloc.s 5
	  IL_01cb:  call int32 class SizeFitResizer.PdfShrinker::Sample(unsigned int8[], int32, int32, int32)
	  IL_01d0:  stloc.s 21
	  IL_01d2:  ldloc.s 17
	  IL_01d4:  brfalse.s IL_0201

	  IL_01d6:  ldloc.s 21
	  IL_01d8:  ldc.i4 255
	  IL_01dd:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	  IL_01e2:  ldc.i4.3 
	  IL_01e3:  mul 
	  IL_01e4:  stloc.s 25
	  IL_01e6:  ldloc.s 17
	  IL_01e8:  ldloc.s 25
	  IL_01ea:  ldelem.u1 
	  IL_01eb:  stloc.s 22
	  IL_01ed:  ldloc.s 17
	  IL_01ef:  ldloc.s 25
	  IL_01f1:  ldc.i4.1 
	  IL_01f2:  add 
	  IL_01f3:  ldelem.u1 
	  IL_01f4:  stloc.s 23
	  IL_01f6:  ldloc.s 17
	  IL_01f8:  ldloc.s 25
	  IL_01fa:  ldc.i4.2 
	  IL_01fb:  add 
	  IL_01fc:  ldelem.u1 
	  IL_01fd:  stloc.s 24
	  IL_01ff:  br.s IL_0235

	  IL_0201:  ldloc.s 5
	  IL_0203:  ldc.i4.s 0x10
	  IL_0205:  beq.s IL_0214

	  IL_0207:  ldloc.s 21
	  IL_0209:  ldc.i4 255
	  IL_020e:  mul 
	  IL_020f:  ldloc.s 7
	  IL_0211:  div 
	  IL_0212:  br.s IL_0216

	  IL_0214:  ldloc.s 21
	  IL_0216:  stloc.s 26
	  IL_0218:  ldarg.1 
	  IL_0219:  ldfld bool SizeFitResizer.PdfShrinker/Img::Invert
	  IL_021e:  brfalse.s IL_022a

	  IL_0220:  ldc.i4 255
	  IL_0225:  ldloc.s 26
	  IL_0227:  sub 
	  IL_0228:  stloc.s 26
	  IL_022a:  ldloc.s 26
	  IL_022c:  conv.u1 
	  IL_022d:  dup 
	  IL_022e:  stloc.s 24
	  IL_0230:  dup 
	  IL_0231:  stloc.s 23
	  IL_0233:  stloc.s 22
	  IL_0235:  ldloc.s 16
	  IL_0237:  ldloc.s 20
	  IL_0239:  ldc.i4.3 
	  IL_023a:  mul 
	  IL_023b:  ldloc.s 24
	  IL_023d:  stelem.i1 
	  IL_023e:  ldloc.s 16
	  IL_0240:  ldloc.s 20
	  IL_0242:  ldc.i4.3 
	  IL_0243:  mul 
	  IL_0244:  ldc.i4.1 
	  IL_0245:  add 
	  IL_0246:  ldloc.s 23
	  IL_0248:  stelem.i1 
	  IL_0249:  ldloc.s 16
	  IL_024b:  ldloc.s 20
	  IL_024d:  ldc.i4.3 
	  IL_024e:  mul 
	  IL_024f:  ldc.i4.2 
	  IL_0250:  add 
	  IL_0251:  ldloc.s 22
	  IL_0253:  stelem.i1 
	  IL_0254:  br.s IL_02b1

	  IL_0256:  ldc.i4.0 
	  IL_0257:  stloc.s 27
	  IL_0259:  br.s IL_02ac

	  IL_025b:  ldloc.3 
	  IL_025c:  ldloc.s 19
	  IL_025e:  ldloc.s 20
	  IL_0260:  ldc.i4.3 
	  IL_0261:  mul 
	  IL_0262:  ldloc.s 27
	  IL_0264:  add 
	  IL_0265:  ldloc.s 5
	  IL_0267:  call int32 class SizeFitResizer.PdfShrinker::Sample(unsigned int8[], int32, int32, int32)
	  IL_026c:  stloc.s 28
	  IL_026e:  ldloc.s 5
	  IL_0270:  ldc.i4.s 0x10
	  IL_0272:  beq.s IL_0281

	  IL_0274:  ldloc.s 28
	  IL_0276:  ldc.i4 255
	  IL_027b:  mul 
	  IL_027c:  ldloc.s 7
	  IL_027e:  div 
	  IL_027f:  br.s IL_0283

	  IL_0281:  ldloc.s 28
	  IL_0283:  stloc.s 29
	  IL_0285:  ldarg.1 
	  IL_0286:  ldfld bool SizeFitResizer.PdfShrinker/Img::Invert
	  IL_028b:  brfalse.s IL_0297

	  IL_028d:  ldc.i4 255
	  IL_0292:  ldloc.s 29
	  IL_0294:  sub 
	  IL_0295:  stloc.s 29
	  IL_0297:  ldloc.s 16
	  IL_0299:  ldloc.s 20
	  IL_029b:  ldc.i4.3 
	  IL_029c:  mul 
	  IL_029d:  ldc.i4.2 
	  IL_029e:  ldloc.s 27
	  IL_02a0:  sub 
	  IL_02a1:  add 
	  IL_02a2:  ldloc.s 29
	  IL_02a4:  conv.u1 
	  IL_02a5:  stelem.i1 
	  IL_02a6:  ldloc.s 27
	  IL_02a8:  ldc.i4.1 
	  IL_02a9:  add 
	  IL_02aa:  stloc.s 27
	  IL_02ac:  ldloc.s 27
	  IL_02ae:  ldc.i4.3 
	  IL_02af:  blt.s IL_025b

	  IL_02b1:  ldloc.s 20
	  IL_02b3:  ldc.i4.1 
	  IL_02b4:  add 
	  IL_02b5:  stloc.s 20
	  IL_02b7:  ldloc.s 20
	  IL_02b9:  ldloc.0 
	  IL_02ba:  blt IL_01bc

	  IL_02bf:  ldloc.s 16
	  IL_02c1:  ldc.i4.0 
	  IL_02c2:  ldloc.s 9
	  IL_02c4:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	  IL_02c9:  ldloc.s 18
	  IL_02cb:  ldloc.s 9
	  IL_02cd:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_02d2:  mul 
	  IL_02d3:  call native int native int::op_Addition(native int, int32)
	  IL_02d8:  ldloc.s 16
	  IL_02da:  ldlen 
	  IL_02db:  conv.i4 
	  IL_02dc:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(unsigned int8[], int32, native int, int32)
	  IL_02e1:  ldloc.s 18
	  IL_02e3:  ldc.i4.1 
	  IL_02e4:  add 
	  IL_02e5:  stloc.s 18
	  IL_02e7:  ldloc.s 18
	  IL_02e9:  ldloc.1 
	  IL_02ea:  blt IL_01ad

	  IL_02ef:  leave.s IL_02fb

	} // end .try 4
	finally  { // 4
	  IL_02f1:  ldloc.s 8
	  IL_02f3:  ldloc.s 9
	  IL_02f5:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	  IL_02fa:  endfinally 
	} // end handler 4
	IL_02fb:  ldloc.s 8
	IL_02fd:  ret 
    } // end of method PdfShrinker::DecodeImage

    // method line 112
    .method public static hidebysig 
           default int32 Sample (unsigned int8[] raw, int32 rs, int32 i, int32 bpc)  cil managed 
    {
        // Method begins at RVA 0xa19c
	// Code size 103 (0x67)
	.maxstack 5
	IL_0000:  ldarg.3 
	IL_0001:  ldc.i4.4 
	IL_0002:  bgt.s IL_000e

	IL_0004:  ldarg.3 
	IL_0005:  ldc.i4.2 
	IL_0006:  beq.s IL_003f

	IL_0008:  ldarg.3 
	IL_0009:  ldc.i4.4 
	IL_000a:  beq.s IL_0027

	IL_000c:  br.s IL_0054

	IL_000e:  ldarg.3 
	IL_000f:  ldc.i4.8 
	IL_0010:  beq.s IL_0019

	IL_0012:  ldarg.3 
	IL_0013:  ldc.i4.s 0x10
	IL_0015:  beq.s IL_001f

	IL_0017:  br.s IL_0054

	IL_0019:  ldarg.0 
	IL_001a:  ldarg.1 
	IL_001b:  ldarg.2 
	IL_001c:  add 
	IL_001d:  ldelem.u1 
	IL_001e:  ret 
	IL_001f:  ldarg.0 
	IL_0020:  ldarg.1 
	IL_0021:  ldarg.2 
	IL_0022:  ldc.i4.2 
	IL_0023:  mul 
	IL_0024:  add 
	IL_0025:  ldelem.u1 
	IL_0026:  ret 
	IL_0027:  ldarg.0 
	IL_0028:  ldarg.1 
	IL_0029:  ldarg.2 
	IL_002a:  ldc.i4.1 
	IL_002b:  shr 
	IL_002c:  add 
	IL_002d:  ldelem.u1 
	IL_002e:  ldarg.2 
	IL_002f:  ldc.i4.1 
	IL_0030:  and 
	IL_0031:  brfalse.s IL_0036

	IL_0033:  ldc.i4.0 
	IL_0034:  br.s IL_0037

	IL_0036:  ldc.i4.4 
	IL_0037:  ldc.i4.s 0x1f
	IL_0039:  and 
	IL_003a:  shr 
	IL_003b:  ldc.i4.s 0x0f
	IL_003d:  and 
	IL_003e:  ret 
	IL_003f:  ldarg.0 
	IL_0040:  ldarg.1 
	IL_0041:  ldarg.2 
	IL_0042:  ldc.i4.2 
	IL_0043:  shr 
	IL_0044:  add 
	IL_0045:  ldelem.u1 
	IL_0046:  ldc.i4.6 
	IL_0047:  ldc.i4.2 
	IL_0048:  ldarg.2 
	IL_0049:  ldc.i4.3 
	IL_004a:  and 
	IL_004b:  mul 
	IL_004c:  sub 
	IL_004d:  ldc.i4.s 0x1f
	IL_004f:  and 
	IL_0050:  shr 
	IL_0051:  ldc.i4.3 
	IL_0052:  and 
	IL_0053:  ret 
	IL_0054:  ldarg.0 
	IL_0055:  ldarg.1 
	IL_0056:  ldarg.2 
	IL_0057:  ldc.i4.3 
	IL_0058:  shr 
	IL_0059:  add 
	IL_005a:  ldelem.u1 
	IL_005b:  ldc.i4.7 
	IL_005c:  ldarg.2 
	IL_005d:  ldc.i4.7 
	IL_005e:  and 
	IL_005f:  sub 
	IL_0060:  ldc.i4.s 0x1f
	IL_0062:  and 
	IL_0063:  shr 
	IL_0064:  ldc.i4.1 
	IL_0065:  and 
	IL_0066:  ret 
    } // end of method PdfShrinker::Sample

    // method line 113
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap To24 (class [System.Drawing]System.Drawing.Image src)  cil managed 
    {
        // Method begins at RVA 0xa210
	// Code size 146 (0x92)
	.maxstack 8
	.locals init (
		class [System.Drawing]System.Drawing.Bitmap	V_0,
		class [System.Drawing]System.Drawing.Bitmap	V_1,
		class [System.Drawing]System.Drawing.Bitmap	V_2,
		class [System.Drawing]System.Drawing.Graphics	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat class [System.Drawing]System.Drawing.Image::get_PixelFormat()
	IL_0006:  ldc.i4 65536
	IL_000b:  and 
	IL_000c:  brfalse.s IL_0024

	IL_000e:  ldarg.0 
	IL_000f:  isinst [System.Drawing]System.Drawing.Bitmap
	IL_0014:  stloc.0 
	IL_0015:  ldloc.0 
	IL_0016:  brfalse.s IL_0024

	IL_0018:  ldloc.0 
	IL_0019:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.ImageFitter::ConvertIndexed(class [System.Drawing]System.Drawing.Bitmap)
	IL_001e:  stloc.2 
	IL_001f:  ldloc.2 
	IL_0020:  brfalse.s IL_0024

	IL_0022:  ldloc.2 
	IL_0023:  ret 
	IL_0024:  ldarg.0 
	IL_0025:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_002a:  ldarg.0 
	IL_002b:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0030:  ldc.i4 137224
	IL_0035:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_003a:  stloc.1 
	IL_003b:  ldloc.1 
	IL_003c:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	IL_0041:  stloc.3 
	.try { // 0
	  IL_0042:  ldloc.3 
	  IL_0043:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	  IL_0048:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	  IL_004d:  ldloc.3 
	  IL_004e:  ldc.i4.5 
	  IL_004f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	  IL_0054:  ldloc.3 
	  IL_0055:  ldc.i4.4 
	  IL_0056:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_PixelOffsetMode(valuetype [System.Drawing]System.Drawing.Drawing2D.PixelOffsetMode)
	  IL_005b:  ldloc.3 
	  IL_005c:  ldarg.0 
	  IL_005d:  ldc.i4.0 
	  IL_005e:  ldc.i4.0 
	  IL_005f:  ldarg.0 
	  IL_0060:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_0065:  ldarg.0 
	  IL_0066:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_006b:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_0070:  ldc.i4.0 
	  IL_0071:  ldc.i4.0 
	  IL_0072:  ldarg.0 
	  IL_0073:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_0078:  ldarg.0 
	  IL_0079:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_007e:  ldc.i4.2 
	  IL_007f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle, int32, int32, int32, int32, valuetype [System.Drawing]System.Drawing.GraphicsUnit)
	  IL_0084:  leave.s IL_0090

	} // end .try 0
	finally  { // 0
	  IL_0086:  ldloc.3 
	  IL_0087:  brfalse.s IL_008f

	  IL_0089:  ldloc.3 
	  IL_008a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_008f:  endfinally 
	} // end handler 0
	IL_0090:  ldloc.1 
	IL_0091:  ret 
    } // end of method PdfShrinker::To24

    // method line 114
    .method public static hidebysig 
           default void InvertBitmap (class [System.Drawing]System.Drawing.Bitmap b)  cil managed 
    {
        // Method begins at RVA 0xa2c0
	// Code size 118 (0x76)
	.maxstack 5
	.locals init (
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_0,
		int32	V_1,
		unsigned int8*	V_2,
		int32	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  ldc.i4.0 
	IL_0003:  ldarg.0 
	IL_0004:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0009:  ldarg.0 
	IL_000a:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_000f:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0014:  ldc.i4.3 
	IL_0015:  ldc.i4 137224
	IL_001a:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_001f:  stloc.0 
	.try { // 0
	  IL_0020:  ldc.i4.0 
	  IL_0021:  stloc.1 
	  IL_0022:  br.s IL_0062

	  IL_0024:  ldloc.0 
	  IL_0025:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	  IL_002a:  call void* native int::op_Explicit(native int)
	  IL_002f:  ldloc.1 
	  IL_0030:  conv.i8 
	  IL_0031:  ldloc.0 
	  IL_0032:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_0037:  conv.i8 
	  IL_0038:  mul 
	  IL_0039:  conv.i 
	  IL_003a:  add 
	  IL_003b:  stloc.2 
	  IL_003c:  ldc.i4.0 
	  IL_003d:  stloc.3 
	  IL_003e:  br.s IL_0053

	  IL_0040:  ldloc.2 
	  IL_0041:  ldloc.3 
	  IL_0042:  add 
	  IL_0043:  ldc.i4 255
	  IL_0048:  ldloc.2 
	  IL_0049:  ldloc.3 
	  IL_004a:  add 
	  IL_004b:  ldind.u1 
	  IL_004c:  sub 
	  IL_004d:  conv.u1 
	  IL_004e:  stind.i1 
	  IL_004f:  ldloc.3 
	  IL_0050:  ldc.i4.1 
	  IL_0051:  add 
	  IL_0052:  stloc.3 
	  IL_0053:  ldloc.3 
	  IL_0054:  ldarg.0 
	  IL_0055:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_005a:  ldc.i4.3 
	  IL_005b:  mul 
	  IL_005c:  blt.s IL_0040

	  IL_005e:  ldloc.1 
	  IL_005f:  ldc.i4.1 
	  IL_0060:  add 
	  IL_0061:  stloc.1 
	  IL_0062:  ldloc.1 
	  IL_0063:  ldarg.0 
	  IL_0064:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_0069:  blt.s IL_0024

	  IL_006b:  leave.s IL_0075

	} // end .try 0
	finally  { // 0
	  IL_006d:  ldarg.0 
	  IL_006e:  ldloc.0 
	  IL_006f:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	  IL_0074:  endfinally 
	} // end handler 0
	IL_0075:  ret 
    } // end of method PdfShrinker::InvertBitmap

    // method line 115
    .method public static hidebysig 
           default unsigned int8[] CcittTiff (unsigned int8[] data, int32 w, int32 h)  cil managed 
    {
        // Method begins at RVA 0xa354
	// Code size 505 (0x1f9)
	.maxstack 5
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>	V_0,
		int32	V_1,
		unsigned int32	V_2,
		class [mscorlib]System.IO.MemoryStream	V_3,
		class [mscorlib]System.IO.BinaryWriter	V_4,
		class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>	V_5,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<unsigned int32[]>	V_6,
		unsigned int32[]	V_7)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::'.ctor'()
	IL_0005:  stloc.s 5
	IL_0007:  ldloc.s 5
	IL_0009:  ldc.i4.3 
	IL_000a:  newarr [mscorlib]System.UInt32
	IL_000f:  dup 
	IL_0010:  ldc.i4.0 
	IL_0011:  ldc.i4 256
	IL_0016:  stelem.i4 
	IL_0017:  dup 
	IL_0018:  ldc.i4.1 
	IL_0019:  ldc.i4.4 
	IL_001a:  stelem.i4 
	IL_001b:  dup 
	IL_001c:  ldc.i4.2 
	IL_001d:  ldarg.1 
	IL_001e:  stelem.i4 
	IL_001f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_0024:  ldloc.s 5
	IL_0026:  ldc.i4.3 
	IL_0027:  newarr [mscorlib]System.UInt32
	IL_002c:  dup 
	IL_002d:  ldc.i4.0 
	IL_002e:  ldc.i4 257
	IL_0033:  stelem.i4 
	IL_0034:  dup 
	IL_0035:  ldc.i4.1 
	IL_0036:  ldc.i4.4 
	IL_0037:  stelem.i4 
	IL_0038:  dup 
	IL_0039:  ldc.i4.2 
	IL_003a:  ldarg.2 
	IL_003b:  stelem.i4 
	IL_003c:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_0041:  ldloc.s 5
	IL_0043:  ldc.i4.3 
	IL_0044:  newarr [mscorlib]System.UInt32
	IL_0049:  dup 
	IL_004a:  ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=12' '<PrivateImplementationDetails>'::'B578BB1A39B72883BF1E3DA34AEE26F5459599605BCF5EEC1B670966A8469136'
	IL_004f:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_0054:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_0059:  ldloc.s 5
	IL_005b:  ldc.i4.3 
	IL_005c:  newarr [mscorlib]System.UInt32
	IL_0061:  dup 
	IL_0062:  ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=12' '<PrivateImplementationDetails>'::'3DD2BECFE5B465CE3D27146A50E50D1385597E6AE5473CE66F828FBA8D4E6062'
	IL_0067:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_006c:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_0071:  ldloc.s 5
	IL_0073:  ldc.i4.3 
	IL_0074:  newarr [mscorlib]System.UInt32
	IL_0079:  dup 
	IL_007a:  ldc.i4.0 
	IL_007b:  ldc.i4 262
	IL_0080:  stelem.i4 
	IL_0081:  dup 
	IL_0082:  ldc.i4.1 
	IL_0083:  ldc.i4.3 
	IL_0084:  stelem.i4 
	IL_0085:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_008a:  ldloc.s 5
	IL_008c:  ldc.i4.3 
	IL_008d:  newarr [mscorlib]System.UInt32
	IL_0092:  dup 
	IL_0093:  ldc.i4.0 
	IL_0094:  ldc.i4 273
	IL_0099:  stelem.i4 
	IL_009a:  dup 
	IL_009b:  ldc.i4.1 
	IL_009c:  ldc.i4.4 
	IL_009d:  stelem.i4 
	IL_009e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_00a3:  ldloc.s 5
	IL_00a5:  ldc.i4.3 
	IL_00a6:  newarr [mscorlib]System.UInt32
	IL_00ab:  dup 
	IL_00ac:  ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=12' '<PrivateImplementationDetails>'::'FCB977BD2C2A7FBF59C15AE19C93444FD18CF03D197DC895E821820CE1E6CBC5'
	IL_00b1:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_00b6:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_00bb:  ldloc.s 5
	IL_00bd:  ldc.i4.3 
	IL_00be:  newarr [mscorlib]System.UInt32
	IL_00c3:  dup 
	IL_00c4:  ldc.i4.0 
	IL_00c5:  ldc.i4 278
	IL_00ca:  stelem.i4 
	IL_00cb:  dup 
	IL_00cc:  ldc.i4.1 
	IL_00cd:  ldc.i4.4 
	IL_00ce:  stelem.i4 
	IL_00cf:  dup 
	IL_00d0:  ldc.i4.2 
	IL_00d1:  ldarg.2 
	IL_00d2:  stelem.i4 
	IL_00d3:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_00d8:  ldloc.s 5
	IL_00da:  ldc.i4.3 
	IL_00db:  newarr [mscorlib]System.UInt32
	IL_00e0:  dup 
	IL_00e1:  ldc.i4.0 
	IL_00e2:  ldc.i4 279
	IL_00e7:  stelem.i4 
	IL_00e8:  dup 
	IL_00e9:  ldc.i4.1 
	IL_00ea:  ldc.i4.4 
	IL_00eb:  stelem.i4 
	IL_00ec:  dup 
	IL_00ed:  ldc.i4.2 
	IL_00ee:  ldarg.0 
	IL_00ef:  ldlen 
	IL_00f0:  conv.i4 
	IL_00f1:  stelem.i4 
	IL_00f2:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_00f7:  ldloc.s 5
	IL_00f9:  ldc.i4.3 
	IL_00fa:  newarr [mscorlib]System.UInt32
	IL_00ff:  dup 
	IL_0100:  ldc.i4.0 
	IL_0101:  ldc.i4 293
	IL_0106:  stelem.i4 
	IL_0107:  dup 
	IL_0108:  ldc.i4.1 
	IL_0109:  ldc.i4.4 
	IL_010a:  stelem.i4 
	IL_010b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::Add(!0)
	IL_0110:  ldloc.s 5
	IL_0112:  stloc.0 
	IL_0113:  ldc.i4.2 
	IL_0114:  ldloc.0 
	IL_0115:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::get_Count()
	IL_011a:  ldc.i4.s 0x0c
	IL_011c:  mul 
	IL_011d:  add 
	IL_011e:  ldc.i4.4 
	IL_011f:  add 
	IL_0120:  stloc.1 
	IL_0121:  ldc.i4.8 
	IL_0122:  ldloc.1 
	IL_0123:  add 
	IL_0124:  stloc.2 
	IL_0125:  ldloc.0 
	IL_0126:  ldc.i4.5 
	IL_0127:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::get_Item(int32)
	IL_012c:  ldc.i4.2 
	IL_012d:  ldloc.2 
	IL_012e:  stelem.i4 
	IL_012f:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	IL_0134:  stloc.3 
	IL_0135:  ldloc.3 
	IL_0136:  newobj instance void class [mscorlib]System.IO.BinaryWriter::'.ctor'(class [mscorlib]System.IO.Stream)
	IL_013b:  stloc.s 4
	IL_013d:  ldloc.s 4
	IL_013f:  ldc.i4.s 0x49
	IL_0141:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int8)
	IL_0146:  ldloc.s 4
	IL_0148:  ldc.i4.s 0x49
	IL_014a:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int8)
	IL_014f:  ldloc.s 4
	IL_0151:  ldc.i4.s 0x2a
	IL_0153:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int16)
	IL_0158:  ldloc.s 4
	IL_015a:  ldc.i4.8 
	IL_015b:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int32)
	IL_0160:  ldloc.s 4
	IL_0162:  ldloc.0 
	IL_0163:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::get_Count()
	IL_0168:  conv.u2 
	IL_0169:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int16)
	IL_016e:  ldloc.0 
	IL_016f:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<unsigned int32[]>::GetEnumerator()
	IL_0174:  stloc.s 6
	.try { // 0
	  IL_0176:  br.s IL_01c9

	  IL_0178:  ldloca.s 6
	  IL_017a:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<unsigned int32[]>::get_Current()
	  IL_017f:  stloc.s 7
	  IL_0181:  ldloc.s 4
	  IL_0183:  ldloc.s 7
	  IL_0185:  ldc.i4.0 
	  IL_0186:  ldelem.u4 
	  IL_0187:  conv.u2 
	  IL_0188:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int16)
	  IL_018d:  ldloc.s 4
	  IL_018f:  ldloc.s 7
	  IL_0191:  ldc.i4.1 
	  IL_0192:  ldelem.u4 
	  IL_0193:  conv.u2 
	  IL_0194:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int16)
	  IL_0199:  ldloc.s 4
	  IL_019b:  ldc.i4.1 
	  IL_019c:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int32)
	  IL_01a1:  ldloc.s 7
	  IL_01a3:  ldc.i4.1 
	  IL_01a4:  ldelem.u4 
	  IL_01a5:  ldc.i4.3 
	  IL_01a6:  bne.un.s IL_01be

	  IL_01a8:  ldloc.s 4
	  IL_01aa:  ldloc.s 7
	  IL_01ac:  ldc.i4.2 
	  IL_01ad:  ldelem.u4 
	  IL_01ae:  conv.u2 
	  IL_01af:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int16)
	  IL_01b4:  ldloc.s 4
	  IL_01b6:  ldc.i4.0 
	  IL_01b7:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int16)
	  IL_01bc:  br.s IL_01c9

	  IL_01be:  ldloc.s 4
	  IL_01c0:  ldloc.s 7
	  IL_01c2:  ldc.i4.2 
	  IL_01c3:  ldelem.u4 
	  IL_01c4:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int32)
	  IL_01c9:  ldloca.s 6
	  IL_01cb:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<unsigned int32[]>::MoveNext()
	  IL_01d0:  brtrue.s IL_0178

	  IL_01d2:  leave.s IL_01e2

	} // end .try 0
	finally  { // 0
	  IL_01d4:  ldloca.s 6
	  IL_01d6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<unsigned int32[]>
	  IL_01dc:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01e1:  endfinally 
	} // end handler 0
	IL_01e2:  ldloc.s 4
	IL_01e4:  ldc.i4.0 
	IL_01e5:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int32)
	IL_01ea:  ldloc.s 4
	IL_01ec:  ldarg.0 
	IL_01ed:  callvirt instance void class [mscorlib]System.IO.BinaryWriter::Write(unsigned int8[])
	IL_01f2:  ldloc.3 
	IL_01f3:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	IL_01f8:  ret 
    } // end of method PdfShrinker::CcittTiff

    // method line 116
    .method public static hidebysig 
           default void WriteAll (class SizeFitResizer.Pdf.PdfWriter w, class SizeFitResizer.Pdf.PdfDoc doc, class [mscorlib]System.Collections.Generic.List`1<int32> nums, class [System.Core]System.Collections.Generic.HashSet`1<int32> skip, class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img> repl, [opt] string version)  cil managed 
    {
	.param [6] = "1.4"
        // Method begins at RVA 0xa56c
	// Code size 896 (0x380)
	.maxstack 5
	.locals init (
		int32	V_0,
		int64[]	V_1,
		int32[]	V_2,
		int64	V_3,
		class [mscorlib]System.Text.StringBuilder	V_4,
		class SizeFitResizer.Pdf.PDict	V_5,
		int32	V_6,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>	V_7,
		int32	V_8,
		class SizeFitResizer.Pdf.PObj	V_9,
		int32	V_10,
		class SizeFitResizer.PdfShrinker/Img	V_11,
		class SizeFitResizer.Pdf.PDict	V_12,
		int32	V_13)
	IL_0000:  ldarg.0 
	IL_0001:  ldstr "%PDF-"
	IL_0006:  ldarg.s 5
	IL_0008:  ldstr "\n"
	IL_000d:  call string string::Concat(string, string, string)
	IL_0012:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_0017:  ldarg.0 
	IL_0018:  ldc.i4.6 
	IL_0019:  newarr [mscorlib]System.Byte
	IL_001e:  dup 
	IL_001f:  ldtoken field valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=6' '<PrivateImplementationDetails>'::'B74B8B23870F2D2EC2314E8F35B15D7295B1E97A2213ADAB3CBD67A2F7FD34A9'
	IL_0024:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_0029:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[])
	IL_002e:  ldarg.2 
	IL_002f:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0034:  brfalse.s IL_003e

	IL_0036:  ldarg.2 
	IL_0037:  call int32 class [System.Core]System.Linq.Enumerable::Max(class [mscorlib]System.Collections.Generic.IEnumerable`1<int32>)
	IL_003c:  br.s IL_003f

	IL_003e:  ldc.i4.0 
	IL_003f:  stloc.0 
	IL_0040:  ldloc.0 
	IL_0041:  ldc.i4.1 
	IL_0042:  add 
	IL_0043:  newarr [mscorlib]System.Int64
	IL_0048:  stloc.1 
	IL_0049:  ldloc.0 
	IL_004a:  ldc.i4.1 
	IL_004b:  add 
	IL_004c:  newarr [mscorlib]System.Int32
	IL_0051:  stloc.2 
	IL_0052:  ldc.i4.0 
	IL_0053:  stloc.s 6
	IL_0055:  br.s IL_0063

	IL_0057:  ldloc.1 
	IL_0058:  ldloc.s 6
	IL_005a:  ldc.i4.m1 
	IL_005b:  conv.i8 
	IL_005c:  stelem.i8 
	IL_005d:  ldloc.s 6
	IL_005f:  ldc.i4.1 
	IL_0060:  add 
	IL_0061:  stloc.s 6
	IL_0063:  ldloc.s 6
	IL_0065:  ldloc.0 
	IL_0066:  ble.s IL_0057

	IL_0068:  ldarg.2 
	IL_0069:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	IL_006e:  stloc.s 7
	.try { // 1
	  IL_0070:  br IL_01f3

	  IL_0075:  ldloca.s 7
	  IL_0077:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	  IL_007c:  stloc.s 8
	  IL_007e:  ldarg.3 
	  IL_007f:  ldloc.s 8
	  IL_0081:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int32>::Contains(!0)
	  IL_0086:  brtrue IL_01f3

	  IL_008b:  nop 
	  .try { // 0
	    IL_008c:  ldarg.1 
	    IL_008d:  ldloc.s 8
	    IL_008f:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	    IL_0094:  stloc.s 9
	    IL_0096:  leave.s IL_009e

	  } // end .try 0
	  catch class [mscorlib]System.Object { // 0
	    IL_0098:  pop 
	    IL_0099:  leave IL_01f3

	  } // end handler 0
	  IL_009e:  ldloc.s 9
	  IL_00a0:  isinst SizeFitResizer.Pdf.PNull
	  IL_00a5:  brtrue IL_01f3

	  IL_00aa:  ldarg.1 
	  IL_00ab:  ldloc.s 8
	  IL_00ad:  callvirt instance int32 class SizeFitResizer.Pdf.PdfDoc::GenOf(int32)
	  IL_00b2:  stloc.s 10
	  IL_00b4:  ldloc.1 
	  IL_00b5:  ldloc.s 8
	  IL_00b7:  ldarg.0 
	  IL_00b8:  ldfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	  IL_00bd:  stelem.i8 
	  IL_00be:  ldloc.2 
	  IL_00bf:  ldloc.s 8
	  IL_00c1:  ldloc.s 10
	  IL_00c3:  stelem.i4 
	  IL_00c4:  ldarg.0 
	  IL_00c5:  ldloca.s 8
	  IL_00c7:  call instance string int32::ToString()
	  IL_00cc:  ldstr " "
	  IL_00d1:  ldloca.s 10
	  IL_00d3:  call instance string int32::ToString()
	  IL_00d8:  ldstr " obj\n"
	  IL_00dd:  call string string::Concat(string, string, string, string)
	  IL_00e2:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	  IL_00e7:  ldarg.s 4
	  IL_00e9:  ldloc.s 8
	  IL_00eb:  ldloca.s 11
	  IL_00ed:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::TryGetValue(!0, [out] !1&)
	  IL_00f2:  brfalse IL_01e0

	  IL_00f7:  ldloc.s 11
	  IL_00f9:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	  IL_00fe:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	  IL_0103:  callvirt instance class SizeFitResizer.Pdf.PDict class SizeFitResizer.Pdf.PDict::Clone()
	  IL_0108:  stloc.s 12
	  IL_010a:  ldloc.s 12
	  IL_010c:  ldstr "Width"
	  IL_0111:  ldloc.s 11
	  IL_0113:  ldfld int32 SizeFitResizer.PdfShrinker/Img::NewW
	  IL_0118:  conv.i8 
	  IL_0119:  call class SizeFitResizer.Pdf.PNum class SizeFitResizer.Pdf.PNum::Of(int64)
	  IL_011e:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	  IL_0123:  ldloc.s 12
	  IL_0125:  ldstr "Height"
	  IL_012a:  ldloc.s 11
	  IL_012c:  ldfld int32 SizeFitResizer.PdfShrinker/Img::NewH
	  IL_0131:  conv.i8 
	  IL_0132:  call class SizeFitResizer.Pdf.PNum class SizeFitResizer.Pdf.PNum::Of(int64)
	  IL_0137:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	  IL_013c:  ldloc.s 12
	  IL_013e:  ldstr "BitsPerComponent"
	  IL_0143:  ldc.i4.8 
	  IL_0144:  conv.i8 
	  IL_0145:  call class SizeFitResizer.Pdf.PNum class SizeFitResizer.Pdf.PNum::Of(int64)
	  IL_014a:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	  IL_014f:  ldloc.s 11
	  IL_0151:  ldfld bool SizeFitResizer.PdfShrinker/Img::KeepCs
	  IL_0156:  brtrue.s IL_016e

	  IL_0158:  ldloc.s 12
	  IL_015a:  ldstr "ColorSpace"
	  IL_015f:  ldstr "DeviceRGB"
	  IL_0164:  call class SizeFitResizer.Pdf.PName class SizeFitResizer.Pdf.PName::Of(string)
	  IL_0169:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	  IL_016e:  ldloc.s 12
	  IL_0170:  ldstr "Filter"
	  IL_0175:  ldstr "DCTDecode"
	  IL_017a:  call class SizeFitResizer.Pdf.PName class SizeFitResizer.Pdf.PName::Of(string)
	  IL_017f:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	  IL_0184:  ldloc.s 12
	  IL_0186:  ldstr "DecodeParms"
	  IL_018b:  callvirt instance void class SizeFitResizer.Pdf.PDict::Remove(string)
	  IL_0190:  ldloc.s 12
	  IL_0192:  ldstr "DP"
	  IL_0197:  callvirt instance void class SizeFitResizer.Pdf.PDict::Remove(string)
	  IL_019c:  ldloc.s 12
	  IL_019e:  ldstr "Decode"
	  IL_01a3:  callvirt instance void class SizeFitResizer.Pdf.PDict::Remove(string)
	  IL_01a8:  ldarg.0 
	  IL_01a9:  newobj instance void class SizeFitResizer.Pdf.PStream::'.ctor'()
	  IL_01ae:  dup 
	  IL_01af:  ldloc.s 12
	  IL_01b1:  stfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	  IL_01b6:  dup 
	  IL_01b7:  ldloc.s 11
	  IL_01b9:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	  IL_01be:  stfld unsigned int8[] SizeFitResizer.Pdf.PStream::Src
	  IL_01c3:  dup 
	  IL_01c4:  ldc.i4.0 
	  IL_01c5:  stfld int32 SizeFitResizer.Pdf.PStream::Off
	  IL_01ca:  dup 
	  IL_01cb:  ldloc.s 11
	  IL_01cd:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	  IL_01d2:  ldlen 
	  IL_01d3:  conv.i4 
	  IL_01d4:  stfld int32 SizeFitResizer.Pdf.PStream::Len
	  IL_01d9:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::Obj(class SizeFitResizer.Pdf.PObj)
	  IL_01de:  br.s IL_01e8

	  IL_01e0:  ldarg.0 
	  IL_01e1:  ldloc.s 9
	  IL_01e3:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::Obj(class SizeFitResizer.Pdf.PObj)
	  IL_01e8:  ldarg.0 
	  IL_01e9:  ldstr "\nendobj\n"
	  IL_01ee:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	  IL_01f3:  ldloca.s 7
	  IL_01f5:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	  IL_01fa:  brtrue IL_0075

	  IL_01ff:  leave.s IL_020f

	} // end .try 1
	finally  { // 1
	  IL_0201:  ldloca.s 7
	  IL_0203:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	  IL_0209:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_020e:  endfinally 
	} // end handler 1
	IL_020f:  ldarg.0 
	IL_0210:  ldfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	IL_0215:  stloc.3 
	IL_0216:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	IL_021b:  stloc.s 4
	IL_021d:  ldloc.s 4
	IL_021f:  ldstr "xref\n0 "
	IL_0224:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	IL_0229:  ldloc.0 
	IL_022a:  ldc.i4.1 
	IL_022b:  add 
	IL_022c:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(int32)
	IL_0231:  ldc.i4.s 0x0a
	IL_0233:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_0238:  pop 
	IL_0239:  ldloc.s 4
	IL_023b:  ldstr "0000000000 65535 f\r\n"
	IL_0240:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	IL_0245:  pop 
	IL_0246:  ldc.i4.1 
	IL_0247:  stloc.s 13
	IL_0249:  br.s IL_02aa

	IL_024b:  ldloc.1 
	IL_024c:  ldloc.s 13
	IL_024e:  ldelem.i8 
	IL_024f:  ldc.i4.0 
	IL_0250:  conv.i8 
	IL_0251:  blt.s IL_0297

	IL_0253:  ldloc.s 4
	IL_0255:  ldloc.1 
	IL_0256:  ldloc.s 13
	IL_0258:  ldelema [mscorlib]System.Int64
	IL_025d:  ldstr "D10"
	IL_0262:  call instance string int64::ToString(string)
	IL_0267:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	IL_026c:  ldc.i4.s 0x20
	IL_026e:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_0273:  ldloc.2 
	IL_0274:  ldloc.s 13
	IL_0276:  ldelema [mscorlib]System.Int32
	IL_027b:  ldstr "D5"
	IL_0280:  call instance string int32::ToString(string)
	IL_0285:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	IL_028a:  ldstr " n\r\n"
	IL_028f:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	IL_0294:  pop 
	IL_0295:  br.s IL_02a4

	IL_0297:  ldloc.s 4
	IL_0299:  ldstr "0000000000 00001 f\r\n"
	IL_029e:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(string)
	IL_02a3:  pop 
	IL_02a4:  ldloc.s 13
	IL_02a6:  ldc.i4.1 
	IL_02a7:  add 
	IL_02a8:  stloc.s 13
	IL_02aa:  ldloc.s 13
	IL_02ac:  ldloc.0 
	IL_02ad:  ble.s IL_024b

	IL_02af:  ldarg.0 
	IL_02b0:  ldloc.s 4
	IL_02b2:  callvirt instance string object::ToString()
	IL_02b7:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_02bc:  newobj instance void class SizeFitResizer.Pdf.PDict::'.ctor'()
	IL_02c1:  stloc.s 5
	IL_02c3:  ldloc.s 5
	IL_02c5:  ldstr "Size"
	IL_02ca:  ldloc.0 
	IL_02cb:  ldc.i4.1 
	IL_02cc:  add 
	IL_02cd:  conv.i8 
	IL_02ce:  call class SizeFitResizer.Pdf.PNum class SizeFitResizer.Pdf.PNum::Of(int64)
	IL_02d3:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	IL_02d8:  ldloc.s 5
	IL_02da:  ldstr "Root"
	IL_02df:  ldarg.1 
	IL_02e0:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_02e5:  ldstr "Root"
	IL_02ea:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_02ef:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	IL_02f4:  ldarg.1 
	IL_02f5:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_02fa:  ldstr "Info"
	IL_02ff:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0304:  brfalse.s IL_0322

	IL_0306:  ldloc.s 5
	IL_0308:  ldstr "Info"
	IL_030d:  ldarg.1 
	IL_030e:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_0313:  ldstr "Info"
	IL_0318:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_031d:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	IL_0322:  ldarg.1 
	IL_0323:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_0328:  ldstr "ID"
	IL_032d:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0332:  brfalse.s IL_0350

	IL_0334:  ldloc.s 5
	IL_0336:  ldstr "ID"
	IL_033b:  ldarg.1 
	IL_033c:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_0341:  ldstr "ID"
	IL_0346:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_034b:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	IL_0350:  ldarg.0 
	IL_0351:  ldstr "trailer\n"
	IL_0356:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_035b:  ldarg.0 
	IL_035c:  ldloc.s 5
	IL_035e:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::Obj(class SizeFitResizer.Pdf.PObj)
	IL_0363:  ldarg.0 
	IL_0364:  ldstr "\nstartxref\n"
	IL_0369:  ldloca.s 3
	IL_036b:  call instance string int64::ToString()
	IL_0370:  ldstr "\n%%EOF\n"
	IL_0375:  call string string::Concat(string, string, string)
	IL_037a:  callvirt instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_037f:  ret 
    } // end of method PdfShrinker::WriteAll

  .class nested public auto ansi sealed Kind
  	extends [mscorlib]System.Enum
  {
    .field  public specialname rtspecialname  int32 value__
    .field public static literal  valuetype SizeFitResizer.PdfShrinker/Kind Jpeg = int32(0x00000000)
    .field public static literal  valuetype SizeFitResizer.PdfShrinker/Kind Raw = int32(0x00000001)
    .field public static literal  valuetype SizeFitResizer.PdfShrinker/Kind Ccitt = int32(0x00000002)

  } // end of class Kind

  .class nested public auto ansi sealed beforefieldinit Img
  	extends [mscorlib]System.Object
  {
    .field  public  int32 Num
    .field  public  class SizeFitResizer.Pdf.PStream S
    .field  public  valuetype SizeFitResizer.PdfShrinker/Kind Kind
    .field  public  int32 Comps
    .field  public  int32 Bpc
    .field  public  bool KeepCs
    .field  public  unsigned int8[] Palette
    .field  public  bool Invert
    .field  public  int32 CcittK
    .field  public  bool BlackIs1
    .field  public  int64 Area
    .field  public  int64 OrigLen
    .field  public  int64 Budget
    .field  public  unsigned int8[] NewData
    .field  public  int32 NewW
    .field  public  int32 NewH
    .field  public  int32 Q
    .field  public  bool Failed
    .field  public  bool AtMin

    // method line 260
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method Img::.ctor

  } // end of class Img

  .class nested public auto ansi sealed beforefieldinit Group
  	extends [mscorlib]System.Object
  {
    .field  public  class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> Imgs
    .field  public  int64 Fixed
    .field  public  int64 Target

    // method line 261
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xe750
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/Group::Imgs
	IL_000b:  ldarg.0 
	IL_000c:  call instance void object::'.ctor'()
	IL_0011:  ret 
    } // end of method Group::.ctor

  } // end of class Group

  .class nested public auto ansi sealed beforefieldinit PageInfo
  	extends [mscorlib]System.Object
  {
    .field  public  class [mscorlib]System.Collections.Generic.List`1<int32> ImageNums
    .field  public  int64 Fixed

    // method line 262
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xe763
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.List`1<int32> SizeFitResizer.PdfShrinker/PageInfo::ImageNums
	IL_000b:  ldarg.0 
	IL_000c:  call instance void object::'.ctor'()
	IL_0011:  ret 
    } // end of method PageInfo::.ctor

  } // end of class PageInfo

  .class nested public auto ansi abstract sealed beforefieldinit '<>O'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> '<0>__Cur'
    .field  public static  class [mscorlib]System.Func`2<string,bool> '<1>__IsSimple'

  } // end of class <>O

  .class nested public auto ansi sealed serializable beforefieldinit '<>c'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static initonly  class SizeFitResizer.PdfShrinker/'<>c' '<>9'
    .field  public static  class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>,int64> '<>9__6_0'
    .field  public static  class [mscorlib]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,int64[]>,string> '<>9__6_1'
    .field  public static  class [mscorlib]System.Func`2<int64[],int64> '<>9__7_11'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> '<>9__7_12'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,class SizeFitResizer.PdfShrinker/Img> '<>9__7_0'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> '<>9__7_1'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_2'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_13'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_16'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> '<>9__7_17'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_15'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_3'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_4'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_5'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> '<>9__7_6'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> '<>9__7_7'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> '<>9__7_8'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int32> '<>9__7_9'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,bool> '<>9__7_10'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> '<>9__9_0'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.PdfShrinker/Img,int64> '<>9__9_1'
    .field  public static  class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PObj,float64> '<>9__14_0'

    // method line 263
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0xe776
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class SizeFitResizer.PdfShrinker/'<>c'::'.ctor'()
	IL_0005:  stsfld class SizeFitResizer.PdfShrinker/'<>c' SizeFitResizer.PdfShrinker/'<>c'::'<>9'
	IL_000a:  ret 
    } // end of method <>c::.cctor

    // method line 264
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c::.ctor

    // method line 265
    .method public hidebysig 
           instance default int64 '<SkippedText>b__6_0' (valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]> k)  cil managed 
    {
        // Method begins at RVA 0xe782
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]>::get_Value()
	IL_0007:  ldc.i4.1 
	IL_0008:  ldelem.i8 
	IL_0009:  ret 
    } // end of method <>c::<SkippedText>b__6_0

    // method line 266
    .method public hidebysig 
           instance default string '<SkippedText>b__6_1' (valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]> k)  cil managed 
    {
        // Method begins at RVA 0xe78d
	// Code size 46 (0x2e)
	.maxstack 8
	IL_0000:  ldstr bytearray (
	7b 00 30 00 7d 00 20 00 7b 00 31 00 7d 00 1c ac  // {.0.}. .{.1.}...
	28 00 7b 00 32 00 7d 00 29 00 01 )               // (.{.2.}.)..
	
	IL_0005:  ldarga.s 1
	IL_0007:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]>::get_Key()
	IL_000c:  ldarga.s 1
	IL_000e:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]>::get_Value()
	IL_0013:  ldc.i4.0 
	IL_0014:  ldelem.i8 
	IL_0015:  box [mscorlib]System.Int64
	IL_001a:  ldarga.s 1
	IL_001c:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string, int64[]>::get_Value()
	IL_0021:  ldc.i4.1 
	IL_0022:  ldelem.i8 
	IL_0023:  call string class SizeFitResizer.PdfShrinker::MB(int64)
	IL_0028:  call string string::Format(string, object, object, object)
	IL_002d:  ret 
    } // end of method <>c::<SkippedText>b__6_1

    // method line 267
    .method public hidebysig 
           instance default int64 '<Process>b__7_11' (int64[] v)  cil managed 
    {
        // Method begins at RVA 0xe7bc
	// Code size 4 (0x4)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  ldelem.i8 
	IL_0003:  ret 
    } // end of method <>c::<Process>b__7_11

    // method line 268
    .method public hidebysig 
           instance default int64 '<Process>b__7_12' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe7c1
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int64 SizeFitResizer.PdfShrinker/Img::OrigLen
	IL_0006:  ret 
    } // end of method <>c::<Process>b__7_12

    // method line 269
    .method public hidebysig 
           instance default class SizeFitResizer.PdfShrinker/Img '<Process>b__7_0' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xcfa8
	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ret 
    } // end of method <>c::<Process>b__7_0

    // method line 270
    .method public hidebysig 
           instance default int64 '<Process>b__7_1' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe7c9
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldc.i8 0x7fffffffffffffff
	IL_0009:  ret 
    } // end of method <>c::<Process>b__7_1

    // method line 271
    .method public hidebysig 
           instance default bool '<Process>b__7_2' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe7d4
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	IL_0006:  ldc.i4.0 
	IL_0007:  conv.i8 
	IL_0008:  ceq 
	IL_000a:  ret 
    } // end of method <>c::<Process>b__7_2

    // method line 272
    .method public hidebysig 
           instance default bool '<Process>b__7_13' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe7e0
	// Code size 30 (0x1e)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	IL_0006:  ldc.i4.0 
	IL_0007:  conv.i8 
	IL_0008:  ble.s IL_001c

	IL_000a:  ldarg.1 
	IL_000b:  ldfld bool SizeFitResizer.PdfShrinker/Img::Failed
	IL_0010:  brtrue.s IL_001c

	IL_0012:  ldarg.1 
	IL_0013:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0018:  ldnull 
	IL_0019:  ceq 
	IL_001b:  ret 
	IL_001c:  ldc.i4.0 
	IL_001d:  ret 
    } // end of method <>c::<Process>b__7_13

    // method line 273
    .method public hidebysig 
           instance default bool '<Process>b__7_16' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe7ff
	// Code size 52 (0x34)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0006:  brfalse.s IL_0032

	IL_0008:  ldarg.1 
	IL_0009:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_000e:  ldlen 
	IL_000f:  conv.i4 
	IL_0010:  ldc.i4 900
	IL_0015:  ble.s IL_0032

	IL_0017:  ldarg.1 
	IL_0018:  ldfld bool SizeFitResizer.PdfShrinker/Img::AtMin
	IL_001d:  brfalse.s IL_0030

	IL_001f:  ldarg.1 
	IL_0020:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0025:  ldlen 
	IL_0026:  conv.i8 
	IL_0027:  ldarg.1 
	IL_0028:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	IL_002d:  clt 
	IL_002f:  ret 
	IL_0030:  ldc.i4.1 
	IL_0031:  ret 
	IL_0032:  ldc.i4.0 
	IL_0033:  ret 
    } // end of method <>c::<Process>b__7_16

    // method line 274
    .method public hidebysig 
           instance default int64 '<Process>b__7_17' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe834
	// Code size 9 (0x9)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0006:  ldlen 
	IL_0007:  conv.i8 
	IL_0008:  ret 
    } // end of method <>c::<Process>b__7_17

    // method line 275
    .method public hidebysig 
           instance default bool '<Process>b__7_15' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe83e
	// Code size 29 (0x1d)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0006:  brtrue.s IL_001b

	IL_0008:  ldarg.1 
	IL_0009:  ldfld bool SizeFitResizer.PdfShrinker/Img::Failed
	IL_000e:  brtrue.s IL_001b

	IL_0010:  ldarg.1 
	IL_0011:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	IL_0016:  ldc.i4.0 
	IL_0017:  conv.i8 
	IL_0018:  ceq 
	IL_001a:  ret 
	IL_001b:  ldc.i4.1 
	IL_001c:  ret 
    } // end of method <>c::<Process>b__7_15

    // method line 276
    .method public hidebysig 
           instance default bool '<Process>b__7_3' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe85c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld bool SizeFitResizer.PdfShrinker/Img::Failed
	IL_0006:  ret 
    } // end of method <>c::<Process>b__7_3

    // method line 277
    .method public hidebysig 
           instance default bool '<Process>b__7_4' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe864
	// Code size 38 (0x26)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld bool SizeFitResizer.PdfShrinker/Img::AtMin
	IL_0006:  brfalse.s IL_0024

	IL_0008:  ldarg.1 
	IL_0009:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_000e:  brfalse.s IL_0024

	IL_0010:  ldarg.1 
	IL_0011:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0016:  ldlen 
	IL_0017:  conv.i8 
	IL_0018:  ldarg.1 
	IL_0019:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	IL_001e:  clt 
	IL_0020:  ldc.i4.0 
	IL_0021:  ceq 
	IL_0023:  ret 
	IL_0024:  ldc.i4.0 
	IL_0025:  ret 
    } // end of method <>c::<Process>b__7_4

    // method line 278
    .method public hidebysig 
           instance default bool '<Process>b__7_5' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe88b
	// Code size 10 (0xa)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	IL_0006:  ldnull 
	IL_0007:  cgt.un 
	IL_0009:  ret 
    } // end of method <>c::<Process>b__7_5

    // method line 279
    .method public hidebysig 
           instance default int32 '<Process>b__7_6' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe896
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Num
	IL_0006:  ret 
    } // end of method <>c::<Process>b__7_6

    // method line 280
    .method public hidebysig 
           instance default int32 '<Process>b__7_7' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe89e
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Q
	IL_0006:  ret 
    } // end of method <>c::<Process>b__7_7

    // method line 281
    .method public hidebysig 
           instance default int32 '<Process>b__7_8' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe89e
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int32 SizeFitResizer.PdfShrinker/Img::Q
	IL_0006:  ret 
    } // end of method <>c::<Process>b__7_8

    // method line 282
    .method public hidebysig 
           instance default int32 '<Process>b__7_9' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe8a6
	// Code size 53 (0x35)
	.maxstack 8
	IL_0000:  ldc.r8 100.
	IL_0009:  ldarg.1 
	IL_000a:  ldfld int32 SizeFitResizer.PdfShrinker/Img::NewW
	IL_000f:  conv.r8 
	IL_0010:  mul 
	IL_0011:  ldc.i4.1 
	IL_0012:  ldarg.1 
	IL_0013:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_0018:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_001d:  ldstr "Width"
	IL_0022:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_0027:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_002c:  conv.r8 
	IL_002d:  div 
	IL_002e:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0033:  conv.i4 
	IL_0034:  ret 
    } // end of method <>c::<Process>b__7_9

    // method line 283
    .method public hidebysig 
           instance default bool '<Process>b__7_10' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe8dc
	// Code size 33 (0x21)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int32 SizeFitResizer.PdfShrinker/Img::NewW
	IL_0006:  ldarg.1 
	IL_0007:  ldfld class SizeFitResizer.Pdf.PStream SizeFitResizer.PdfShrinker/Img::S
	IL_000c:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_0011:  ldstr "Width"
	IL_0016:  call int32 class SizeFitResizer.PdfShrinker::PNumOf(class SizeFitResizer.Pdf.PDict, string)
	IL_001b:  ceq 
	IL_001d:  ldc.i4.0 
	IL_001e:  ceq 
	IL_0020:  ret 
    } // end of method <>c::<Process>b__7_10

    // method line 284
    .method public hidebysig 
           instance default int64 '<Shares>b__9_0' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe8fe
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Area
	IL_0006:  ret 
    } // end of method <>c::<Shares>b__9_0

    // method line 285
    .method public hidebysig 
           instance default int64 '<Shares>b__9_1' (class SizeFitResizer.PdfShrinker/Img i)  cil managed 
    {
        // Method begins at RVA 0xe8fe
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Area
	IL_0006:  ret 
    } // end of method <>c::<Shares>b__9_1

    // method line 286
    .method public hidebysig 
           instance default float64 '<Candidate>b__14_0' (class SizeFitResizer.Pdf.PObj x)  cil managed 
    {
        // Method begins at RVA 0xe908
	// Code size 27 (0x1b)
	.maxstack 1
	.locals init (
		class SizeFitResizer.Pdf.PNum	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  isinst SizeFitResizer.Pdf.PNum
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  brtrue.s IL_0014

	IL_000a:  ldc.r8 (00 00 00 00 00 00 f8 ff)
	IL_0013:  ret 
	IL_0014:  ldloc.0 
	IL_0015:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_001a:  ret 
    } // end of method <>c::<Candidate>b__14_0

  } // end of class <>c

  .class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass4_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img> cand
    .field  public  class [mscorlib]System.Func`2<int32,int64> '<>9__0'

    // method line 287
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass4_0::.ctor

    // method line 288
    .method public hidebysig 
           instance default int64 '<PageStats>b__0' (int32 n)  cil managed 
    {
        // Method begins at RVA 0xe92f
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.PdfShrinker/Img> SizeFitResizer.PdfShrinker/'<>c__DisplayClass4_0'::cand
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.PdfShrinker/Img>::get_Item(!0)
	IL_000c:  call int64 class SizeFitResizer.PdfShrinker::Cur(class SizeFitResizer.PdfShrinker/Img)
	IL_0011:  ret 
    } // end of method <>c__DisplayClass4_0::<PageStats>b__0

  } // end of class <>c__DisplayClass4_0

  .class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass7_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 minQ
    .field  public  int32 maxQ
    .field  public  int32 minEdge
    .field  public  class [mscorlib]System.Action`1<string> progress
    .field  public  class SizeFitResizer.Pdf.PdfDoc doc
    .field  public  int32 round

    // method line 289
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass7_0::.ctor

  } // end of class <>c__DisplayClass7_0

  .class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass7_1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 done
    .field  public  int32 total
    .field  public  class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' 'CS$<>8__locals1'

    // method line 290
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass7_1::.ctor

    // method line 291
    .method public hidebysig 
           instance default void '<Process>b__14' (class SizeFitResizer.PdfShrinker/Img im)  cil managed 
    {
        // Method begins at RVA 0xe944
	// Code size 255 (0xff)
	.maxstack 8
	.locals init (
		int32	V_0,
		class [System.Drawing]System.Drawing.Bitmap	V_1,
		unsigned int8[]	V_2,
		int32	V_3,
		valuetype [System.Drawing]System.Drawing.Size	V_4,
		int32	V_5)
	.try { // 1
	  IL_0000:  ldarg.0 
	  IL_0001:  ldfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	  IL_0006:  ldfld class SizeFitResizer.Pdf.PdfDoc SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::doc
	  IL_000b:  ldarg.1 
	  IL_000c:  call class [System.Drawing]System.Drawing.Bitmap class SizeFitResizer.PdfShrinker::DecodeImage(class SizeFitResizer.Pdf.PdfDoc, class SizeFitResizer.PdfShrinker/Img)
	  IL_0011:  stloc.1 
	  .try { // 0
	    IL_0012:  ldloc.1 
	    IL_0013:  ldarg.1 
	    IL_0014:  ldfld int64 SizeFitResizer.PdfShrinker/Img::Budget
	    IL_0019:  ldarg.0 
	    IL_001a:  ldfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	    IL_001f:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::minQ
	    IL_0024:  ldarg.0 
	    IL_0025:  ldfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	    IL_002a:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::maxQ
	    IL_002f:  ldarg.0 
	    IL_0030:  ldfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	    IL_0035:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::minEdge
	    IL_003a:  ldloca.s 3
	    IL_003c:  ldloca.s 4
	    IL_003e:  ldloca.s 5
	    IL_0040:  call unsigned int8[] class SizeFitResizer.ImageFitter::FitBitmap(class [System.Drawing]System.Drawing.Bitmap, int64, int32, int32, int32, [out] int32&, [out] valuetype [System.Drawing]System.Drawing.Size&, [out] int32&)
	    IL_0045:  stloc.2 
	    IL_0046:  ldarg.1 
	    IL_0047:  ldloc.2 
	    IL_0048:  stfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	    IL_004d:  ldarg.1 
	    IL_004e:  ldloca.s 4
	    IL_0050:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	    IL_0055:  stfld int32 SizeFitResizer.PdfShrinker/Img::NewW
	    IL_005a:  ldarg.1 
	    IL_005b:  ldloca.s 4
	    IL_005d:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	    IL_0062:  stfld int32 SizeFitResizer.PdfShrinker/Img::NewH
	    IL_0067:  ldarg.1 
	    IL_0068:  ldloc.3 
	    IL_0069:  stfld int32 SizeFitResizer.PdfShrinker/Img::Q
	    IL_006e:  ldarg.1 
	    IL_006f:  ldloc.s 5
	    IL_0071:  ldc.i4.0 
	    IL_0072:  cgt.un 
	    IL_0074:  stfld bool SizeFitResizer.PdfShrinker/Img::AtMin
	    IL_0079:  leave.s IL_0085

	  } // end .try 0
	  finally  { // 0
	    IL_007b:  ldloc.1 
	    IL_007c:  brfalse.s IL_0084

	    IL_007e:  ldloc.1 
	    IL_007f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0084:  endfinally 
	  } // end handler 0
	  IL_0085:  leave.s IL_0098

	} // end .try 1
	catch class [mscorlib]System.Object { // 1
	  IL_0087:  pop 
	  IL_0088:  ldarg.1 
	  IL_0089:  ldc.i4.1 
	  IL_008a:  stfld bool SizeFitResizer.PdfShrinker/Img::Failed
	  IL_008f:  ldarg.1 
	  IL_0090:  ldnull 
	  IL_0091:  stfld unsigned int8[] SizeFitResizer.PdfShrinker/Img::NewData
	  IL_0096:  leave.s IL_0098

	} // end handler 1
	IL_0098:  ldarg.0 
	IL_0099:  ldflda int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::done
	IL_009e:  call int32 class [mscorlib]System.Threading.Interlocked::Increment([out] int32&)
	IL_00a3:  stloc.0 
	IL_00a4:  ldarg.0 
	IL_00a5:  ldfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	IL_00aa:  ldfld class [mscorlib]System.Action`1<string> SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::progress
	IL_00af:  dup 
	IL_00b0:  brtrue.s IL_00b4

	IL_00b2:  pop 
	IL_00b3:  ret 
	IL_00b4:  ldarg.0 
	IL_00b5:  ldfld class SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0' SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::'CS$<>8__locals1'
	IL_00ba:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_0'::round
	IL_00bf:  brfalse.s IL_00de

	IL_00c1:  ldstr bytearray (
	30 ae 00 c9 20 00 ac c7 70 c8 15 c8 20 00 11 c9  // 0... ...p... ...
	26 20 20 00 7b 00 30 00 7d 00 2f 00 7b 00 31 00  // &  .{.0.}./.{.1.
	7d 00 01 )                                       // }..
	
	IL_00c6:  ldloc.0 
	IL_00c7:  box [mscorlib]System.Int32
	IL_00cc:  ldarg.0 
	IL_00cd:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::total
	IL_00d2:  box [mscorlib]System.Int32
	IL_00d7:  call string string::Format(string, object, object)
	IL_00dc:  br.s IL_00f9

	IL_00de:  ldstr bytearray (
	74 c7 f8 bb c0 c9 20 00 e4 b2 dc c2 20 00 55 c5  // t..... ..... .U.
	95 cd 20 00 11 c9 26 20 20 00 7b 00 30 00 7d 00  // .. ...&  .{.0.}.
	2f 00 7b 00 31 00 7d 00 01 )                     // /.{.1.}..
	
	IL_00e3:  ldloc.0 
	IL_00e4:  box [mscorlib]System.Int32
	IL_00e9:  ldarg.0 
	IL_00ea:  ldfld int32 SizeFitResizer.PdfShrinker/'<>c__DisplayClass7_1'::total
	IL_00ef:  box [mscorlib]System.Int32
	IL_00f4:  call string string::Format(string, object, object)
	IL_00f9:  callvirt instance void class [mscorlib]System.Action`1<string>::Invoke(!0)
	IL_00fe:  ret 
    } // end of method <>c__DisplayClass7_1::<Process>b__14

  } // end of class <>c__DisplayClass7_1

  } // end of class SizeFitResizer.PdfShrinker
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi abstract beforefieldinit PObj
  	extends [mscorlib]System.Object
  {

    // method line 117
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method PObj::.ctor

  } // end of class SizeFitResizer.Pdf.PObj
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PNull
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public static initonly  class SizeFitResizer.Pdf.PNull I

    // method line 118
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa92c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ret 
    } // end of method PNull::.ctor

    // method line 119
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0xa934
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class SizeFitResizer.Pdf.PNull::'.ctor'()
	IL_0005:  stsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	IL_000a:  ret 
    } // end of method PNull::.cctor

  } // end of class SizeFitResizer.Pdf.PNull
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PRaw
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public  unsigned int8[] B

    // method line 120
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (unsigned int8[] b)  cil managed 
    {
        // Method begins at RVA 0xa940
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld unsigned int8[] SizeFitResizer.Pdf.PRaw::B
	IL_000d:  ret 
    } // end of method PRaw::.ctor

  } // end of class SizeFitResizer.Pdf.PRaw
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PKeyword
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public  string K

    // method line 121
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (string k)  cil managed 
    {
        // Method begins at RVA 0xa94f
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld string SizeFitResizer.Pdf.PKeyword::K
	IL_000d:  ret 
    } // end of method PKeyword::.ctor

  } // end of class SizeFitResizer.Pdf.PKeyword
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PName
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public  string N
    .field  public  unsigned int8[] Raw

    // method line 122
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (string n, unsigned int8[] raw)  cil managed 
    {
        // Method begins at RVA 0xa95e
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld string SizeFitResizer.Pdf.PName::N
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld unsigned int8[] SizeFitResizer.Pdf.PName::Raw
	IL_0014:  ret 
    } // end of method PName::.ctor

    // method line 123
    .method public static hidebysig 
           default class SizeFitResizer.Pdf.PName Of (string n)  cil managed 
    {
        // Method begins at RVA 0xa974
	// Code size 28 (0x1c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0006:  ldstr "/"
	IL_000b:  ldarg.0 
	IL_000c:  call string string::Concat(string, string)
	IL_0011:  callvirt instance unsigned int8[] class [mscorlib]System.Text.Encoding::GetBytes(string)
	IL_0016:  newobj instance void class SizeFitResizer.Pdf.PName::'.ctor'(string, unsigned int8[])
	IL_001b:  ret 
    } // end of method PName::Of

  } // end of class SizeFitResizer.Pdf.PName
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PNum
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public  float64 V
    .field  public  unsigned int8[] Raw

    // method line 124
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (float64 v, unsigned int8[] raw)  cil managed 
    {
        // Method begins at RVA 0xa991
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld float64 SizeFitResizer.Pdf.PNum::V
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld unsigned int8[] SizeFitResizer.Pdf.PNum::Raw
	IL_0014:  ret 
    } // end of method PNum::.ctor

    // method line 125
    .method public static hidebysig 
           default class SizeFitResizer.Pdf.PNum Of (int64 v)  cil managed 
    {
        // Method begins at RVA 0xa9a7
	// Code size 30 (0x1e)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  conv.r8 
	IL_0002:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0007:  ldarga.s 0
	IL_0009:  call class [mscorlib]System.Globalization.CultureInfo class [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
	IL_000e:  call instance string int64::ToString(class [mscorlib]System.IFormatProvider)
	IL_0013:  callvirt instance unsigned int8[] class [mscorlib]System.Text.Encoding::GetBytes(string)
	IL_0018:  newobj instance void class SizeFitResizer.Pdf.PNum::'.ctor'(float64, unsigned int8[])
	IL_001d:  ret 
    } // end of method PNum::Of

  } // end of class SizeFitResizer.Pdf.PNum
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PRef
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public  int32 Num
    .field  public  int32 Gen

    // method line 126
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (int32 n, int32 g)  cil managed 
    {
        // Method begins at RVA 0xa9c6
	// Code size 21 (0x15)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 SizeFitResizer.Pdf.PRef::Num
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld int32 SizeFitResizer.Pdf.PRef::Gen
	IL_0014:  ret 
    } // end of method PRef::.ctor

  } // end of class SizeFitResizer.Pdf.PRef
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PArr
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public initonly  class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> Items

    // method line 127
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa9dc
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_000b:  ldarg.0 
	IL_000c:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0011:  ret 
    } // end of method PArr::.ctor

  } // end of class SizeFitResizer.Pdf.PArr
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PDict
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public initonly  class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> E

    // method line 128
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PObj Get (string k)  cil managed 
    {
        // Method begins at RVA 0xa9f0
	// Code size 78 (0x4e)
	.maxstack 2
	.locals init (
		int32	V_0,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_003e

	IL_0004:  ldarg.0 
	IL_0005:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_000a:  ldloc.0 
	IL_000b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Item(int32)
	IL_0010:  stloc.1 
	IL_0011:  ldloca.s 1
	IL_0013:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Key()
	IL_0018:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_001d:  ldarg.1 
	IL_001e:  call bool string::op_Equality(string, string)
	IL_0023:  brfalse.s IL_003a

	IL_0025:  ldarg.0 
	IL_0026:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_002b:  ldloc.0 
	IL_002c:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Item(int32)
	IL_0031:  stloc.1 
	IL_0032:  ldloca.s 1
	IL_0034:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Value()
	IL_0039:  ret 
	IL_003a:  ldloc.0 
	IL_003b:  ldc.i4.1 
	IL_003c:  add 
	IL_003d:  stloc.0 
	IL_003e:  ldloc.0 
	IL_003f:  ldarg.0 
	IL_0040:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0045:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Count()
	IL_004a:  blt.s IL_0004

	IL_004c:  ldnull 
	IL_004d:  ret 
    } // end of method PDict::Get

    // method line 129
    .method public hidebysig 
           instance default void Set (string k, class SizeFitResizer.Pdf.PObj v)  cil managed 
    {
        // Method begins at RVA 0xaa4c
	// Code size 118 (0x76)
	.maxstack 4
	.locals init (
		int32	V_0,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_0050

	IL_0004:  ldarg.0 
	IL_0005:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_000a:  ldloc.0 
	IL_000b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Item(int32)
	IL_0010:  stloc.1 
	IL_0011:  ldloca.s 1
	IL_0013:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Key()
	IL_0018:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_001d:  ldarg.1 
	IL_001e:  call bool string::op_Equality(string, string)
	IL_0023:  brfalse.s IL_004c

	IL_0025:  ldarg.0 
	IL_0026:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_002b:  ldloc.0 
	IL_002c:  ldarg.0 
	IL_002d:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0032:  ldloc.0 
	IL_0033:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Item(int32)
	IL_0038:  stloc.1 
	IL_0039:  ldloca.s 1
	IL_003b:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Key()
	IL_0040:  ldarg.2 
	IL_0041:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::'.ctor'(!0, !1)
	IL_0046:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::set_Item(int32, !0)
	IL_004b:  ret 
	IL_004c:  ldloc.0 
	IL_004d:  ldc.i4.1 
	IL_004e:  add 
	IL_004f:  stloc.0 
	IL_0050:  ldloc.0 
	IL_0051:  ldarg.0 
	IL_0052:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0057:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Count()
	IL_005c:  blt.s IL_0004

	IL_005e:  ldarg.0 
	IL_005f:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0064:  ldarg.1 
	IL_0065:  call class SizeFitResizer.Pdf.PName class SizeFitResizer.Pdf.PName::Of(string)
	IL_006a:  ldarg.2 
	IL_006b:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::'.ctor'(!0, !1)
	IL_0070:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::Add(!0)
	IL_0075:  ret 
    } // end of method PDict::Set

    // method line 130
    .method public hidebysig 
           instance default void Remove (string k)  cil managed 
    {
        // Method begins at RVA 0xaad0
	// Code size 38 (0x26)
	.maxstack 3
	.locals init (
		class SizeFitResizer.Pdf.PDict/'<>c__DisplayClass3_0'	V_0)
	IL_0000:  newobj instance void class SizeFitResizer.Pdf.PDict/'<>c__DisplayClass3_0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld string SizeFitResizer.Pdf.PDict/'<>c__DisplayClass3_0'::k
	IL_000d:  ldarg.0 
	IL_000e:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0013:  ldloc.0 
	IL_0014:  ldftn instance bool class SizeFitResizer.Pdf.PDict/'<>c__DisplayClass3_0'::'<Remove>b__0'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>)
	IL_001a:  newobj instance void class [mscorlib]System.Predicate`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::'.ctor'(object, native int)
	IL_001f:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::RemoveAll(class [mscorlib]System.Predicate`1<!0>)
	IL_0024:  pop 
	IL_0025:  ret 
    } // end of method PDict::Remove

    // method line 131
    .method public hidebysig 
           instance default string NameOf (string k)  cil managed 
    {
        // Method begins at RVA 0xab02
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0007:  isinst SizeFitResizer.Pdf.PName
	IL_000c:  dup 
	IL_000d:  brtrue.s IL_0012

	IL_000f:  pop 
	IL_0010:  ldnull 
	IL_0011:  ret 
	IL_0012:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0017:  ret 
    } // end of method PDict::NameOf

    // method line 132
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PDict Clone ()  cil managed 
    {
        // Method begins at RVA 0xab1b
	// Code size 23 (0x17)
	.maxstack 8
	IL_0000:  newobj instance void class SizeFitResizer.Pdf.PDict::'.ctor'()
	IL_0005:  dup 
	IL_0006:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_000b:  ldarg.0 
	IL_000c:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0011:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::AddRange(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>)
	IL_0016:  ret 
    } // end of method PDict::Clone

    // method line 133
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xab33
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::'.ctor'()
	IL_0006:  stfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_000b:  ldarg.0 
	IL_000c:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0011:  ret 
    } // end of method PDict::.ctor

  .class nested public auto ansi sealed beforefieldinit '<>c__DisplayClass3_0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  string k

    // method line 292
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x24dc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <>c__DisplayClass3_0::.ctor

    // method line 293
    .method public hidebysig 
           instance default bool '<Remove>b__0' (valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj> e)  cil managed 
    {
        // Method begins at RVA 0xea6c
	// Code size 24 (0x18)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Key()
	IL_0007:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_000c:  ldarg.0 
	IL_000d:  ldfld string SizeFitResizer.Pdf.PDict/'<>c__DisplayClass3_0'::k
	IL_0012:  call bool string::op_Equality(string, string)
	IL_0017:  ret 
    } // end of method <>c__DisplayClass3_0::<Remove>b__0

  } // end of class <>c__DisplayClass3_0

  } // end of class SizeFitResizer.Pdf.PDict
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PStream
  	extends SizeFitResizer.Pdf.PObj
  {
    .field  public  class SizeFitResizer.Pdf.PDict Dict
    .field  public  unsigned int8[] Src
    .field  public  int32 Off
    .field  public  int32 Len

    // method line 134
    .method public hidebysig 
           instance default unsigned int8[] RawData ()  cil managed 
    {
        // Method begins at RVA 0xab48
	// Code size 39 (0x27)
	.maxstack 5
	.locals init (
		unsigned int8[]	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_0006:  newarr [mscorlib]System.Byte
	IL_000b:  stloc.0 
	IL_000c:  ldarg.0 
	IL_000d:  ldfld unsigned int8[] SizeFitResizer.Pdf.PStream::Src
	IL_0012:  ldarg.0 
	IL_0013:  ldfld int32 SizeFitResizer.Pdf.PStream::Off
	IL_0018:  ldloc.0 
	IL_0019:  ldc.i4.0 
	IL_001a:  ldarg.0 
	IL_001b:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_0020:  call void class [mscorlib]System.Buffer::BlockCopy(class [mscorlib]System.Array, int32, class [mscorlib]System.Array, int32, int32)
	IL_0025:  ldloc.0 
	IL_0026:  ret 
    } // end of method PStream::RawData

    // method line 135
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa92c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.PObj::'.ctor'()
	IL_0006:  ret 
    } // end of method PStream::.ctor

  } // end of class SizeFitResizer.Pdf.PStream
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit Lexer
  	extends [mscorlib]System.Object
  {
    .field  public initonly  unsigned int8[] B
    .field  public  int32 P
    .field  public initonly  int32 end
    .field  public  class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PRef,valuetype [mscorlib]System.Nullable`1<int32>> ResolveLength

    // method line 136
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (unsigned int8[] b, [opt] int32 start, [opt] int32 end)  cil managed 
    {
	.param [2] = int32(0x00000000)
	.param [3] = int32(0xffffffff)
        // Method begins at RVA 0xab7b
	// Code size 37 (0x25)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.3 
	IL_0016:  ldc.i4.0 
	IL_0017:  blt.s IL_001c

	IL_0019:  ldarg.3 
	IL_001a:  br.s IL_001f

	IL_001c:  ldarg.1 
	IL_001d:  ldlen 
	IL_001e:  conv.i4 
	IL_001f:  stfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0024:  ret 
    } // end of method Lexer::.ctor

    // method line 137
    .method public static hidebysig 
           default bool IsWs (unsigned int8 c)  cil managed 
    {
        // Method begins at RVA 0xaba1
	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  brfalse.s IL_001d

	IL_0003:  ldarg.0 
	IL_0004:  ldc.i4.s 0x09
	IL_0006:  beq.s IL_001d

	IL_0008:  ldarg.0 
	IL_0009:  ldc.i4.s 0x0a
	IL_000b:  beq.s IL_001d

	IL_000d:  ldarg.0 
	IL_000e:  ldc.i4.s 0x0c
	IL_0010:  beq.s IL_001d

	IL_0012:  ldarg.0 
	IL_0013:  ldc.i4.s 0x0d
	IL_0015:  beq.s IL_001d

	IL_0017:  ldarg.0 
	IL_0018:  ldc.i4.s 0x20
	IL_001a:  ceq 
	IL_001c:  ret 
	IL_001d:  ldc.i4.1 
	IL_001e:  ret 
    } // end of method Lexer::IsWs

    // method line 138
    .method public static hidebysig 
           default bool IsDelim (unsigned int8 c)  cil managed 
    {
        // Method begins at RVA 0xabc1
	// Code size 53 (0x35)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.s 0x28
	IL_0003:  beq.s IL_0033

	IL_0005:  ldarg.0 
	IL_0006:  ldc.i4.s 0x29
	IL_0008:  beq.s IL_0033

	IL_000a:  ldarg.0 
	IL_000b:  ldc.i4.s 0x3c
	IL_000d:  beq.s IL_0033

	IL_000f:  ldarg.0 
	IL_0010:  ldc.i4.s 0x3e
	IL_0012:  beq.s IL_0033

	IL_0014:  ldarg.0 
	IL_0015:  ldc.i4.s 0x5b
	IL_0017:  beq.s IL_0033

	IL_0019:  ldarg.0 
	IL_001a:  ldc.i4.s 0x5d
	IL_001c:  beq.s IL_0033

	IL_001e:  ldarg.0 
	IL_001f:  ldc.i4.s 0x7b
	IL_0021:  beq.s IL_0033

	IL_0023:  ldarg.0 
	IL_0024:  ldc.i4.s 0x7d
	IL_0026:  beq.s IL_0033

	IL_0028:  ldarg.0 
	IL_0029:  ldc.i4.s 0x2f
	IL_002b:  beq.s IL_0033

	IL_002d:  ldarg.0 
	IL_002e:  ldc.i4.s 0x25
	IL_0030:  ceq 
	IL_0032:  ret 
	IL_0033:  ldc.i4.1 
	IL_0034:  ret 
    } // end of method Lexer::IsDelim

    // method line 139
    .method public hidebysig 
           instance default void SkipWs ()  cil managed 
    {
        // Method begins at RVA 0xabf8
	// Code size 124 (0x7c)
	.maxstack 3
	.locals init (
		unsigned int8	V_0)
	IL_0000:  br.s IL_006d

	IL_0002:  ldarg.0 
	IL_0003:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0008:  ldarg.0 
	IL_0009:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_000e:  ldelem.u1 
	IL_000f:  stloc.0 
	IL_0010:  ldloc.0 
	IL_0011:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_0016:  brfalse.s IL_0028

	IL_0018:  ldarg.0 
	IL_0019:  ldarg.0 
	IL_001a:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_001f:  ldc.i4.1 
	IL_0020:  add 
	IL_0021:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0026:  br.s IL_006d

	IL_0028:  ldloc.0 
	IL_0029:  ldc.i4.s 0x25
	IL_002b:  bne.un.s IL_007b

	IL_002d:  br.s IL_003d

	IL_002f:  ldarg.0 
	IL_0030:  ldarg.0 
	IL_0031:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0036:  ldc.i4.1 
	IL_0037:  add 
	IL_0038:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_003d:  ldarg.0 
	IL_003e:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0043:  ldarg.0 
	IL_0044:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0049:  bge.s IL_006d

	IL_004b:  ldarg.0 
	IL_004c:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0051:  ldarg.0 
	IL_0052:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0057:  ldelem.u1 
	IL_0058:  ldc.i4.s 0x0a
	IL_005a:  beq.s IL_006d

	IL_005c:  ldarg.0 
	IL_005d:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0062:  ldarg.0 
	IL_0063:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0068:  ldelem.u1 
	IL_0069:  ldc.i4.s 0x0d
	IL_006b:  bne.un.s IL_002f

	IL_006d:  ldarg.0 
	IL_006e:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0073:  ldarg.0 
	IL_0074:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0079:  blt.s IL_0002

	IL_007b:  ret 
    } // end of method Lexer::SkipWs

    // method line 140
    .method public hidebysig 
           instance default unsigned int8[] Slice (int32 s, int32 e)  cil managed 
    {
        // Method begins at RVA 0xac80
	// Code size 28 (0x1c)
	.maxstack 6
	.locals init (
		unsigned int8[]	V_0)
	IL_0000:  ldarg.2 
	IL_0001:  ldarg.1 
	IL_0002:  sub 
	IL_0003:  newarr [mscorlib]System.Byte
	IL_0008:  stloc.0 
	IL_0009:  ldarg.0 
	IL_000a:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_000f:  ldarg.1 
	IL_0010:  ldloc.0 
	IL_0011:  ldc.i4.0 
	IL_0012:  ldarg.2 
	IL_0013:  ldarg.1 
	IL_0014:  sub 
	IL_0015:  call void class [mscorlib]System.Buffer::BlockCopy(class [mscorlib]System.Array, int32, class [mscorlib]System.Array, int32, int32)
	IL_001a:  ldloc.0 
	IL_001b:  ret 
    } // end of method Lexer::Slice

    // method line 141
    .method public hidebysig 
           instance default bool AtKeyword (string k)  cil managed 
    {
        // Method begins at RVA 0xaca8
	// Code size 142 (0x8e)
	.maxstack 3
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance int32 string::get_Length()
	IL_000c:  add 
	IL_000d:  ldarg.0 
	IL_000e:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0013:  ble.s IL_0017

	IL_0015:  ldc.i4.0 
	IL_0016:  ret 
	IL_0017:  ldc.i4.0 
	IL_0018:  stloc.0 
	IL_0019:  br.s IL_0039

	IL_001b:  ldarg.0 
	IL_001c:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0021:  ldarg.0 
	IL_0022:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0027:  ldloc.0 
	IL_0028:  add 
	IL_0029:  ldelem.u1 
	IL_002a:  ldarg.1 
	IL_002b:  ldloc.0 
	IL_002c:  callvirt instance char string::get_Chars(int32)
	IL_0031:  beq.s IL_0035

	IL_0033:  ldc.i4.0 
	IL_0034:  ret 
	IL_0035:  ldloc.0 
	IL_0036:  ldc.i4.1 
	IL_0037:  add 
	IL_0038:  stloc.0 
	IL_0039:  ldloc.0 
	IL_003a:  ldarg.1 
	IL_003b:  callvirt instance int32 string::get_Length()
	IL_0040:  blt.s IL_001b

	IL_0042:  ldarg.0 
	IL_0043:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0048:  ldarg.1 
	IL_0049:  callvirt instance int32 string::get_Length()
	IL_004e:  add 
	IL_004f:  ldarg.0 
	IL_0050:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0055:  beq.s IL_008c

	IL_0057:  ldarg.0 
	IL_0058:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_005d:  ldarg.0 
	IL_005e:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0063:  ldarg.1 
	IL_0064:  callvirt instance int32 string::get_Length()
	IL_0069:  add 
	IL_006a:  ldelem.u1 
	IL_006b:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_0070:  brtrue.s IL_008c

	IL_0072:  ldarg.0 
	IL_0073:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0078:  ldarg.0 
	IL_0079:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_007e:  ldarg.1 
	IL_007f:  callvirt instance int32 string::get_Length()
	IL_0084:  add 
	IL_0085:  ldelem.u1 
	IL_0086:  call bool class SizeFitResizer.Pdf.Lexer::IsDelim(unsigned int8)
	IL_008b:  ret 
	IL_008c:  ldc.i4.1 
	IL_008d:  ret 
    } // end of method Lexer::AtKeyword

    // method line 142
    .method public hidebysig 
           instance default int64 ReadInt ()  cil managed 
    {
        // Method begins at RVA 0xad44
	// Code size 233 (0xe9)
	.maxstack 3
	.locals init (
		int32	V_0,
		bool	V_1,
		int64	V_2,
		int32	V_3)
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0006:  ldarg.0 
	IL_0007:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_000c:  stloc.0 
	IL_000d:  ldc.i4.0 
	IL_000e:  stloc.1 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0015:  ldarg.0 
	IL_0016:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_001b:  bge.s IL_005f

	IL_001d:  ldarg.0 
	IL_001e:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0023:  ldarg.0 
	IL_0024:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0029:  ldelem.u1 
	IL_002a:  ldc.i4.s 0x2d
	IL_002c:  beq.s IL_003f

	IL_002e:  ldarg.0 
	IL_002f:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0034:  ldarg.0 
	IL_0035:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_003a:  ldelem.u1 
	IL_003b:  ldc.i4.s 0x2b
	IL_003d:  bne.un.s IL_005f

	IL_003f:  ldarg.0 
	IL_0040:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0045:  ldarg.0 
	IL_0046:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_004b:  ldelem.u1 
	IL_004c:  ldc.i4.s 0x2d
	IL_004e:  ceq 
	IL_0050:  stloc.1 
	IL_0051:  ldarg.0 
	IL_0052:  ldarg.0 
	IL_0053:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0058:  ldc.i4.1 
	IL_0059:  add 
	IL_005a:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_005f:  ldc.i4.0 
	IL_0060:  conv.i8 
	IL_0061:  stloc.2 
	IL_0062:  ldc.i4.0 
	IL_0063:  stloc.3 
	IL_0064:  br.s IL_0090

	IL_0066:  ldloc.2 
	IL_0067:  ldc.i4.s 0x0a
	IL_0069:  conv.i8 
	IL_006a:  mul 
	IL_006b:  ldarg.0 
	IL_006c:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0071:  ldarg.0 
	IL_0072:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0077:  ldelem.u1 
	IL_0078:  ldc.i4.s 0x30
	IL_007a:  sub 
	IL_007b:  conv.i8 
	IL_007c:  add 
	IL_007d:  stloc.2 
	IL_007e:  ldarg.0 
	IL_007f:  ldarg.0 
	IL_0080:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0085:  ldc.i4.1 
	IL_0086:  add 
	IL_0087:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_008c:  ldloc.3 
	IL_008d:  ldc.i4.1 
	IL_008e:  add 
	IL_008f:  stloc.3 
	IL_0090:  ldarg.0 
	IL_0091:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0096:  ldarg.0 
	IL_0097:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_009c:  bge.s IL_00c0

	IL_009e:  ldarg.0 
	IL_009f:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_00a4:  ldarg.0 
	IL_00a5:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00aa:  ldelem.u1 
	IL_00ab:  ldc.i4.s 0x30
	IL_00ad:  blt.s IL_00c0

	IL_00af:  ldarg.0 
	IL_00b0:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_00b5:  ldarg.0 
	IL_00b6:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00bb:  ldelem.u1 
	IL_00bc:  ldc.i4.s 0x39
	IL_00be:  ble.s IL_0066

	IL_00c0:  ldloc.3 
	IL_00c1:  brtrue.s IL_00e1

	IL_00c3:  ldarg.0 
	IL_00c4:  ldloc.0 
	IL_00c5:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00ca:  ldstr bytearray (
	15 c8 18 c2 20 00 30 ae 00 b3 20 00 04 c7 58 ce  // .... .0... ...X.
	20 00 01 )                                       //  ..
	
	IL_00cf:  ldloca.s 0
	IL_00d1:  call instance string int32::ToString()
	IL_00d6:  call string string::Concat(string, string)
	IL_00db:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_00e0:  throw 
	IL_00e1:  ldloc.1 
	IL_00e2:  brtrue.s IL_00e6

	IL_00e4:  ldloc.2 
	IL_00e5:  ret 
	IL_00e6:  ldloc.2 
	IL_00e7:  neg 
	IL_00e8:  ret 
    } // end of method Lexer::ReadInt

    // method line 143
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PObj ParseObj ()  cil managed 
    {
        // Method begins at RVA 0xae3c
	// Code size 1640 (0x668)
	.maxstack 5
	.locals init (
		unsigned int8	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		unsigned int8	V_5,
		int32	V_6,
		class SizeFitResizer.Pdf.PDict	V_7,
		class SizeFitResizer.Pdf.PName	V_8,
		class SizeFitResizer.Pdf.PArr	V_9,
		int32	V_10,
		unsigned int8[]	V_11,
		string	V_12,
		float64	V_13,
		int32	V_14,
		int64	V_15,
		class SizeFitResizer.Pdf.PObj	V_16,
		int32	V_17,
		string	V_18)
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0006:  ldarg.0 
	IL_0007:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_000c:  ldarg.0 
	IL_000d:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0012:  blt.s IL_001f

	IL_0014:  ldstr bytearray (
	0c d3 7c c7 20 00 5d b0 01 )                     // ..|. .]..
	
	IL_0019:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_001e:  throw 
	IL_001f:  ldarg.0 
	IL_0020:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0025:  ldarg.0 
	IL_0026:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_002b:  ldelem.u1 
	IL_002c:  stloc.0 
	IL_002d:  ldloc.0 
	IL_002e:  ldc.i4.s 0x2f
	IL_0030:  bne.un.s IL_00ac

	IL_0032:  ldarg.0 
	IL_0033:  ldarg.0 
	IL_0034:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0039:  stloc.2 
	IL_003a:  ldloc.2 
	IL_003b:  ldc.i4.1 
	IL_003c:  add 
	IL_003d:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0042:  ldloc.2 
	IL_0043:  stloc.1 
	IL_0044:  br.s IL_0054

	IL_0046:  ldarg.0 
	IL_0047:  ldarg.0 
	IL_0048:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_004d:  ldc.i4.1 
	IL_004e:  add 
	IL_004f:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0054:  ldarg.0 
	IL_0055:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_005a:  ldarg.0 
	IL_005b:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0060:  bge.s IL_008a

	IL_0062:  ldarg.0 
	IL_0063:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0068:  ldarg.0 
	IL_0069:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_006e:  ldelem.u1 
	IL_006f:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_0074:  brtrue.s IL_008a

	IL_0076:  ldarg.0 
	IL_0077:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_007c:  ldarg.0 
	IL_007d:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0082:  ldelem.u1 
	IL_0083:  call bool class SizeFitResizer.Pdf.Lexer::IsDelim(unsigned int8)
	IL_0088:  brfalse.s IL_0046

	IL_008a:  ldarg.0 
	IL_008b:  ldloc.1 
	IL_008c:  ldc.i4.1 
	IL_008d:  add 
	IL_008e:  ldarg.0 
	IL_008f:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0094:  call instance string class SizeFitResizer.Pdf.Lexer::DecodeName(int32, int32)
	IL_0099:  ldarg.0 
	IL_009a:  ldloc.1 
	IL_009b:  ldarg.0 
	IL_009c:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00a1:  call instance unsigned int8[] class SizeFitResizer.Pdf.Lexer::Slice(int32, int32)
	IL_00a6:  newobj instance void class SizeFitResizer.Pdf.PName::'.ctor'(string, unsigned int8[])
	IL_00ab:  ret 
	IL_00ac:  ldloc.0 
	IL_00ad:  ldc.i4.s 0x28
	IL_00af:  bne.un IL_0149

	IL_00b4:  ldarg.0 
	IL_00b5:  ldarg.0 
	IL_00b6:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00bb:  stloc.2 
	IL_00bc:  ldloc.2 
	IL_00bd:  ldc.i4.1 
	IL_00be:  add 
	IL_00bf:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00c4:  ldloc.2 
	IL_00c5:  stloc.3 
	IL_00c6:  ldc.i4.1 
	IL_00c7:  stloc.s 4
	IL_00c9:  br.s IL_0118

	IL_00cb:  ldarg.0 
	IL_00cc:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_00d1:  ldarg.0 
	IL_00d2:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00d7:  ldelem.u1 
	IL_00d8:  stloc.s 5
	IL_00da:  ldloc.s 5
	IL_00dc:  ldc.i4.s 0x5c
	IL_00de:  bne.un.s IL_00f0

	IL_00e0:  ldarg.0 
	IL_00e1:  ldarg.0 
	IL_00e2:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00e7:  ldc.i4.2 
	IL_00e8:  add 
	IL_00e9:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00ee:  br.s IL_0118

	IL_00f0:  ldloc.s 5
	IL_00f2:  ldc.i4.s 0x28
	IL_00f4:  bne.un.s IL_00fe

	IL_00f6:  ldloc.s 4
	IL_00f8:  ldc.i4.1 
	IL_00f9:  add 
	IL_00fa:  stloc.s 4
	IL_00fc:  br.s IL_010a

	IL_00fe:  ldloc.s 5
	IL_0100:  ldc.i4.s 0x29
	IL_0102:  bne.un.s IL_010a

	IL_0104:  ldloc.s 4
	IL_0106:  ldc.i4.1 
	IL_0107:  sub 
	IL_0108:  stloc.s 4
	IL_010a:  ldarg.0 
	IL_010b:  ldarg.0 
	IL_010c:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0111:  ldc.i4.1 
	IL_0112:  add 
	IL_0113:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0118:  ldarg.0 
	IL_0119:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_011e:  ldarg.0 
	IL_011f:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0124:  bge.s IL_012b

	IL_0126:  ldloc.s 4
	IL_0128:  ldc.i4.0 
	IL_0129:  bgt.s IL_00cb

	IL_012b:  ldarg.0 
	IL_012c:  ldloc.3 
	IL_012d:  ldarg.0 
	IL_012e:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0133:  ldarg.0 
	IL_0134:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0139:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_013e:  call instance unsigned int8[] class SizeFitResizer.Pdf.Lexer::Slice(int32, int32)
	IL_0143:  newobj instance void class SizeFitResizer.Pdf.PRaw::'.ctor'(unsigned int8[])
	IL_0148:  ret 
	IL_0149:  ldloc.0 
	IL_014a:  ldc.i4.s 0x3c
	IL_014c:  bne.un IL_02f3

	IL_0151:  ldarg.0 
	IL_0152:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0157:  ldc.i4.1 
	IL_0158:  add 
	IL_0159:  ldarg.0 
	IL_015a:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_015f:  bge IL_028f

	IL_0164:  ldarg.0 
	IL_0165:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_016a:  ldarg.0 
	IL_016b:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0170:  ldc.i4.1 
	IL_0171:  add 
	IL_0172:  ldelem.u1 
	IL_0173:  ldc.i4.s 0x3c
	IL_0175:  bne.un IL_028f

	IL_017a:  ldarg.0 
	IL_017b:  ldarg.0 
	IL_017c:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0181:  ldc.i4.2 
	IL_0182:  add 
	IL_0183:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0188:  newobj instance void class SizeFitResizer.Pdf.PDict::'.ctor'()
	IL_018d:  stloc.s 7
	IL_018f:  ldarg.0 
	IL_0190:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0195:  ldarg.0 
	IL_0196:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_019b:  ldarg.0 
	IL_019c:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_01a1:  bge IL_028c

	IL_01a6:  ldarg.0 
	IL_01a7:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_01ac:  ldarg.0 
	IL_01ad:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_01b2:  ldelem.u1 
	IL_01b3:  ldc.i4.s 0x3e
	IL_01b5:  bne.un.s IL_01ed

	IL_01b7:  ldarg.0 
	IL_01b8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_01bd:  ldc.i4.1 
	IL_01be:  add 
	IL_01bf:  ldarg.0 
	IL_01c0:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_01c5:  bge.s IL_01ed

	IL_01c7:  ldarg.0 
	IL_01c8:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_01cd:  ldarg.0 
	IL_01ce:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_01d3:  ldc.i4.1 
	IL_01d4:  add 
	IL_01d5:  ldelem.u1 
	IL_01d6:  ldc.i4.s 0x3e
	IL_01d8:  bne.un.s IL_01ed

	IL_01da:  ldarg.0 
	IL_01db:  ldarg.0 
	IL_01dc:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_01e1:  ldc.i4.2 
	IL_01e2:  add 
	IL_01e3:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_01e8:  br IL_028c

	IL_01ed:  ldarg.0 
	IL_01ee:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	IL_01f3:  isinst SizeFitResizer.Pdf.PName
	IL_01f8:  stloc.s 8
	IL_01fa:  ldloc.s 8
	IL_01fc:  brfalse.s IL_018f

	IL_01fe:  ldarg.0 
	IL_01ff:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0204:  ldarg.0 
	IL_0205:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_020a:  ldarg.0 
	IL_020b:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0210:  bge.s IL_026e

	IL_0212:  ldarg.0 
	IL_0213:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0218:  ldarg.0 
	IL_0219:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_021e:  ldelem.u1 
	IL_021f:  ldc.i4.s 0x3e
	IL_0221:  bne.un.s IL_026e

	IL_0223:  ldarg.0 
	IL_0224:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0229:  ldc.i4.1 
	IL_022a:  add 
	IL_022b:  ldarg.0 
	IL_022c:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0231:  bge.s IL_026e

	IL_0233:  ldarg.0 
	IL_0234:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0239:  ldarg.0 
	IL_023a:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_023f:  ldc.i4.1 
	IL_0240:  add 
	IL_0241:  ldelem.u1 
	IL_0242:  ldc.i4.s 0x3e
	IL_0244:  bne.un.s IL_026e

	IL_0246:  ldloc.s 7
	IL_0248:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_024d:  ldloc.s 8
	IL_024f:  ldsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	IL_0254:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::'.ctor'(!0, !1)
	IL_0259:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::Add(!0)
	IL_025e:  ldarg.0 
	IL_025f:  ldarg.0 
	IL_0260:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0265:  ldc.i4.2 
	IL_0266:  add 
	IL_0267:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_026c:  br.s IL_028c

	IL_026e:  ldloc.s 7
	IL_0270:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0275:  ldloc.s 8
	IL_0277:  ldarg.0 
	IL_0278:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	IL_027d:  newobj instance void valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::'.ctor'(!0, !1)
	IL_0282:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::Add(!0)
	IL_0287:  br IL_018f

	IL_028c:  ldloc.s 7
	IL_028e:  ret 
	IL_028f:  ldarg.0 
	IL_0290:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0295:  stloc.s 6
	IL_0297:  br.s IL_02a7

	IL_0299:  ldarg.0 
	IL_029a:  ldarg.0 
	IL_029b:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02a0:  ldc.i4.1 
	IL_02a1:  add 
	IL_02a2:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02a7:  ldarg.0 
	IL_02a8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02ad:  ldarg.0 
	IL_02ae:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_02b3:  bge.s IL_02c6

	IL_02b5:  ldarg.0 
	IL_02b6:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_02bb:  ldarg.0 
	IL_02bc:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02c1:  ldelem.u1 
	IL_02c2:  ldc.i4.s 0x3e
	IL_02c4:  bne.un.s IL_0299

	IL_02c6:  ldarg.0 
	IL_02c7:  ldarg.0 
	IL_02c8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02cd:  ldc.i4.1 
	IL_02ce:  add 
	IL_02cf:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02d4:  ldarg.0 
	IL_02d5:  ldloc.s 6
	IL_02d7:  ldarg.0 
	IL_02d8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02dd:  ldarg.0 
	IL_02de:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_02e3:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_02e8:  call instance unsigned int8[] class SizeFitResizer.Pdf.Lexer::Slice(int32, int32)
	IL_02ed:  newobj instance void class SizeFitResizer.Pdf.PRaw::'.ctor'(unsigned int8[])
	IL_02f2:  ret 
	IL_02f3:  ldloc.0 
	IL_02f4:  ldc.i4.s 0x5b
	IL_02f6:  bne.un.s IL_0359

	IL_02f8:  ldarg.0 
	IL_02f9:  ldarg.0 
	IL_02fa:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_02ff:  ldc.i4.1 
	IL_0300:  add 
	IL_0301:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0306:  newobj instance void class SizeFitResizer.Pdf.PArr::'.ctor'()
	IL_030b:  stloc.s 9
	IL_030d:  ldarg.0 
	IL_030e:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0313:  ldarg.0 
	IL_0314:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0319:  ldarg.0 
	IL_031a:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_031f:  bge.s IL_0356

	IL_0321:  ldarg.0 
	IL_0322:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0327:  ldarg.0 
	IL_0328:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_032d:  ldelem.u1 
	IL_032e:  ldc.i4.s 0x5d
	IL_0330:  bne.un.s IL_0342

	IL_0332:  ldarg.0 
	IL_0333:  ldarg.0 
	IL_0334:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0339:  ldc.i4.1 
	IL_033a:  add 
	IL_033b:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0340:  br.s IL_0356

	IL_0342:  ldloc.s 9
	IL_0344:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0349:  ldarg.0 
	IL_034a:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	IL_034f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::Add(!0)
	IL_0354:  br.s IL_030d

	IL_0356:  ldloc.s 9
	IL_0358:  ret 
	IL_0359:  ldloc.0 
	IL_035a:  ldc.i4.s 0x30
	IL_035c:  blt.s IL_0363

	IL_035e:  ldloc.0 
	IL_035f:  ldc.i4.s 0x39
	IL_0361:  ble.s IL_0375

	IL_0363:  ldloc.0 
	IL_0364:  ldc.i4.s 0x2d
	IL_0366:  beq.s IL_0375

	IL_0368:  ldloc.0 
	IL_0369:  ldc.i4.s 0x2b
	IL_036b:  beq.s IL_0375

	IL_036d:  ldloc.0 
	IL_036e:  ldc.i4.s 0x2e
	IL_0370:  bne.un IL_0569

	IL_0375:  ldarg.0 
	IL_0376:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_037b:  stloc.s 10
	IL_037d:  ldarg.0 
	IL_037e:  ldarg.0 
	IL_037f:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0384:  ldc.i4.1 
	IL_0385:  add 
	IL_0386:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_038b:  br.s IL_039b

	IL_038d:  ldarg.0 
	IL_038e:  ldarg.0 
	IL_038f:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0394:  ldc.i4.1 
	IL_0395:  add 
	IL_0396:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_039b:  ldarg.0 
	IL_039c:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_03a1:  ldarg.0 
	IL_03a2:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_03a7:  bge.s IL_0412

	IL_03a9:  ldarg.0 
	IL_03aa:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_03af:  ldarg.0 
	IL_03b0:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_03b5:  ldelem.u1 
	IL_03b6:  ldc.i4.s 0x30
	IL_03b8:  blt.s IL_03cb

	IL_03ba:  ldarg.0 
	IL_03bb:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_03c0:  ldarg.0 
	IL_03c1:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_03c6:  ldelem.u1 
	IL_03c7:  ldc.i4.s 0x39
	IL_03c9:  ble.s IL_038d

	IL_03cb:  ldarg.0 
	IL_03cc:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_03d1:  ldarg.0 
	IL_03d2:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_03d7:  ldelem.u1 
	IL_03d8:  ldc.i4.s 0x2e
	IL_03da:  beq.s IL_038d

	IL_03dc:  ldarg.0 
	IL_03dd:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_03e2:  ldarg.0 
	IL_03e3:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_03e8:  ldelem.u1 
	IL_03e9:  ldc.i4.s 0x2d
	IL_03eb:  beq.s IL_038d

	IL_03ed:  ldarg.0 
	IL_03ee:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_03f3:  ldarg.0 
	IL_03f4:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_03f9:  ldelem.u1 
	IL_03fa:  ldc.i4.s 0x65
	IL_03fc:  beq.s IL_038d

	IL_03fe:  ldarg.0 
	IL_03ff:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0404:  ldarg.0 
	IL_0405:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_040a:  ldelem.u1 
	IL_040b:  ldc.i4.s 0x45
	IL_040d:  beq IL_038d

	IL_0412:  ldarg.0 
	IL_0413:  ldloc.s 10
	IL_0415:  ldarg.0 
	IL_0416:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_041b:  call instance unsigned int8[] class SizeFitResizer.Pdf.Lexer::Slice(int32, int32)
	IL_0420:  stloc.s 11
	IL_0422:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0427:  ldloc.s 11
	IL_0429:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[])
	IL_042e:  stloc.s 12
	IL_0430:  ldloc.s 12
	IL_0432:  ldc.i4 167
	IL_0437:  call class [mscorlib]System.Globalization.CultureInfo class [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
	IL_043c:  ldloca.s 13
	IL_043e:  call bool float64::TryParse(string, valuetype [mscorlib]System.Globalization.NumberStyles, class [mscorlib]System.IFormatProvider, [out] float64&)
	IL_0443:  pop 
	IL_0444:  ldloc.s 12
	IL_0446:  ldc.i4.s 0x2e
	IL_0448:  callvirt instance int32 string::IndexOf(char)
	IL_044d:  ldc.i4.0 
	IL_044e:  bge.s IL_046c

	IL_0450:  ldloc.s 12
	IL_0452:  ldc.i4.2 
	IL_0453:  newarr [mscorlib]System.Char
	IL_0458:  dup 
	IL_0459:  ldc.i4.0 
	IL_045a:  ldc.i4.s 0x65
	IL_045c:  stelem.i2 
	IL_045d:  dup 
	IL_045e:  ldc.i4.1 
	IL_045f:  ldc.i4.s 0x45
	IL_0461:  stelem.i2 
	IL_0462:  callvirt instance int32 string::IndexOfAny(char[])
	IL_0467:  ldc.i4.0 
	IL_0468:  clt 
	IL_046a:  br.s IL_046d

	IL_046c:  ldc.i4.0 
	IL_046d:  brfalse IL_055f

	IL_0472:  ldloc.s 13
	IL_0474:  ldc.r8 0.
	IL_047d:  blt.un IL_055f

	IL_0482:  ldarg.0 
	IL_0483:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0488:  stloc.s 14
	.try { // 0
	  IL_048a:  ldarg.0 
	  IL_048b:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	  IL_0490:  ldarg.0 
	  IL_0491:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_0496:  ldarg.0 
	  IL_0497:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	  IL_049c:  bge IL_0552

	  IL_04a1:  ldarg.0 
	  IL_04a2:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	  IL_04a7:  ldarg.0 
	  IL_04a8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_04ad:  ldelem.u1 
	  IL_04ae:  ldc.i4.s 0x30
	  IL_04b0:  blt IL_0552

	  IL_04b5:  ldarg.0 
	  IL_04b6:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	  IL_04bb:  ldarg.0 
	  IL_04bc:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_04c1:  ldelem.u1 
	  IL_04c2:  ldc.i4.s 0x39
	  IL_04c4:  bgt IL_0552

	  IL_04c9:  ldarg.0 
	  IL_04ca:  call instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	  IL_04cf:  stloc.s 15
	  IL_04d1:  ldarg.0 
	  IL_04d2:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	  IL_04d7:  ldarg.0 
	  IL_04d8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_04dd:  ldarg.0 
	  IL_04de:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	  IL_04e3:  bge.s IL_0552

	  IL_04e5:  ldarg.0 
	  IL_04e6:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	  IL_04eb:  ldarg.0 
	  IL_04ec:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_04f1:  ldelem.u1 
	  IL_04f2:  ldc.i4.s 0x52
	  IL_04f4:  bne.un.s IL_0552

	  IL_04f6:  ldarg.0 
	  IL_04f7:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_04fc:  ldc.i4.1 
	  IL_04fd:  add 
	  IL_04fe:  ldarg.0 
	  IL_04ff:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	  IL_0504:  bge.s IL_0532

	  IL_0506:  ldarg.0 
	  IL_0507:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	  IL_050c:  ldarg.0 
	  IL_050d:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_0512:  ldc.i4.1 
	  IL_0513:  add 
	  IL_0514:  ldelem.u1 
	  IL_0515:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	  IL_051a:  brtrue.s IL_0532

	  IL_051c:  ldarg.0 
	  IL_051d:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	  IL_0522:  ldarg.0 
	  IL_0523:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_0528:  ldc.i4.1 
	  IL_0529:  add 
	  IL_052a:  ldelem.u1 
	  IL_052b:  call bool class SizeFitResizer.Pdf.Lexer::IsDelim(unsigned int8)
	  IL_0530:  brfalse.s IL_0552

	  IL_0532:  ldarg.0 
	  IL_0533:  ldarg.0 
	  IL_0534:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_0539:  ldc.i4.1 
	  IL_053a:  add 
	  IL_053b:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	  IL_0540:  ldloc.s 13
	  IL_0542:  conv.i4 
	  IL_0543:  ldloc.s 15
	  IL_0545:  conv.i4 
	  IL_0546:  newobj instance void class SizeFitResizer.Pdf.PRef::'.ctor'(int32, int32)
	  IL_054b:  stloc.s 16
	  IL_054d:  leave IL_0665

	  IL_0552:  leave.s IL_0557

	} // end .try 0
	catch class [mscorlib]System.FormatException { // 0
	  IL_0554:  pop 
	  IL_0555:  leave.s IL_0557

	} // end handler 0
	IL_0557:  ldarg.0 
	IL_0558:  ldloc.s 14
	IL_055a:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_055f:  ldloc.s 13
	IL_0561:  ldloc.s 11
	IL_0563:  newobj instance void class SizeFitResizer.Pdf.PNum::'.ctor'(float64, unsigned int8[])
	IL_0568:  ret 
	IL_0569:  ldloc.0 
	IL_056a:  ldc.i4.s 0x29
	IL_056c:  beq.s IL_0582

	IL_056e:  ldloc.0 
	IL_056f:  ldc.i4.s 0x3e
	IL_0571:  beq.s IL_0582

	IL_0573:  ldloc.0 
	IL_0574:  ldc.i4.s 0x5d
	IL_0576:  beq.s IL_0582

	IL_0578:  ldloc.0 
	IL_0579:  ldc.i4.s 0x7d
	IL_057b:  beq.s IL_0582

	IL_057d:  ldloc.0 
	IL_057e:  ldc.i4.s 0x7b
	IL_0580:  bne.un.s IL_0596

	IL_0582:  ldarg.0 
	IL_0583:  ldarg.0 
	IL_0584:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0589:  ldc.i4.1 
	IL_058a:  add 
	IL_058b:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0590:  ldsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	IL_0595:  ret 
	IL_0596:  ldarg.0 
	IL_0597:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_059c:  stloc.s 17
	IL_059e:  br.s IL_05ae

	IL_05a0:  ldarg.0 
	IL_05a1:  ldarg.0 
	IL_05a2:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05a7:  ldc.i4.1 
	IL_05a8:  add 
	IL_05a9:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05ae:  ldarg.0 
	IL_05af:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05b4:  ldarg.0 
	IL_05b5:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_05ba:  bge.s IL_05e4

	IL_05bc:  ldarg.0 
	IL_05bd:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_05c2:  ldarg.0 
	IL_05c3:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05c8:  ldelem.u1 
	IL_05c9:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_05ce:  brtrue.s IL_05e4

	IL_05d0:  ldarg.0 
	IL_05d1:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_05d6:  ldarg.0 
	IL_05d7:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05dc:  ldelem.u1 
	IL_05dd:  call bool class SizeFitResizer.Pdf.Lexer::IsDelim(unsigned int8)
	IL_05e2:  brfalse.s IL_05a0

	IL_05e4:  ldarg.0 
	IL_05e5:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05ea:  ldloc.s 17
	IL_05ec:  bne.un.s IL_05fc

	IL_05ee:  ldarg.0 
	IL_05ef:  ldarg.0 
	IL_05f0:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05f5:  ldc.i4.1 
	IL_05f6:  add 
	IL_05f7:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_05fc:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0601:  ldarg.0 
	IL_0602:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0607:  ldloc.s 17
	IL_0609:  ldarg.0 
	IL_060a:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_060f:  ldloc.s 17
	IL_0611:  sub 
	IL_0612:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[], int32, int32)
	IL_0617:  stloc.s 18
	IL_0619:  ldloc.s 18
	IL_061b:  ldstr "null"
	IL_0620:  call bool string::op_Equality(string, string)
	IL_0625:  brfalse.s IL_062d

	IL_0627:  ldsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	IL_062c:  ret 
	IL_062d:  ldloc.s 18
	IL_062f:  ldstr "true"
	IL_0634:  call bool string::op_Equality(string, string)
	IL_0639:  brtrue.s IL_0649

	IL_063b:  ldloc.s 18
	IL_063d:  ldstr "false"
	IL_0642:  call bool string::op_Equality(string, string)
	IL_0647:  brfalse.s IL_065d

	IL_0649:  ldarg.0 
	IL_064a:  ldloc.s 17
	IL_064c:  ldarg.0 
	IL_064d:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0652:  call instance unsigned int8[] class SizeFitResizer.Pdf.Lexer::Slice(int32, int32)
	IL_0657:  newobj instance void class SizeFitResizer.Pdf.PRaw::'.ctor'(unsigned int8[])
	IL_065c:  ret 
	IL_065d:  ldloc.s 18
	IL_065f:  newobj instance void class SizeFitResizer.Pdf.PKeyword::'.ctor'(string)
	IL_0664:  ret 
	IL_0665:  ldloc.s 16
	IL_0667:  ret 
    } // end of method Lexer::ParseObj

    // method line 144
    .method public hidebysig 
           instance default string DecodeName (int32 s, int32 e)  cil managed 
    {
        // Method begins at RVA 0xb4c0
	// Code size 108 (0x6c)
	.maxstack 4
	.locals init (
		class [mscorlib]System.Text.StringBuilder	V_0,
		int32	V_1,
		int32	V_2)
	IL_0000:  newobj instance void class [mscorlib]System.Text.StringBuilder::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.1 
	IL_0007:  stloc.1 
	IL_0008:  br.s IL_0061

	IL_000a:  ldarg.0 
	IL_000b:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0010:  ldloc.1 
	IL_0011:  ldelem.u1 
	IL_0012:  ldc.i4.s 0x23
	IL_0014:  bne.un.s IL_004e

	IL_0016:  ldloc.1 
	IL_0017:  ldc.i4.2 
	IL_0018:  add 
	IL_0019:  ldarg.2 
	IL_001a:  bge.s IL_004e

	IL_001c:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0021:  ldarg.0 
	IL_0022:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0027:  ldloc.1 
	IL_0028:  ldc.i4.1 
	IL_0029:  add 
	IL_002a:  ldc.i4.2 
	IL_002b:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[], int32, int32)
	IL_0030:  ldc.i4 515
	IL_0035:  ldnull 
	IL_0036:  ldloca.s 2
	IL_0038:  call bool int32::TryParse(string, valuetype [mscorlib]System.Globalization.NumberStyles, class [mscorlib]System.IFormatProvider, [out] int32&)
	IL_003d:  brfalse.s IL_004e

	IL_003f:  ldloc.0 
	IL_0040:  ldloc.2 
	IL_0041:  conv.u2 
	IL_0042:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_0047:  pop 
	IL_0048:  ldloc.1 
	IL_0049:  ldc.i4.2 
	IL_004a:  add 
	IL_004b:  stloc.1 
	IL_004c:  br.s IL_005d

	IL_004e:  ldloc.0 
	IL_004f:  ldarg.0 
	IL_0050:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0055:  ldloc.1 
	IL_0056:  ldelem.u1 
	IL_0057:  callvirt instance class [mscorlib]System.Text.StringBuilder class [mscorlib]System.Text.StringBuilder::Append(char)
	IL_005c:  pop 
	IL_005d:  ldloc.1 
	IL_005e:  ldc.i4.1 
	IL_005f:  add 
	IL_0060:  stloc.1 
	IL_0061:  ldloc.1 
	IL_0062:  ldarg.2 
	IL_0063:  blt.s IL_000a

	IL_0065:  ldloc.0 
	IL_0066:  callvirt instance string object::ToString()
	IL_006b:  ret 
    } // end of method Lexer::DecodeName

    // method line 145
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PObj ParseIndirect ([out] int32& num, [out] int32& gen)  cil managed 
    {
        // Method begins at RVA 0xb538
	// Code size 469 (0x1d5)
	.maxstack 4
	.locals init (
		class SizeFitResizer.Pdf.PObj	V_0,
		class SizeFitResizer.Pdf.PDict	V_1,
		int32	V_2,
		int32	V_3,
		class SizeFitResizer.Pdf.PObj	V_4,
		class SizeFitResizer.Pdf.PNum	V_5,
		class SizeFitResizer.Pdf.PRef	V_6,
		valuetype [mscorlib]System.Nullable`1<int32>	V_7)
	IL_0000:  ldarg.1 
	IL_0001:  ldarg.0 
	IL_0002:  call instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_0007:  conv.i4 
	IL_0008:  stind.i4 
	IL_0009:  ldarg.2 
	IL_000a:  ldarg.0 
	IL_000b:  call instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_0010:  conv.i4 
	IL_0011:  stind.i4 
	IL_0012:  ldarg.0 
	IL_0013:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0018:  ldarg.0 
	IL_0019:  ldstr "obj"
	IL_001e:  call instance bool class SizeFitResizer.Pdf.Lexer::AtKeyword(string)
	IL_0023:  brtrue.s IL_0030

	IL_0025:  ldstr bytearray (
	6f 00 62 00 6a 00 20 00 c6 c5 4c c7 01 )         // o.b.j. ...L..
	
	IL_002a:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_002f:  throw 
	IL_0030:  ldarg.0 
	IL_0031:  ldarg.0 
	IL_0032:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0037:  ldc.i4.3 
	IL_0038:  add 
	IL_0039:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_003e:  ldarg.0 
	IL_003f:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	IL_0044:  stloc.0 
	IL_0045:  ldarg.0 
	IL_0046:  call instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_004b:  ldloc.0 
	IL_004c:  isinst SizeFitResizer.Pdf.PDict
	IL_0051:  stloc.1 
	IL_0052:  ldloc.1 
	IL_0053:  brfalse IL_01d3

	IL_0058:  ldarg.0 
	IL_0059:  ldstr "stream"
	IL_005e:  call instance bool class SizeFitResizer.Pdf.Lexer::AtKeyword(string)
	IL_0063:  brfalse IL_01d3

	IL_0068:  ldarg.0 
	IL_0069:  ldarg.0 
	IL_006a:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_006f:  ldc.i4.6 
	IL_0070:  add 
	IL_0071:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0076:  ldarg.0 
	IL_0077:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_007c:  ldarg.0 
	IL_007d:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0082:  bge.s IL_00a3

	IL_0084:  ldarg.0 
	IL_0085:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_008a:  ldarg.0 
	IL_008b:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0090:  ldelem.u1 
	IL_0091:  ldc.i4.s 0x0d
	IL_0093:  bne.un.s IL_00a3

	IL_0095:  ldarg.0 
	IL_0096:  ldarg.0 
	IL_0097:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_009c:  ldc.i4.1 
	IL_009d:  add 
	IL_009e:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00a3:  ldarg.0 
	IL_00a4:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00a9:  ldarg.0 
	IL_00aa:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_00af:  bge.s IL_00d0

	IL_00b1:  ldarg.0 
	IL_00b2:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_00b7:  ldarg.0 
	IL_00b8:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00bd:  ldelem.u1 
	IL_00be:  ldc.i4.s 0x0a
	IL_00c0:  bne.un.s IL_00d0

	IL_00c2:  ldarg.0 
	IL_00c3:  ldarg.0 
	IL_00c4:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00c9:  ldc.i4.1 
	IL_00ca:  add 
	IL_00cb:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00d0:  ldarg.0 
	IL_00d1:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00d6:  stloc.2 
	IL_00d7:  ldc.i4.m1 
	IL_00d8:  stloc.3 
	IL_00d9:  ldloc.1 
	IL_00da:  ldstr "Length"
	IL_00df:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_00e4:  stloc.s 4
	IL_00e6:  ldloc.s 4
	IL_00e8:  isinst SizeFitResizer.Pdf.PNum
	IL_00ed:  stloc.s 5
	IL_00ef:  ldloc.s 5
	IL_00f1:  brfalse.s IL_00fe

	IL_00f3:  ldloc.s 5
	IL_00f5:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_00fa:  conv.i4 
	IL_00fb:  stloc.3 
	IL_00fc:  br.s IL_0136

	IL_00fe:  ldloc.s 4
	IL_0100:  isinst SizeFitResizer.Pdf.PRef
	IL_0105:  stloc.s 6
	IL_0107:  ldloc.s 6
	IL_0109:  brfalse.s IL_0136

	IL_010b:  ldarg.0 
	IL_010c:  ldfld class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PRef,valuetype [mscorlib]System.Nullable`1<int32>> SizeFitResizer.Pdf.Lexer::ResolveLength
	IL_0111:  brfalse.s IL_0136

	IL_0113:  ldarg.0 
	IL_0114:  ldfld class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PRef,valuetype [mscorlib]System.Nullable`1<int32>> SizeFitResizer.Pdf.Lexer::ResolveLength
	IL_0119:  ldloc.s 6
	IL_011b:  callvirt instance !1 class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PRef, valuetype [mscorlib]System.Nullable`1<int32>>::Invoke(!0)
	IL_0120:  stloc.s 7
	IL_0122:  ldloca.s 7
	IL_0124:  call instance bool valuetype [mscorlib]System.Nullable`1<int32>::get_HasValue()
	IL_0129:  brtrue.s IL_012e

	IL_012b:  ldc.i4.m1 
	IL_012c:  br.s IL_0135

	IL_012e:  ldloca.s 7
	IL_0130:  call instance !0 valuetype [mscorlib]System.Nullable`1<int32>::GetValueOrDefault()
	IL_0135:  stloc.3 
	IL_0136:  ldloc.3 
	IL_0137:  ldc.i4.0 
	IL_0138:  blt.s IL_0150

	IL_013a:  ldloc.2 
	IL_013b:  ldloc.3 
	IL_013c:  add 
	IL_013d:  ldarg.0 
	IL_013e:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0143:  bgt.s IL_0150

	IL_0145:  ldarg.0 
	IL_0146:  ldloc.2 
	IL_0147:  ldloc.3 
	IL_0148:  add 
	IL_0149:  call instance bool class SizeFitResizer.Pdf.Lexer::EndstreamNear(int32)
	IL_014e:  brtrue.s IL_01a3

	IL_0150:  ldarg.0 
	IL_0151:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0156:  ldstr "endstream"
	IL_015b:  ldloc.2 
	IL_015c:  ldarg.0 
	IL_015d:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0162:  call int32 class SizeFitResizer.Pdf.Lexer::IndexOf(unsigned int8[], string, int32, int32)
	IL_0167:  dup 
	IL_0168:  ldc.i4.0 
	IL_0169:  bge.s IL_0176

	IL_016b:  ldstr bytearray (
	65 00 6e 00 64 00 73 00 74 00 72 00 65 00 61 00  // e.n.d.s.t.r.e.a.
	6d 00 20 00 c6 c5 4c c7 01 )                     // m. ...L..
	
	IL_0170:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_0175:  throw 
	IL_0176:  ldloc.2 
	IL_0177:  sub 
	IL_0178:  stloc.3 
	IL_0179:  br.s IL_017f

	IL_017b:  ldloc.3 
	IL_017c:  ldc.i4.1 
	IL_017d:  sub 
	IL_017e:  stloc.3 
	IL_017f:  ldloc.3 
	IL_0180:  ldc.i4.0 
	IL_0181:  ble.s IL_01a3

	IL_0183:  ldarg.0 
	IL_0184:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0189:  ldloc.2 
	IL_018a:  ldloc.3 
	IL_018b:  add 
	IL_018c:  ldc.i4.1 
	IL_018d:  sub 
	IL_018e:  ldelem.u1 
	IL_018f:  ldc.i4.s 0x0a
	IL_0191:  beq.s IL_017b

	IL_0193:  ldarg.0 
	IL_0194:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0199:  ldloc.2 
	IL_019a:  ldloc.3 
	IL_019b:  add 
	IL_019c:  ldc.i4.1 
	IL_019d:  sub 
	IL_019e:  ldelem.u1 
	IL_019f:  ldc.i4.s 0x0d
	IL_01a1:  beq.s IL_017b

	IL_01a3:  ldarg.0 
	IL_01a4:  ldloc.2 
	IL_01a5:  ldloc.3 
	IL_01a6:  add 
	IL_01a7:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_01ac:  newobj instance void class SizeFitResizer.Pdf.PStream::'.ctor'()
	IL_01b1:  dup 
	IL_01b2:  ldloc.1 
	IL_01b3:  stfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_01b8:  dup 
	IL_01b9:  ldarg.0 
	IL_01ba:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_01bf:  stfld unsigned int8[] SizeFitResizer.Pdf.PStream::Src
	IL_01c4:  dup 
	IL_01c5:  ldloc.2 
	IL_01c6:  stfld int32 SizeFitResizer.Pdf.PStream::Off
	IL_01cb:  dup 
	IL_01cc:  ldloc.3 
	IL_01cd:  stfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_01d2:  ret 
	IL_01d3:  ldloc.0 
	IL_01d4:  ret 
    } // end of method Lexer::ParseIndirect

    // method line 146
    .method public hidebysig 
           instance default bool EndstreamNear (int32 pos)  cil managed 
    {
        // Method begins at RVA 0xb71c
	// Code size 108 (0x6c)
	.maxstack 3
	.locals init (
		int32	V_0,
		int32	V_1)
	IL_0000:  ldarg.1 
	IL_0001:  stloc.0 
	IL_0002:  br.s IL_0008

	IL_0004:  ldloc.0 
	IL_0005:  ldc.i4.1 
	IL_0006:  add 
	IL_0007:  stloc.0 
	IL_0008:  ldloc.0 
	IL_0009:  ldarg.0 
	IL_000a:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_000f:  bge.s IL_0026

	IL_0011:  ldloc.0 
	IL_0012:  ldarg.1 
	IL_0013:  ldc.i4.4 
	IL_0014:  add 
	IL_0015:  bge.s IL_0026

	IL_0017:  ldarg.0 
	IL_0018:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_001d:  ldloc.0 
	IL_001e:  ldelem.u1 
	IL_001f:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_0024:  brtrue.s IL_0004

	IL_0026:  ldloc.0 
	IL_0027:  ldstr "endstream"
	IL_002c:  call instance int32 string::get_Length()
	IL_0031:  add 
	IL_0032:  ldarg.0 
	IL_0033:  ldfld int32 SizeFitResizer.Pdf.Lexer::end
	IL_0038:  ble.s IL_003c

	IL_003a:  ldc.i4.0 
	IL_003b:  ret 
	IL_003c:  ldc.i4.0 
	IL_003d:  stloc.1 
	IL_003e:  br.s IL_005d

	IL_0040:  ldarg.0 
	IL_0041:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_0046:  ldloc.0 
	IL_0047:  ldloc.1 
	IL_0048:  add 
	IL_0049:  ldelem.u1 
	IL_004a:  ldstr "endstream"
	IL_004f:  ldloc.1 
	IL_0050:  call instance char string::get_Chars(int32)
	IL_0055:  beq.s IL_0059

	IL_0057:  ldc.i4.0 
	IL_0058:  ret 
	IL_0059:  ldloc.1 
	IL_005a:  ldc.i4.1 
	IL_005b:  add 
	IL_005c:  stloc.1 
	IL_005d:  ldloc.1 
	IL_005e:  ldstr "endstream"
	IL_0063:  call instance int32 string::get_Length()
	IL_0068:  blt.s IL_0040

	IL_006a:  ldc.i4.1 
	IL_006b:  ret 
    } // end of method Lexer::EndstreamNear

    // method line 147
    .method public static hidebysig 
           default int32 IndexOf (unsigned int8[] b, string s, int32 from, int32 'to')  cil managed 
    {
        // Method begins at RVA 0xb794
	// Code size 78 (0x4e)
	.maxstack 3
	.locals init (
		unsigned int8	V_0,
		int32	V_1,
		int32	V_2)
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.0 
	IL_0002:  callvirt instance char string::get_Chars(int32)
	IL_0007:  conv.u1 
	IL_0008:  stloc.0 
	IL_0009:  ldarg.2 
	IL_000a:  stloc.1 
	IL_000b:  br.s IL_0041

	IL_000d:  ldarg.0 
	IL_000e:  ldloc.1 
	IL_000f:  ldelem.u1 
	IL_0010:  ldloc.0 
	IL_0011:  bne.un.s IL_003d

	IL_0013:  ldc.i4.1 
	IL_0014:  stloc.2 
	IL_0015:  br.s IL_001b

	IL_0017:  ldloc.2 
	IL_0018:  ldc.i4.1 
	IL_0019:  add 
	IL_001a:  stloc.2 
	IL_001b:  ldloc.2 
	IL_001c:  ldarg.1 
	IL_001d:  callvirt instance int32 string::get_Length()
	IL_0022:  bge.s IL_0032

	IL_0024:  ldarg.0 
	IL_0025:  ldloc.1 
	IL_0026:  ldloc.2 
	IL_0027:  add 
	IL_0028:  ldelem.u1 
	IL_0029:  ldarg.1 
	IL_002a:  ldloc.2 
	IL_002b:  callvirt instance char string::get_Chars(int32)
	IL_0030:  beq.s IL_0017

	IL_0032:  ldloc.2 
	IL_0033:  ldarg.1 
	IL_0034:  callvirt instance int32 string::get_Length()
	IL_0039:  bne.un.s IL_003d

	IL_003b:  ldloc.1 
	IL_003c:  ret 
	IL_003d:  ldloc.1 
	IL_003e:  ldc.i4.1 
	IL_003f:  add 
	IL_0040:  stloc.1 
	IL_0041:  ldloc.1 
	IL_0042:  ldarg.3 
	IL_0043:  ldarg.1 
	IL_0044:  callvirt instance int32 string::get_Length()
	IL_0049:  sub 
	IL_004a:  ble.s IL_000d

	IL_004c:  ldc.i4.m1 
	IL_004d:  ret 
    } // end of method Lexer::IndexOf

    // method line 148
    .method public static hidebysig 
           default int32 LastIndexOf (unsigned int8[] b, string s, int32 from)  cil managed 
    {
        // Method begins at RVA 0xb7f0
	// Code size 71 (0x47)
	.maxstack 3
	.locals init (
		int32	V_0,
		int32	V_1)
	IL_0000:  ldarg.2 
	IL_0001:  ldarg.0 
	IL_0002:  ldlen 
	IL_0003:  conv.i4 
	IL_0004:  ldarg.1 
	IL_0005:  callvirt instance int32 string::get_Length()
	IL_000a:  sub 
	IL_000b:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0010:  stloc.0 
	IL_0011:  br.s IL_0041

	IL_0013:  ldc.i4.0 
	IL_0014:  stloc.1 
	IL_0015:  br.s IL_001b

	IL_0017:  ldloc.1 
	IL_0018:  ldc.i4.1 
	IL_0019:  add 
	IL_001a:  stloc.1 
	IL_001b:  ldloc.1 
	IL_001c:  ldarg.1 
	IL_001d:  callvirt instance int32 string::get_Length()
	IL_0022:  bge.s IL_0032

	IL_0024:  ldarg.0 
	IL_0025:  ldloc.0 
	IL_0026:  ldloc.1 
	IL_0027:  add 
	IL_0028:  ldelem.u1 
	IL_0029:  ldarg.1 
	IL_002a:  ldloc.1 
	IL_002b:  callvirt instance char string::get_Chars(int32)
	IL_0030:  beq.s IL_0017

	IL_0032:  ldloc.1 
	IL_0033:  ldarg.1 
	IL_0034:  callvirt instance int32 string::get_Length()
	IL_0039:  bne.un.s IL_003d

	IL_003b:  ldloc.0 
	IL_003c:  ret 
	IL_003d:  ldloc.0 
	IL_003e:  ldc.i4.1 
	IL_003f:  sub 
	IL_0040:  stloc.0 
	IL_0041:  ldloc.0 
	IL_0042:  ldc.i4.0 
	IL_0043:  bge.s IL_0013

	IL_0045:  ldc.i4.m1 
	IL_0046:  ret 
    } // end of method Lexer::LastIndexOf

  } // end of class SizeFitResizer.Pdf.Lexer
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PdfDoc
  	extends [mscorlib]System.Object
  {
    .field  public initonly  unsigned int8[] Data
    .field  public  class SizeFitResizer.Pdf.PDict Trailer
    .field  public  string Version
    .field  public initonly  class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> xref
    .field  public initonly  class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.Pdf.PObj> cache
    .field  public initonly  class [mscorlib]System.Collections.Generic.Dictionary`2<int32,unsigned int8[]> objStmData
    .field  public initonly  object gate

    // method line 149
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (unsigned int8[] data)  cil managed 
    {
        // Method begins at RVA 0xb844
	// Code size 237 (0xed)
	.maxstack 5
	.locals init (
		int32	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldstr "1.4"
	IL_0006:  stfld string SizeFitResizer.Pdf.PdfDoc::Version
	IL_000b:  ldarg.0 
	IL_000c:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::'.ctor'()
	IL_0011:  stfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_0016:  ldarg.0 
	IL_0017:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.Pdf.PObj>::'.ctor'()
	IL_001c:  stfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PdfDoc::cache
	IL_0021:  ldarg.0 
	IL_0022:  newobj instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, unsigned int8[]>::'.ctor'()
	IL_0027:  stfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,unsigned int8[]> SizeFitResizer.Pdf.PdfDoc::objStmData
	IL_002c:  ldarg.0 
	IL_002d:  newobj instance void object::'.ctor'()
	IL_0032:  stfld object SizeFitResizer.Pdf.PdfDoc::gate
	IL_0037:  ldarg.0 
	IL_0038:  call instance void object::'.ctor'()
	IL_003d:  ldarg.0 
	IL_003e:  ldarg.1 
	IL_003f:  stfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0044:  ldarg.1 
	IL_0045:  ldstr "%PDF-"
	IL_004a:  ldc.i4.0 
	IL_004b:  ldarg.1 
	IL_004c:  ldlen 
	IL_004d:  conv.i4 
	IL_004e:  ldc.i4 1024
	IL_0053:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0058:  call int32 class SizeFitResizer.Pdf.Lexer::IndexOf(unsigned int8[], string, int32, int32)
	IL_005d:  stloc.0 
	IL_005e:  ldloc.0 
	IL_005f:  ldc.i4.0 
	IL_0060:  bge.s IL_006d

	IL_0062:  ldstr bytearray (
	50 00 44 00 46 00 20 00 0c d3 7c c7 74 c7 20 00  // P.D.F. ...|.t. .
	44 c5 d9 b2 c8 b2 e4 b2 01 )                     // D........
	
	IL_0067:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_006c:  throw 
	IL_006d:  ldarg.0 
	IL_006e:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0073:  ldarg.1 
	IL_0074:  ldloc.0 
	IL_0075:  ldc.i4.5 
	IL_0076:  add 
	IL_0077:  ldc.i4.3 
	IL_0078:  callvirt instance string class [mscorlib]System.Text.Encoding::GetString(unsigned int8[], int32, int32)
	IL_007d:  stfld string SizeFitResizer.Pdf.PdfDoc::Version
	.try { // 0
	  IL_0082:  ldarg.0 
	  IL_0083:  call instance void class SizeFitResizer.Pdf.PdfDoc::ReadXrefChain()
	  IL_0088:  leave.s IL_009f

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_008a:  pop 
	  IL_008b:  ldarg.0 
	  IL_008c:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	  IL_0091:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::Clear()
	  IL_0096:  ldarg.0 
	  IL_0097:  ldnull 
	  IL_0098:  stfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	  IL_009d:  leave.s IL_009f

	} // end handler 0
	IL_009f:  ldarg.0 
	IL_00a0:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_00a5:  brfalse.s IL_00c1

	IL_00a7:  ldarg.0 
	IL_00a8:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_00ad:  ldstr "Root"
	IL_00b2:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_00b7:  brfalse.s IL_00c1

	IL_00b9:  ldarg.0 
	IL_00ba:  call instance bool class SizeFitResizer.Pdf.PdfDoc::RootLoads()
	IL_00bf:  brtrue.s IL_00c7

	IL_00c1:  ldarg.0 
	IL_00c2:  call instance void class SizeFitResizer.Pdf.PdfDoc::Reconstruct()
	IL_00c7:  ldarg.0 
	IL_00c8:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_00cd:  brfalse.s IL_00e1

	IL_00cf:  ldarg.0 
	IL_00d0:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_00d5:  ldstr "Root"
	IL_00da:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_00df:  brtrue.s IL_00ec

	IL_00e1:  ldstr bytearray (
	50 00 44 00 46 00 20 00 6c ad 70 c8 7c b9 20 00  // P.D.F. .l.p.|. .
	7d c7 44 c7 20 00 18 c2 20 00 c6 c5 b5 c2 c8 b2  // }.D. ... .......
	e4 b2 01 )                                       // ...
	
	IL_00e6:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_00eb:  throw 
	IL_00ec:  ret 
    } // end of method PdfDoc::.ctor

    // method line 150
    .method public hidebysig 
           instance default bool RootLoads ()  cil managed 
    {
        // Method begins at RVA 0xb950
	// Code size 40 (0x28)
	.maxstack 3
	.locals init (
		bool	V_0)
	.try { // 0
	  IL_0000:  ldarg.0 
	  IL_0001:  ldarg.0 
	  IL_0002:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	  IL_0007:  ldstr "Root"
	  IL_000c:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	  IL_0011:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	  IL_0016:  isinst SizeFitResizer.Pdf.PDict
	  IL_001b:  ldnull 
	  IL_001c:  cgt.un 
	  IL_001e:  stloc.0 
	  IL_001f:  leave.s IL_0026

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_0021:  pop 
	  IL_0022:  ldc.i4.0 
	  IL_0023:  stloc.0 
	  IL_0024:  leave.s IL_0026

	} // end handler 0
	IL_0026:  ldloc.0 
	IL_0027:  ret 
    } // end of method PdfDoc::RootLoads

    // method line 151
    .method public hidebysig specialname 
           instance default class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> get_ObjectNumbers ()  cil managed 
    {
        // Method begins at RVA 0xb994
	// Code size 88 (0x58)
	.maxstack 2
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_0,
		valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>	V_1,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>	V_2)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_000c:  callvirt instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::GetEnumerator()
	IL_0011:  stloc.1 
	.try { // 0
	  IL_0012:  br.s IL_0037

	  IL_0014:  ldloca.s 1
	  IL_0016:  call instance valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<!0,!1> valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::get_Current()
	  IL_001b:  stloc.2 
	  IL_001c:  ldloca.s 2
	  IL_001e:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::get_Value()
	  IL_0023:  ldfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	  IL_0028:  brfalse.s IL_0037

	  IL_002a:  ldloc.0 
	  IL_002b:  ldloca.s 2
	  IL_002d:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::get_Key()
	  IL_0032:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	  IL_0037:  ldloca.s 1
	  IL_0039:  call instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::MoveNext()
	  IL_003e:  brtrue.s IL_0014

	  IL_0040:  leave.s IL_0050

	} // end .try 0
	finally  { // 0
	  IL_0042:  ldloca.s 1
	  IL_0044:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry>
	  IL_004a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_004f:  endfinally 
	} // end handler 0
	IL_0050:  ldloc.0 
	IL_0051:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Sort()
	IL_0056:  ldloc.0 
	IL_0057:  ret 
    } // end of method PdfDoc::get_ObjectNumbers

    // method line 152
    .method public hidebysig 
           instance default int32 GenOf (int32 num)  cil managed 
    {
        // Method begins at RVA 0xba08
	// Code size 34 (0x22)
	.maxstack 3
	.locals init (
		valuetype SizeFitResizer.Pdf.PdfDoc/Entry	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_0006:  ldarg.1 
	IL_0007:  ldloca.s 0
	IL_0009:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::TryGetValue(!0, [out] !1&)
	IL_000e:  brfalse.s IL_0019

	IL_0010:  ldloc.0 
	IL_0011:  ldfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	IL_0016:  ldc.i4.1 
	IL_0017:  beq.s IL_001b

	IL_0019:  ldc.i4.0 
	IL_001a:  ret 
	IL_001b:  ldloc.0 
	IL_001c:  ldfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Gen
	IL_0021:  ret 
    } // end of method PdfDoc::GenOf

    // method line 153
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.Lexer NewLexer (int32 pos)  cil managed 
    {
        // Method begins at RVA 0xba36
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0006:  ldarg.1 
	IL_0007:  ldc.i4.m1 
	IL_0008:  newobj instance void class SizeFitResizer.Pdf.Lexer::'.ctor'(unsigned int8[], int32, int32)
	IL_000d:  dup 
	IL_000e:  ldarg.0 
	IL_000f:  ldftn instance valuetype [mscorlib]System.Nullable`1<int32> class SizeFitResizer.Pdf.PdfDoc::'<NewLexer>b__13_0'(class SizeFitResizer.Pdf.PRef)
	IL_0015:  newobj instance void class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PRef, valuetype [mscorlib]System.Nullable`1<int32>>::'.ctor'(object, native int)
	IL_001a:  stfld class [mscorlib]System.Func`2<class SizeFitResizer.Pdf.PRef,valuetype [mscorlib]System.Nullable`1<int32>> SizeFitResizer.Pdf.Lexer::ResolveLength
	IL_001f:  ret 
    } // end of method PdfDoc::NewLexer

    // method line 154
    .method public hidebysig 
           instance default void ReadXrefChain ()  cil managed 
    {
        // Method begins at RVA 0xba58
	// Code size 509 (0x1fd)
	.maxstack 4
	.locals init (
		int32	V_0,
		class SizeFitResizer.Pdf.Lexer	V_1,
		int64	V_2,
		class [System.Core]System.Collections.Generic.HashSet`1<int64>	V_3,
		class SizeFitResizer.Pdf.PDict	V_4,
		class SizeFitResizer.Pdf.PNum	V_5,
		class SizeFitResizer.Pdf.PNum	V_6,
		int64	V_7,
		int64	V_8,
		int64	V_9,
		int64	V_10,
		int32	V_11,
		unsigned int8	V_12,
		int32	V_13,
		int32	V_14,
		valuetype SizeFitResizer.Pdf.PdfDoc/Entry	V_15)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0006:  ldstr "startxref"
	IL_000b:  ldarg.0 
	IL_000c:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0011:  ldlen 
	IL_0012:  conv.i4 
	IL_0013:  ldc.i4.s 0x09
	IL_0015:  sub 
	IL_0016:  call int32 class SizeFitResizer.Pdf.Lexer::LastIndexOf(unsigned int8[], string, int32)
	IL_001b:  stloc.0 
	IL_001c:  ldloc.0 
	IL_001d:  ldc.i4.0 
	IL_001e:  bge.s IL_002b

	IL_0020:  ldstr bytearray (
	73 00 74 00 61 00 72 00 74 00 78 00 72 00 65 00  // s.t.a.r.t.x.r.e.
	66 00 20 00 c6 c5 4c c7 01 )                     // f. ...L..
	
	IL_0025:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_002a:  throw 
	IL_002b:  ldarg.0 
	IL_002c:  ldloc.0 
	IL_002d:  ldc.i4.s 0x09
	IL_002f:  add 
	IL_0030:  call instance class SizeFitResizer.Pdf.Lexer class SizeFitResizer.Pdf.PdfDoc::NewLexer(int32)
	IL_0035:  stloc.1 
	IL_0036:  ldloc.1 
	IL_0037:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_003c:  stloc.2 
	IL_003d:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<int64>::'.ctor'()
	IL_0042:  stloc.3 
	IL_0043:  br IL_01df

	IL_0048:  ldarg.0 
	IL_0049:  ldloc.2 
	IL_004a:  conv.i4 
	IL_004b:  call instance class SizeFitResizer.Pdf.Lexer class SizeFitResizer.Pdf.PdfDoc::NewLexer(int32)
	IL_0050:  stloc.1 
	IL_0051:  ldloc.1 
	IL_0052:  callvirt instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_0057:  ldloc.1 
	IL_0058:  ldstr "xref"
	IL_005d:  callvirt instance bool class SizeFitResizer.Pdf.Lexer::AtKeyword(string)
	IL_0062:  brfalse IL_01a9

	IL_0067:  ldloc.1 
	IL_0068:  dup 
	IL_0069:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_006e:  ldc.i4.4 
	IL_006f:  add 
	IL_0070:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0075:  ldloc.1 
	IL_0076:  callvirt instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_007b:  ldloc.1 
	IL_007c:  ldstr "trailer"
	IL_0081:  callvirt instance bool class SizeFitResizer.Pdf.Lexer::AtKeyword(string)
	IL_0086:  brfalse.s IL_009b

	IL_0088:  ldloc.1 
	IL_0089:  dup 
	IL_008a:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_008f:  ldc.i4.7 
	IL_0090:  add 
	IL_0091:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_0096:  br IL_0165

	IL_009b:  ldloc.1 
	IL_009c:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_00a1:  stloc.s 7
	IL_00a3:  ldloc.1 
	IL_00a4:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_00a9:  stloc.s 8
	IL_00ab:  ldc.i4.0 
	IL_00ac:  conv.i8 
	IL_00ad:  stloc.s 9
	IL_00af:  br IL_0157

	IL_00b4:  ldloc.1 
	IL_00b5:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_00ba:  stloc.s 10
	IL_00bc:  ldloc.1 
	IL_00bd:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_00c2:  conv.i4 
	IL_00c3:  stloc.s 11
	IL_00c5:  ldloc.1 
	IL_00c6:  callvirt instance void class SizeFitResizer.Pdf.Lexer::SkipWs()
	IL_00cb:  ldloc.1 
	IL_00cc:  ldfld unsigned int8[] SizeFitResizer.Pdf.Lexer::B
	IL_00d1:  ldloc.1 
	IL_00d2:  dup 
	IL_00d3:  ldfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00d8:  stloc.s 14
	IL_00da:  ldloc.s 14
	IL_00dc:  ldc.i4.1 
	IL_00dd:  add 
	IL_00de:  stfld int32 SizeFitResizer.Pdf.Lexer::P
	IL_00e3:  ldloc.s 14
	IL_00e5:  ldelem.u1 
	IL_00e6:  stloc.s 12
	IL_00e8:  ldloc.s 7
	IL_00ea:  ldloc.s 9
	IL_00ec:  add 
	IL_00ed:  conv.i4 
	IL_00ee:  stloc.s 13
	IL_00f0:  ldarg.0 
	IL_00f1:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_00f6:  ldloc.s 13
	IL_00f8:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::ContainsKey(!0)
	IL_00fd:  brtrue.s IL_0150

	IL_00ff:  ldarg.0 
	IL_0100:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_0105:  ldloc.s 13
	IL_0107:  ldloc.s 12
	IL_0109:  ldc.i4.s 0x6e
	IL_010b:  bne.un.s IL_0113

	IL_010d:  ldloc.s 10
	IL_010f:  ldc.i4.0 
	IL_0110:  conv.i8 
	IL_0111:  bgt.s IL_0127

	IL_0113:  ldloca.s 15
	IL_0115:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	IL_011b:  ldloca.s 15
	IL_011d:  ldc.i4.0 
	IL_011e:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	IL_0123:  ldloc.s 15
	IL_0125:  br.s IL_014b

	IL_0127:  ldloca.s 15
	IL_0129:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	IL_012f:  ldloca.s 15
	IL_0131:  ldc.i4.1 
	IL_0132:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	IL_0137:  ldloca.s 15
	IL_0139:  ldloc.s 10
	IL_013b:  stfld int64 SizeFitResizer.Pdf.PdfDoc/Entry::Off
	IL_0140:  ldloca.s 15
	IL_0142:  ldloc.s 11
	IL_0144:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Gen
	IL_0149:  ldloc.s 15
	IL_014b:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::set_Item(!0, !1)
	IL_0150:  ldloc.s 9
	IL_0152:  ldc.i4.1 
	IL_0153:  conv.i8 
	IL_0154:  add 
	IL_0155:  stloc.s 9
	IL_0157:  ldloc.s 9
	IL_0159:  ldloc.s 8
	IL_015b:  blt IL_00b4

	IL_0160:  br IL_0075

	IL_0165:  ldloc.1 
	IL_0166:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	IL_016b:  isinst SizeFitResizer.Pdf.PDict
	IL_0170:  stloc.s 4
	IL_0172:  ldloc.s 4
	IL_0174:  brtrue.s IL_0181

	IL_0176:  ldstr bytearray (
	74 00 72 00 61 00 69 00 6c 00 65 00 72 00 20 00  // t.r.a.i.l.e.r. .
	90 c1 c1 c0 01 )                                 // .....
	
	IL_017b:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_0180:  throw 
	IL_0181:  ldloc.s 4
	IL_0183:  ldstr "XRefStm"
	IL_0188:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_018d:  isinst SizeFitResizer.Pdf.PNum
	IL_0192:  stloc.s 6
	IL_0194:  ldloc.s 6
	IL_0196:  brfalse.s IL_01b3

	IL_0198:  ldarg.0 
	IL_0199:  ldloc.s 6
	IL_019b:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_01a0:  conv.i4 
	IL_01a1:  call instance class SizeFitResizer.Pdf.PDict class SizeFitResizer.Pdf.PdfDoc::ReadXrefStream(int32)
	IL_01a6:  pop 
	IL_01a7:  br.s IL_01b3

	IL_01a9:  ldarg.0 
	IL_01aa:  ldloc.2 
	IL_01ab:  conv.i4 
	IL_01ac:  call instance class SizeFitResizer.Pdf.PDict class SizeFitResizer.Pdf.PdfDoc::ReadXrefStream(int32)
	IL_01b1:  stloc.s 4
	IL_01b3:  ldarg.0 
	IL_01b4:  ldloc.s 4
	IL_01b6:  call instance void class SizeFitResizer.Pdf.PdfDoc::MergeTrailer(class SizeFitResizer.Pdf.PDict)
	IL_01bb:  ldloc.s 4
	IL_01bd:  ldstr "Prev"
	IL_01c2:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_01c7:  isinst SizeFitResizer.Pdf.PNum
	IL_01cc:  stloc.s 5
	IL_01ce:  ldloc.s 5
	IL_01d0:  brtrue.s IL_01d6

	IL_01d2:  ldc.i4.0 
	IL_01d3:  conv.i8 
	IL_01d4:  br.s IL_01de

	IL_01d6:  ldloc.s 5
	IL_01d8:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_01dd:  conv.i8 
	IL_01de:  stloc.2 
	IL_01df:  ldloc.2 
	IL_01e0:  ldc.i4.0 
	IL_01e1:  conv.i8 
	IL_01e2:  ble.s IL_01fc

	IL_01e4:  ldloc.2 
	IL_01e5:  ldarg.0 
	IL_01e6:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_01eb:  ldlen 
	IL_01ec:  conv.i4 
	IL_01ed:  conv.i8 
	IL_01ee:  bge.s IL_01fc

	IL_01f0:  ldloc.3 
	IL_01f1:  ldloc.2 
	IL_01f2:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<int64>::Add(!0)
	IL_01f7:  brtrue IL_0048

	IL_01fc:  ret 
    } // end of method PdfDoc::ReadXrefChain

    // method line 155
    .method public hidebysig 
           instance default void MergeTrailer (class SizeFitResizer.Pdf.PDict tr)  cil managed 
    {
        // Method begins at RVA 0xbc64
	// Code size 116 (0x74)
	.maxstack 4
	.locals init (
		string[]	V_0,
		int32	V_1,
		string	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_0006:  brtrue.s IL_0010

	IL_0008:  ldarg.0 
	IL_0009:  ldarg.1 
	IL_000a:  stfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_000f:  ret 
	IL_0010:  ldc.i4.4 
	IL_0011:  newarr [mscorlib]System.String
	IL_0016:  dup 
	IL_0017:  ldc.i4.0 
	IL_0018:  ldstr "Root"
	IL_001d:  stelem.ref 
	IL_001e:  dup 
	IL_001f:  ldc.i4.1 
	IL_0020:  ldstr "Info"
	IL_0025:  stelem.ref 
	IL_0026:  dup 
	IL_0027:  ldc.i4.2 
	IL_0028:  ldstr "ID"
	IL_002d:  stelem.ref 
	IL_002e:  dup 
	IL_002f:  ldc.i4.3 
	IL_0030:  ldstr "Encrypt"
	IL_0035:  stelem.ref 
	IL_0036:  stloc.0 
	IL_0037:  ldc.i4.0 
	IL_0038:  stloc.1 
	IL_0039:  br.s IL_006d

	IL_003b:  ldloc.0 
	IL_003c:  ldloc.1 
	IL_003d:  ldelem.ref 
	IL_003e:  stloc.2 
	IL_003f:  ldarg.0 
	IL_0040:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_0045:  ldloc.2 
	IL_0046:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_004b:  brtrue.s IL_0069

	IL_004d:  ldarg.1 
	IL_004e:  ldloc.2 
	IL_004f:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0054:  brfalse.s IL_0069

	IL_0056:  ldarg.0 
	IL_0057:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_005c:  ldloc.2 
	IL_005d:  ldarg.1 
	IL_005e:  ldloc.2 
	IL_005f:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0064:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	IL_0069:  ldloc.1 
	IL_006a:  ldc.i4.1 
	IL_006b:  add 
	IL_006c:  stloc.1 
	IL_006d:  ldloc.1 
	IL_006e:  ldloc.0 
	IL_006f:  ldlen 
	IL_0070:  conv.i4 
	IL_0071:  blt.s IL_003b

	IL_0073:  ret 
    } // end of method PdfDoc::MergeTrailer

    // method line 156
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PDict ReadXrefStream (int32 'off')  cil managed 
    {
        // Method begins at RVA 0xbce4
	// Code size 640 (0x280)
	.maxstack 4
	.locals init (
		class SizeFitResizer.Pdf.PStream	V_0,
		unsigned int8[]	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_6,
		class SizeFitResizer.Pdf.PArr	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>	V_12,
		class SizeFitResizer.Pdf.PObj	V_13,
		int32	V_14,
		int32	V_15,
		int64	V_16,
		int64	V_17,
		int64	V_18,
		int32	V_19,
		valuetype SizeFitResizer.Pdf.PdfDoc/Entry	V_20)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance class SizeFitResizer.Pdf.Lexer class SizeFitResizer.Pdf.PdfDoc::NewLexer(int32)
	IL_0007:  ldloca.s 10
	IL_0009:  ldloca.s 11
	IL_000b:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseIndirect([out] int32&, [out] int32&)
	IL_0010:  isinst SizeFitResizer.Pdf.PStream
	IL_0015:  stloc.0 
	IL_0016:  ldloc.0 
	IL_0017:  brfalse.s IL_0035

	IL_0019:  ldloc.0 
	IL_001a:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_001f:  ldstr "Type"
	IL_0024:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	IL_0029:  ldstr "XRef"
	IL_002e:  call bool string::op_Inequality(string, string)
	IL_0033:  brfalse.s IL_0040

	IL_0035:  ldstr bytearray (
	78 00 72 00 65 00 66 00 20 00 a4 c2 b8 d2 bc b9  // x.r.e.f. .......
	20 00 44 c5 d8 b2 01 )                           //  .D....
	
	IL_003a:  newobj instance void class [mscorlib]System.FormatException::'.ctor'(string)
	IL_003f:  throw 
	IL_0040:  ldloc.0 
	IL_0041:  ldnull 
	IL_0042:  ldc.i4.m1 
	IL_0043:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	IL_0048:  stloc.1 
	IL_0049:  ldloc.0 
	IL_004a:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_004f:  ldstr "W"
	IL_0054:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0059:  castclass SizeFitResizer.Pdf.PArr
	IL_005e:  dup 
	IL_005f:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0064:  ldc.i4.0 
	IL_0065:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_006a:  castclass SizeFitResizer.Pdf.PNum
	IL_006f:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_0074:  conv.i4 
	IL_0075:  stloc.2 
	IL_0076:  dup 
	IL_0077:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_007c:  ldc.i4.1 
	IL_007d:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_0082:  castclass SizeFitResizer.Pdf.PNum
	IL_0087:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_008c:  conv.i4 
	IL_008d:  stloc.3 
	IL_008e:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0093:  ldc.i4.2 
	IL_0094:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_0099:  castclass SizeFitResizer.Pdf.PNum
	IL_009e:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_00a3:  conv.i4 
	IL_00a4:  stloc.s 4
	IL_00a6:  ldloc.0 
	IL_00a7:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_00ac:  ldstr "Size"
	IL_00b1:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_00b6:  castclass SizeFitResizer.Pdf.PNum
	IL_00bb:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_00c0:  conv.i4 
	IL_00c1:  stloc.s 5
	IL_00c3:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'()
	IL_00c8:  stloc.s 6
	IL_00ca:  ldloc.0 
	IL_00cb:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_00d0:  ldstr "Index"
	IL_00d5:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_00da:  isinst SizeFitResizer.Pdf.PArr
	IL_00df:  stloc.s 7
	IL_00e1:  ldloc.s 7
	IL_00e3:  brfalse.s IL_012b

	IL_00e5:  ldloc.s 7
	IL_00e7:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_00ec:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::GetEnumerator()
	IL_00f1:  stloc.s 12
	.try { // 0
	  IL_00f3:  br.s IL_0112

	  IL_00f5:  ldloca.s 12
	  IL_00f7:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::get_Current()
	  IL_00fc:  stloc.s 13
	  IL_00fe:  ldloc.s 6
	  IL_0100:  ldloc.s 13
	  IL_0102:  castclass SizeFitResizer.Pdf.PNum
	  IL_0107:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	  IL_010c:  conv.i4 
	  IL_010d:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	  IL_0112:  ldloca.s 12
	  IL_0114:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::MoveNext()
	  IL_0119:  brtrue.s IL_00f5

	  IL_011b:  leave.s IL_013c

	} // end .try 0
	finally  { // 0
	  IL_011d:  ldloca.s 12
	  IL_011f:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>
	  IL_0125:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_012a:  endfinally 
	} // end handler 0
	IL_012b:  ldloc.s 6
	IL_012d:  ldc.i4.0 
	IL_012e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	IL_0133:  ldloc.s 6
	IL_0135:  ldloc.s 5
	IL_0137:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	IL_013c:  ldc.i4.0 
	IL_013d:  stloc.s 8
	IL_013f:  ldloc.2 
	IL_0140:  ldloc.3 
	IL_0141:  add 
	IL_0142:  ldloc.s 4
	IL_0144:  add 
	IL_0145:  stloc.s 9
	IL_0147:  ldc.i4.0 
	IL_0148:  stloc.s 14
	IL_014a:  br IL_0269

	IL_014f:  ldc.i4.0 
	IL_0150:  stloc.s 15
	IL_0152:  br IL_0247

	IL_0157:  ldloc.2 
	IL_0158:  brfalse.s IL_0165

	IL_015a:  ldloc.1 
	IL_015b:  ldloc.s 8
	IL_015d:  ldloc.2 
	IL_015e:  call int64 class SizeFitResizer.Pdf.PdfDoc::Field(unsigned int8[], int32, int32)
	IL_0163:  br.s IL_0167

	IL_0165:  ldc.i4.1 
	IL_0166:  conv.i8 
	IL_0167:  stloc.s 16
	IL_0169:  ldloc.1 
	IL_016a:  ldloc.s 8
	IL_016c:  ldloc.2 
	IL_016d:  add 
	IL_016e:  ldloc.3 
	IL_016f:  call int64 class SizeFitResizer.Pdf.PdfDoc::Field(unsigned int8[], int32, int32)
	IL_0174:  stloc.s 17
	IL_0176:  ldloc.1 
	IL_0177:  ldloc.s 8
	IL_0179:  ldloc.2 
	IL_017a:  add 
	IL_017b:  ldloc.3 
	IL_017c:  add 
	IL_017d:  ldloc.s 4
	IL_017f:  call int64 class SizeFitResizer.Pdf.PdfDoc::Field(unsigned int8[], int32, int32)
	IL_0184:  stloc.s 18
	IL_0186:  ldloc.s 6
	IL_0188:  ldloc.s 14
	IL_018a:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_018f:  ldloc.s 15
	IL_0191:  add 
	IL_0192:  stloc.s 19
	IL_0194:  ldarg.0 
	IL_0195:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_019a:  ldloc.s 19
	IL_019c:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::ContainsKey(!0)
	IL_01a1:  brtrue IL_023a

	IL_01a6:  ldloc.s 16
	IL_01a8:  ldc.i4.1 
	IL_01a9:  conv.i8 
	IL_01aa:  bne.un.s IL_01e0

	IL_01ac:  ldarg.0 
	IL_01ad:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_01b2:  ldloc.s 19
	IL_01b4:  ldloca.s 20
	IL_01b6:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	IL_01bc:  ldloca.s 20
	IL_01be:  ldc.i4.1 
	IL_01bf:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	IL_01c4:  ldloca.s 20
	IL_01c6:  ldloc.s 17
	IL_01c8:  stfld int64 SizeFitResizer.Pdf.PdfDoc/Entry::Off
	IL_01cd:  ldloca.s 20
	IL_01cf:  ldloc.s 18
	IL_01d1:  conv.i4 
	IL_01d2:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Gen
	IL_01d7:  ldloc.s 20
	IL_01d9:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::set_Item(!0, !1)
	IL_01de:  br.s IL_023a

	IL_01e0:  ldloc.s 16
	IL_01e2:  ldc.i4.2 
	IL_01e3:  conv.i8 
	IL_01e4:  bne.un.s IL_021b

	IL_01e6:  ldarg.0 
	IL_01e7:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_01ec:  ldloc.s 19
	IL_01ee:  ldloca.s 20
	IL_01f0:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	IL_01f6:  ldloca.s 20
	IL_01f8:  ldc.i4.2 
	IL_01f9:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	IL_01fe:  ldloca.s 20
	IL_0200:  ldloc.s 17
	IL_0202:  conv.i4 
	IL_0203:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Stm
	IL_0208:  ldloca.s 20
	IL_020a:  ldloc.s 18
	IL_020c:  conv.i4 
	IL_020d:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Idx
	IL_0212:  ldloc.s 20
	IL_0214:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::set_Item(!0, !1)
	IL_0219:  br.s IL_023a

	IL_021b:  ldarg.0 
	IL_021c:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_0221:  ldloc.s 19
	IL_0223:  ldloca.s 20
	IL_0225:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	IL_022b:  ldloca.s 20
	IL_022d:  ldc.i4.0 
	IL_022e:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	IL_0233:  ldloc.s 20
	IL_0235:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::set_Item(!0, !1)
	IL_023a:  ldloc.s 15
	IL_023c:  ldc.i4.1 
	IL_023d:  add 
	IL_023e:  stloc.s 15
	IL_0240:  ldloc.s 8
	IL_0242:  ldloc.s 9
	IL_0244:  add 
	IL_0245:  stloc.s 8
	IL_0247:  ldloc.s 15
	IL_0249:  ldloc.s 6
	IL_024b:  ldloc.s 14
	IL_024d:  ldc.i4.1 
	IL_024e:  add 
	IL_024f:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Item(int32)
	IL_0254:  bge.s IL_0263

	IL_0256:  ldloc.s 8
	IL_0258:  ldloc.s 9
	IL_025a:  add 
	IL_025b:  ldloc.1 
	IL_025c:  ldlen 
	IL_025d:  conv.i4 
	IL_025e:  ble IL_0157

	IL_0263:  ldloc.s 14
	IL_0265:  ldc.i4.2 
	IL_0266:  add 
	IL_0267:  stloc.s 14
	IL_0269:  ldloc.s 14
	IL_026b:  ldc.i4.1 
	IL_026c:  add 
	IL_026d:  ldloc.s 6
	IL_026f:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0274:  blt IL_014f

	IL_0279:  ldloc.0 
	IL_027a:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_027f:  ret 
    } // end of method PdfDoc::ReadXrefStream

    // method line 157
    .method public static hidebysig 
           default int64 Field (unsigned int8[] d, int32 p, int32 w)  cil managed 
    {
        // Method begins at RVA 0xbf80
	// Code size 28 (0x1c)
	.maxstack 4
	.locals init (
		int64	V_0,
		int32	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  conv.i8 
	IL_0002:  stloc.0 
	IL_0003:  ldc.i4.0 
	IL_0004:  stloc.1 
	IL_0005:  br.s IL_0016

	IL_0007:  ldloc.0 
	IL_0008:  ldc.i4.8 
	IL_0009:  shl 
	IL_000a:  ldarg.0 
	IL_000b:  ldarg.1 
	IL_000c:  ldloc.1 
	IL_000d:  add 
	IL_000e:  ldelem.u1 
	IL_000f:  conv.u8 
	IL_0010:  or 
	IL_0011:  stloc.0 
	IL_0012:  ldloc.1 
	IL_0013:  ldc.i4.1 
	IL_0014:  add 
	IL_0015:  stloc.1 
	IL_0016:  ldloc.1 
	IL_0017:  ldarg.2 
	IL_0018:  blt.s IL_0007

	IL_001a:  ldloc.0 
	IL_001b:  ret 
    } // end of method PdfDoc::Field

    // method line 158
    .method public hidebysig 
           instance default void Reconstruct ()  cil managed 
    {
        // Method begins at RVA 0xbfa8
	// Code size 957 (0x3bd)
	.maxstack 5
	.locals init (
		class SizeFitResizer.Pdf.PDict	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8,
		int32	V_9,
		class SizeFitResizer.Pdf.PStream	V_10,
		valuetype SizeFitResizer.Pdf.PdfDoc/Entry	V_11,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>	V_12,
		int32	V_13,
		class SizeFitResizer.Pdf.PStream	V_14,
		int32	V_15,
		class SizeFitResizer.Pdf.Lexer	V_16,
		int32	V_17,
		int32	V_18,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<int32>	V_19,
		int32	V_20,
		class SizeFitResizer.Pdf.PDict	V_21)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_0006:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::Clear()
	IL_000b:  ldarg.0 
	IL_000c:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PdfDoc::cache
	IL_0011:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.Pdf.PObj>::Clear()
	IL_0016:  ldarg.0 
	IL_0017:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,unsigned int8[]> SizeFitResizer.Pdf.PdfDoc::objStmData
	IL_001c:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, unsigned int8[]>::Clear()
	IL_0021:  ldnull 
	IL_0022:  stloc.0 
	IL_0023:  ldc.i4.0 
	IL_0024:  stloc.1 
	IL_0025:  ldarg.0 
	IL_0026:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_002b:  ldstr "obj"
	IL_0030:  ldloc.1 
	IL_0031:  ldarg.0 
	IL_0032:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0037:  ldlen 
	IL_0038:  conv.i4 
	IL_0039:  call int32 class SizeFitResizer.Pdf.Lexer::IndexOf(unsigned int8[], string, int32, int32)
	IL_003e:  stloc.3 
	IL_003f:  ldloc.3 
	IL_0040:  ldc.i4.0 
	IL_0041:  blt IL_01c3

	IL_0046:  ldloc.3 
	IL_0047:  ldc.i4.3 
	IL_0048:  add 
	IL_0049:  stloc.1 
	IL_004a:  ldloc.3 
	IL_004b:  ldc.i4.1 
	IL_004c:  sub 
	IL_004d:  stloc.s 4
	IL_004f:  ldloc.s 4
	IL_0051:  ldc.i4.0 
	IL_0052:  blt.s IL_0025

	IL_0054:  ldarg.0 
	IL_0055:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_005a:  ldloc.s 4
	IL_005c:  ldelem.u1 
	IL_005d:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_0062:  brtrue.s IL_006c

	IL_0064:  br.s IL_0025

	IL_0066:  ldloc.s 4
	IL_0068:  ldc.i4.1 
	IL_0069:  sub 
	IL_006a:  stloc.s 4
	IL_006c:  ldloc.s 4
	IL_006e:  ldc.i4.0 
	IL_006f:  blt.s IL_0081

	IL_0071:  ldarg.0 
	IL_0072:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0077:  ldloc.s 4
	IL_0079:  ldelem.u1 
	IL_007a:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_007f:  brtrue.s IL_0066

	IL_0081:  ldloc.s 4
	IL_0083:  stloc.s 5
	IL_0085:  br.s IL_008d

	IL_0087:  ldloc.s 4
	IL_0089:  ldc.i4.1 
	IL_008a:  sub 
	IL_008b:  stloc.s 4
	IL_008d:  ldloc.s 4
	IL_008f:  ldc.i4.0 
	IL_0090:  blt.s IL_00ac

	IL_0092:  ldarg.0 
	IL_0093:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0098:  ldloc.s 4
	IL_009a:  ldelem.u1 
	IL_009b:  ldc.i4.s 0x30
	IL_009d:  blt.s IL_00ac

	IL_009f:  ldarg.0 
	IL_00a0:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_00a5:  ldloc.s 4
	IL_00a7:  ldelem.u1 
	IL_00a8:  ldc.i4.s 0x39
	IL_00aa:  ble.s IL_0087

	IL_00ac:  ldloc.s 4
	IL_00ae:  ldloc.s 5
	IL_00b0:  beq IL_0025

	IL_00b5:  ldloc.s 4
	IL_00b7:  ldc.i4.0 
	IL_00b8:  blt IL_0025

	IL_00bd:  ldarg.0 
	IL_00be:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_00c3:  ldloc.s 4
	IL_00c5:  ldelem.u1 
	IL_00c6:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_00cb:  brtrue.s IL_00d8

	IL_00cd:  br IL_0025

	IL_00d2:  ldloc.s 4
	IL_00d4:  ldc.i4.1 
	IL_00d5:  sub 
	IL_00d6:  stloc.s 4
	IL_00d8:  ldloc.s 4
	IL_00da:  ldc.i4.0 
	IL_00db:  blt.s IL_00ed

	IL_00dd:  ldarg.0 
	IL_00de:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_00e3:  ldloc.s 4
	IL_00e5:  ldelem.u1 
	IL_00e6:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_00eb:  brtrue.s IL_00d2

	IL_00ed:  ldloc.s 4
	IL_00ef:  stloc.s 6
	IL_00f1:  br.s IL_00f9

	IL_00f3:  ldloc.s 4
	IL_00f5:  ldc.i4.1 
	IL_00f6:  sub 
	IL_00f7:  stloc.s 4
	IL_00f9:  ldloc.s 4
	IL_00fb:  ldc.i4.0 
	IL_00fc:  blt.s IL_0118

	IL_00fe:  ldarg.0 
	IL_00ff:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0104:  ldloc.s 4
	IL_0106:  ldelem.u1 
	IL_0107:  ldc.i4.s 0x30
	IL_0109:  blt.s IL_0118

	IL_010b:  ldarg.0 
	IL_010c:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_0111:  ldloc.s 4
	IL_0113:  ldelem.u1 
	IL_0114:  ldc.i4.s 0x39
	IL_0116:  ble.s IL_00f3

	IL_0118:  ldloc.s 4
	IL_011a:  ldloc.s 6
	IL_011c:  beq IL_0025

	IL_0121:  ldloc.s 4
	IL_0123:  ldc.i4.1 
	IL_0124:  add 
	IL_0125:  stloc.s 7
	.try { // 0
	  IL_0127:  ldarg.0 
	  IL_0128:  ldloc.s 7
	  IL_012a:  call instance class SizeFitResizer.Pdf.Lexer class SizeFitResizer.Pdf.PdfDoc::NewLexer(int32)
	  IL_012f:  ldloca.s 8
	  IL_0131:  ldloca.s 9
	  IL_0133:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseIndirect([out] int32&, [out] int32&)
	  IL_0138:  ldarg.0 
	  IL_0139:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	  IL_013e:  ldloc.s 8
	  IL_0140:  ldloca.s 11
	  IL_0142:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	  IL_0148:  ldloca.s 11
	  IL_014a:  ldc.i4.1 
	  IL_014b:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	  IL_0150:  ldloca.s 11
	  IL_0152:  ldloc.s 7
	  IL_0154:  conv.i8 
	  IL_0155:  stfld int64 SizeFitResizer.Pdf.PdfDoc/Entry::Off
	  IL_015a:  ldloca.s 11
	  IL_015c:  ldloc.s 9
	  IL_015e:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Gen
	  IL_0163:  ldloc.s 11
	  IL_0165:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::set_Item(!0, !1)
	  IL_016a:  ldarg.0 
	  IL_016b:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PdfDoc::cache
	  IL_0170:  ldloc.s 8
	  IL_0172:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.Pdf.PObj>::Remove(!0)
	  IL_0177:  pop 
	  IL_0178:  isinst SizeFitResizer.Pdf.PStream
	  IL_017d:  stloc.s 10
	  IL_017f:  ldloc.s 10
	  IL_0181:  brfalse.s IL_01b8

	  IL_0183:  ldloc.s 10
	  IL_0185:  ldfld int32 SizeFitResizer.Pdf.PStream::Off
	  IL_018a:  ldloc.s 10
	  IL_018c:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	  IL_0191:  add 
	  IL_0192:  stloc.1 
	  IL_0193:  ldloc.s 10
	  IL_0195:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	  IL_019a:  ldstr "Type"
	  IL_019f:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	  IL_01a4:  ldstr "XRef"
	  IL_01a9:  call bool string::op_Equality(string, string)
	  IL_01ae:  brfalse.s IL_01b8

	  IL_01b0:  ldloc.s 10
	  IL_01b2:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	  IL_01b7:  stloc.0 
	  IL_01b8:  leave IL_0025

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_01bd:  pop 
	  IL_01be:  leave IL_0025

	} // end handler 0
	IL_01c3:  ldarg.0 
	IL_01c4:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	IL_01c9:  callvirt instance class [mscorlib]System.Collections.Generic.Dictionary`2/KeyCollection<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::get_Keys()
	IL_01ce:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>)
	IL_01d3:  call instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	IL_01d8:  stloc.s 12
	.try { // 2
	  IL_01da:  br IL_02b6

	  IL_01df:  ldloca.s 12
	  IL_01e1:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	  IL_01e6:  stloc.s 13
	  .try { // 1
	    IL_01e8:  ldarg.0 
	    IL_01e9:  ldloc.s 13
	    IL_01eb:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	    IL_01f0:  isinst SizeFitResizer.Pdf.PStream
	    IL_01f5:  stloc.s 14
	    IL_01f7:  ldloc.s 14
	    IL_01f9:  brfalse IL_02b1

	    IL_01fe:  ldloc.s 14
	    IL_0200:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	    IL_0205:  ldstr "Type"
	    IL_020a:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	    IL_020f:  ldstr "ObjStm"
	    IL_0214:  call bool string::op_Equality(string, string)
	    IL_0219:  brfalse IL_02b1

	    IL_021e:  ldloc.s 14
	    IL_0220:  ldnull 
	    IL_0221:  ldc.i4.m1 
	    IL_0222:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	    IL_0227:  ldloc.s 14
	    IL_0229:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	    IL_022e:  ldstr "N"
	    IL_0233:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	    IL_0238:  castclass SizeFitResizer.Pdf.PNum
	    IL_023d:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	    IL_0242:  conv.i4 
	    IL_0243:  stloc.s 15
	    IL_0245:  ldc.i4.0 
	    IL_0246:  ldc.i4.m1 
	    IL_0247:  newobj instance void class SizeFitResizer.Pdf.Lexer::'.ctor'(unsigned int8[], int32, int32)
	    IL_024c:  stloc.s 16
	    IL_024e:  ldc.i4.0 
	    IL_024f:  stloc.s 17
	    IL_0251:  br.s IL_02ab

	    IL_0253:  ldloc.s 16
	    IL_0255:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	    IL_025a:  conv.i4 
	    IL_025b:  stloc.s 18
	    IL_025d:  ldloc.s 16
	    IL_025f:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	    IL_0264:  pop 
	    IL_0265:  ldarg.0 
	    IL_0266:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	    IL_026b:  ldloc.s 18
	    IL_026d:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::ContainsKey(!0)
	    IL_0272:  brtrue.s IL_02a5

	    IL_0274:  ldarg.0 
	    IL_0275:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	    IL_027a:  ldloc.s 18
	    IL_027c:  ldloca.s 11
	    IL_027e:  initobj SizeFitResizer.Pdf.PdfDoc/Entry
	    IL_0284:  ldloca.s 11
	    IL_0286:  ldc.i4.2 
	    IL_0287:  stfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	    IL_028c:  ldloca.s 11
	    IL_028e:  ldloc.s 13
	    IL_0290:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Stm
	    IL_0295:  ldloca.s 11
	    IL_0297:  ldloc.s 17
	    IL_0299:  stfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Idx
	    IL_029e:  ldloc.s 11
	    IL_02a0:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::set_Item(!0, !1)
	    IL_02a5:  ldloc.s 17
	    IL_02a7:  ldc.i4.1 
	    IL_02a8:  add 
	    IL_02a9:  stloc.s 17
	    IL_02ab:  ldloc.s 17
	    IL_02ad:  ldloc.s 15
	    IL_02af:  blt.s IL_0253

	    IL_02b1:  leave.s IL_02b6

	  } // end .try 1
	  catch class [mscorlib]System.Object { // 1
	    IL_02b3:  pop 
	    IL_02b4:  leave.s IL_02b6

	  } // end handler 1
	  IL_02b6:  ldloca.s 12
	  IL_02b8:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	  IL_02bd:  brtrue IL_01df

	  IL_02c2:  leave.s IL_02d2

	} // end .try 2
	finally  { // 2
	  IL_02c4:  ldloca.s 12
	  IL_02c6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	  IL_02cc:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_02d1:  endfinally 
	} // end handler 2
	IL_02d2:  ldarg.0 
	IL_02d3:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_02d8:  ldstr "trailer"
	IL_02dd:  ldarg.0 
	IL_02de:  ldfld unsigned int8[] SizeFitResizer.Pdf.PdfDoc::Data
	IL_02e3:  ldlen 
	IL_02e4:  conv.i4 
	IL_02e5:  ldc.i4.7 
	IL_02e6:  sub 
	IL_02e7:  call int32 class SizeFitResizer.Pdf.Lexer::LastIndexOf(unsigned int8[], string, int32)
	IL_02ec:  stloc.2 
	IL_02ed:  ldloc.2 
	IL_02ee:  ldc.i4.0 
	IL_02ef:  blt.s IL_030f

	.try { // 3
	  IL_02f1:  ldarg.0 
	  IL_02f2:  ldloc.2 
	  IL_02f3:  ldc.i4.7 
	  IL_02f4:  add 
	  IL_02f5:  call instance class SizeFitResizer.Pdf.Lexer class SizeFitResizer.Pdf.PdfDoc::NewLexer(int32)
	  IL_02fa:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	  IL_02ff:  isinst SizeFitResizer.Pdf.PDict
	  IL_0304:  dup 
	  IL_0305:  brtrue.s IL_0309

	  IL_0307:  pop 
	  IL_0308:  ldloc.0 
	  IL_0309:  stloc.0 
	  IL_030a:  leave.s IL_030f

	} // end .try 3
	catch class [mscorlib]System.Object { // 3
	  IL_030c:  pop 
	  IL_030d:  leave.s IL_030f

	} // end handler 3
	IL_030f:  ldarg.0 
	IL_0310:  ldloc.0 
	IL_0311:  dup 
	IL_0312:  brtrue.s IL_031a

	IL_0314:  pop 
	IL_0315:  newobj instance void class SizeFitResizer.Pdf.PDict::'.ctor'()
	IL_031a:  stfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_031f:  ldarg.0 
	IL_0320:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	IL_0325:  ldstr "Root"
	IL_032a:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_032f:  brfalse.s IL_033c

	IL_0331:  ldarg.0 
	IL_0332:  call instance bool class SizeFitResizer.Pdf.PdfDoc::RootLoads()
	IL_0337:  brtrue IL_03bc

	IL_033c:  ldarg.0 
	IL_033d:  call instance class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> class SizeFitResizer.Pdf.PdfDoc::get_ObjectNumbers()
	IL_0342:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<int32>::GetEnumerator()
	IL_0347:  stloc.s 19
	.try { // 5
	  IL_0349:  br.s IL_03a5

	  IL_034b:  ldloc.s 19
	  IL_034d:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<int32>::get_Current()
	  IL_0352:  stloc.s 20
	  .try { // 4
	    IL_0354:  ldarg.0 
	    IL_0355:  ldloc.s 20
	    IL_0357:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	    IL_035c:  isinst SizeFitResizer.Pdf.PDict
	    IL_0361:  stloc.s 21
	    IL_0363:  ldloc.s 21
	    IL_0365:  brfalse.s IL_03a0

	    IL_0367:  ldloc.s 21
	    IL_0369:  ldstr "Type"
	    IL_036e:  callvirt instance string class SizeFitResizer.Pdf.PDict::NameOf(string)
	    IL_0373:  ldstr "Catalog"
	    IL_0378:  call bool string::op_Equality(string, string)
	    IL_037d:  brfalse.s IL_03a0

	    IL_037f:  ldarg.0 
	    IL_0380:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PdfDoc::Trailer
	    IL_0385:  ldstr "Root"
	    IL_038a:  ldloc.s 20
	    IL_038c:  ldarg.0 
	    IL_038d:  ldloc.s 20
	    IL_038f:  call instance int32 class SizeFitResizer.Pdf.PdfDoc::GenOf(int32)
	    IL_0394:  newobj instance void class SizeFitResizer.Pdf.PRef::'.ctor'(int32, int32)
	    IL_0399:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	    IL_039e:  leave.s IL_03bc

	    IL_03a0:  leave.s IL_03a5

	  } // end .try 4
	  catch class [mscorlib]System.Object { // 4
	    IL_03a2:  pop 
	    IL_03a3:  leave.s IL_03a5

	  } // end handler 4
	  IL_03a5:  ldloc.s 19
	  IL_03a7:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_03ac:  brtrue.s IL_034b

	  IL_03ae:  leave.s IL_03bc

	} // end .try 5
	finally  { // 5
	  IL_03b0:  ldloc.s 19
	  IL_03b2:  brfalse.s IL_03bb

	  IL_03b4:  ldloc.s 19
	  IL_03b6:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_03bb:  endfinally 
	} // end handler 5
	IL_03bc:  ret 
    } // end of method PdfDoc::Reconstruct

    // method line 159
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PObj Get (int32 num)  cil managed 
    {
        // Method begins at RVA 0xc3c0
	// Code size 159 (0x9f)
	.maxstack 3
	.locals init (
		object	V_0,
		bool	V_1,
		class SizeFitResizer.Pdf.PObj	V_2,
		valuetype SizeFitResizer.Pdf.PdfDoc/Entry	V_3,
		class SizeFitResizer.Pdf.PObj	V_4,
		class SizeFitResizer.Pdf.PObj	V_5,
		int32	V_6,
		int32	V_7)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld object SizeFitResizer.Pdf.PdfDoc::gate
	IL_0006:  stloc.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  stloc.1 
	.try { // 0
	  IL_0009:  ldloc.0 
	  IL_000a:  ldloca.s 1
	  IL_000c:  call void class [mscorlib]System.Threading.Monitor::Enter(object, [out] bool&)
	  IL_0011:  ldarg.0 
	  IL_0012:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PdfDoc::cache
	  IL_0017:  ldarg.1 
	  IL_0018:  ldloca.s 2
	  IL_001a:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.Pdf.PObj>::TryGetValue(!0, [out] !1&)
	  IL_001f:  brfalse.s IL_0026

	  IL_0021:  ldloc.2 
	  IL_0022:  stloc.s 5
	  IL_0024:  leave.s IL_009c

	  IL_0026:  ldarg.0 
	  IL_0027:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,valuetype SizeFitResizer.Pdf.PdfDoc/Entry> SizeFitResizer.Pdf.PdfDoc::xref
	  IL_002c:  ldarg.1 
	  IL_002d:  ldloca.s 3
	  IL_002f:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, valuetype SizeFitResizer.Pdf.PdfDoc/Entry>::TryGetValue(!0, [out] !1&)
	  IL_0034:  brfalse.s IL_003e

	  IL_0036:  ldloc.3 
	  IL_0037:  ldfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	  IL_003c:  brtrue.s IL_0047

	  IL_003e:  ldsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	  IL_0043:  stloc.s 5
	  IL_0045:  leave.s IL_009c

	  IL_0047:  ldloc.3 
	  IL_0048:  ldfld unsigned int8 SizeFitResizer.Pdf.PdfDoc/Entry::Type
	  IL_004d:  ldc.i4.1 
	  IL_004e:  bne.un.s IL_006a

	  IL_0050:  ldarg.0 
	  IL_0051:  ldloc.3 
	  IL_0052:  ldfld int64 SizeFitResizer.Pdf.PdfDoc/Entry::Off
	  IL_0057:  conv.i4 
	  IL_0058:  call instance class SizeFitResizer.Pdf.Lexer class SizeFitResizer.Pdf.PdfDoc::NewLexer(int32)
	  IL_005d:  ldloca.s 6
	  IL_005f:  ldloca.s 7
	  IL_0061:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseIndirect([out] int32&, [out] int32&)
	  IL_0066:  stloc.s 4
	  IL_0068:  br.s IL_007e

	  IL_006a:  ldarg.0 
	  IL_006b:  ldloc.3 
	  IL_006c:  ldfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Stm
	  IL_0071:  ldloc.3 
	  IL_0072:  ldfld int32 SizeFitResizer.Pdf.PdfDoc/Entry::Idx
	  IL_0077:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::FromObjStm(int32, int32)
	  IL_007c:  stloc.s 4
	  IL_007e:  ldarg.0 
	  IL_007f:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PdfDoc::cache
	  IL_0084:  ldarg.1 
	  IL_0085:  ldloc.s 4
	  IL_0087:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, class SizeFitResizer.Pdf.PObj>::set_Item(!0, !1)
	  IL_008c:  ldloc.s 4
	  IL_008e:  stloc.s 5
	  IL_0090:  leave.s IL_009c

	} // end .try 0
	finally  { // 0
	  IL_0092:  ldloc.1 
	  IL_0093:  brfalse.s IL_009b

	  IL_0095:  ldloc.0 
	  IL_0096:  call void class [mscorlib]System.Threading.Monitor::Exit(object)
	  IL_009b:  endfinally 
	} // end handler 0
	IL_009c:  ldloc.s 5
	IL_009e:  ret 
    } // end of method PdfDoc::Get

    // method line 160
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PObj FromObjStm (int32 stm, int32 idx)  cil managed 
    {
        // Method begins at RVA 0xc47c
	// Code size 202 (0xca)
	.maxstack 3
	.locals init (
		class SizeFitResizer.Pdf.PStream	V_0,
		unsigned int8[]	V_1,
		int32	V_2,
		int32	V_3,
		class SizeFitResizer.Pdf.Lexer	V_4,
		int32	V_5,
		int32	V_6,
		int64	V_7)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	IL_0007:  isinst SizeFitResizer.Pdf.PStream
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  brtrue.s IL_0016

	IL_0010:  ldsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	IL_0015:  ret 
	IL_0016:  ldarg.0 
	IL_0017:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,unsigned int8[]> SizeFitResizer.Pdf.PdfDoc::objStmData
	IL_001c:  ldarg.1 
	IL_001d:  ldloca.s 1
	IL_001f:  callvirt instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<int32, unsigned int8[]>::TryGetValue(!0, [out] !1&)
	IL_0024:  brtrue.s IL_003c

	IL_0026:  ldloc.0 
	IL_0027:  ldnull 
	IL_0028:  ldc.i4.m1 
	IL_0029:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Decode(class SizeFitResizer.Pdf.PStream, class SizeFitResizer.Pdf.PdfDoc, int32)
	IL_002e:  stloc.1 
	IL_002f:  ldarg.0 
	IL_0030:  ldfld class [mscorlib]System.Collections.Generic.Dictionary`2<int32,unsigned int8[]> SizeFitResizer.Pdf.PdfDoc::objStmData
	IL_0035:  ldarg.1 
	IL_0036:  ldloc.1 
	IL_0037:  callvirt instance void class [mscorlib]System.Collections.Generic.Dictionary`2<int32, unsigned int8[]>::set_Item(!0, !1)
	IL_003c:  ldloc.0 
	IL_003d:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_0042:  ldstr "N"
	IL_0047:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_004c:  castclass SizeFitResizer.Pdf.PNum
	IL_0051:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_0056:  conv.i4 
	IL_0057:  stloc.2 
	IL_0058:  ldloc.0 
	IL_0059:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_005e:  ldstr "First"
	IL_0063:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0068:  castclass SizeFitResizer.Pdf.PNum
	IL_006d:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_0072:  conv.i4 
	IL_0073:  stloc.3 
	IL_0074:  ldloc.1 
	IL_0075:  ldc.i4.0 
	IL_0076:  ldc.i4.m1 
	IL_0077:  newobj instance void class SizeFitResizer.Pdf.Lexer::'.ctor'(unsigned int8[], int32, int32)
	IL_007c:  stloc.s 4
	IL_007e:  ldc.i4.m1 
	IL_007f:  stloc.s 5
	IL_0081:  ldc.i4.0 
	IL_0082:  stloc.s 6
	IL_0084:  br.s IL_00a9

	IL_0086:  ldloc.s 4
	IL_0088:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_008d:  pop 
	IL_008e:  ldloc.s 4
	IL_0090:  callvirt instance int64 class SizeFitResizer.Pdf.Lexer::ReadInt()
	IL_0095:  stloc.s 7
	IL_0097:  ldloc.s 6
	IL_0099:  ldarg.2 
	IL_009a:  bne.un.s IL_00a3

	IL_009c:  ldloc.s 7
	IL_009e:  conv.i4 
	IL_009f:  stloc.s 5
	IL_00a1:  br.s IL_00ae

	IL_00a3:  ldloc.s 6
	IL_00a5:  ldc.i4.1 
	IL_00a6:  add 
	IL_00a7:  stloc.s 6
	IL_00a9:  ldloc.s 6
	IL_00ab:  ldloc.2 
	IL_00ac:  blt.s IL_0086

	IL_00ae:  ldloc.s 5
	IL_00b0:  ldc.i4.0 
	IL_00b1:  bge.s IL_00b9

	IL_00b3:  ldsfld class SizeFitResizer.Pdf.PNull SizeFitResizer.Pdf.PNull::I
	IL_00b8:  ret 
	IL_00b9:  ldloc.1 
	IL_00ba:  ldloc.3 
	IL_00bb:  ldloc.s 5
	IL_00bd:  add 
	IL_00be:  ldc.i4.m1 
	IL_00bf:  newobj instance void class SizeFitResizer.Pdf.Lexer::'.ctor'(unsigned int8[], int32, int32)
	IL_00c4:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.Lexer::ParseObj()
	IL_00c9:  ret 
    } // end of method PdfDoc::FromObjStm

    // method line 161
    .method public hidebysig 
           instance default class SizeFitResizer.Pdf.PObj Resolve (class SizeFitResizer.Pdf.PObj o)  cil managed 
    {
        // Method begins at RVA 0xc554
	// Code size 39 (0x27)
	.maxstack 3
	.locals init (
		int32	V_0,
		class SizeFitResizer.Pdf.PRef	V_1)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  ldarg.1 
	IL_0003:  isinst SizeFitResizer.Pdf.PRef
	IL_0008:  stloc.1 
	IL_0009:  ldloc.1 
	IL_000a:  brfalse.s IL_0025

	IL_000c:  ldloc.0 
	IL_000d:  dup 
	IL_000e:  ldc.i4.1 
	IL_000f:  add 
	IL_0010:  stloc.0 
	IL_0011:  ldc.i4.s 0x20
	IL_0013:  bge.s IL_0025

	IL_0015:  ldarg.0 
	IL_0016:  ldloc.1 
	IL_0017:  ldfld int32 SizeFitResizer.Pdf.PRef::Num
	IL_001c:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Get(int32)
	IL_0021:  starg.s 1
	IL_0023:  br.s IL_0002

	IL_0025:  ldarg.1 
	IL_0026:  ret 
    } // end of method PdfDoc::Resolve

    // method line 162
    .method public hidebysig 
           instance default valuetype [mscorlib]System.Nullable`1<int32> '<NewLexer>b__13_0' (class SizeFitResizer.Pdf.PRef r)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0xc588
	// Code size 57 (0x39)
	.maxstack 2
	.locals init (
		class SizeFitResizer.Pdf.PNum	V_0,
		valuetype [mscorlib]System.Nullable`1<int32>	V_1,
		valuetype [mscorlib]System.Nullable`1<int32>	V_2)
	.try { // 0
	  IL_0000:  ldarg.0 
	  IL_0001:  ldarg.1 
	  IL_0002:  call instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	  IL_0007:  isinst SizeFitResizer.Pdf.PNum
	  IL_000c:  stloc.0 
	  IL_000d:  ldloc.0 
	  IL_000e:  brtrue.s IL_001b

	  IL_0010:  ldloca.s 1
	  IL_0012:  initobj valuetype [mscorlib]System.Nullable`1<int32>
	  IL_0018:  ldloc.1 
	  IL_0019:  br.s IL_0027

	  IL_001b:  ldloc.0 
	  IL_001c:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	  IL_0021:  conv.i4 
	  IL_0022:  newobj instance void valuetype [mscorlib]System.Nullable`1<int32>::'.ctor'(!0)
	  IL_0027:  stloc.1 
	  IL_0028:  leave.s IL_0037

	} // end .try 0
	catch class [mscorlib]System.Object { // 0
	  IL_002a:  pop 
	  IL_002b:  ldloca.s 2
	  IL_002d:  initobj valuetype [mscorlib]System.Nullable`1<int32>
	  IL_0033:  ldloc.2 
	  IL_0034:  stloc.1 
	  IL_0035:  leave.s IL_0037

	} // end handler 0
	IL_0037:  ldloc.1 
	IL_0038:  ret 
    } // end of method PdfDoc::<NewLexer>b__13_0

	.property instance class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> ObjectNumbers ()
	{
		.get instance default class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> SizeFitResizer.Pdf.PdfDoc::get_ObjectNumbers () 
	}
  .class nested public sequential ansi sealed beforefieldinit Entry
  	extends [mscorlib]System.ValueType
  {
    .field  public  unsigned int8 Type
    .field  public  int64 Off
    .field  public  int32 Gen
    .field  public  int32 Stm
    .field  public  int32 Idx

  } // end of class Entry

  } // end of class SizeFitResizer.Pdf.PdfDoc
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi abstract sealed beforefieldinit Filters
  	extends [mscorlib]System.Object
  {
    .field  public static initonly  class [System.Core]System.Collections.Generic.HashSet`1<string> Simple

    // method line 163
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<string> Names (class SizeFitResizer.Pdf.PDict d)  cil managed 
    {
        // Method begins at RVA 0xc5e0
	// Code size 125 (0x7d)
	.maxstack 2
	.locals init (
		class [mscorlib]System.Collections.Generic.List`1<string>	V_0,
		class SizeFitResizer.Pdf.PObj	V_1,
		class SizeFitResizer.Pdf.PName	V_2,
		class SizeFitResizer.Pdf.PArr	V_3,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>	V_4,
		class SizeFitResizer.Pdf.PName	V_5)
	IL_0000:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<string>::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldarg.0 
	IL_0007:  ldstr "Filter"
	IL_000c:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0011:  stloc.1 
	IL_0012:  ldloc.1 
	IL_0013:  isinst SizeFitResizer.Pdf.PName
	IL_0018:  stloc.2 
	IL_0019:  ldloc.2 
	IL_001a:  brfalse.s IL_002a

	IL_001c:  ldloc.0 
	IL_001d:  ldloc.2 
	IL_001e:  ldfld string SizeFitResizer.Pdf.PName::N
	IL_0023:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	IL_0028:  br.s IL_007b

	IL_002a:  ldloc.1 
	IL_002b:  isinst SizeFitResizer.Pdf.PArr
	IL_0030:  stloc.3 
	IL_0031:  ldloc.3 
	IL_0032:  brfalse.s IL_007b

	IL_0034:  ldloc.3 
	IL_0035:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_003a:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::GetEnumerator()
	IL_003f:  stloc.s 4
	.try { // 0
	  IL_0041:  br.s IL_0062

	  IL_0043:  ldloca.s 4
	  IL_0045:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::get_Current()
	  IL_004a:  isinst SizeFitResizer.Pdf.PName
	  IL_004f:  stloc.s 5
	  IL_0051:  ldloc.s 5
	  IL_0053:  brfalse.s IL_0062

	  IL_0055:  ldloc.0 
	  IL_0056:  ldloc.s 5
	  IL_0058:  ldfld string SizeFitResizer.Pdf.PName::N
	  IL_005d:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
	  IL_0062:  ldloca.s 4
	  IL_0064:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>::MoveNext()
	  IL_0069:  brtrue.s IL_0043

	  IL_006b:  leave.s IL_007b

	} // end .try 0
	finally  { // 0
	  IL_006d:  ldloca.s 4
	  IL_006f:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SizeFitResizer.Pdf.PObj>
	  IL_0075:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_007a:  endfinally 
	} // end handler 0
	IL_007b:  ldloc.0 
	IL_007c:  ret 
    } // end of method Filters::Names

    // method line 164
    .method public static hidebysig 
           default class SizeFitResizer.Pdf.PDict Parms (class SizeFitResizer.Pdf.PDict d, int32 i, [opt] class SizeFitResizer.Pdf.PdfDoc doc)  cil managed 
    {
	.param [3] = nullref
        // Method begins at RVA 0xc67c
	// Code size 85 (0x55)
	.maxstack 2
	.locals init (
		class SizeFitResizer.Pdf.PObj	V_0,
		class SizeFitResizer.Pdf.PArr	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldstr "DecodeParms"
	IL_0006:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_000b:  dup 
	IL_000c:  brtrue.s IL_001a

	IL_000e:  pop 
	IL_000f:  ldarg.0 
	IL_0010:  ldstr "DP"
	IL_0015:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_001a:  stloc.0 
	IL_001b:  ldloc.0 
	IL_001c:  isinst SizeFitResizer.Pdf.PArr
	IL_0021:  stloc.1 
	IL_0022:  ldloc.1 
	IL_0023:  brfalse.s IL_0043

	IL_0025:  ldarg.1 
	IL_0026:  ldloc.1 
	IL_0027:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_002c:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Count()
	IL_0031:  blt.s IL_0036

	IL_0033:  ldnull 
	IL_0034:  br.s IL_0042

	IL_0036:  ldloc.1 
	IL_0037:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_003c:  ldarg.1 
	IL_003d:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_0042:  stloc.0 
	IL_0043:  ldarg.2 
	IL_0044:  brfalse.s IL_004e

	IL_0046:  ldarg.2 
	IL_0047:  ldloc.0 
	IL_0048:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PdfDoc::Resolve(class SizeFitResizer.Pdf.PObj)
	IL_004d:  stloc.0 
	IL_004e:  ldloc.0 
	IL_004f:  isinst SizeFitResizer.Pdf.PDict
	IL_0054:  ret 
    } // end of method Filters::Parms

    // method line 165
    .method public static hidebysig 
           default bool IsSimple (string n)  cil managed 
    {
        // Method begins at RVA 0xc6dd
	// Code size 12 (0xc)
	.maxstack 8
	IL_0000:  ldsfld class [System.Core]System.Collections.Generic.HashSet`1<string> SizeFitResizer.Pdf.Filters::Simple
	IL_0005:  ldarg.0 
	IL_0006:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Contains(!0)
	IL_000b:  ret 
    } // end of method Filters::IsSimple

    // method line 166
    .method public static hidebysig 
           default unsigned int8[] Decode (class SizeFitResizer.Pdf.PStream s, [opt] class SizeFitResizer.Pdf.PdfDoc doc, [opt] int32 upto)  cil managed 
    {
	.param [2] = nullref
	.param [3] = int32(0xffffffff)
        // Method begins at RVA 0xc6ec
	// Code size 227 (0xe3)
	.maxstack 3
	.locals init (
		unsigned int8[]	V_0,
		class [mscorlib]System.Collections.Generic.List`1<string>	V_1,
		int32	V_2,
		int32	V_3,
		class SizeFitResizer.Pdf.PDict	V_4,
		string	V_5)
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance unsigned int8[] class SizeFitResizer.Pdf.PStream::RawData()
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_000d:  call class [mscorlib]System.Collections.Generic.List`1<string> class SizeFitResizer.Pdf.Filters::Names(class SizeFitResizer.Pdf.PDict)
	IL_0012:  stloc.1 
	IL_0013:  ldarg.2 
	IL_0014:  ldc.i4.0 
	IL_0015:  blt.s IL_0025

	IL_0017:  ldarg.2 
	IL_0018:  ldloc.1 
	IL_0019:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_001e:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0023:  br.s IL_002b

	IL_0025:  ldloc.1 
	IL_0026:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
	IL_002b:  stloc.2 
	IL_002c:  ldc.i4.0 
	IL_002d:  stloc.3 
	IL_002e:  br IL_00da

	IL_0033:  ldloc.1 
	IL_0034:  ldloc.3 
	IL_0035:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<string>::get_Item(int32)
	IL_003a:  stloc.s 5
	IL_003c:  ldloc.s 5
	IL_003e:  ldstr "FlateDecode"
	IL_0043:  call bool string::op_Equality(string, string)
	IL_0048:  brtrue.s IL_0092

	IL_004a:  ldloc.s 5
	IL_004c:  ldstr "Fl"
	IL_0051:  call bool string::op_Equality(string, string)
	IL_0056:  brtrue.s IL_0092

	IL_0058:  ldloc.s 5
	IL_005a:  ldstr "ASCII85Decode"
	IL_005f:  call bool string::op_Equality(string, string)
	IL_0064:  brtrue.s IL_00b7

	IL_0066:  ldloc.s 5
	IL_0068:  ldstr "A85"
	IL_006d:  call bool string::op_Equality(string, string)
	IL_0072:  brtrue.s IL_00b7

	IL_0074:  ldloc.s 5
	IL_0076:  ldstr "ASCIIHexDecode"
	IL_007b:  call bool string::op_Equality(string, string)
	IL_0080:  brtrue.s IL_00c0

	IL_0082:  ldloc.s 5
	IL_0084:  ldstr "AHx"
	IL_0089:  call bool string::op_Equality(string, string)
	IL_008e:  brtrue.s IL_00c0

	IL_0090:  br.s IL_00c9

	IL_0092:  ldloc.0 
	IL_0093:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Inflate(unsigned int8[])
	IL_0098:  stloc.0 
	IL_0099:  ldarg.0 
	IL_009a:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_009f:  ldloc.3 
	IL_00a0:  ldarg.1 
	IL_00a1:  call class SizeFitResizer.Pdf.PDict class SizeFitResizer.Pdf.Filters::Parms(class SizeFitResizer.Pdf.PDict, int32, class SizeFitResizer.Pdf.PdfDoc)
	IL_00a6:  stloc.s 4
	IL_00a8:  ldloc.s 4
	IL_00aa:  brfalse.s IL_00d6

	IL_00ac:  ldloc.0 
	IL_00ad:  ldloc.s 4
	IL_00af:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::Unpredict(unsigned int8[], class SizeFitResizer.Pdf.PDict)
	IL_00b4:  stloc.0 
	IL_00b5:  br.s IL_00d6

	IL_00b7:  ldloc.0 
	IL_00b8:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::A85(unsigned int8[])
	IL_00bd:  stloc.0 
	IL_00be:  br.s IL_00d6

	IL_00c0:  ldloc.0 
	IL_00c1:  call unsigned int8[] class SizeFitResizer.Pdf.Filters::AHx(unsigned int8[])
	IL_00c6:  stloc.0 
	IL_00c7:  br.s IL_00d6

	IL_00c9:  ldloc.1 
	IL_00ca:  ldloc.3 
	IL_00cb:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<string>::get_Item(int32)
	IL_00d0:  newobj instance void class [mscorlib]System.NotSupportedException::'.ctor'(string)
	IL_00d5:  throw 
	IL_00d6:  ldloc.3 
	IL_00d7:  ldc.i4.1 
	IL_00d8:  add 
	IL_00d9:  stloc.3 
	IL_00da:  ldloc.3 
	IL_00db:  ldloc.2 
	IL_00dc:  blt IL_0033

	IL_00e1:  ldloc.0 
	IL_00e2:  ret 
    } // end of method Filters::Decode

    // method line 167
    .method public static hidebysig 
           default unsigned int8[] A85 (unsigned int8[] d)  cil managed 
    {
        // Method begins at RVA 0xc7dc
	// Code size 250 (0xfa)
	.maxstack 5
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		int32	V_1,
		unsigned int32	V_2,
		int32	V_3,
		unsigned int8	V_4,
		int32	V_5,
		int32	V_6)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ldc.i4.4 
	IL_0004:  mul 
	IL_0005:  ldc.i4.5 
	IL_0006:  div 
	IL_0007:  ldc.i4.4 
	IL_0008:  add 
	IL_0009:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(int32)
	IL_000e:  stloc.0 
	IL_000f:  ldc.i4.0 
	IL_0010:  stloc.1 
	IL_0011:  ldarg.0 
	IL_0012:  ldlen 
	IL_0013:  conv.i4 
	IL_0014:  ldc.i4.2 
	IL_0015:  blt.s IL_0027

	IL_0017:  ldarg.0 
	IL_0018:  ldc.i4.0 
	IL_0019:  ldelem.u1 
	IL_001a:  ldc.i4.s 0x3c
	IL_001c:  bne.un.s IL_0027

	IL_001e:  ldarg.0 
	IL_001f:  ldc.i4.1 
	IL_0020:  ldelem.u1 
	IL_0021:  ldc.i4.s 0x7e
	IL_0023:  bne.un.s IL_0027

	IL_0025:  ldc.i4.2 
	IL_0026:  stloc.1 
	IL_0027:  ldc.i4.0 
	IL_0028:  stloc.2 
	IL_0029:  ldc.i4.0 
	IL_002a:  stloc.3 
	IL_002b:  br.s IL_00a9

	IL_002d:  ldarg.0 
	IL_002e:  ldloc.1 
	IL_002f:  ldelem.u1 
	IL_0030:  stloc.s 4
	IL_0032:  ldloc.s 4
	IL_0034:  ldc.i4.s 0x7e
	IL_0036:  beq.s IL_00b2

	IL_0038:  ldloc.s 4
	IL_003a:  call bool class SizeFitResizer.Pdf.Lexer::IsWs(unsigned int8)
	IL_003f:  brtrue.s IL_00a5

	IL_0041:  ldloc.s 4
	IL_0043:  ldc.i4.s 0x7a
	IL_0045:  bne.un.s IL_005a

	IL_0047:  ldloc.3 
	IL_0048:  brtrue.s IL_005a

	IL_004a:  ldloc.0 
	IL_004b:  ldc.i4.4 
	IL_004c:  newarr [mscorlib]System.Byte
	IL_0051:  ldc.i4.0 
	IL_0052:  ldc.i4.4 
	IL_0053:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0058:  br.s IL_00a5

	IL_005a:  ldloc.s 4
	IL_005c:  ldc.i4.s 0x21
	IL_005e:  blt.s IL_00a5

	IL_0060:  ldloc.s 4
	IL_0062:  ldc.i4.s 0x75
	IL_0064:  bgt.s IL_00a5

	IL_0066:  ldloc.2 
	IL_0067:  ldc.i4.s 0x55
	IL_0069:  mul 
	IL_006a:  ldloc.s 4
	IL_006c:  ldc.i4.s 0x21
	IL_006e:  sub 
	IL_006f:  add 
	IL_0070:  stloc.2 
	IL_0071:  ldloc.3 
	IL_0072:  ldc.i4.1 
	IL_0073:  add 
	IL_0074:  stloc.3 
	IL_0075:  ldloc.3 
	IL_0076:  ldc.i4.5 
	IL_0077:  bne.un.s IL_00a5

	IL_0079:  ldloc.0 
	IL_007a:  ldloc.2 
	IL_007b:  ldc.i4.s 0x18
	IL_007d:  shr.un 
	IL_007e:  conv.u1 
	IL_007f:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_0084:  ldloc.0 
	IL_0085:  ldloc.2 
	IL_0086:  ldc.i4.s 0x10
	IL_0088:  shr.un 
	IL_0089:  conv.u1 
	IL_008a:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_008f:  ldloc.0 
	IL_0090:  ldloc.2 
	IL_0091:  ldc.i4.8 
	IL_0092:  shr.un 
	IL_0093:  conv.u1 
	IL_0094:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_0099:  ldloc.0 
	IL_009a:  ldloc.2 
	IL_009b:  conv.u1 
	IL_009c:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_00a1:  ldc.i4.0 
	IL_00a2:  stloc.2 
	IL_00a3:  ldc.i4.0 
	IL_00a4:  stloc.3 
	IL_00a5:  ldloc.1 
	IL_00a6:  ldc.i4.1 
	IL_00a7:  add 
	IL_00a8:  stloc.1 
	IL_00a9:  ldloc.1 
	IL_00aa:  ldarg.0 
	IL_00ab:  ldlen 
	IL_00ac:  conv.i4 
	IL_00ad:  blt IL_002d

	IL_00b2:  ldloc.3 
	IL_00b3:  ldc.i4.1 
	IL_00b4:  ble.s IL_00f3

	IL_00b6:  ldloc.3 
	IL_00b7:  stloc.s 5
	IL_00b9:  br.s IL_00c9

	IL_00bb:  ldloc.2 
	IL_00bc:  ldc.i4.s 0x55
	IL_00be:  mul 
	IL_00bf:  ldc.i4.s 0x54
	IL_00c1:  add 
	IL_00c2:  stloc.2 
	IL_00c3:  ldloc.s 5
	IL_00c5:  ldc.i4.1 
	IL_00c6:  add 
	IL_00c7:  stloc.s 5
	IL_00c9:  ldloc.s 5
	IL_00cb:  ldc.i4.5 
	IL_00cc:  blt.s IL_00bb

	IL_00ce:  ldc.i4.0 
	IL_00cf:  stloc.s 6
	IL_00d1:  br.s IL_00ec

	IL_00d3:  ldloc.0 
	IL_00d4:  ldloc.2 
	IL_00d5:  ldc.i4.s 0x18
	IL_00d7:  ldc.i4.8 
	IL_00d8:  ldloc.s 6
	IL_00da:  mul 
	IL_00db:  sub 
	IL_00dc:  ldc.i4.s 0x1f
	IL_00de:  and 
	IL_00df:  shr.un 
	IL_00e0:  conv.u1 
	IL_00e1:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_00e6:  ldloc.s 6
	IL_00e8:  ldc.i4.1 
	IL_00e9:  add 
	IL_00ea:  stloc.s 6
	IL_00ec:  ldloc.s 6
	IL_00ee:  ldloc.3 
	IL_00ef:  ldc.i4.1 
	IL_00f0:  sub 
	IL_00f1:  blt.s IL_00d3

	IL_00f3:  ldloc.0 
	IL_00f4:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	IL_00f9:  ret 
    } // end of method Filters::A85

    // method line 168
    .method public static hidebysig 
           default unsigned int8[] AHx (unsigned int8[] d)  cil managed 
    {
        // Method begins at RVA 0xc8e4
	// Code size 160 (0xa0)
	.maxstack 3
	.locals init (
		class [mscorlib]System.IO.MemoryStream	V_0,
		int32	V_1,
		unsigned int8[]	V_2,
		int32	V_3,
		unsigned int8	V_4,
		int32	V_5)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ldc.i4.2 
	IL_0004:  div 
	IL_0005:  ldc.i4.1 
	IL_0006:  add 
	IL_0007:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(int32)
	IL_000c:  stloc.0 
	IL_000d:  ldc.i4.m1 
	IL_000e:  stloc.1 
	IL_000f:  ldarg.0 
	IL_0010:  stloc.2 
	IL_0011:  ldc.i4.0 
	IL_0012:  stloc.3 
	IL_0013:  br.s IL_0084

	IL_0015:  ldloc.2 
	IL_0016:  ldloc.3 
	IL_0017:  ldelem.u1 
	IL_0018:  stloc.s 4
	IL_001a:  ldloc.s 4
	IL_001c:  ldc.i4.s 0x3e
	IL_001e:  beq.s IL_008a

	IL_0020:  ldloc.s 4
	IL_0022:  ldc.i4.s 0x30
	IL_0024:  blt.s IL_002c

	IL_0026:  ldloc.s 4
	IL_0028:  ldc.i4.s 0x39
	IL_002a:  ble.s IL_005b

	IL_002c:  ldloc.s 4
	IL_002e:  ldc.i4.s 0x61
	IL_0030:  blt.s IL_0038

	IL_0032:  ldloc.s 4
	IL_0034:  ldc.i4.s 0x66
	IL_0036:  ble.s IL_0051

	IL_0038:  ldloc.s 4
	IL_003a:  ldc.i4.s 0x41
	IL_003c:  blt.s IL_0044

	IL_003e:  ldloc.s 4
	IL_0040:  ldc.i4.s 0x46
	IL_0042:  ble.s IL_0047

	IL_0044:  ldc.i4.m1 
	IL_0045:  br.s IL_0060

	IL_0047:  ldloc.s 4
	IL_0049:  ldc.i4.s 0x41
	IL_004b:  sub 
	IL_004c:  ldc.i4.s 0x0a
	IL_004e:  add 
	IL_004f:  br.s IL_0060

	IL_0051:  ldloc.s 4
	IL_0053:  ldc.i4.s 0x61
	IL_0055:  sub 
	IL_0056:  ldc.i4.s 0x0a
	IL_0058:  add 
	IL_0059:  br.s IL_0060

	IL_005b:  ldloc.s 4
	IL_005d:  ldc.i4.s 0x30
	IL_005f:  sub 
	IL_0060:  stloc.s 5
	IL_0062:  ldloc.s 5
	IL_0064:  ldc.i4.0 
	IL_0065:  blt.s IL_0080

	IL_0067:  ldloc.1 
	IL_0068:  ldc.i4.0 
	IL_0069:  bge.s IL_0070

	IL_006b:  ldloc.s 5
	IL_006d:  stloc.1 
	IL_006e:  br.s IL_0080

	IL_0070:  ldloc.0 
	IL_0071:  ldloc.1 
	IL_0072:  ldc.i4.s 0x10
	IL_0074:  mul 
	IL_0075:  ldloc.s 5
	IL_0077:  add 
	IL_0078:  conv.u1 
	IL_0079:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_007e:  ldc.i4.m1 
	IL_007f:  stloc.1 
	IL_0080:  ldloc.3 
	IL_0081:  ldc.i4.1 
	IL_0082:  add 
	IL_0083:  stloc.3 
	IL_0084:  ldloc.3 
	IL_0085:  ldloc.2 
	IL_0086:  ldlen 
	IL_0087:  conv.i4 
	IL_0088:  blt.s IL_0015

	IL_008a:  ldloc.1 
	IL_008b:  ldc.i4.0 
	IL_008c:  blt.s IL_0099

	IL_008e:  ldloc.0 
	IL_008f:  ldloc.1 
	IL_0090:  ldc.i4.s 0x10
	IL_0092:  mul 
	IL_0093:  conv.u1 
	IL_0094:  callvirt instance void class [mscorlib]System.IO.Stream::WriteByte(unsigned int8)
	IL_0099:  ldloc.0 
	IL_009a:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	IL_009f:  ret 
    } // end of method Filters::AHx

    // method line 169
    .method public static hidebysig 
           default unsigned int8[] Inflate (unsigned int8[] d)  cil managed 
    {
        // Method begins at RVA 0xc990
	// Code size 163 (0xa3)
	.maxstack 4
	.locals init (
		int32	V_0,
		class [mscorlib]System.IO.MemoryStream	V_1,
		class [System]System.IO.Compression.DeflateStream	V_2,
		class [mscorlib]System.IO.MemoryStream	V_3,
		unsigned int8[]	V_4,
		int32	V_5,
		unsigned int8[]	V_6)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  ldc.i4.2 
	IL_0004:  blt.s IL_001d

	IL_0006:  ldarg.0 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelem.u1 
	IL_0009:  ldc.i4.s 0x0f
	IL_000b:  and 
	IL_000c:  ldc.i4.8 
	IL_000d:  bne.un.s IL_001d

	IL_000f:  ldarg.0 
	IL_0010:  ldc.i4.0 
	IL_0011:  ldelem.u1 
	IL_0012:  ldc.i4.8 
	IL_0013:  shl 
	IL_0014:  ldarg.0 
	IL_0015:  ldc.i4.1 
	IL_0016:  ldelem.u1 
	IL_0017:  or 
	IL_0018:  ldc.i4.s 0x1f
	IL_001a:  rem 
	IL_001b:  brfalse.s IL_0020

	IL_001d:  ldc.i4.0 
	IL_001e:  br.s IL_0021

	IL_0020:  ldc.i4.2 
	IL_0021:  stloc.0 
	IL_0022:  ldarg.0 
	IL_0023:  ldloc.0 
	IL_0024:  ldarg.0 
	IL_0025:  ldlen 
	IL_0026:  conv.i4 
	IL_0027:  ldloc.0 
	IL_0028:  sub 
	IL_0029:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[], int32, int32)
	IL_002e:  stloc.1 
	.try { // 3
	  IL_002f:  ldloc.1 
	  IL_0030:  ldc.i4.0 
	  IL_0031:  newobj instance void class [System]System.IO.Compression.DeflateStream::'.ctor'(class [mscorlib]System.IO.Stream, valuetype [System]System.IO.Compression.CompressionMode)
	  IL_0036:  stloc.2 
	  .try { // 2
	    IL_0037:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	    IL_003c:  stloc.3 
	    .try { // 1
	      IL_003d:  ldc.i4 81920
	      IL_0042:  newarr [mscorlib]System.Byte
	      IL_0047:  stloc.s 4
	      .try { // 0
	        IL_0049:  br.s IL_0056

	        IL_004b:  ldloc.3 
	        IL_004c:  ldloc.s 4
	        IL_004e:  ldc.i4.0 
	        IL_004f:  ldloc.s 5
	        IL_0051:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	        IL_0056:  ldloc.2 
	        IL_0057:  ldloc.s 4
	        IL_0059:  ldc.i4.0 
	        IL_005a:  ldloc.s 4
	        IL_005c:  ldlen 
	        IL_005d:  conv.i4 
	        IL_005e:  callvirt instance int32 class [mscorlib]System.IO.Stream::Read(unsigned int8[], int32, int32)
	        IL_0063:  dup 
	        IL_0064:  stloc.s 5
	        IL_0066:  ldc.i4.0 
	        IL_0067:  bgt.s IL_004b

	        IL_0069:  leave.s IL_0078

	      } // end .try 0
	      catch class [System]System.IO.InvalidDataException { // 0
	        IL_006b:  pop 
	        IL_006c:  ldloc.3 
	        IL_006d:  callvirt instance int64 class [mscorlib]System.IO.Stream::get_Length()
	        IL_0072:  brtrue.s IL_0076

	        IL_0074:  rethrow 
	        IL_0076:  leave.s IL_0078

	      } // end handler 0
	      IL_0078:  ldloc.3 
	      IL_0079:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	      IL_007e:  stloc.s 6
	      IL_0080:  leave.s IL_00a0

	    } // end .try 1
	    finally  { // 1
	      IL_0082:  ldloc.3 
	      IL_0083:  brfalse.s IL_008b

	      IL_0085:  ldloc.3 
	      IL_0086:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_008b:  endfinally 
	    } // end handler 1
	  } // end .try 2
	  finally  { // 2
	    IL_008c:  ldloc.2 
	    IL_008d:  brfalse.s IL_0095

	    IL_008f:  ldloc.2 
	    IL_0090:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0095:  endfinally 
	  } // end handler 2
	} // end .try 3
	finally  { // 3
	  IL_0096:  ldloc.1 
	  IL_0097:  brfalse.s IL_009f

	  IL_0099:  ldloc.1 
	  IL_009a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_009f:  endfinally 
	} // end handler 3
	IL_00a0:  ldloc.s 6
	IL_00a2:  ret 
    } // end of method Filters::Inflate

    // method line 170
    .method public static hidebysig 
           default int32 IntOf (class SizeFitResizer.Pdf.PDict d, string k, int32 def)  cil managed 
    {
        // Method begins at RVA 0xca74
	// Code size 26 (0x1a)
	.maxstack 2
	.locals init (
		class SizeFitResizer.Pdf.PNum	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  callvirt instance class SizeFitResizer.Pdf.PObj class SizeFitResizer.Pdf.PDict::Get(string)
	IL_0007:  isinst SizeFitResizer.Pdf.PNum
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  brtrue.s IL_0012

	IL_0010:  ldarg.2 
	IL_0011:  ret 
	IL_0012:  ldloc.0 
	IL_0013:  ldfld float64 SizeFitResizer.Pdf.PNum::V
	IL_0018:  conv.i4 
	IL_0019:  ret 
    } // end of method Filters::IntOf

    // method line 171
    .method public static hidebysig 
           default unsigned int8[] Unpredict (unsigned int8[] d, class SizeFitResizer.Pdf.PDict p)  cil managed 
    {
        // Method begins at RVA 0xca9c
	// Code size 485 (0x1e5)
	.maxstack 6
	.locals init (
		int32	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		unsigned int8[]	V_6,
		unsigned int8[]	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		int32	V_12,
		int32	V_13,
		int32	V_14,
		int32	V_15,
		int32	V_16,
		int32	V_17,
		int32	V_18,
		int32	V_19,
		int32	V_20,
		int32	V_21)
	IL_0000:  ldarg.1 
	IL_0001:  ldstr "Predictor"
	IL_0006:  ldc.i4.1 
	IL_0007:  call int32 class SizeFitResizer.Pdf.Filters::IntOf(class SizeFitResizer.Pdf.PDict, string, int32)
	IL_000c:  stloc.0 
	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.1 
	IL_000f:  bgt.s IL_0013

	IL_0011:  ldarg.0 
	IL_0012:  ret 
	IL_0013:  ldarg.1 
	IL_0014:  ldstr "Colors"
	IL_0019:  ldc.i4.1 
	IL_001a:  call int32 class SizeFitResizer.Pdf.Filters::IntOf(class SizeFitResizer.Pdf.PDict, string, int32)
	IL_001f:  stloc.1 
	IL_0020:  ldarg.1 
	IL_0021:  ldstr "BitsPerComponent"
	IL_0026:  ldc.i4.8 
	IL_0027:  call int32 class SizeFitResizer.Pdf.Filters::IntOf(class SizeFitResizer.Pdf.PDict, string, int32)
	IL_002c:  stloc.2 
	IL_002d:  ldarg.1 
	IL_002e:  ldstr "Columns"
	IL_0033:  ldc.i4.1 
	IL_0034:  call int32 class SizeFitResizer.Pdf.Filters::IntOf(class SizeFitResizer.Pdf.PDict, string, int32)
	IL_0039:  stloc.3 
	IL_003a:  ldc.i4.1 
	IL_003b:  ldloc.1 
	IL_003c:  ldloc.2 
	IL_003d:  mul 
	IL_003e:  ldc.i4.8 
	IL_003f:  div 
	IL_0040:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0045:  stloc.s 4
	IL_0047:  ldloc.1 
	IL_0048:  ldloc.2 
	IL_0049:  mul 
	IL_004a:  ldloc.3 
	IL_004b:  mul 
	IL_004c:  ldc.i4.7 
	IL_004d:  add 
	IL_004e:  ldc.i4.8 
	IL_004f:  div 
	IL_0050:  stloc.s 5
	IL_0052:  ldloc.0 
	IL_0053:  ldc.i4.2 
	IL_0054:  bne.un.s IL_00a0

	IL_0056:  ldloc.2 
	IL_0057:  ldc.i4.8 
	IL_0058:  beq.s IL_005c

	IL_005a:  ldarg.0 
	IL_005b:  ret 
	IL_005c:  ldc.i4.0 
	IL_005d:  stloc.s 10
	IL_005f:  br.s IL_0094

	IL_0061:  ldloc.s 4
	IL_0063:  stloc.s 11
	IL_0065:  br.s IL_0087

	IL_0067:  ldarg.0 
	IL_0068:  ldloc.s 10
	IL_006a:  ldloc.s 11
	IL_006c:  add 
	IL_006d:  ldarg.0 
	IL_006e:  ldloc.s 10
	IL_0070:  ldloc.s 11
	IL_0072:  add 
	IL_0073:  ldelem.u1 
	IL_0074:  ldarg.0 
	IL_0075:  ldloc.s 10
	IL_0077:  ldloc.s 11
	IL_0079:  add 
	IL_007a:  ldloc.s 4
	IL_007c:  sub 
	IL_007d:  ldelem.u1 
	IL_007e:  add 
	IL_007f:  conv.u1 
	IL_0080:  stelem.i1 
	IL_0081:  ldloc.s 11
	IL_0083:  ldc.i4.1 
	IL_0084:  add 
	IL_0085:  stloc.s 11
	IL_0087:  ldloc.s 11
	IL_0089:  ldloc.s 5
	IL_008b:  blt.s IL_0067

	IL_008d:  ldloc.s 10
	IL_008f:  ldloc.s 5
	IL_0091:  add 
	IL_0092:  stloc.s 10
	IL_0094:  ldloc.s 10
	IL_0096:  ldloc.s 5
	IL_0098:  add 
	IL_0099:  ldarg.0 
	IL_009a:  ldlen 
	IL_009b:  conv.i4 
	IL_009c:  ble.s IL_0061

	IL_009e:  ldarg.0 
	IL_009f:  ret 
	IL_00a0:  ldarg.0 
	IL_00a1:  ldlen 
	IL_00a2:  conv.i4 
	IL_00a3:  ldloc.s 5
	IL_00a5:  ldc.i4.1 
	IL_00a6:  add 
	IL_00a7:  div 
	IL_00a8:  ldloc.s 5
	IL_00aa:  mul 
	IL_00ab:  newarr [mscorlib]System.Byte
	IL_00b0:  stloc.s 6
	IL_00b2:  ldloc.s 5
	IL_00b4:  newarr [mscorlib]System.Byte
	IL_00b9:  stloc.s 7
	IL_00bb:  ldc.i4.0 
	IL_00bc:  stloc.s 8
	IL_00be:  ldc.i4.0 
	IL_00bf:  stloc.s 9
	IL_00c1:  br IL_01d3

	IL_00c6:  ldarg.0 
	IL_00c7:  ldloc.s 8
	IL_00c9:  dup 
	IL_00ca:  ldc.i4.1 
	IL_00cb:  add 
	IL_00cc:  stloc.s 8
	IL_00ce:  ldelem.u1 
	IL_00cf:  stloc.s 12
	IL_00d1:  ldc.i4.0 
	IL_00d2:  stloc.s 13
	IL_00d4:  br IL_01ae

	IL_00d9:  ldloc.s 13
	IL_00db:  ldloc.s 4
	IL_00dd:  bge.s IL_00e2

	IL_00df:  ldc.i4.0 
	IL_00e0:  br.s IL_00ed

	IL_00e2:  ldloc.s 6
	IL_00e4:  ldloc.s 9
	IL_00e6:  ldloc.s 13
	IL_00e8:  add 
	IL_00e9:  ldloc.s 4
	IL_00eb:  sub 
	IL_00ec:  ldelem.u1 
	IL_00ed:  stloc.s 14
	IL_00ef:  ldloc.s 7
	IL_00f1:  ldloc.s 13
	IL_00f3:  ldelem.u1 
	IL_00f4:  stloc.s 15
	IL_00f6:  ldloc.s 13
	IL_00f8:  ldloc.s 4
	IL_00fa:  bge.s IL_00ff

	IL_00fc:  ldc.i4.0 
	IL_00fd:  br.s IL_0107

	IL_00ff:  ldloc.s 7
	IL_0101:  ldloc.s 13
	IL_0103:  ldloc.s 4
	IL_0105:  sub 
	IL_0106:  ldelem.u1 
	IL_0107:  stloc.s 16
	IL_0109:  ldarg.0 
	IL_010a:  ldloc.s 8
	IL_010c:  ldloc.s 13
	IL_010e:  add 
	IL_010f:  ldelem.u1 
	IL_0110:  stloc.s 17
	IL_0112:  ldloc.s 12
	IL_0114:  ldc.i4.1 
	IL_0115:  sub 
	IL_0116:  switch (
	  IL_012d,
	  IL_0136,
	  IL_013f,
	  IL_014d)
	IL_012b:  br.s IL_0199

	IL_012d:  ldloc.s 17
	IL_012f:  ldloc.s 14
	IL_0131:  add 
	IL_0132:  stloc.s 18
	IL_0134:  br.s IL_019d

	IL_0136:  ldloc.s 17
	IL_0138:  ldloc.s 15
	IL_013a:  add 
	IL_013b:  stloc.s 18
	IL_013d:  br.s IL_019d

	IL_013f:  ldloc.s 17
	IL_0141:  ldloc.s 14
	IL_0143:  ldloc.s 15
	IL_0145:  add 
	IL_0146:  ldc.i4.1 
	IL_0147:  shr 
	IL_0148:  add 
	IL_0149:  stloc.s 18
	IL_014b:  br.s IL_019d

	IL_014d:  ldloc.s 15
	IL_014f:  ldloc.s 16
	IL_0151:  sub 
	IL_0152:  call int32 class [mscorlib]System.Math::Abs(int32)
	IL_0157:  stloc.s 19
	IL_0159:  ldloc.s 14
	IL_015b:  ldloc.s 16
	IL_015d:  sub 
	IL_015e:  call int32 class [mscorlib]System.Math::Abs(int32)
	IL_0163:  stloc.s 20
	IL_0165:  ldloc.s 14
	IL_0167:  ldloc.s 15
	IL_0169:  add 
	IL_016a:  ldc.i4.2 
	IL_016b:  ldloc.s 16
	IL_016d:  mul 
	IL_016e:  sub 
	IL_016f:  call int32 class [mscorlib]System.Math::Abs(int32)
	IL_0174:  stloc.s 21
	IL_0176:  ldloc.s 17
	IL_0178:  ldloc.s 19
	IL_017a:  ldloc.s 20
	IL_017c:  bgt.s IL_0184

	IL_017e:  ldloc.s 19
	IL_0180:  ldloc.s 21
	IL_0182:  ble.s IL_0192

	IL_0184:  ldloc.s 20
	IL_0186:  ldloc.s 21
	IL_0188:  ble.s IL_018e

	IL_018a:  ldloc.s 16
	IL_018c:  br.s IL_0194

	IL_018e:  ldloc.s 15
	IL_0190:  br.s IL_0194

	IL_0192:  ldloc.s 14
	IL_0194:  add 
	IL_0195:  stloc.s 18
	IL_0197:  br.s IL_019d

	IL_0199:  ldloc.s 17
	IL_019b:  stloc.s 18
	IL_019d:  ldloc.s 6
	IL_019f:  ldloc.s 9
	IL_01a1:  ldloc.s 13
	IL_01a3:  add 
	IL_01a4:  ldloc.s 18
	IL_01a6:  conv.u1 
	IL_01a7:  stelem.i1 
	IL_01a8:  ldloc.s 13
	IL_01aa:  ldc.i4.1 
	IL_01ab:  add 
	IL_01ac:  stloc.s 13
	IL_01ae:  ldloc.s 13
	IL_01b0:  ldloc.s 5
	IL_01b2:  blt IL_00d9

	IL_01b7:  ldloc.s 6
	IL_01b9:  ldloc.s 9
	IL_01bb:  ldloc.s 7
	IL_01bd:  ldc.i4.0 
	IL_01be:  ldloc.s 5
	IL_01c0:  call void class [mscorlib]System.Buffer::BlockCopy(class [mscorlib]System.Array, int32, class [mscorlib]System.Array, int32, int32)
	IL_01c5:  ldloc.s 8
	IL_01c7:  ldloc.s 5
	IL_01c9:  add 
	IL_01ca:  stloc.s 8
	IL_01cc:  ldloc.s 9
	IL_01ce:  ldloc.s 5
	IL_01d0:  add 
	IL_01d1:  stloc.s 9
	IL_01d3:  ldloc.s 8
	IL_01d5:  ldloc.s 5
	IL_01d7:  add 
	IL_01d8:  ldc.i4.1 
	IL_01d9:  add 
	IL_01da:  ldarg.0 
	IL_01db:  ldlen 
	IL_01dc:  conv.i4 
	IL_01dd:  ble IL_00c6

	IL_01e2:  ldloc.s 6
	IL_01e4:  ret 
    } // end of method Filters::Unpredict

    // method line 172
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0xcc90
	// Code size 83 (0x53)
	.maxstack 3
	IL_0000:  newobj instance void class [System.Core]System.Collections.Generic.HashSet`1<string>::'.ctor'()
	IL_0005:  dup 
	IL_0006:  ldstr "FlateDecode"
	IL_000b:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0010:  pop 
	IL_0011:  dup 
	IL_0012:  ldstr "Fl"
	IL_0017:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_001c:  pop 
	IL_001d:  dup 
	IL_001e:  ldstr "ASCII85Decode"
	IL_0023:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0028:  pop 
	IL_0029:  dup 
	IL_002a:  ldstr "A85"
	IL_002f:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0034:  pop 
	IL_0035:  dup 
	IL_0036:  ldstr "ASCIIHexDecode"
	IL_003b:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_0040:  pop 
	IL_0041:  dup 
	IL_0042:  ldstr "AHx"
	IL_0047:  callvirt instance bool class [System.Core]System.Collections.Generic.HashSet`1<string>::Add(!0)
	IL_004c:  pop 
	IL_004d:  stsfld class [System.Core]System.Collections.Generic.HashSet`1<string> SizeFitResizer.Pdf.Filters::Simple
	IL_0052:  ret 
    } // end of method Filters::.cctor

  } // end of class SizeFitResizer.Pdf.Filters
}

.namespace SizeFitResizer.Pdf
{
  .class public auto ansi sealed beforefieldinit PdfWriter
  	extends [mscorlib]System.Object
  {
    .field  public initonly  class [mscorlib]System.IO.Stream s
    .field  public  int64 Pos

    // method line 173
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class [mscorlib]System.IO.Stream s)  cil managed 
    {
        // Method begins at RVA 0xccef
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld class [mscorlib]System.IO.Stream SizeFitResizer.Pdf.PdfWriter::s
	IL_000d:  ret 
    } // end of method PdfWriter::.ctor

    // method line 174
    .method public hidebysig 
           instance default void W (unsigned int8[] b)  cil managed 
    {
        // Method begins at RVA 0xccfe
	// Code size 42 (0x2a)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.IO.Stream SizeFitResizer.Pdf.PdfWriter::s
	IL_0006:  brfalse.s IL_0018

	IL_0008:  ldarg.0 
	IL_0009:  ldfld class [mscorlib]System.IO.Stream SizeFitResizer.Pdf.PdfWriter::s
	IL_000e:  ldarg.1 
	IL_000f:  ldc.i4.0 
	IL_0010:  ldarg.1 
	IL_0011:  ldlen 
	IL_0012:  conv.i4 
	IL_0013:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0018:  ldarg.0 
	IL_0019:  ldarg.0 
	IL_001a:  ldfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	IL_001f:  ldarg.1 
	IL_0020:  ldlen 
	IL_0021:  conv.i4 
	IL_0022:  conv.i8 
	IL_0023:  add 
	IL_0024:  stfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	IL_0029:  ret 
    } // end of method PdfWriter::W

    // method line 175
    .method public hidebysig 
           instance default void W (unsigned int8[] b, int32 'off', int32 len)  cil managed 
    {
        // Method begins at RVA 0xcd29
	// Code size 38 (0x26)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.IO.Stream SizeFitResizer.Pdf.PdfWriter::s
	IL_0006:  brfalse.s IL_0016

	IL_0008:  ldarg.0 
	IL_0009:  ldfld class [mscorlib]System.IO.Stream SizeFitResizer.Pdf.PdfWriter::s
	IL_000e:  ldarg.1 
	IL_000f:  ldarg.2 
	IL_0010:  ldarg.3 
	IL_0011:  callvirt instance void class [mscorlib]System.IO.Stream::Write(unsigned int8[], int32, int32)
	IL_0016:  ldarg.0 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	IL_001d:  ldarg.3 
	IL_001e:  conv.i8 
	IL_001f:  add 
	IL_0020:  stfld int64 SizeFitResizer.Pdf.PdfWriter::Pos
	IL_0025:  ret 
    } // end of method PdfWriter::W

    // method line 176
    .method public hidebysig 
           instance default void W (string t)  cil managed 
    {
        // Method begins at RVA 0xcd50
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call class [mscorlib]System.Text.Encoding class [mscorlib]System.Text.Encoding::get_ASCII()
	IL_0006:  ldarg.1 
	IL_0007:  callvirt instance unsigned int8[] class [mscorlib]System.Text.Encoding::GetBytes(string)
	IL_000c:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[])
	IL_0011:  ret 
    } // end of method PdfWriter::W

    // method line 177
    .method public hidebysig 
           instance default void Obj (class SizeFitResizer.Pdf.PObj o)  cil managed 
    {
        // Method begins at RVA 0xcd64
	// Code size 540 (0x21c)
	.maxstack 5
	.locals init (
		class SizeFitResizer.Pdf.PDict	V_0,
		class SizeFitResizer.Pdf.PRaw	V_1,
		class SizeFitResizer.Pdf.PName	V_2,
		class SizeFitResizer.Pdf.PNum	V_3,
		class SizeFitResizer.Pdf.PKeyword	V_4,
		class SizeFitResizer.Pdf.PRef	V_5,
		class SizeFitResizer.Pdf.PArr	V_6,
		class SizeFitResizer.Pdf.PDict	V_7,
		class SizeFitResizer.Pdf.PStream	V_8,
		int32	V_9,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>	V_10,
		valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>	V_11)
	IL_0000:  ldarg.1 
	IL_0001:  brfalse.s IL_006f

	IL_0003:  ldarg.1 
	IL_0004:  isinst SizeFitResizer.Pdf.PNull
	IL_0009:  brtrue.s IL_007b

	IL_000b:  ldarg.1 
	IL_000c:  isinst SizeFitResizer.Pdf.PRaw
	IL_0011:  stloc.1 
	IL_0012:  ldloc.1 
	IL_0013:  brtrue.s IL_0087

	IL_0015:  ldarg.1 
	IL_0016:  isinst SizeFitResizer.Pdf.PName
	IL_001b:  stloc.2 
	IL_001c:  ldloc.2 
	IL_001d:  brtrue.s IL_0094

	IL_001f:  ldarg.1 
	IL_0020:  isinst SizeFitResizer.Pdf.PNum
	IL_0025:  stloc.3 
	IL_0026:  ldloc.3 
	IL_0027:  brtrue.s IL_00a1

	IL_0029:  ldarg.1 
	IL_002a:  isinst SizeFitResizer.Pdf.PKeyword
	IL_002f:  stloc.s 4
	IL_0031:  ldloc.s 4
	IL_0033:  brtrue.s IL_00ae

	IL_0035:  ldarg.1 
	IL_0036:  isinst SizeFitResizer.Pdf.PRef
	IL_003b:  stloc.s 5
	IL_003d:  ldloc.s 5
	IL_003f:  brtrue.s IL_00bc

	IL_0041:  ldarg.1 
	IL_0042:  isinst SizeFitResizer.Pdf.PArr
	IL_0047:  stloc.s 6
	IL_0049:  ldloc.s 6
	IL_004b:  brtrue IL_00ea

	IL_0050:  ldarg.1 
	IL_0051:  isinst SizeFitResizer.Pdf.PDict
	IL_0056:  stloc.s 7
	IL_0058:  ldloc.s 7
	IL_005a:  brtrue IL_0140

	IL_005f:  ldarg.1 
	IL_0060:  isinst SizeFitResizer.Pdf.PStream
	IL_0065:  stloc.s 8
	IL_0067:  ldloc.s 8
	IL_0069:  brtrue IL_01be

	IL_006e:  ret 
	IL_006f:  ldarg.0 
	IL_0070:  ldstr "null"
	IL_0075:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_007a:  ret 
	IL_007b:  ldarg.0 
	IL_007c:  ldstr "null"
	IL_0081:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_0086:  ret 
	IL_0087:  ldarg.0 
	IL_0088:  ldloc.1 
	IL_0089:  ldfld unsigned int8[] SizeFitResizer.Pdf.PRaw::B
	IL_008e:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[])
	IL_0093:  ret 
	IL_0094:  ldarg.0 
	IL_0095:  ldloc.2 
	IL_0096:  ldfld unsigned int8[] SizeFitResizer.Pdf.PName::Raw
	IL_009b:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[])
	IL_00a0:  ret 
	IL_00a1:  ldarg.0 
	IL_00a2:  ldloc.3 
	IL_00a3:  ldfld unsigned int8[] SizeFitResizer.Pdf.PNum::Raw
	IL_00a8:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[])
	IL_00ad:  ret 
	IL_00ae:  ldarg.0 
	IL_00af:  ldloc.s 4
	IL_00b1:  ldfld string SizeFitResizer.Pdf.PKeyword::K
	IL_00b6:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_00bb:  ret 
	IL_00bc:  ldarg.0 
	IL_00bd:  ldloc.s 5
	IL_00bf:  ldflda int32 SizeFitResizer.Pdf.PRef::Num
	IL_00c4:  call instance string int32::ToString()
	IL_00c9:  ldstr " "
	IL_00ce:  ldloc.s 5
	IL_00d0:  ldflda int32 SizeFitResizer.Pdf.PRef::Gen
	IL_00d5:  call instance string int32::ToString()
	IL_00da:  ldstr " R"
	IL_00df:  call string string::Concat(string, string, string, string)
	IL_00e4:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_00e9:  ret 
	IL_00ea:  ldarg.0 
	IL_00eb:  ldstr "["
	IL_00f0:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_00f5:  ldc.i4.0 
	IL_00f6:  stloc.s 9
	IL_00f8:  br.s IL_0124

	IL_00fa:  ldloc.s 9
	IL_00fc:  ldc.i4.0 
	IL_00fd:  ble.s IL_010a

	IL_00ff:  ldarg.0 
	IL_0100:  ldstr " "
	IL_0105:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_010a:  ldarg.0 
	IL_010b:  ldloc.s 6
	IL_010d:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_0112:  ldloc.s 9
	IL_0114:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Item(int32)
	IL_0119:  call instance void class SizeFitResizer.Pdf.PdfWriter::Obj(class SizeFitResizer.Pdf.PObj)
	IL_011e:  ldloc.s 9
	IL_0120:  ldc.i4.1 
	IL_0121:  add 
	IL_0122:  stloc.s 9
	IL_0124:  ldloc.s 9
	IL_0126:  ldloc.s 6
	IL_0128:  ldfld class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj> SizeFitResizer.Pdf.PArr::Items
	IL_012d:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SizeFitResizer.Pdf.PObj>::get_Count()
	IL_0132:  blt.s IL_00fa

	IL_0134:  ldarg.0 
	IL_0135:  ldstr "]"
	IL_013a:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_013f:  ret 
	IL_0140:  ldarg.0 
	IL_0141:  ldstr "<<"
	IL_0146:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_014b:  ldloc.s 7
	IL_014d:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>> SizeFitResizer.Pdf.PDict::E
	IL_0152:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::GetEnumerator()
	IL_0157:  stloc.s 10
	.try { // 0
	  IL_0159:  br.s IL_0199

	  IL_015b:  ldloca.s 10
	  IL_015d:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::get_Current()
	  IL_0162:  stloc.s 11
	  IL_0164:  ldarg.0 
	  IL_0165:  ldloca.s 11
	  IL_0167:  call instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Key()
	  IL_016c:  ldfld unsigned int8[] SizeFitResizer.Pdf.PName::Raw
	  IL_0171:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[])
	  IL_0176:  ldarg.0 
	  IL_0177:  ldstr " "
	  IL_017c:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	  IL_0181:  ldarg.0 
	  IL_0182:  ldloca.s 11
	  IL_0184:  call instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>::get_Value()
	  IL_0189:  call instance void class SizeFitResizer.Pdf.PdfWriter::Obj(class SizeFitResizer.Pdf.PObj)
	  IL_018e:  ldarg.0 
	  IL_018f:  ldstr " "
	  IL_0194:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	  IL_0199:  ldloca.s 10
	  IL_019b:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName, class SizeFitResizer.Pdf.PObj>>::MoveNext()
	  IL_01a0:  brtrue.s IL_015b

	  IL_01a2:  leave.s IL_01b2

	} // end .try 0
	finally  { // 0
	  IL_01a4:  ldloca.s 10
	  IL_01a6:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<class SizeFitResizer.Pdf.PName,class SizeFitResizer.Pdf.PObj>>
	  IL_01ac:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01b1:  endfinally 
	} // end handler 0
	IL_01b2:  ldarg.0 
	IL_01b3:  ldstr ">>"
	IL_01b8:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_01bd:  ret 
	IL_01be:  ldloc.s 8
	IL_01c0:  ldfld class SizeFitResizer.Pdf.PDict SizeFitResizer.Pdf.PStream::Dict
	IL_01c5:  callvirt instance class SizeFitResizer.Pdf.PDict class SizeFitResizer.Pdf.PDict::Clone()
	IL_01ca:  stloc.0 
	IL_01cb:  ldloc.0 
	IL_01cc:  ldstr "Length"
	IL_01d1:  ldloc.s 8
	IL_01d3:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_01d8:  conv.i8 
	IL_01d9:  call class SizeFitResizer.Pdf.PNum class SizeFitResizer.Pdf.PNum::Of(int64)
	IL_01de:  callvirt instance void class SizeFitResizer.Pdf.PDict::Set(string, class SizeFitResizer.Pdf.PObj)
	IL_01e3:  ldarg.0 
	IL_01e4:  ldloc.0 
	IL_01e5:  call instance void class SizeFitResizer.Pdf.PdfWriter::Obj(class SizeFitResizer.Pdf.PObj)
	IL_01ea:  ldarg.0 
	IL_01eb:  ldstr "\nstream\n"
	IL_01f0:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_01f5:  ldarg.0 
	IL_01f6:  ldloc.s 8
	IL_01f8:  ldfld unsigned int8[] SizeFitResizer.Pdf.PStream::Src
	IL_01fd:  ldloc.s 8
	IL_01ff:  ldfld int32 SizeFitResizer.Pdf.PStream::Off
	IL_0204:  ldloc.s 8
	IL_0206:  ldfld int32 SizeFitResizer.Pdf.PStream::Len
	IL_020b:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(unsigned int8[], int32, int32)
	IL_0210:  ldarg.0 
	IL_0211:  ldstr "\nendstream"
	IL_0216:  call instance void class SizeFitResizer.Pdf.PdfWriter::W(string)
	IL_021b:  ret 
    } // end of method PdfWriter::Obj

  } // end of class SizeFitResizer.Pdf.PdfWriter
}

  .class public auto ansi sealed '<PrivateImplementationDetails>'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=12' '3DD2BECFE5B465CE3D27146A50E50D1385597E6AE5473CE66F828FBA8D4E6062' at D_000234f8
    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=12' 'B578BB1A39B72883BF1E3DA34AEE26F5459599605BCF5EEC1B670966A8469136' at D_00023508
    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=6' 'B74B8B23870F2D2EC2314E8F35B15D7295B1E97A2213ADAB3CBD67A2F7FD34A9' at D_00023518
    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=6' 'E4ADC6F67998BC92BA402D8A1450BAEDFCAE3F99F870FE71B1DDCFA4C625D41C' at D_00023520
    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'__StaticArrayInitTypeSize=12' 'FCB977BD2C2A7FBF59C15AE19C93444FD18CF03D197DC895E821820CE1E6CBC5' at D_00023528

  .class nested public explicit ansi sealed '__StaticArrayInitTypeSize=6'
  	extends [mscorlib]System.ValueType
  {
    .pack 1
    .size 6

  } // end of class __StaticArrayInitTypeSize=6

  .class nested public explicit ansi sealed '__StaticArrayInitTypeSize=12'
  	extends [mscorlib]System.ValueType
  {
    .pack 1
    .size 12

  } // end of class __StaticArrayInitTypeSize=12

  } // end of class <PrivateImplementationDetails>
.data D_000234f8 = bytearray (03 01 00 00 03 00 00 00 04 00 00 00)
.data D_00023508 = bytearray (02 01 00 00 03 00 00 00 01 00 00 00)
.data D_00023518 = bytearray (25 e2 e3 cf d3 0a)
.data D_00023520 = bytearray (2c 00 22 00 0a 00)
.data D_00023528 = bytearray (15 01 00 00 03 00 00 00 01 00 00 00)
