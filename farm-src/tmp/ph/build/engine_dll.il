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
.assembly extern System.Core
{
  .ver 4:0:0:0
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 ) // .z\V.4..
}
.assembly 'PhEngine'
{
  .custom instance void class [mscorlib]System.Reflection.AssemblyTitleAttribute::'.ctor'(string) =  (
		01 00 23 EC 82 AC EC A7 84 20 EB B7 B0 EC 96 B4   // ..#...... ......
		20 26 20 EB B3 B4 EC A0 95 20 ED 94 84 EB A1 9C   //  & ...... ......
		EA B7 B8 EB 9E A8 00 00                         ) // ........

  .custom instance void class [mscorlib]System.Reflection.AssemblyProductAttribute::'.ctor'(string) =  (
		01 00 23 EC 82 AC EC A7 84 20 EB B7 B0 EC 96 B4   // ..#...... ......
		20 26 20 EB B3 B4 EC A0 95 20 ED 94 84 EB A1 9C   //  & ...... ......
		EA B7 B8 EB 9E A8 00 00                         ) // ........

  .custom instance void class [mscorlib]System.Reflection.AssemblyDescriptionAttribute::'.ctor'(string) =  (
		01 00 6B EA B5 AD EC 82 AC ED 8E B8 EC B0 AC EC   // ..k.............
		9C 84 EC 9B 90 ED 9A 8C 20 EC 82 AC EB A3 8C EC   // ........ .......
		A1 B0 EC 82 AC EC 8B A4 20 C2 B7 20 EC 82 AC EC   // ........ .. ....
		A7 84 20 EB B3 B4 EA B8 B0 2C 20 EC 9B 90 EA B7   // .. ......, .....
		BC 20 EB B3 B4 EC A0 95 2C 20 EC AA BD 20 EB 82   // . ......, ... ..
		98 EB 88 84 EA B8 B0 2C 20 EB B0 9D EA B8 B0 C2   // ......., .......
		B7 ED 9D 91 EB B0 B1 20 EB B3 B4 EC A0 95 00 00 ) // ....... ........

  .custom instance void class [mscorlib]System.Reflection.AssemblyCompanyAttribute::'.ctor'(string) =  (01 00 03 42 59 43 00 00 ) // ...BYC..

  .custom instance void class [mscorlib]System.Reflection.AssemblyCopyrightAttribute::'.ctor'(string) =  (
		01 00 0D EB A7 8C EB 93 A0 EC 9D B4 20 42 59 43   // ............ BYC
		00 00                                           ) // ..

  .custom instance void class [mscorlib]System.Reflection.AssemblyFileVersionAttribute::'.ctor'(string) =  (01 00 07 31 2E 34 2E 30 2E 30 00 00 ) // ...1.4.0.0..

  .custom instance void class [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::'.ctor'() =  (
		01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
		63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01       ) // ceptionThrows.

  .hash algorithm 0x00008004
  .ver  1:4:0:0
}
.mresource public 'badge.png'
{
}
.module SaryoPhoto.exe // GUID = {2551351B-F36A-4A02-A436-B34EC4C7FA87}

.module extern 'user32.dll'

.namespace SaryoPhoto
{
  .class public auto ansi beforefieldinit Px
  	extends [mscorlib]System.Object
  {
    .field  public  int32 W
    .field  public  int32 H
    .field  public  unsigned int8[] D

    // method line 1
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (int32 w, int32 h)  cil managed 
    {
        // Method begins at RVA 0x2050
	// Code size 37 (0x25)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 SaryoPhoto.Px::W
	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld int32 SaryoPhoto.Px::H
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.1 
	IL_0016:  ldarg.2 
	IL_0017:  mul 
	IL_0018:  ldc.i4.3 
	IL_0019:  mul 
	IL_001a:  newarr [mscorlib]System.Byte
	IL_001f:  stfld unsigned int8[] SaryoPhoto.Px::D
	IL_0024:  ret 
    } // end of method Px::.ctor

    // method line 2
    .method public static hidebysig 
           default class SaryoPhoto.Px From (class [System.Drawing]System.Drawing.Bitmap b)  cil managed 
    {
        // Method begins at RVA 0x2078
	// Code size 136 (0x88)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Px	V_0,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_1,
		int32	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0006:  ldarg.0 
	IL_0007:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_000c:  newobj instance void class SaryoPhoto.Px::'.ctor'(int32, int32)
	IL_0011:  stloc.0 
	IL_0012:  ldarg.0 
	IL_0013:  ldc.i4.0 
	IL_0014:  ldc.i4.0 
	IL_0015:  ldarg.0 
	IL_0016:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_001b:  ldarg.0 
	IL_001c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0021:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_0026:  ldc.i4.1 
	IL_0027:  ldc.i4 137224
	IL_002c:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0031:  stloc.1 
	.try { // 0
	  IL_0032:  ldc.i4.0 
	  IL_0033:  stloc.2 
	  IL_0034:  br IL_006d

	  IL_0039:  ldloc.1 
	  IL_003a:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	  IL_003f:  ldloc.2 
	  IL_0040:  ldloc.1 
	  IL_0041:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_0046:  mul 
	  IL_0047:  call native int native int::Add(native int, int32)
	  IL_004c:  ldloc.0 
	  IL_004d:  ldfld unsigned int8[] SaryoPhoto.Px::D
	  IL_0052:  ldloc.2 
	  IL_0053:  ldloc.0 
	  IL_0054:  ldfld int32 SaryoPhoto.Px::W
	  IL_0059:  mul 
	  IL_005a:  ldc.i4.3 
	  IL_005b:  mul 
	  IL_005c:  ldloc.0 
	  IL_005d:  ldfld int32 SaryoPhoto.Px::W
	  IL_0062:  ldc.i4.3 
	  IL_0063:  mul 
	  IL_0064:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(native int, unsigned int8[], int32, int32)
	  IL_0069:  ldloc.2 
	  IL_006a:  ldc.i4.1 
	  IL_006b:  add 
	  IL_006c:  stloc.2 
	  IL_006d:  ldloc.2 
	  IL_006e:  ldarg.0 
	  IL_006f:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_0074:  blt IL_0039

	  IL_0079:  leave IL_0086

	} // end .try 0
	finally  { // 0
	  IL_007e:  ldarg.0 
	  IL_007f:  ldloc.1 
	  IL_0080:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	  IL_0085:  endfinally 
	} // end handler 0
	IL_0086:  ldloc.0 
	IL_0087:  ret 
    } // end of method Px::From

    // method line 3
    .method public hidebysig 
           instance default class SaryoPhoto.Px Rotate (int32 quarter, [opt] bool flipX)  cil managed 
    {
	.param [2] = bool(false)
        // Method begins at RVA 0x211c
	// Code size 219 (0xdb)
	.maxstack 4
	.locals init (
		class SaryoPhoto.Px/'<Rotate>c__AnonStorey0'	V_0,
		int32	V_1,
		class SaryoPhoto.Px	V_2)
	IL_0000:  newobj instance void class SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.2 
	IL_0008:  stfld bool SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::flipX
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_0014:  ldloc.0 
	IL_0015:  ldloc.0 
	IL_0016:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_001b:  ldc.i4.4 
	IL_001c:  rem 
	IL_001d:  ldc.i4.4 
	IL_001e:  add 
	IL_001f:  ldc.i4.4 
	IL_0020:  rem 
	IL_0021:  stfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_0026:  ldloc.0 
	IL_0027:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_002c:  brtrue IL_003e

	IL_0031:  ldloc.0 
	IL_0032:  ldfld bool SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::flipX
	IL_0037:  brtrue IL_003e

	IL_003c:  ldarg.0 
	IL_003d:  ret 
	IL_003e:  ldloc.0 
	IL_003f:  ldloc.0 
	IL_0040:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_0045:  ldc.i4.2 
	IL_0046:  rem 
	IL_0047:  ldc.i4.1 
	IL_0048:  bne.un IL_0058

	IL_004d:  ldarg.0 
	IL_004e:  ldfld int32 SaryoPhoto.Px::H
	IL_0053:  br IL_005e

	IL_0058:  ldarg.0 
	IL_0059:  ldfld int32 SaryoPhoto.Px::W
	IL_005e:  stfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::nw
	IL_0063:  ldloc.0 
	IL_0064:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_0069:  ldc.i4.2 
	IL_006a:  rem 
	IL_006b:  ldc.i4.1 
	IL_006c:  bne.un IL_007c

	IL_0071:  ldarg.0 
	IL_0072:  ldfld int32 SaryoPhoto.Px::W
	IL_0077:  br IL_0082

	IL_007c:  ldarg.0 
	IL_007d:  ldfld int32 SaryoPhoto.Px::H
	IL_0082:  stloc.1 
	IL_0083:  ldloc.0 
	IL_0084:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::nw
	IL_0089:  ldloc.1 
	IL_008a:  newobj instance void class SaryoPhoto.Px::'.ctor'(int32, int32)
	IL_008f:  stloc.2 
	IL_0090:  ldloc.0 
	IL_0091:  ldarg.0 
	IL_0092:  ldfld int32 SaryoPhoto.Px::W
	IL_0097:  stfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::w
	IL_009c:  ldloc.0 
	IL_009d:  ldarg.0 
	IL_009e:  ldfld int32 SaryoPhoto.Px::H
	IL_00a3:  stfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::h
	IL_00a8:  ldloc.0 
	IL_00a9:  ldarg.0 
	IL_00aa:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00af:  stfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::S
	IL_00b4:  ldloc.0 
	IL_00b5:  ldloc.2 
	IL_00b6:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00bb:  stfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::O
	IL_00c0:  ldc.i4.0 
	IL_00c1:  ldloc.0 
	IL_00c2:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::h
	IL_00c7:  ldloc.0 
	IL_00c8:  ldftn instance void class SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::'<>m__0'(int32)
	IL_00ce:  newobj instance void class [mscorlib]System.Action`1<int32>::'.ctor'(object, native int)
	IL_00d3:  call valuetype [mscorlib]System.Threading.Tasks.ParallelLoopResult class [mscorlib]System.Threading.Tasks.Parallel::For(int32, int32, class [mscorlib]System.Action`1<int32>)
	IL_00d8:  pop 
	IL_00d9:  ldloc.2 
	IL_00da:  ret 
    } // end of method Px::Rotate

    // method line 4
    .method public hidebysig 
           instance default class [System.Drawing]System.Drawing.Bitmap ToBitmap ([opt] float32 dpiX, [opt] float32 dpiY)  cil managed 
    {
	.param [1] = float32(0.)
	.param [2] = float32(0.)
        // Method begins at RVA 0x2204
	// Code size 171 (0xab)
	.maxstack 5
	.locals init (
		class [System.Drawing]System.Drawing.Bitmap	V_0,
		class [System.Drawing]System.Drawing.Imaging.BitmapData	V_1,
		int32	V_2)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoPhoto.Px::W
	IL_0006:  ldarg.0 
	IL_0007:  ldfld int32 SaryoPhoto.Px::H
	IL_000c:  ldc.i4 137224
	IL_0011:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0016:  stloc.0 
	IL_0017:  ldloc.0 
	IL_0018:  ldc.i4.0 
	IL_0019:  ldc.i4.0 
	IL_001a:  ldarg.0 
	IL_001b:  ldfld int32 SaryoPhoto.Px::W
	IL_0020:  ldarg.0 
	IL_0021:  ldfld int32 SaryoPhoto.Px::H
	IL_0026:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_002b:  ldc.i4.2 
	IL_002c:  ldc.i4 137224
	IL_0031:  callvirt instance class [System.Drawing]System.Drawing.Imaging.BitmapData class [System.Drawing]System.Drawing.Bitmap::LockBits(valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Imaging.ImageLockMode, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_0036:  stloc.1 
	.try { // 0
	  IL_0037:  ldc.i4.0 
	  IL_0038:  stloc.2 
	  IL_0039:  br IL_0072

	  IL_003e:  ldarg.0 
	  IL_003f:  ldfld unsigned int8[] SaryoPhoto.Px::D
	  IL_0044:  ldloc.2 
	  IL_0045:  ldarg.0 
	  IL_0046:  ldfld int32 SaryoPhoto.Px::W
	  IL_004b:  mul 
	  IL_004c:  ldc.i4.3 
	  IL_004d:  mul 
	  IL_004e:  ldloc.1 
	  IL_004f:  callvirt instance native int class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Scan0()
	  IL_0054:  ldloc.2 
	  IL_0055:  ldloc.1 
	  IL_0056:  callvirt instance int32 class [System.Drawing]System.Drawing.Imaging.BitmapData::get_Stride()
	  IL_005b:  mul 
	  IL_005c:  call native int native int::Add(native int, int32)
	  IL_0061:  ldarg.0 
	  IL_0062:  ldfld int32 SaryoPhoto.Px::W
	  IL_0067:  ldc.i4.3 
	  IL_0068:  mul 
	  IL_0069:  call void class [mscorlib]System.Runtime.InteropServices.Marshal::Copy(unsigned int8[], int32, native int, int32)
	  IL_006e:  ldloc.2 
	  IL_006f:  ldc.i4.1 
	  IL_0070:  add 
	  IL_0071:  stloc.2 
	  IL_0072:  ldloc.2 
	  IL_0073:  ldarg.0 
	  IL_0074:  ldfld int32 SaryoPhoto.Px::H
	  IL_0079:  blt IL_003e

	  IL_007e:  leave IL_008b

	} // end .try 0
	finally  { // 0
	  IL_0083:  ldloc.0 
	  IL_0084:  ldloc.1 
	  IL_0085:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::UnlockBits(class [System.Drawing]System.Drawing.Imaging.BitmapData)
	  IL_008a:  endfinally 
	} // end handler 0
	IL_008b:  ldarg.1 
	IL_008c:  ldc.r4 50.
	IL_0091:  blt.un IL_00a9

	IL_0096:  ldarg.2 
	IL_0097:  ldc.r4 50.
	IL_009c:  blt.un IL_00a9

	IL_00a1:  ldloc.0 
	IL_00a2:  ldarg.1 
	IL_00a3:  ldarg.2 
	IL_00a4:  callvirt instance void class [System.Drawing]System.Drawing.Bitmap::SetResolution(float32, float32)
	IL_00a9:  ldloc.0 
	IL_00aa:  ret 
    } // end of method Px::ToBitmap

  .class nested public auto ansi sealed beforefieldinit '<Rotate>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 w
    .field  public  bool flipX
    .field  public  int32 quarter
    .field  public  int32 h
    .field  public  int32 nw
    .field  public  unsigned int8[] S
    .field  public  unsigned int8[] O

    // method line 256
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x22cc
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Rotate>c__AnonStorey0::.ctor

    // method line 257
    .method public hidebysig 
           instance default void '<>m__0' (int32 y)  cil managed 
    {
        // Method begins at RVA 0x22d4
	// Code size 244 (0xf4)
	.maxstack 5
	.locals init (
		int32	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  br IL_00e7

	IL_0007:  ldarg.0 
	IL_0008:  ldfld bool SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::flipX
	IL_000d:  brfalse IL_0021

	IL_0012:  ldarg.0 
	IL_0013:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::w
	IL_0018:  ldc.i4.1 
	IL_0019:  sub 
	IL_001a:  ldloc.0 
	IL_001b:  sub 
	IL_001c:  br IL_0022

	IL_0021:  ldloc.0 
	IL_0022:  stloc.1 
	IL_0023:  ldarg.0 
	IL_0024:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_0029:  brtrue IL_0037

	IL_002e:  ldloc.0 
	IL_002f:  stloc.2 
	IL_0030:  ldarg.1 
	IL_0031:  stloc.3 
	IL_0032:  br IL_0089

	IL_0037:  ldarg.0 
	IL_0038:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_003d:  ldc.i4.1 
	IL_003e:  bne.un IL_0055

	IL_0043:  ldarg.0 
	IL_0044:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::h
	IL_0049:  ldc.i4.1 
	IL_004a:  sub 
	IL_004b:  ldarg.1 
	IL_004c:  sub 
	IL_004d:  stloc.2 
	IL_004e:  ldloc.0 
	IL_004f:  stloc.3 
	IL_0050:  br IL_0089

	IL_0055:  ldarg.0 
	IL_0056:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::quarter
	IL_005b:  ldc.i4.2 
	IL_005c:  bne.un IL_007c

	IL_0061:  ldarg.0 
	IL_0062:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::w
	IL_0067:  ldc.i4.1 
	IL_0068:  sub 
	IL_0069:  ldloc.0 
	IL_006a:  sub 
	IL_006b:  stloc.2 
	IL_006c:  ldarg.0 
	IL_006d:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::h
	IL_0072:  ldc.i4.1 
	IL_0073:  sub 
	IL_0074:  ldarg.1 
	IL_0075:  sub 
	IL_0076:  stloc.3 
	IL_0077:  br IL_0089

	IL_007c:  ldarg.1 
	IL_007d:  stloc.2 
	IL_007e:  ldarg.0 
	IL_007f:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::w
	IL_0084:  ldc.i4.1 
	IL_0085:  sub 
	IL_0086:  ldloc.0 
	IL_0087:  sub 
	IL_0088:  stloc.3 
	IL_0089:  ldarg.1 
	IL_008a:  ldarg.0 
	IL_008b:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::w
	IL_0090:  mul 
	IL_0091:  ldloc.1 
	IL_0092:  add 
	IL_0093:  ldc.i4.3 
	IL_0094:  mul 
	IL_0095:  stloc.s 4
	IL_0097:  ldloc.3 
	IL_0098:  ldarg.0 
	IL_0099:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::nw
	IL_009e:  mul 
	IL_009f:  ldloc.2 
	IL_00a0:  add 
	IL_00a1:  ldc.i4.3 
	IL_00a2:  mul 
	IL_00a3:  stloc.s 5
	IL_00a5:  ldarg.0 
	IL_00a6:  ldfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::O
	IL_00ab:  ldloc.s 5
	IL_00ad:  ldarg.0 
	IL_00ae:  ldfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::S
	IL_00b3:  ldloc.s 4
	IL_00b5:  ldelem.u1 
	IL_00b6:  stelem.i1 
	IL_00b7:  ldarg.0 
	IL_00b8:  ldfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::O
	IL_00bd:  ldloc.s 5
	IL_00bf:  ldc.i4.1 
	IL_00c0:  add 
	IL_00c1:  ldarg.0 
	IL_00c2:  ldfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::S
	IL_00c7:  ldloc.s 4
	IL_00c9:  ldc.i4.1 
	IL_00ca:  add 
	IL_00cb:  ldelem.u1 
	IL_00cc:  stelem.i1 
	IL_00cd:  ldarg.0 
	IL_00ce:  ldfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::O
	IL_00d3:  ldloc.s 5
	IL_00d5:  ldc.i4.2 
	IL_00d6:  add 
	IL_00d7:  ldarg.0 
	IL_00d8:  ldfld unsigned int8[] SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::S
	IL_00dd:  ldloc.s 4
	IL_00df:  ldc.i4.2 
	IL_00e0:  add 
	IL_00e1:  ldelem.u1 
	IL_00e2:  stelem.i1 
	IL_00e3:  ldloc.0 
	IL_00e4:  ldc.i4.1 
	IL_00e5:  add 
	IL_00e6:  stloc.0 
	IL_00e7:  ldloc.0 
	IL_00e8:  ldarg.0 
	IL_00e9:  ldfld int32 SaryoPhoto.Px/'<Rotate>c__AnonStorey0'::w
	IL_00ee:  blt IL_0007

	IL_00f3:  ret 
    } // end of method <Rotate>c__AnonStorey0::<>m__0

  } // end of class <Rotate>c__AnonStorey0

  } // end of class SaryoPhoto.Px
}

.namespace SaryoPhoto
{
  .class public auto ansi abstract sealed beforefieldinit Img
  	extends [mscorlib]System.Object
  {
    .field  public static initonly  string[] Exts
    .field  public static  class [mscorlib]System.Func`2<float32,float32> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> '<>f__am$cache2'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> '<>f__am$cache3'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> '<>f__am$cache4'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 5
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap Load (string path, [out] float32& dpiX, [out] float32& dpiY)  cil managed 
    {
        // Method begins at RVA 0x23d4
	// Code size 541 (0x21d)
	.maxstack 6
	.locals init (
		unsigned int8[]	V_0,
		class [mscorlib]System.IO.FileStream	V_1,
		class [mscorlib]System.IO.MemoryStream	V_2,
		class [mscorlib]System.IO.MemoryStream	V_3,
		class [System.Drawing]System.Drawing.Image	V_4,
		class [System.Drawing]System.Drawing.Bitmap	V_5,
		class [System.Drawing]System.Drawing.Graphics	V_6,
		int32	V_7,
		unsigned int8[]	V_8,
		int32	V_9,
		bool	V_10,
		class [System.Drawing]System.Drawing.Bitmap	V_11,
		float32	V_12,
		class [System.Drawing]System.Drawing.Bitmap	V_13)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.3 
	IL_0002:  ldc.i4.1 
	IL_0003:  ldc.i4.3 
	IL_0004:  newobj instance void class [mscorlib]System.IO.FileStream::'.ctor'(string, valuetype [mscorlib]System.IO.FileMode, valuetype [mscorlib]System.IO.FileAccess, valuetype [mscorlib]System.IO.FileShare)
	IL_0009:  stloc.1 
	.try { // 1
	  IL_000a:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'()
	  IL_000f:  stloc.2 
	  .try { // 0
	    IL_0010:  ldloc.1 
	    IL_0011:  ldloc.2 
	    IL_0012:  callvirt instance void class [mscorlib]System.IO.Stream::CopyTo(class [mscorlib]System.IO.Stream)
	    IL_0017:  ldloc.2 
	    IL_0018:  callvirt instance unsigned int8[] class [mscorlib]System.IO.MemoryStream::ToArray()
	    IL_001d:  stloc.0 
	    IL_001e:  leave IL_0030

	  } // end .try 0
	  finally  { // 0
	    IL_0023:  ldloc.2 
	    IL_0024:  brfalse IL_002f

	    IL_0029:  ldloc.2 
	    IL_002a:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_002f:  endfinally 
	  } // end handler 0
	  IL_0030:  leave IL_0042

	} // end .try 1
	finally  { // 1
	  IL_0035:  ldloc.1 
	  IL_0036:  brfalse IL_0041

	  IL_003b:  ldloc.1 
	  IL_003c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0041:  endfinally 
	} // end handler 1
	IL_0042:  ldloc.0 
	IL_0043:  newobj instance void class [mscorlib]System.IO.MemoryStream::'.ctor'(unsigned int8[])
	IL_0048:  stloc.3 
	.try { // 5
	  IL_0049:  ldloc.3 
	  IL_004a:  ldc.i4.0 
	  IL_004b:  ldc.i4.0 
	  IL_004c:  call class [System.Drawing]System.Drawing.Image class [System.Drawing]System.Drawing.Image::FromStream(class [mscorlib]System.IO.Stream, bool, bool)
	  IL_0051:  stloc.s 4
	  .try { // 4
	    IL_0053:  ldarg.1 
	    IL_0054:  ldloc.s 4
	    IL_0056:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_HorizontalResolution()
	    IL_005b:  stind.r4 
	    IL_005c:  ldarg.2 
	    IL_005d:  ldloc.s 4
	    IL_005f:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_VerticalResolution()
	    IL_0064:  stind.r4 
	    IL_0065:  ldloc.s 4
	    IL_0067:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	    IL_006c:  ldloc.s 4
	    IL_006e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	    IL_0073:  ldc.i4 137224
	    IL_0078:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	    IL_007d:  stloc.s 5
	    IL_007f:  ldloc.s 5
	    IL_0081:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	    IL_0086:  stloc.s 6
	    .try { // 2
	      IL_0088:  ldloc.s 6
	      IL_008a:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	      IL_008f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	      IL_0094:  ldloc.s 6
	      IL_0096:  ldc.i4.5 
	      IL_0097:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	      IL_009c:  ldloc.s 6
	      IL_009e:  ldloc.s 4
	      IL_00a0:  ldc.i4.0 
	      IL_00a1:  ldc.i4.0 
	      IL_00a2:  ldloc.s 4
	      IL_00a4:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	      IL_00a9:  ldloc.s 4
	      IL_00ab:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	      IL_00b0:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	      IL_00b5:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle)
	      IL_00ba:  leave IL_00ce

	    } // end .try 2
	    finally  { // 2
	      IL_00bf:  ldloc.s 6
	      IL_00c1:  brfalse IL_00cd

	      IL_00c6:  ldloc.s 6
	      IL_00c8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_00cd:  endfinally 
	    } // end handler 2
	    IL_00ce:  ldc.i4.1 
	    IL_00cf:  stloc.s 7
	    .try { // 3
	      IL_00d1:  ldloc.s 4
	      IL_00d3:  callvirt instance int32[] class [System.Drawing]System.Drawing.Image::get_PropertyIdList()
	      IL_00d8:  ldc.i4 274
	      IL_00dd:  call bool class [System.Core]System.Linq.Enumerable::Contains<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, !!0)
	      IL_00e2:  brfalse IL_012b

	      IL_00e7:  ldloc.s 4
	      IL_00e9:  ldc.i4 274
	      IL_00ee:  callvirt instance class [System.Drawing]System.Drawing.Imaging.PropertyItem class [System.Drawing]System.Drawing.Image::GetPropertyItem(int32)
	      IL_00f3:  callvirt instance unsigned int8[] class [System.Drawing]System.Drawing.Imaging.PropertyItem::get_Value()
	      IL_00f8:  stloc.s 8
	      IL_00fa:  ldloc.s 8
	      IL_00fc:  ldc.i4.0 
	      IL_00fd:  call unsigned int16 class [mscorlib]System.BitConverter::ToUInt16(unsigned int8[], int32)
	      IL_0102:  stloc.s 7
	      IL_0104:  ldloc.s 7
	      IL_0106:  ldc.i4.1 
	      IL_0107:  blt IL_0114

	      IL_010c:  ldloc.s 7
	      IL_010e:  ldc.i4.8 
	      IL_010f:  ble IL_012b

	      IL_0114:  ldloc.s 8
	      IL_0116:  ldlen 
	      IL_0117:  conv.i4 
	      IL_0118:  ldc.i4.2 
	      IL_0119:  blt IL_012b

	      IL_011e:  ldloc.s 8
	      IL_0120:  ldc.i4.0 
	      IL_0121:  ldelem.u1 
	      IL_0122:  ldc.i4.8 
	      IL_0123:  shl 
	      IL_0124:  ldloc.s 8
	      IL_0126:  ldc.i4.1 
	      IL_0127:  ldelem.u1 
	      IL_0128:  or 
	      IL_0129:  stloc.s 7
	      IL_012b:  leave IL_0136

	    } // end .try 3
	    catch class [mscorlib]System.Object { // 3
	      IL_0130:  pop 
	      IL_0131:  leave IL_0136

	    } // end handler 3
	    IL_0136:  ldc.i4.0 
	    IL_0137:  stloc.s 9
	    IL_0139:  ldc.i4.0 
	    IL_013a:  stloc.s 10
	    IL_013c:  ldloc.s 7
	    IL_013e:  ldc.i4.2 
	    IL_013f:  sub 
	    IL_0140:  switch (
	      IL_0166,
	      IL_016e,
	      IL_0176,
	      IL_0181,
	      IL_018c,
	      IL_0194,
	      IL_019f)
	    IL_0161:  br IL_01a7

	    IL_0166:  ldc.i4.1 
	    IL_0167:  stloc.s 10
	    IL_0169:  leave IL_01a7

	    IL_016e:  ldc.i4.2 
	    IL_016f:  stloc.s 9
	    IL_0171:  leave IL_01a7

	    IL_0176:  ldc.i4.2 
	    IL_0177:  stloc.s 9
	    IL_0179:  ldc.i4.1 
	    IL_017a:  stloc.s 10
	    IL_017c:  leave IL_01a7

	    IL_0181:  ldc.i4.1 
	    IL_0182:  stloc.s 9
	    IL_0184:  ldc.i4.1 
	    IL_0185:  stloc.s 10
	    IL_0187:  leave IL_01a7

	    IL_018c:  ldc.i4.1 
	    IL_018d:  stloc.s 9
	    IL_018f:  leave IL_01a7

	    IL_0194:  ldc.i4.3 
	    IL_0195:  stloc.s 9
	    IL_0197:  ldc.i4.1 
	    IL_0198:  stloc.s 10
	    IL_019a:  leave IL_01a7

	    IL_019f:  ldc.i4.3 
	    IL_01a0:  stloc.s 9
	    IL_01a2:  leave IL_01a7

	    IL_01a7:  ldloc.s 9
	    IL_01a9:  brtrue IL_01b5

	    IL_01ae:  ldloc.s 10
	    IL_01b0:  brfalse IL_01e1

	    IL_01b5:  ldloc.s 5
	    IL_01b7:  call class SaryoPhoto.Px class SaryoPhoto.Px::From(class [System.Drawing]System.Drawing.Bitmap)
	    IL_01bc:  ldloc.s 9
	    IL_01be:  ldloc.s 10
	    IL_01c0:  callvirt instance class SaryoPhoto.Px class SaryoPhoto.Px::Rotate(int32, bool)
	    IL_01c5:  ldc.r4 0.
	    IL_01ca:  ldc.r4 0.
	    IL_01cf:  callvirt instance class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Px::ToBitmap(float32, float32)
	    IL_01d4:  stloc.s 11
	    IL_01d6:  ldloc.s 5
	    IL_01d8:  callvirt instance void class [System.Drawing]System.Drawing.Image::Dispose()
	    IL_01dd:  ldloc.s 11
	    IL_01df:  stloc.s 5
	    IL_01e1:  ldloc.s 7
	    IL_01e3:  ldc.i4.5 
	    IL_01e4:  blt IL_01f5

	    IL_01e9:  ldarg.1 
	    IL_01ea:  ldind.r4 
	    IL_01eb:  stloc.s 12
	    IL_01ed:  ldarg.1 
	    IL_01ee:  ldarg.2 
	    IL_01ef:  ldind.r4 
	    IL_01f0:  stind.r4 
	    IL_01f1:  ldarg.2 
	    IL_01f2:  ldloc.s 12
	    IL_01f4:  stind.r4 
	    IL_01f5:  ldloc.s 5
	    IL_01f7:  stloc.s 13
	    IL_01f9:  leave IL_021a

	  } // end .try 4
	  finally  { // 4
	    IL_01fe:  ldloc.s 4
	    IL_0200:  brfalse IL_020c

	    IL_0205:  ldloc.s 4
	    IL_0207:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_020c:  endfinally 
	  } // end handler 4
	} // end .try 5
	finally  { // 5
	  IL_020d:  ldloc.3 
	  IL_020e:  brfalse IL_0219

	  IL_0213:  ldloc.3 
	  IL_0214:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0219:  endfinally 
	} // end handler 5
	IL_021a:  ldloc.s 13
	IL_021c:  ret 
    } // end of method Img::Load

    // method line 6
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap Rotated (class [System.Drawing]System.Drawing.Bitmap b, int32 quarter)  cil managed 
    {
        // Method begins at RVA 0x2694
	// Code size 53 (0x35)
	.maxstack 3
	.locals init (
		class [System.Drawing]System.Drawing.Bitmap	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.4 
	IL_0002:  rem 
	IL_0003:  ldc.i4.4 
	IL_0004:  add 
	IL_0005:  ldc.i4.4 
	IL_0006:  rem 
	IL_0007:  brtrue IL_000e

	IL_000c:  ldarg.0 
	IL_000d:  ret 
	IL_000e:  ldarg.0 
	IL_000f:  call class SaryoPhoto.Px class SaryoPhoto.Px::From(class [System.Drawing]System.Drawing.Bitmap)
	IL_0014:  ldarg.1 
	IL_0015:  ldc.i4.0 
	IL_0016:  callvirt instance class SaryoPhoto.Px class SaryoPhoto.Px::Rotate(int32, bool)
	IL_001b:  ldarg.0 
	IL_001c:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_HorizontalResolution()
	IL_0021:  ldarg.0 
	IL_0022:  callvirt instance float32 class [System.Drawing]System.Drawing.Image::get_VerticalResolution()
	IL_0027:  callvirt instance class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Px::ToBitmap(float32, float32)
	IL_002c:  stloc.0 
	IL_002d:  ldarg.0 
	IL_002e:  callvirt instance void class [System.Drawing]System.Drawing.Image::Dispose()
	IL_0033:  ldloc.0 
	IL_0034:  ret 
    } // end of method Img::Rotated

    // method line 7
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap Shrink (class [System.Drawing]System.Drawing.Image src, int32 maxSide)  cil managed 
    {
        // Method begins at RVA 0x26d8
	// Code size 208 (0xd0)
	.maxstack 9
	.locals init (
		float64	V_0,
		int32	V_1,
		int32	V_2,
		class [System.Drawing]System.Drawing.Bitmap	V_3,
		class [System.Drawing]System.Drawing.Graphics	V_4,
		class [System.Drawing]System.Drawing.Imaging.ImageAttributes	V_5)
	IL_0000:  ldc.r8 1.
	IL_0009:  ldarg.1 
	IL_000a:  conv.r8 
	IL_000b:  ldarg.0 
	IL_000c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0011:  ldarg.0 
	IL_0012:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0017:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_001c:  conv.r8 
	IL_001d:  div 
	IL_001e:  call float64 class [mscorlib]System.Math::Min(float64, float64)
	IL_0023:  stloc.0 
	IL_0024:  ldc.i4.1 
	IL_0025:  ldarg.0 
	IL_0026:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_002b:  conv.r8 
	IL_002c:  ldloc.0 
	IL_002d:  mul 
	IL_002e:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0033:  conv.i4 
	IL_0034:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0039:  stloc.1 
	IL_003a:  ldc.i4.1 
	IL_003b:  ldarg.0 
	IL_003c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0041:  conv.r8 
	IL_0042:  ldloc.0 
	IL_0043:  mul 
	IL_0044:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0049:  conv.i4 
	IL_004a:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_004f:  stloc.2 
	IL_0050:  ldloc.1 
	IL_0051:  ldloc.2 
	IL_0052:  ldc.i4 137224
	IL_0057:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_005c:  stloc.3 
	IL_005d:  ldloc.3 
	IL_005e:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	IL_0063:  stloc.s 4
	.try { // 1
	  IL_0065:  ldloc.s 4
	  IL_0067:  ldc.i4.7 
	  IL_0068:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	  IL_006d:  ldloc.s 4
	  IL_006f:  ldc.i4.2 
	  IL_0070:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_PixelOffsetMode(valuetype [System.Drawing]System.Drawing.Drawing2D.PixelOffsetMode)
	  IL_0075:  newobj instance void class [System.Drawing]System.Drawing.Imaging.ImageAttributes::'.ctor'()
	  IL_007a:  stloc.s 5
	  .try { // 0
	    IL_007c:  ldloc.s 5
	    IL_007e:  ldc.i4.3 
	    IL_007f:  callvirt instance void class [System.Drawing]System.Drawing.Imaging.ImageAttributes::SetWrapMode(valuetype [System.Drawing]System.Drawing.Drawing2D.WrapMode)
	    IL_0084:  ldloc.s 4
	    IL_0086:  ldarg.0 
	    IL_0087:  ldc.i4.0 
	    IL_0088:  ldc.i4.0 
	    IL_0089:  ldloc.1 
	    IL_008a:  ldloc.2 
	    IL_008b:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	    IL_0090:  ldc.i4.0 
	    IL_0091:  ldc.i4.0 
	    IL_0092:  ldarg.0 
	    IL_0093:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	    IL_0098:  ldarg.0 
	    IL_0099:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	    IL_009e:  ldc.i4.2 
	    IL_009f:  ldloc.s 5
	    IL_00a1:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle, int32, int32, int32, int32, valuetype [System.Drawing]System.Drawing.GraphicsUnit, class [System.Drawing]System.Drawing.Imaging.ImageAttributes)
	    IL_00a6:  leave IL_00ba

	  } // end .try 0
	  finally  { // 0
	    IL_00ab:  ldloc.s 5
	    IL_00ad:  brfalse IL_00b9

	    IL_00b2:  ldloc.s 5
	    IL_00b4:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00b9:  endfinally 
	  } // end handler 0
	  IL_00ba:  leave IL_00ce

	} // end .try 1
	finally  { // 1
	  IL_00bf:  ldloc.s 4
	  IL_00c1:  brfalse IL_00cd

	  IL_00c6:  ldloc.s 4
	  IL_00c8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00cd:  endfinally 
	} // end handler 1
	IL_00ce:  ldloc.3 
	IL_00cf:  ret 
    } // end of method Img::Shrink

    // method line 8
    .method public static hidebysig 
           default float64[] Homography (valuetype [System.Drawing]System.Drawing.PointF[] s, valuetype [System.Drawing]System.Drawing.PointF[] d)  cil managed 
    {
        // Method begins at RVA 0x27d0
	// Code size 678 (0x2a6)
	.maxstack 6
	.locals init (
		float64[0...,0...]	V_0,
		int32	V_1,
		float64	V_2,
		float64	V_3,
		float64	V_4,
		float64	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		float64	V_11,
		float64	V_12,
		int32	V_13,
		int32	V_14,
		float64	V_15,
		int32	V_16,
		float64[]	V_17,
		int32	V_18)
	IL_0000:  ldc.i4.8 
	IL_0001:  ldc.i4.s 0x09
	IL_0003:  newobj instance void float64[,]::'.ctor'(int32, int32)
	IL_0008:  stloc.0 
	IL_0009:  ldc.i4.0 
	IL_000a:  stloc.1 
	IL_000b:  br IL_00f9

	IL_0010:  ldarg.0 
	IL_0011:  ldloc.1 
	IL_0012:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0017:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_001c:  conv.r8 
	IL_001d:  stloc.2 
	IL_001e:  ldarg.0 
	IL_001f:  ldloc.1 
	IL_0020:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0025:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_002a:  conv.r8 
	IL_002b:  stloc.3 
	IL_002c:  ldarg.1 
	IL_002d:  ldloc.1 
	IL_002e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0033:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0038:  conv.r8 
	IL_0039:  stloc.s 4
	IL_003b:  ldarg.1 
	IL_003c:  ldloc.1 
	IL_003d:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0042:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0047:  conv.r8 
	IL_0048:  stloc.s 5
	IL_004a:  ldloc.1 
	IL_004b:  ldc.i4.2 
	IL_004c:  mul 
	IL_004d:  stloc.s 6
	IL_004f:  ldloc.0 
	IL_0050:  ldloc.s 6
	IL_0052:  ldc.i4.0 
	IL_0053:  ldloc.2 
	IL_0054:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0059:  ldloc.0 
	IL_005a:  ldloc.s 6
	IL_005c:  ldc.i4.1 
	IL_005d:  ldloc.3 
	IL_005e:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0063:  ldloc.0 
	IL_0064:  ldloc.s 6
	IL_0066:  ldc.i4.2 
	IL_0067:  ldc.r8 1.
	IL_0070:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0075:  ldloc.0 
	IL_0076:  ldloc.s 6
	IL_0078:  ldc.i4.6 
	IL_0079:  ldloc.s 4
	IL_007b:  neg 
	IL_007c:  ldloc.2 
	IL_007d:  mul 
	IL_007e:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0083:  ldloc.0 
	IL_0084:  ldloc.s 6
	IL_0086:  ldc.i4.7 
	IL_0087:  ldloc.s 4
	IL_0089:  neg 
	IL_008a:  ldloc.3 
	IL_008b:  mul 
	IL_008c:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0091:  ldloc.0 
	IL_0092:  ldloc.s 6
	IL_0094:  ldc.i4.8 
	IL_0095:  ldloc.s 4
	IL_0097:  call instance void float64[,]::Set(int32, int32, float64)
	IL_009c:  ldloc.0 
	IL_009d:  ldloc.s 6
	IL_009f:  ldc.i4.1 
	IL_00a0:  add 
	IL_00a1:  ldc.i4.3 
	IL_00a2:  ldloc.2 
	IL_00a3:  call instance void float64[,]::Set(int32, int32, float64)
	IL_00a8:  ldloc.0 
	IL_00a9:  ldloc.s 6
	IL_00ab:  ldc.i4.1 
	IL_00ac:  add 
	IL_00ad:  ldc.i4.4 
	IL_00ae:  ldloc.3 
	IL_00af:  call instance void float64[,]::Set(int32, int32, float64)
	IL_00b4:  ldloc.0 
	IL_00b5:  ldloc.s 6
	IL_00b7:  ldc.i4.1 
	IL_00b8:  add 
	IL_00b9:  ldc.i4.5 
	IL_00ba:  ldc.r8 1.
	IL_00c3:  call instance void float64[,]::Set(int32, int32, float64)
	IL_00c8:  ldloc.0 
	IL_00c9:  ldloc.s 6
	IL_00cb:  ldc.i4.1 
	IL_00cc:  add 
	IL_00cd:  ldc.i4.6 
	IL_00ce:  ldloc.s 5
	IL_00d0:  neg 
	IL_00d1:  ldloc.2 
	IL_00d2:  mul 
	IL_00d3:  call instance void float64[,]::Set(int32, int32, float64)
	IL_00d8:  ldloc.0 
	IL_00d9:  ldloc.s 6
	IL_00db:  ldc.i4.1 
	IL_00dc:  add 
	IL_00dd:  ldc.i4.7 
	IL_00de:  ldloc.s 5
	IL_00e0:  neg 
	IL_00e1:  ldloc.3 
	IL_00e2:  mul 
	IL_00e3:  call instance void float64[,]::Set(int32, int32, float64)
	IL_00e8:  ldloc.0 
	IL_00e9:  ldloc.s 6
	IL_00eb:  ldc.i4.1 
	IL_00ec:  add 
	IL_00ed:  ldc.i4.8 
	IL_00ee:  ldloc.s 5
	IL_00f0:  call instance void float64[,]::Set(int32, int32, float64)
	IL_00f5:  ldloc.1 
	IL_00f6:  ldc.i4.1 
	IL_00f7:  add 
	IL_00f8:  stloc.1 
	IL_00f9:  ldloc.1 
	IL_00fa:  ldc.i4.4 
	IL_00fb:  blt IL_0010

	IL_0100:  ldc.i4.0 
	IL_0101:  stloc.s 7
	IL_0103:  br IL_0261

	IL_0108:  ldloc.s 7
	IL_010a:  stloc.s 8
	IL_010c:  ldloc.s 7
	IL_010e:  ldc.i4.1 
	IL_010f:  add 
	IL_0110:  stloc.s 9
	IL_0112:  br IL_0144

	IL_0117:  ldloc.0 
	IL_0118:  ldloc.s 9
	IL_011a:  ldloc.s 7
	IL_011c:  call instance float64 float64[,]::Get(int32, int32)
	IL_0121:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_0126:  ldloc.0 
	IL_0127:  ldloc.s 8
	IL_0129:  ldloc.s 7
	IL_012b:  call instance float64 float64[,]::Get(int32, int32)
	IL_0130:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_0135:  ble.un IL_013e

	IL_013a:  ldloc.s 9
	IL_013c:  stloc.s 8
	IL_013e:  ldloc.s 9
	IL_0140:  ldc.i4.1 
	IL_0141:  add 
	IL_0142:  stloc.s 9
	IL_0144:  ldloc.s 9
	IL_0146:  ldc.i4.8 
	IL_0147:  blt IL_0117

	IL_014c:  ldc.i4.0 
	IL_014d:  stloc.s 10
	IL_014f:  br IL_0186

	IL_0154:  ldloc.0 
	IL_0155:  ldloc.s 7
	IL_0157:  ldloc.s 10
	IL_0159:  call instance float64 float64[,]::Get(int32, int32)
	IL_015e:  stloc.s 11
	IL_0160:  ldloc.0 
	IL_0161:  ldloc.s 7
	IL_0163:  ldloc.s 10
	IL_0165:  ldloc.0 
	IL_0166:  ldloc.s 8
	IL_0168:  ldloc.s 10
	IL_016a:  call instance float64 float64[,]::Get(int32, int32)
	IL_016f:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0174:  ldloc.0 
	IL_0175:  ldloc.s 8
	IL_0177:  ldloc.s 10
	IL_0179:  ldloc.s 11
	IL_017b:  call instance void float64[,]::Set(int32, int32, float64)
	IL_0180:  ldloc.s 10
	IL_0182:  ldc.i4.1 
	IL_0183:  add 
	IL_0184:  stloc.s 10
	IL_0186:  ldloc.s 10
	IL_0188:  ldc.i4.s 0x09
	IL_018a:  blt IL_0154

	IL_018f:  ldloc.0 
	IL_0190:  ldloc.s 7
	IL_0192:  ldloc.s 7
	IL_0194:  call instance float64 float64[,]::Get(int32, int32)
	IL_0199:  stloc.s 12
	IL_019b:  ldloc.s 12
	IL_019d:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_01a2:  ldc.r8 9.9999999999999998e-13
	IL_01ab:  bge.un IL_01bb

	IL_01b0:  ldc.r8 9.9999999999999998e-13
	IL_01b9:  stloc.s 12
	IL_01bb:  ldloc.s 7
	IL_01bd:  stloc.s 13
	IL_01bf:  br IL_01da

	IL_01c4:  ldloc.0 
	IL_01c5:  ldloc.s 7
	IL_01c7:  ldloc.s 13
	IL_01c9:  call instance float64&  float64[,]::Address(int32, int32)
	IL_01ce:  dup 
	IL_01cf:  ldind.r8 
	IL_01d0:  ldloc.s 12
	IL_01d2:  div 
	IL_01d3:  stind.r8 
	IL_01d4:  ldloc.s 13
	IL_01d6:  ldc.i4.1 
	IL_01d7:  add 
	IL_01d8:  stloc.s 13
	IL_01da:  ldloc.s 13
	IL_01dc:  ldc.i4.s 0x09
	IL_01de:  blt IL_01c4

	IL_01e3:  ldc.i4.0 
	IL_01e4:  stloc.s 14
	IL_01e6:  br IL_0253

	IL_01eb:  ldloc.s 14
	IL_01ed:  ldloc.s 7
	IL_01ef:  bne.un IL_01f9

	IL_01f4:  br IL_024d

	IL_01f9:  ldloc.0 
	IL_01fa:  ldloc.s 14
	IL_01fc:  ldloc.s 7
	IL_01fe:  call instance float64 float64[,]::Get(int32, int32)
	IL_0203:  stloc.s 15
	IL_0205:  ldloc.s 15
	IL_0207:  ldc.r8 0.
	IL_0210:  bne.un IL_021a

	IL_0215:  br IL_024d

	IL_021a:  ldloc.s 7
	IL_021c:  stloc.s 16
	IL_021e:  br IL_0244

	IL_0223:  ldloc.0 
	IL_0224:  ldloc.s 14
	IL_0226:  ldloc.s 16
	IL_0228:  call instance float64&  float64[,]::Address(int32, int32)
	IL_022d:  dup 
	IL_022e:  ldind.r8 
	IL_022f:  ldloc.s 15
	IL_0231:  ldloc.0 
	IL_0232:  ldloc.s 7
	IL_0234:  ldloc.s 16
	IL_0236:  call instance float64 float64[,]::Get(int32, int32)
	IL_023b:  mul 
	IL_023c:  sub 
	IL_023d:  stind.r8 
	IL_023e:  ldloc.s 16
	IL_0240:  ldc.i4.1 
	IL_0241:  add 
	IL_0242:  stloc.s 16
	IL_0244:  ldloc.s 16
	IL_0246:  ldc.i4.s 0x09
	IL_0248:  blt IL_0223

	IL_024d:  ldloc.s 14
	IL_024f:  ldc.i4.1 
	IL_0250:  add 
	IL_0251:  stloc.s 14
	IL_0253:  ldloc.s 14
	IL_0255:  ldc.i4.8 
	IL_0256:  blt IL_01eb

	IL_025b:  ldloc.s 7
	IL_025d:  ldc.i4.1 
	IL_025e:  add 
	IL_025f:  stloc.s 7
	IL_0261:  ldloc.s 7
	IL_0263:  ldc.i4.8 
	IL_0264:  blt IL_0108

	IL_0269:  ldc.i4.s 0x09
	IL_026b:  newarr [mscorlib]System.Double
	IL_0270:  stloc.s 17
	IL_0272:  ldc.i4.0 
	IL_0273:  stloc.s 18
	IL_0275:  br IL_028e

	IL_027a:  ldloc.s 17
	IL_027c:  ldloc.s 18
	IL_027e:  ldloc.0 
	IL_027f:  ldloc.s 18
	IL_0281:  ldc.i4.8 
	IL_0282:  call instance float64 float64[,]::Get(int32, int32)
	IL_0287:  stelem.r8 
	IL_0288:  ldloc.s 18
	IL_028a:  ldc.i4.1 
	IL_028b:  add 
	IL_028c:  stloc.s 18
	IL_028e:  ldloc.s 18
	IL_0290:  ldc.i4.8 
	IL_0291:  blt IL_027a

	IL_0296:  ldloc.s 17
	IL_0298:  ldc.i4.8 
	IL_0299:  ldc.r8 1.
	IL_02a2:  stelem.r8 
	IL_02a3:  ldloc.s 17
	IL_02a5:  ret 
    } // end of method Img::Homography

    // method line 9
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF Map (float64[] h, float64 x, float64 y)  cil managed 
    {
        // Method begins at RVA 0x2a84
	// Code size 58 (0x3a)
	.maxstack 4
	.locals init (
		float64	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.6 
	IL_0002:  ldelem.r8 
	IL_0003:  ldarg.1 
	IL_0004:  mul 
	IL_0005:  ldarg.0 
	IL_0006:  ldc.i4.7 
	IL_0007:  ldelem.r8 
	IL_0008:  ldarg.2 
	IL_0009:  mul 
	IL_000a:  add 
	IL_000b:  ldarg.0 
	IL_000c:  ldc.i4.8 
	IL_000d:  ldelem.r8 
	IL_000e:  add 
	IL_000f:  stloc.0 
	IL_0010:  ldarg.0 
	IL_0011:  ldc.i4.0 
	IL_0012:  ldelem.r8 
	IL_0013:  ldarg.1 
	IL_0014:  mul 
	IL_0015:  ldarg.0 
	IL_0016:  ldc.i4.1 
	IL_0017:  ldelem.r8 
	IL_0018:  ldarg.2 
	IL_0019:  mul 
	IL_001a:  add 
	IL_001b:  ldarg.0 
	IL_001c:  ldc.i4.2 
	IL_001d:  ldelem.r8 
	IL_001e:  add 
	IL_001f:  ldloc.0 
	IL_0020:  div 
	IL_0021:  conv.r4 
	IL_0022:  ldarg.0 
	IL_0023:  ldc.i4.3 
	IL_0024:  ldelem.r8 
	IL_0025:  ldarg.1 
	IL_0026:  mul 
	IL_0027:  ldarg.0 
	IL_0028:  ldc.i4.4 
	IL_0029:  ldelem.r8 
	IL_002a:  ldarg.2 
	IL_002b:  mul 
	IL_002c:  add 
	IL_002d:  ldarg.0 
	IL_002e:  ldc.i4.5 
	IL_002f:  ldelem.r8 
	IL_0030:  add 
	IL_0031:  ldloc.0 
	IL_0032:  div 
	IL_0033:  conv.r4 
	IL_0034:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0039:  ret 
    } // end of method Img::Map

    // method line 10
    .method public static hidebysig 
           default float64 Dist (valuetype [System.Drawing]System.Drawing.PointF a, valuetype [System.Drawing]System.Drawing.PointF b)  cil managed 
    {
        // Method begins at RVA 0x2acc
	// Code size 47 (0x2f)
	.maxstack 3
	.locals init (
		float64	V_0,
		float64	V_1)
	IL_0000:  ldarga.s 0
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  ldarga.s 1
	IL_0009:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_000e:  sub 
	IL_000f:  conv.r8 
	IL_0010:  stloc.0 
	IL_0011:  ldarga.s 0
	IL_0013:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0018:  ldarga.s 1
	IL_001a:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_001f:  sub 
	IL_0020:  conv.r8 
	IL_0021:  stloc.1 
	IL_0022:  ldloc.0 
	IL_0023:  ldloc.0 
	IL_0024:  mul 
	IL_0025:  ldloc.1 
	IL_0026:  ldloc.1 
	IL_0027:  mul 
	IL_0028:  add 
	IL_0029:  call float64 class [mscorlib]System.Math::Sqrt(float64)
	IL_002e:  ret 
    } // end of method Img::Dist

    // method line 11
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.Size QuadSize (valuetype [System.Drawing]System.Drawing.PointF[] q)  cil managed 
    {
        // Method begins at RVA 0x2b08
	// Code size 160 (0xa0)
	.maxstack 4
	.locals init (
		float64	V_0,
		float64	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.0 
	IL_0002:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0007:  ldobj [System.Drawing]System.Drawing.PointF
	IL_000c:  ldarg.0 
	IL_000d:  ldc.i4.1 
	IL_000e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0013:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0018:  call float64 class SaryoPhoto.Img::Dist(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_001d:  ldarg.0 
	IL_001e:  ldc.i4.3 
	IL_001f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0024:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0029:  ldarg.0 
	IL_002a:  ldc.i4.2 
	IL_002b:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0030:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0035:  call float64 class SaryoPhoto.Img::Dist(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_003a:  call float64 class [mscorlib]System.Math::Max(float64, float64)
	IL_003f:  stloc.0 
	IL_0040:  ldarg.0 
	IL_0041:  ldc.i4.0 
	IL_0042:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0047:  ldobj [System.Drawing]System.Drawing.PointF
	IL_004c:  ldarg.0 
	IL_004d:  ldc.i4.3 
	IL_004e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0053:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0058:  call float64 class SaryoPhoto.Img::Dist(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_005d:  ldarg.0 
	IL_005e:  ldc.i4.1 
	IL_005f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0064:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0069:  ldarg.0 
	IL_006a:  ldc.i4.2 
	IL_006b:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0070:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0075:  call float64 class SaryoPhoto.Img::Dist(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_007a:  call float64 class [mscorlib]System.Math::Max(float64, float64)
	IL_007f:  stloc.1 
	IL_0080:  ldc.i4.8 
	IL_0081:  ldloc.0 
	IL_0082:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0087:  conv.i4 
	IL_0088:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_008d:  ldc.i4.8 
	IL_008e:  ldloc.1 
	IL_008f:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0094:  conv.i4 
	IL_0095:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_009a:  newobj instance void valuetype [System.Drawing]System.Drawing.Size::'.ctor'(int32, int32)
	IL_009f:  ret 
    } // end of method Img::QuadSize

    // method line 12
    .method public static hidebysig 
           default class SaryoPhoto.Px Warp (class SaryoPhoto.Px src, valuetype [System.Drawing]System.Drawing.PointF[] quad, int32 ow, int32 oh)  cil managed 
    {
        // Method begins at RVA 0x2bb4
	// Code size 220 (0xdc)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Img/'<Warp>c__AnonStorey0'	V_0,
		class SaryoPhoto.Px	V_1)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<Warp>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.2 
	IL_0008:  stfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::ow
	IL_000d:  ldloc.0 
	IL_000e:  ldc.i4.4 
	IL_000f:  newarr [System.Drawing]System.Drawing.PointF
	IL_0014:  dup 
	IL_0015:  ldc.i4.0 
	IL_0016:  ldelema [System.Drawing]System.Drawing.PointF
	IL_001b:  ldc.r4 0.
	IL_0020:  ldc.r4 0.
	IL_0025:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_002a:  stobj [System.Drawing]System.Drawing.PointF
	IL_002f:  dup 
	IL_0030:  ldc.i4.1 
	IL_0031:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0036:  ldloc.0 
	IL_0037:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::ow
	IL_003c:  conv.r4 
	IL_003d:  ldc.r4 0.
	IL_0042:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0047:  stobj [System.Drawing]System.Drawing.PointF
	IL_004c:  dup 
	IL_004d:  ldc.i4.2 
	IL_004e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0053:  ldloc.0 
	IL_0054:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::ow
	IL_0059:  conv.r4 
	IL_005a:  ldarg.3 
	IL_005b:  conv.r4 
	IL_005c:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0061:  stobj [System.Drawing]System.Drawing.PointF
	IL_0066:  dup 
	IL_0067:  ldc.i4.3 
	IL_0068:  ldelema [System.Drawing]System.Drawing.PointF
	IL_006d:  ldc.r4 0.
	IL_0072:  ldarg.3 
	IL_0073:  conv.r4 
	IL_0074:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0079:  stobj [System.Drawing]System.Drawing.PointF
	IL_007e:  ldarg.1 
	IL_007f:  call float64[] class SaryoPhoto.Img::Homography(valuetype [System.Drawing]System.Drawing.PointF[], valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0084:  stfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0089:  ldloc.0 
	IL_008a:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::ow
	IL_008f:  ldarg.3 
	IL_0090:  newobj instance void class SaryoPhoto.Px::'.ctor'(int32, int32)
	IL_0095:  stloc.1 
	IL_0096:  ldloc.0 
	IL_0097:  ldarg.0 
	IL_0098:  ldfld int32 SaryoPhoto.Px::W
	IL_009d:  stfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_00a2:  ldloc.0 
	IL_00a3:  ldarg.0 
	IL_00a4:  ldfld int32 SaryoPhoto.Px::H
	IL_00a9:  stfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sh
	IL_00ae:  ldloc.0 
	IL_00af:  ldarg.0 
	IL_00b0:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00b5:  stfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_00ba:  ldloc.0 
	IL_00bb:  ldloc.1 
	IL_00bc:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00c1:  stfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::O
	IL_00c6:  ldc.i4.0 
	IL_00c7:  ldarg.3 
	IL_00c8:  ldloc.0 
	IL_00c9:  ldftn instance void class SaryoPhoto.Img/'<Warp>c__AnonStorey0'::'<>m__0'(int32)
	IL_00cf:  newobj instance void class [mscorlib]System.Action`1<int32>::'.ctor'(object, native int)
	IL_00d4:  call valuetype [mscorlib]System.Threading.Tasks.ParallelLoopResult class [mscorlib]System.Threading.Tasks.Parallel::For(int32, int32, class [mscorlib]System.Action`1<int32>)
	IL_00d9:  pop 
	IL_00da:  ldloc.1 
	IL_00db:  ret 
    } // end of method Img::Warp

    // method line 13
    .method public static hidebysig 
           default class SaryoPhoto.Img/BgGrid Background (class SaryoPhoto.Px p)  cil managed 
    {
        // Method begins at RVA 0x2c9c
	// Code size 450 (0x1c2)
	.maxstack 6
	.locals init (
		class SaryoPhoto.Img/'<Background>c__AnonStorey1'	V_0,
		int32	V_1,
		int32	V_2,
		int32	V_3)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<Background>c__AnonStorey1'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_000d:  ldloc.0 
	IL_000e:  newobj instance void class SaryoPhoto.Img/BgGrid::'.ctor'()
	IL_0013:  stfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0018:  ldloc.0 
	IL_0019:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_001e:  ldc.i4.4 
	IL_001f:  ldloc.0 
	IL_0020:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0025:  ldfld int32 SaryoPhoto.Px::W
	IL_002a:  ldloc.0 
	IL_002b:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0030:  ldfld int32 SaryoPhoto.Px::H
	IL_0035:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_003a:  ldc.i4.s 0x32
	IL_003c:  div 
	IL_003d:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0042:  stfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0047:  ldloc.0 
	IL_0048:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_004d:  ldloc.0 
	IL_004e:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0053:  ldfld int32 SaryoPhoto.Px::W
	IL_0058:  ldloc.0 
	IL_0059:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_005e:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0063:  add 
	IL_0064:  ldc.i4.1 
	IL_0065:  sub 
	IL_0066:  ldloc.0 
	IL_0067:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_006c:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0071:  div 
	IL_0072:  stfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0077:  ldloc.0 
	IL_0078:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_007d:  ldloc.0 
	IL_007e:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0083:  ldfld int32 SaryoPhoto.Px::H
	IL_0088:  ldloc.0 
	IL_0089:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_008e:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0093:  add 
	IL_0094:  ldc.i4.1 
	IL_0095:  sub 
	IL_0096:  ldloc.0 
	IL_0097:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_009c:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_00a1:  div 
	IL_00a2:  stfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_00a7:  ldloc.0 
	IL_00a8:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_00ad:  ldc.i4.4 
	IL_00ae:  newarr float32[]
	IL_00b3:  stfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_00b8:  ldc.i4.0 
	IL_00b9:  stloc.1 
	IL_00ba:  br IL_00ec

	IL_00bf:  ldloc.0 
	IL_00c0:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_00c5:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_00ca:  ldloc.1 
	IL_00cb:  ldloc.0 
	IL_00cc:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_00d1:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_00d6:  ldloc.0 
	IL_00d7:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_00dc:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_00e1:  mul 
	IL_00e2:  newarr [mscorlib]System.Single
	IL_00e7:  stelem.ref 
	IL_00e8:  ldloc.1 
	IL_00e9:  ldc.i4.1 
	IL_00ea:  add 
	IL_00eb:  stloc.1 
	IL_00ec:  ldloc.1 
	IL_00ed:  ldc.i4.4 
	IL_00ee:  blt IL_00bf

	IL_00f3:  ldloc.0 
	IL_00f4:  ldc.i4.1 
	IL_00f5:  ldloc.0 
	IL_00f6:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_00fb:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0100:  ldc.i4.s 0x0c
	IL_0102:  div 
	IL_0103:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0108:  stfld int32 SaryoPhoto.Img/'<Background>c__AnonStorey1'::step
	IL_010d:  ldc.i4.0 
	IL_010e:  ldloc.0 
	IL_010f:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0114:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_0119:  ldloc.0 
	IL_011a:  ldftn instance void class SaryoPhoto.Img/'<Background>c__AnonStorey1'::'<>m__0'(int32)
	IL_0120:  newobj instance void class [mscorlib]System.Action`1<int32>::'.ctor'(object, native int)
	IL_0125:  call valuetype [mscorlib]System.Threading.Tasks.ParallelLoopResult class [mscorlib]System.Threading.Tasks.Parallel::For(int32, int32, class [mscorlib]System.Action`1<int32>)
	IL_012a:  pop 
	IL_012b:  ldc.i4.0 
	IL_012c:  stloc.2 
	IL_012d:  br IL_01b4

	IL_0132:  ldloc.0 
	IL_0133:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0138:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_013d:  ldloc.2 
	IL_013e:  ldloc.0 
	IL_013f:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0144:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_0149:  ldloc.2 
	IL_014a:  ldelem.ref 
	IL_014b:  ldloc.0 
	IL_014c:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0151:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0156:  ldloc.0 
	IL_0157:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_015c:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_0161:  ldc.i4.1 
	IL_0162:  call float32[] class SaryoPhoto.Img::MaxFilter(float32[], int32, int32, int32)
	IL_0167:  stelem.ref 
	IL_0168:  ldc.i4.0 
	IL_0169:  stloc.3 
	IL_016a:  br IL_01a9

	IL_016f:  ldloc.0 
	IL_0170:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0175:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_017a:  ldloc.2 
	IL_017b:  ldloc.0 
	IL_017c:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0181:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_0186:  ldloc.2 
	IL_0187:  ldelem.ref 
	IL_0188:  ldloc.0 
	IL_0189:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_018e:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0193:  ldloc.0 
	IL_0194:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0199:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_019e:  ldc.i4.1 
	IL_019f:  call float32[] class SaryoPhoto.Img::BoxBlur(float32[], int32, int32, int32)
	IL_01a4:  stelem.ref 
	IL_01a5:  ldloc.3 
	IL_01a6:  ldc.i4.1 
	IL_01a7:  add 
	IL_01a8:  stloc.3 
	IL_01a9:  ldloc.3 
	IL_01aa:  ldc.i4.3 
	IL_01ab:  blt IL_016f

	IL_01b0:  ldloc.2 
	IL_01b1:  ldc.i4.1 
	IL_01b2:  add 
	IL_01b3:  stloc.2 
	IL_01b4:  ldloc.2 
	IL_01b5:  ldc.i4.4 
	IL_01b6:  blt IL_0132

	IL_01bb:  ldloc.0 
	IL_01bc:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_01c1:  ret 
    } // end of method Img::Background

    // method line 14
    .method public static hidebysig 
           default float32[] MaxFilter (float32[] a, int32 w, int32 h, int32 r)  cil managed 
    {
        // Method begins at RVA 0x2e6c
	// Code size 181 (0xb5)
	.maxstack 3
	.locals init (
		float32[]	V_0,
		int32	V_1,
		int32	V_2,
		float32	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  newarr [mscorlib]System.Single
	IL_0008:  stloc.0 
	IL_0009:  ldc.i4.0 
	IL_000a:  stloc.1 
	IL_000b:  br IL_00ac

	IL_0010:  ldc.i4.0 
	IL_0011:  stloc.2 
	IL_0012:  br IL_00a1

	IL_0017:  ldc.r4 0.
	IL_001c:  stloc.3 
	IL_001d:  ldarg.3 
	IL_001e:  neg 
	IL_001f:  stloc.s 4
	IL_0021:  br IL_008d

	IL_0026:  ldarg.3 
	IL_0027:  neg 
	IL_0028:  stloc.s 5
	IL_002a:  br IL_007f

	IL_002f:  ldloc.2 
	IL_0030:  ldloc.s 5
	IL_0032:  add 
	IL_0033:  stloc.s 6
	IL_0035:  ldloc.1 
	IL_0036:  ldloc.s 4
	IL_0038:  add 
	IL_0039:  stloc.s 7
	IL_003b:  ldloc.s 6
	IL_003d:  ldc.i4.0 
	IL_003e:  blt IL_005b

	IL_0043:  ldloc.s 7
	IL_0045:  ldc.i4.0 
	IL_0046:  blt IL_005b

	IL_004b:  ldloc.s 6
	IL_004d:  ldarg.1 
	IL_004e:  bge IL_005b

	IL_0053:  ldloc.s 7
	IL_0055:  ldarg.2 
	IL_0056:  blt IL_0060

	IL_005b:  br IL_0079

	IL_0060:  ldarg.0 
	IL_0061:  ldloc.s 7
	IL_0063:  ldarg.1 
	IL_0064:  mul 
	IL_0065:  ldloc.s 6
	IL_0067:  add 
	IL_0068:  ldelem.r4 
	IL_0069:  ldloc.3 
	IL_006a:  ble.un IL_0079

	IL_006f:  ldarg.0 
	IL_0070:  ldloc.s 7
	IL_0072:  ldarg.1 
	IL_0073:  mul 
	IL_0074:  ldloc.s 6
	IL_0076:  add 
	IL_0077:  ldelem.r4 
	IL_0078:  stloc.3 
	IL_0079:  ldloc.s 5
	IL_007b:  ldc.i4.1 
	IL_007c:  add 
	IL_007d:  stloc.s 5
	IL_007f:  ldloc.s 5
	IL_0081:  ldarg.3 
	IL_0082:  ble IL_002f

	IL_0087:  ldloc.s 4
	IL_0089:  ldc.i4.1 
	IL_008a:  add 
	IL_008b:  stloc.s 4
	IL_008d:  ldloc.s 4
	IL_008f:  ldarg.3 
	IL_0090:  ble IL_0026

	IL_0095:  ldloc.0 
	IL_0096:  ldloc.1 
	IL_0097:  ldarg.1 
	IL_0098:  mul 
	IL_0099:  ldloc.2 
	IL_009a:  add 
	IL_009b:  ldloc.3 
	IL_009c:  stelem.r4 
	IL_009d:  ldloc.2 
	IL_009e:  ldc.i4.1 
	IL_009f:  add 
	IL_00a0:  stloc.2 
	IL_00a1:  ldloc.2 
	IL_00a2:  ldarg.1 
	IL_00a3:  blt IL_0017

	IL_00a8:  ldloc.1 
	IL_00a9:  ldc.i4.1 
	IL_00aa:  add 
	IL_00ab:  stloc.1 
	IL_00ac:  ldloc.1 
	IL_00ad:  ldarg.2 
	IL_00ae:  blt IL_0010

	IL_00b3:  ldloc.0 
	IL_00b4:  ret 
    } // end of method Img::MaxFilter

    // method line 15
    .method public static hidebysig 
           default float32[] BoxBlur (float32[] a, int32 w, int32 h, int32 r)  cil managed 
    {
        // Method begins at RVA 0x2f30
	// Code size 181 (0xb5)
	.maxstack 4
	.locals init (
		float32[]	V_0,
		int32	V_1,
		int32	V_2,
		float32	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  newarr [mscorlib]System.Single
	IL_0008:  stloc.0 
	IL_0009:  ldc.i4.0 
	IL_000a:  stloc.1 
	IL_000b:  br IL_00ac

	IL_0010:  ldc.i4.0 
	IL_0011:  stloc.2 
	IL_0012:  br IL_00a1

	IL_0017:  ldc.r4 0.
	IL_001c:  stloc.3 
	IL_001d:  ldc.i4.0 
	IL_001e:  stloc.s 4
	IL_0020:  ldarg.3 
	IL_0021:  neg 
	IL_0022:  stloc.s 5
	IL_0024:  br IL_0089

	IL_0029:  ldarg.3 
	IL_002a:  neg 
	IL_002b:  stloc.s 6
	IL_002d:  br IL_007b

	IL_0032:  ldloc.2 
	IL_0033:  ldloc.s 6
	IL_0035:  add 
	IL_0036:  stloc.s 7
	IL_0038:  ldloc.1 
	IL_0039:  ldloc.s 5
	IL_003b:  add 
	IL_003c:  stloc.s 8
	IL_003e:  ldloc.s 7
	IL_0040:  ldc.i4.0 
	IL_0041:  blt IL_005e

	IL_0046:  ldloc.s 8
	IL_0048:  ldc.i4.0 
	IL_0049:  blt IL_005e

	IL_004e:  ldloc.s 7
	IL_0050:  ldarg.1 
	IL_0051:  bge IL_005e

	IL_0056:  ldloc.s 8
	IL_0058:  ldarg.2 
	IL_0059:  blt IL_0063

	IL_005e:  br IL_0075

	IL_0063:  ldloc.3 
	IL_0064:  ldarg.0 
	IL_0065:  ldloc.s 8
	IL_0067:  ldarg.1 
	IL_0068:  mul 
	IL_0069:  ldloc.s 7
	IL_006b:  add 
	IL_006c:  ldelem.r4 
	IL_006d:  add 
	IL_006e:  stloc.3 
	IL_006f:  ldloc.s 4
	IL_0071:  ldc.i4.1 
	IL_0072:  add 
	IL_0073:  stloc.s 4
	IL_0075:  ldloc.s 6
	IL_0077:  ldc.i4.1 
	IL_0078:  add 
	IL_0079:  stloc.s 6
	IL_007b:  ldloc.s 6
	IL_007d:  ldarg.3 
	IL_007e:  ble IL_0032

	IL_0083:  ldloc.s 5
	IL_0085:  ldc.i4.1 
	IL_0086:  add 
	IL_0087:  stloc.s 5
	IL_0089:  ldloc.s 5
	IL_008b:  ldarg.3 
	IL_008c:  ble IL_0029

	IL_0091:  ldloc.0 
	IL_0092:  ldloc.1 
	IL_0093:  ldarg.1 
	IL_0094:  mul 
	IL_0095:  ldloc.2 
	IL_0096:  add 
	IL_0097:  ldloc.3 
	IL_0098:  ldloc.s 4
	IL_009a:  conv.r4 
	IL_009b:  div 
	IL_009c:  stelem.r4 
	IL_009d:  ldloc.2 
	IL_009e:  ldc.i4.1 
	IL_009f:  add 
	IL_00a0:  stloc.2 
	IL_00a1:  ldloc.2 
	IL_00a2:  ldarg.1 
	IL_00a3:  blt IL_0017

	IL_00a8:  ldloc.1 
	IL_00a9:  ldc.i4.1 
	IL_00aa:  add 
	IL_00ab:  stloc.1 
	IL_00ac:  ldloc.1 
	IL_00ad:  ldarg.2 
	IL_00ae:  blt IL_0010

	IL_00b3:  ldloc.0 
	IL_00b4:  ret 
    } // end of method Img::BoxBlur

    // method line 16
    .method public static hidebysig 
           default class SaryoPhoto.Px EnhanceColor (class SaryoPhoto.Px p, bool even, bool whiten)  cil managed 
    {
        // Method begins at RVA 0x2ff4
	// Code size 412 (0x19c)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'	V_0,
		int32	V_1,
		float32	V_2,
		unsigned int8[]	V_3,
		int32	V_4,
		int32	V_5)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::whiten
	IL_0014:  ldloc.0 
	IL_0015:  ldarg.1 
	IL_0016:  stfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::even
	IL_001b:  ldloc.0 
	IL_001c:  ldfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::even
	IL_0021:  brtrue IL_0038

	IL_0026:  ldloc.0 
	IL_0027:  ldfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::whiten
	IL_002c:  brtrue IL_0038

	IL_0031:  ldloc.0 
	IL_0032:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_0037:  ret 
	IL_0038:  ldloc.0 
	IL_0039:  ldloc.0 
	IL_003a:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_003f:  call class SaryoPhoto.Img/BgGrid class SaryoPhoto.Img::Background(class SaryoPhoto.Px)
	IL_0044:  stfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_0049:  ldloc.0 
	IL_004a:  ldloc.0 
	IL_004b:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_0050:  ldfld int32 SaryoPhoto.Px::W
	IL_0055:  ldloc.0 
	IL_0056:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_005b:  ldfld int32 SaryoPhoto.Px::H
	IL_0060:  newobj instance void class SaryoPhoto.Px::'.ctor'(int32, int32)
	IL_0065:  stfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_006a:  ldloc.0 
	IL_006b:  ldloc.0 
	IL_006c:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_0071:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_0076:  ldc.i4.0 
	IL_0077:  ldelem.ref 
	IL_0078:  call float32 class SaryoPhoto.Img::Median(float32[])
	IL_007d:  stfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gB
	IL_0082:  ldloc.0 
	IL_0083:  ldloc.0 
	IL_0084:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_0089:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_008e:  ldc.i4.1 
	IL_008f:  ldelem.ref 
	IL_0090:  call float32 class SaryoPhoto.Img::Median(float32[])
	IL_0095:  stfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gG
	IL_009a:  ldloc.0 
	IL_009b:  ldloc.0 
	IL_009c:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_00a1:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_00a6:  ldc.i4.2 
	IL_00a7:  ldelem.ref 
	IL_00a8:  call float32 class SaryoPhoto.Img::Median(float32[])
	IL_00ad:  stfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gR
	IL_00b2:  ldloc.0 
	IL_00b3:  ldloc.0 
	IL_00b4:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_00b9:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_00be:  ldc.i4.3 
	IL_00bf:  ldelem.ref 
	IL_00c0:  call float32 class SaryoPhoto.Img::Median(float32[])
	IL_00c5:  stfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gY
	IL_00ca:  ldc.i4.0 
	IL_00cb:  ldloc.0 
	IL_00cc:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_00d1:  ldfld int32 SaryoPhoto.Px::H
	IL_00d6:  ldloc.0 
	IL_00d7:  ldftn instance void class SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::'<>m__0'(int32)
	IL_00dd:  newobj instance void class [mscorlib]System.Action`1<int32>::'.ctor'(object, native int)
	IL_00e2:  call valuetype [mscorlib]System.Threading.Tasks.ParallelLoopResult class [mscorlib]System.Threading.Tasks.Parallel::For(int32, int32, class [mscorlib]System.Action`1<int32>)
	IL_00e7:  pop 
	IL_00e8:  ldloc.0 
	IL_00e9:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_00ee:  ldc.r8 0.0040000000000000001
	IL_00f7:  call int32 class SaryoPhoto.Img::Percentile(class SaryoPhoto.Px, float64)
	IL_00fc:  stloc.1 
	IL_00fd:  ldloc.1 
	IL_00fe:  ldc.i4.8 
	IL_00ff:  ble IL_0195

	IL_0104:  ldc.r4 255.
	IL_0109:  ldc.r4 255.
	IL_010e:  ldloc.1 
	IL_010f:  conv.r4 
	IL_0110:  ldc.r4 0.80000001192092896
	IL_0115:  mul 
	IL_0116:  sub 
	IL_0117:  div 
	IL_0118:  stloc.2 
	IL_0119:  ldc.i4 256
	IL_011e:  newarr [mscorlib]System.Byte
	IL_0123:  stloc.3 
	IL_0124:  ldc.i4.0 
	IL_0125:  stloc.s 4
	IL_0127:  br IL_0149

	IL_012c:  ldloc.3 
	IL_012d:  ldloc.s 4
	IL_012f:  ldloc.s 4
	IL_0131:  conv.r4 
	IL_0132:  ldloc.1 
	IL_0133:  conv.r4 
	IL_0134:  ldc.r4 0.80000001192092896
	IL_0139:  mul 
	IL_013a:  sub 
	IL_013b:  ldloc.2 
	IL_013c:  mul 
	IL_013d:  call unsigned int8 class SaryoPhoto.Img::B(float32)
	IL_0142:  stelem.i1 
	IL_0143:  ldloc.s 4
	IL_0145:  ldc.i4.1 
	IL_0146:  add 
	IL_0147:  stloc.s 4
	IL_0149:  ldloc.s 4
	IL_014b:  ldc.i4 256
	IL_0150:  blt IL_012c

	IL_0155:  ldc.i4.0 
	IL_0156:  stloc.s 5
	IL_0158:  br IL_0181

	IL_015d:  ldloc.0 
	IL_015e:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_0163:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0168:  ldloc.s 5
	IL_016a:  ldloc.3 
	IL_016b:  ldloc.0 
	IL_016c:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_0171:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0176:  ldloc.s 5
	IL_0178:  ldelem.u1 
	IL_0179:  ldelem.u1 
	IL_017a:  stelem.i1 
	IL_017b:  ldloc.s 5
	IL_017d:  ldc.i4.1 
	IL_017e:  add 
	IL_017f:  stloc.s 5
	IL_0181:  ldloc.s 5
	IL_0183:  ldloc.0 
	IL_0184:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_0189:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_018e:  ldlen 
	IL_018f:  conv.i4 
	IL_0190:  blt IL_015d

	IL_0195:  ldloc.0 
	IL_0196:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_019b:  ret 
    } // end of method Img::EnhanceColor

    // method line 17
    .method public static hidebysig 
           default class SaryoPhoto.Px EnhanceBW (class SaryoPhoto.Px p, int32 strength)  cil managed 
    {
        // Method begins at RVA 0x319c
	// Code size 125 (0x7d)
	.maxstack 4
	.locals init (
		class SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'	V_0)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_000d:  ldloc.0 
	IL_000e:  ldloc.0 
	IL_000f:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_0014:  call class SaryoPhoto.Img/BgGrid class SaryoPhoto.Img::Background(class SaryoPhoto.Px)
	IL_0019:  stfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::bg
	IL_001e:  ldloc.0 
	IL_001f:  ldloc.0 
	IL_0020:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_0025:  ldfld int32 SaryoPhoto.Px::W
	IL_002a:  ldloc.0 
	IL_002b:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_0030:  ldfld int32 SaryoPhoto.Px::H
	IL_0035:  newobj instance void class SaryoPhoto.Px::'.ctor'(int32, int32)
	IL_003a:  stfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::o
	IL_003f:  ldloc.0 
	IL_0040:  ldc.i4.s 0x46
	IL_0042:  ldarg.1 
	IL_0043:  ldc.i4.s 0x10
	IL_0045:  mul 
	IL_0046:  add 
	IL_0047:  conv.r4 
	IL_0048:  stfld float32 SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::black
	IL_004d:  ldloc.0 
	IL_004e:  ldc.r4 232.
	IL_0053:  stfld float32 SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::white
	IL_0058:  ldc.i4.0 
	IL_0059:  ldloc.0 
	IL_005a:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_005f:  ldfld int32 SaryoPhoto.Px::H
	IL_0064:  ldloc.0 
	IL_0065:  ldftn instance void class SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::'<>m__0'(int32)
	IL_006b:  newobj instance void class [mscorlib]System.Action`1<int32>::'.ctor'(object, native int)
	IL_0070:  call valuetype [mscorlib]System.Threading.Tasks.ParallelLoopResult class [mscorlib]System.Threading.Tasks.Parallel::For(int32, int32, class [mscorlib]System.Action`1<int32>)
	IL_0075:  pop 
	IL_0076:  ldloc.0 
	IL_0077:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::o
	IL_007c:  ret 
    } // end of method Img::EnhanceBW

    // method line 18
    .method public static hidebysig 
           default float32 Clamp (float32 v, float32 a, float32 b)  cil managed 
    {
        // Method begins at RVA 0x3225
	// Code size 28 (0x1c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  bge.un IL_000d

	IL_0007:  ldarg.1 
	IL_0008:  br IL_001b

	IL_000d:  ldarg.0 
	IL_000e:  ldarg.2 
	IL_000f:  ble.un IL_001a

	IL_0014:  ldarg.2 
	IL_0015:  br IL_001b

	IL_001a:  ldarg.0 
	IL_001b:  ret 
    } // end of method Img::Clamp

    // method line 19
    .method public static hidebysig 
           default unsigned int8 B (float32 v)  cil managed 
    {
        // Method begins at RVA 0x3242
	// Code size 47 (0x2f)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.r4 0.
	IL_0006:  bgt.un IL_0011

	IL_000b:  ldc.i4.0 
	IL_000c:  br IL_002e

	IL_0011:  ldarg.0 
	IL_0012:  ldc.r4 255.
	IL_0017:  blt.un IL_0026

	IL_001c:  ldc.i4 255
	IL_0021:  br IL_002e

	IL_0026:  ldarg.0 
	IL_0027:  ldc.r4 0.5
	IL_002c:  add 
	IL_002d:  conv.u1 
	IL_002e:  ret 
    } // end of method Img::B

    // method line 20
    .method public static hidebysig 
           default float32 Median (float32[] a)  cil managed 
    {
        // Method begins at RVA 0x3274
	// Code size 26 (0x1a)
	.maxstack 3
	.locals init (
		float32[]	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance object class [mscorlib]System.Array::Clone()
	IL_0006:  castclass float32[]
	IL_000b:  stloc.0 
	IL_000c:  ldloc.0 
	IL_000d:  call void class [mscorlib]System.Array::Sort<float32> (!!0[])
	IL_0012:  ldloc.0 
	IL_0013:  ldloc.0 
	IL_0014:  ldlen 
	IL_0015:  conv.i4 
	IL_0016:  ldc.i4.2 
	IL_0017:  div 
	IL_0018:  ldelem.r4 
	IL_0019:  ret 
    } // end of method Img::Median

    // method line 21
    .method public static hidebysig 
           default int32 Percentile (class SaryoPhoto.Px p, float64 q)  cil managed 
    {
        // Method begins at RVA 0x329c
	// Code size 159 (0x9f)
	.maxstack 5
	.locals init (
		int64[]	V_0,
		int64	V_1,
		int32	V_2,
		int64	V_3,
		int64	V_4,
		int32	V_5)
	IL_0000:  ldc.i4 256
	IL_0005:  newarr [mscorlib]System.Int64
	IL_000a:  stloc.0 
	IL_000b:  ldc.i4.0 
	IL_000c:  conv.i8 
	IL_000d:  stloc.1 
	IL_000e:  ldc.i4.0 
	IL_000f:  stloc.2 
	IL_0010:  br IL_0057

	IL_0015:  ldloc.0 
	IL_0016:  ldarg.0 
	IL_0017:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_001c:  ldloc.2 
	IL_001d:  ldelem.u1 
	IL_001e:  ldc.i4.s 0x1d
	IL_0020:  mul 
	IL_0021:  ldarg.0 
	IL_0022:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0027:  ldloc.2 
	IL_0028:  ldc.i4.1 
	IL_0029:  add 
	IL_002a:  ldelem.u1 
	IL_002b:  ldc.i4 150
	IL_0030:  mul 
	IL_0031:  add 
	IL_0032:  ldarg.0 
	IL_0033:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0038:  ldloc.2 
	IL_0039:  ldc.i4.2 
	IL_003a:  add 
	IL_003b:  ldelem.u1 
	IL_003c:  ldc.i4.s 0x4d
	IL_003e:  mul 
	IL_003f:  add 
	IL_0040:  ldc.i4.8 
	IL_0041:  shr 
	IL_0042:  ldelema [mscorlib]System.Int64
	IL_0047:  dup 
	IL_0048:  ldind.i8 
	IL_0049:  ldc.i4.1 
	IL_004a:  conv.i8 
	IL_004b:  add 
	IL_004c:  stind.i8 
	IL_004d:  ldloc.1 
	IL_004e:  ldc.i4.1 
	IL_004f:  conv.i8 
	IL_0050:  add 
	IL_0051:  stloc.1 
	IL_0052:  ldloc.2 
	IL_0053:  ldc.i4.s 0x15
	IL_0055:  add 
	IL_0056:  stloc.2 
	IL_0057:  ldloc.2 
	IL_0058:  ldarg.0 
	IL_0059:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_005e:  ldlen 
	IL_005f:  conv.i4 
	IL_0060:  blt IL_0015

	IL_0065:  ldloc.1 
	IL_0066:  conv.r8 
	IL_0067:  ldarg.1 
	IL_0068:  mul 
	IL_0069:  conv.i8 
	IL_006a:  stloc.3 
	IL_006b:  ldc.i4.0 
	IL_006c:  conv.i8 
	IL_006d:  stloc.s 4
	IL_006f:  ldc.i4.0 
	IL_0070:  stloc.s 5
	IL_0072:  br IL_0091

	IL_0077:  ldloc.s 4
	IL_0079:  ldloc.0 
	IL_007a:  ldloc.s 5
	IL_007c:  ldelem.i8 
	IL_007d:  add 
	IL_007e:  stloc.s 4
	IL_0080:  ldloc.s 4
	IL_0082:  ldloc.3 
	IL_0083:  ble IL_008b

	IL_0088:  ldloc.s 5
	IL_008a:  ret 
	IL_008b:  ldloc.s 5
	IL_008d:  ldc.i4.1 
	IL_008e:  add 
	IL_008f:  stloc.s 5
	IL_0091:  ldloc.s 5
	IL_0093:  ldc.i4 256
	IL_0098:  blt IL_0077

	IL_009d:  ldc.i4.0 
	IL_009e:  ret 
    } // end of method Img::Percentile

    // method line 22
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] AutoCorners (class SaryoPhoto.Px p)  cil managed 
    {
        // Method begins at RVA 0x3348
	// Code size 2669 (0xa6d)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'	V_0,
		int32	V_1,
		float32	V_2,
		float32	V_3,
		float32	V_4,
		float32	V_5,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_6,
		int32	V_7,
		int32	V_8,
		class [mscorlib]System.Collections.Generic.List`1<float32>	V_9,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_10,
		float32	V_11,
		float32	V_12,
		class [mscorlib]System.Func`4<float32, float32, float32, bool[]>	V_13,
		bool[]	V_14,
		int32	V_15,
		int32[]	V_16,
		int32	V_17,
		float64	V_18,
		float64	V_19,
		int32	V_20,
		float64	V_21,
		float64	V_22,
		float64	V_23,
		float64	V_24,
		valuetype [System.Drawing]System.Drawing.PointF	V_25,
		valuetype [System.Drawing]System.Drawing.PointF	V_26,
		valuetype [System.Drawing]System.Drawing.PointF	V_27,
		valuetype [System.Drawing]System.Drawing.PointF	V_28,
		class [mscorlib]System.Collections.Generic.Stack`1<int32>	V_29,
		class [mscorlib]System.Collections.Generic.List`1<int32>	V_30,
		int32	V_31,
		int32	V_32,
		int32	V_33,
		int32	V_34,
		float64	V_35,
		float64	V_36,
		int32	V_37,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>	V_38,
		int32	V_39,
		int32	V_40,
		float64	V_41,
		float64	V_42,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_43,
		bool[]	V_44,
		int32	V_45,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>	V_46,
		int32	V_47,
		valuetype [System.Drawing]System.Drawing.PointF	V_48,
		valuetype [System.Drawing]System.Drawing.PointF	V_49,
		float32	V_50,
		float32	V_51,
		float32	V_52,
		float32	V_53,
		float32	V_54,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>	V_55,
		int32	V_56,
		float32	V_57,
		float32	V_58,
		float32	V_59,
		int32	V_60,
		valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>	V_61,
		valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>	V_62,
		int32	V_63,
		int32	V_64,
		int32	V_65,
		int32	V_66,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_67,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_68,
		int32	V_69,
		valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>	V_70,
		bool	V_71)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld int32 SaryoPhoto.Px::W
	IL_000d:  stfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0012:  ldloc.0 
	IL_0013:  ldarg.0 
	IL_0014:  ldfld int32 SaryoPhoto.Px::H
	IL_0019:  stfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_001e:  ldloc.0 
	IL_001f:  ldloc.0 
	IL_0020:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0025:  ldloc.0 
	IL_0026:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_002b:  mul 
	IL_002c:  stfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0031:  ldloc.0 
	IL_0032:  ldloc.0 
	IL_0033:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0038:  newarr [mscorlib]System.Single
	IL_003d:  stfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_0042:  ldloc.0 
	IL_0043:  ldloc.0 
	IL_0044:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0049:  newarr [mscorlib]System.Single
	IL_004e:  stfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::rn
	IL_0053:  ldloc.0 
	IL_0054:  ldloc.0 
	IL_0055:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_005a:  newarr [mscorlib]System.Single
	IL_005f:  stfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::gn
	IL_0064:  ldc.i4.0 
	IL_0065:  stloc.1 
	IL_0066:  br IL_00e5

	IL_006b:  ldarg.0 
	IL_006c:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0071:  ldloc.1 
	IL_0072:  ldc.i4.3 
	IL_0073:  mul 
	IL_0074:  ldelem.u1 
	IL_0075:  conv.r4 
	IL_0076:  stloc.2 
	IL_0077:  ldarg.0 
	IL_0078:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_007d:  ldloc.1 
	IL_007e:  ldc.i4.3 
	IL_007f:  mul 
	IL_0080:  ldc.i4.1 
	IL_0081:  add 
	IL_0082:  ldelem.u1 
	IL_0083:  conv.r4 
	IL_0084:  stloc.3 
	IL_0085:  ldarg.0 
	IL_0086:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_008b:  ldloc.1 
	IL_008c:  ldc.i4.3 
	IL_008d:  mul 
	IL_008e:  ldc.i4.2 
	IL_008f:  add 
	IL_0090:  ldelem.u1 
	IL_0091:  conv.r4 
	IL_0092:  stloc.s 4
	IL_0094:  ldloc.s 4
	IL_0096:  ldloc.3 
	IL_0097:  add 
	IL_0098:  ldloc.2 
	IL_0099:  add 
	IL_009a:  ldc.r4 1.
	IL_009f:  add 
	IL_00a0:  stloc.s 5
	IL_00a2:  ldloc.0 
	IL_00a3:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_00a8:  ldloc.1 
	IL_00a9:  ldloc.2 
	IL_00aa:  ldc.r4 29.
	IL_00af:  mul 
	IL_00b0:  ldloc.3 
	IL_00b1:  ldc.r4 150.
	IL_00b6:  mul 
	IL_00b7:  add 
	IL_00b8:  ldloc.s 4
	IL_00ba:  ldc.r4 77.
	IL_00bf:  mul 
	IL_00c0:  add 
	IL_00c1:  ldc.r4 256.
	IL_00c6:  div 
	IL_00c7:  stelem.r4 
	IL_00c8:  ldloc.0 
	IL_00c9:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::rn
	IL_00ce:  ldloc.1 
	IL_00cf:  ldloc.s 4
	IL_00d1:  ldloc.s 5
	IL_00d3:  div 
	IL_00d4:  stelem.r4 
	IL_00d5:  ldloc.0 
	IL_00d6:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::gn
	IL_00db:  ldloc.1 
	IL_00dc:  ldloc.3 
	IL_00dd:  ldloc.s 5
	IL_00df:  div 
	IL_00e0:  stelem.r4 
	IL_00e1:  ldloc.1 
	IL_00e2:  ldc.i4.1 
	IL_00e3:  add 
	IL_00e4:  stloc.1 
	IL_00e5:  ldloc.1 
	IL_00e6:  ldloc.0 
	IL_00e7:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_00ec:  blt IL_006b

	IL_00f1:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'()
	IL_00f6:  stloc.s 6
	IL_00f8:  ldloc.0 
	IL_00f9:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_00fe:  conv.r8 
	IL_00ff:  ldc.r8 0.29999999999999999
	IL_0108:  mul 
	IL_0109:  conv.i4 
	IL_010a:  stloc.s 7
	IL_010c:  br IL_0162

	IL_0111:  ldloc.0 
	IL_0112:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0117:  conv.r8 
	IL_0118:  ldc.r8 0.29999999999999999
	IL_0121:  mul 
	IL_0122:  conv.i4 
	IL_0123:  stloc.s 8
	IL_0125:  br IL_0143

	IL_012a:  ldloc.s 6
	IL_012c:  ldloc.s 7
	IL_012e:  ldloc.0 
	IL_012f:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0134:  mul 
	IL_0135:  ldloc.s 8
	IL_0137:  add 
	IL_0138:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	IL_013d:  ldloc.s 8
	IL_013f:  ldc.i4.1 
	IL_0140:  add 
	IL_0141:  stloc.s 8
	IL_0143:  ldloc.s 8
	IL_0145:  conv.r8 
	IL_0146:  ldloc.0 
	IL_0147:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_014c:  conv.r8 
	IL_014d:  ldc.r8 0.69999999999999996
	IL_0156:  mul 
	IL_0157:  blt IL_012a

	IL_015c:  ldloc.s 7
	IL_015e:  ldc.i4.1 
	IL_015f:  add 
	IL_0160:  stloc.s 7
	IL_0162:  ldloc.s 7
	IL_0164:  conv.r8 
	IL_0165:  ldloc.0 
	IL_0166:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_016b:  conv.r8 
	IL_016c:  ldc.r8 0.69999999999999996
	IL_0175:  mul 
	IL_0176:  blt IL_0111

	IL_017b:  ldloc.s 6
	IL_017d:  ldloc.0 
	IL_017e:  ldftn instance float32 class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__0'(int32)
	IL_0184:  newobj instance void class [mscorlib]System.Func`2<int32, float32>::'.ctor'(object, native int)
	IL_0189:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<int32, float32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_018e:  ldsfld class [mscorlib]System.Func`2<float32,float32> SaryoPhoto.Img::'<>f__am$cache0'
	IL_0193:  brtrue.s IL_01a6

	IL_0195:  ldnull 
	IL_0196:  ldftn float32 class SaryoPhoto.Img::'<AutoCorners>m__0'(float32)
	IL_019c:  newobj instance void class [mscorlib]System.Func`2<float32, float32>::'.ctor'(object, native int)
	IL_01a1:  stsfld class [mscorlib]System.Func`2<float32,float32> SaryoPhoto.Img::'<>f__am$cache0'
	IL_01a6:  ldsfld class [mscorlib]System.Func`2<float32,float32> SaryoPhoto.Img::'<>f__am$cache0'
	IL_01ab:  call class [System.Core]System.Linq.IOrderedEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::OrderBy<float32, float32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_01b0:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<float32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_01b5:  stloc.s 9
	IL_01b7:  ldloc.0 
	IL_01b8:  ldloc.s 9
	IL_01ba:  ldloc.s 9
	IL_01bc:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<float32>::get_Count()
	IL_01c1:  ldc.i4.2 
	IL_01c2:  div 
	IL_01c3:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<float32>::get_Item(int32)
	IL_01c8:  stfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::med
	IL_01cd:  ldloc.s 6
	IL_01cf:  ldloc.0 
	IL_01d0:  ldftn instance bool class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__1'(int32)
	IL_01d6:  newobj instance void class [mscorlib]System.Func`2<int32, bool>::'.ctor'(object, native int)
	IL_01db:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_01e0:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_01e5:  stloc.s 10
	IL_01e7:  ldloc.0 
	IL_01e8:  ldloc.s 10
	IL_01ea:  ldloc.0 
	IL_01eb:  ldftn instance float32 class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__2'(int32)
	IL_01f1:  newobj instance void class [mscorlib]System.Func`2<int32, float32>::'.ctor'(object, native int)
	IL_01f6:  call float32 class [System.Core]System.Linq.Enumerable::Average<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_01fb:  stfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mr
	IL_0200:  ldloc.0 
	IL_0201:  ldloc.s 10
	IL_0203:  ldloc.0 
	IL_0204:  ldftn instance float32 class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__3'(int32)
	IL_020a:  newobj instance void class [mscorlib]System.Func`2<int32, float32>::'.ctor'(object, native int)
	IL_020f:  call float32 class [System.Core]System.Linq.Enumerable::Average<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_0214:  stfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mg
	IL_0219:  ldloc.0 
	IL_021a:  ldloc.s 10
	IL_021c:  ldloc.0 
	IL_021d:  ldftn instance float32 class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__4'(int32)
	IL_0223:  newobj instance void class [mscorlib]System.Func`2<int32, float32>::'.ctor'(object, native int)
	IL_0228:  call float32 class [System.Core]System.Linq.Enumerable::Average<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_022d:  stfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::my
	IL_0232:  ldloc.s 10
	IL_0234:  ldloc.0 
	IL_0235:  ldftn instance float32 class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__5'(int32)
	IL_023b:  newobj instance void class [mscorlib]System.Func`2<int32, float32>::'.ctor'(object, native int)
	IL_0240:  call float32 class [System.Core]System.Linq.Enumerable::Average<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_0245:  conv.r8 
	IL_0246:  call float64 class [mscorlib]System.Math::Sqrt(float64)
	IL_024b:  conv.r4 
	IL_024c:  stloc.s 11
	IL_024e:  ldloc.s 10
	IL_0250:  ldloc.0 
	IL_0251:  ldftn instance float32 class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__6'(int32)
	IL_0257:  newobj instance void class [mscorlib]System.Func`2<int32, float32>::'.ctor'(object, native int)
	IL_025c:  call float32 class [System.Core]System.Linq.Enumerable::Average<int32> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_0261:  conv.r8 
	IL_0262:  call float64 class [mscorlib]System.Math::Sqrt(float64)
	IL_0267:  conv.r4 
	IL_0268:  stloc.s 12
	IL_026a:  ldloc.0 
	IL_026b:  ldc.r4 255.
	IL_0270:  ldloc.0 
	IL_0271:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::my
	IL_0276:  ldc.r4 1.3500000238418579
	IL_027b:  mul 
	IL_027c:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0281:  stfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::yhi
	IL_0286:  ldloc.0 
	IL_0287:  ldftn instance bool[] class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__7'(float32, float32, float32)
	IL_028d:  newobj instance void class [mscorlib]System.Func`4<float32, float32, float32, bool[]>::'.ctor'(object, native int)
	IL_0292:  stloc.s 13
	IL_0294:  ldloc.s 13
	IL_0296:  ldc.r4 0.0080000003799796104
	IL_029b:  ldloc.s 11
	IL_029d:  ldc.r4 2.5
	IL_02a2:  mul 
	IL_02a3:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_02a8:  ldc.r4 0.0060000000521540642
	IL_02ad:  ldloc.s 12
	IL_02af:  ldc.r4 2.5
	IL_02b4:  mul 
	IL_02b5:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_02ba:  ldc.r4 0.5
	IL_02bf:  callvirt instance !3 class [mscorlib]System.Func`4<float32, float32, float32, bool[]>::Invoke(!0, !1, !2)
	IL_02c4:  stloc.s 14
	IL_02c6:  ldc.i4.2 
	IL_02c7:  ldloc.0 
	IL_02c8:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_02cd:  ldc.i4.s 0x5a
	IL_02cf:  div 
	IL_02d0:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_02d5:  stloc.s 15
	IL_02d7:  ldloc.s 14
	IL_02d9:  ldloc.0 
	IL_02da:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_02df:  ldloc.0 
	IL_02e0:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_02e5:  ldloc.s 15
	IL_02e7:  call bool[] class SaryoPhoto.Img::Dilate(bool[], int32, int32, int32)
	IL_02ec:  ldloc.0 
	IL_02ed:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_02f2:  ldloc.0 
	IL_02f3:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_02f8:  ldloc.s 15
	IL_02fa:  call bool[] class SaryoPhoto.Img::Erode(bool[], int32, int32, int32)
	IL_02ff:  stloc.s 14
	IL_0301:  ldloc.0 
	IL_0302:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0307:  newarr [mscorlib]System.Int32
	IL_030c:  stloc.s 16
	IL_030e:  ldc.i4.0 
	IL_030f:  stloc.s 17
	IL_0311:  ldc.r8 0.
	IL_031a:  stloc.s 18
	IL_031c:  ldc.r8 0.
	IL_0325:  stloc.s 19
	IL_0327:  ldc.i4.0 
	IL_0328:  stloc.s 20
	IL_032a:  ldc.r8 1.7976931348623157e+308
	IL_0333:  stloc.s 21
	IL_0335:  ldc.r8 -1.7976931348623157e+308
	IL_033e:  stloc.s 22
	IL_0340:  ldc.r8 -1.7976931348623157e+308
	IL_0349:  stloc.s 23
	IL_034b:  ldc.r8 1.7976931348623157e+308
	IL_0354:  stloc.s 24
	IL_0356:  ldsfld valuetype [System.Drawing]System.Drawing.PointF [System.Drawing]System.Drawing.PointF::Empty
	IL_035b:  stloc.s 25
	IL_035d:  ldsfld valuetype [System.Drawing]System.Drawing.PointF [System.Drawing]System.Drawing.PointF::Empty
	IL_0362:  stloc.s 26
	IL_0364:  ldsfld valuetype [System.Drawing]System.Drawing.PointF [System.Drawing]System.Drawing.PointF::Empty
	IL_0369:  stloc.s 27
	IL_036b:  ldsfld valuetype [System.Drawing]System.Drawing.PointF [System.Drawing]System.Drawing.PointF::Empty
	IL_0370:  stloc.s 28
	IL_0372:  newobj instance void class [mscorlib]System.Collections.Generic.Stack`1<int32>::'.ctor'()
	IL_0377:  stloc.s 29
	IL_0379:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<int32>::'.ctor'()
	IL_037e:  stloc.s 30
	IL_0380:  ldc.i4.0 
	IL_0381:  stloc.s 31
	IL_0383:  br IL_068d

	IL_0388:  ldloc.s 14
	IL_038a:  ldloc.s 31
	IL_038c:  ldelem.u1 
	IL_038d:  brfalse IL_039c

	IL_0392:  ldloc.s 16
	IL_0394:  ldloc.s 31
	IL_0396:  ldelem.i4 
	IL_0397:  brfalse IL_03a1

	IL_039c:  br IL_0687

	IL_03a1:  ldloc.s 17
	IL_03a3:  ldc.i4.1 
	IL_03a4:  add 
	IL_03a5:  stloc.s 17
	IL_03a7:  ldloc.s 30
	IL_03a9:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Clear()
	IL_03ae:  ldloc.s 29
	IL_03b0:  ldloc.s 31
	IL_03b2:  callvirt instance void class [mscorlib]System.Collections.Generic.Stack`1<int32>::Push(!0)
	IL_03b7:  ldloc.s 16
	IL_03b9:  ldloc.s 31
	IL_03bb:  ldloc.s 17
	IL_03bd:  stelem.i4 
	IL_03be:  ldc.r8 0.
	IL_03c7:  dup 
	IL_03c8:  stloc.s 19
	IL_03ca:  stloc.s 18
	IL_03cc:  br IL_050f

	IL_03d1:  ldloc.s 29
	IL_03d3:  callvirt instance !0 class [mscorlib]System.Collections.Generic.Stack`1<int32>::Pop()
	IL_03d8:  stloc.s 32
	IL_03da:  ldloc.s 30
	IL_03dc:  ldloc.s 32
	IL_03de:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<int32>::Add(!0)
	IL_03e3:  ldloc.s 32
	IL_03e5:  ldloc.0 
	IL_03e6:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_03eb:  rem 
	IL_03ec:  stloc.s 33
	IL_03ee:  ldloc.s 32
	IL_03f0:  ldloc.0 
	IL_03f1:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_03f6:  div 
	IL_03f7:  stloc.s 34
	IL_03f9:  ldloc.s 18
	IL_03fb:  ldloc.s 33
	IL_03fd:  conv.r8 
	IL_03fe:  add 
	IL_03ff:  stloc.s 18
	IL_0401:  ldloc.s 19
	IL_0403:  ldloc.s 34
	IL_0405:  conv.r8 
	IL_0406:  add 
	IL_0407:  stloc.s 19
	IL_0409:  ldloc.s 33
	IL_040b:  ldc.i4.0 
	IL_040c:  ble IL_043d

	IL_0411:  ldloc.s 14
	IL_0413:  ldloc.s 32
	IL_0415:  ldc.i4.1 
	IL_0416:  sub 
	IL_0417:  ldelem.u1 
	IL_0418:  brfalse IL_043d

	IL_041d:  ldloc.s 16
	IL_041f:  ldloc.s 32
	IL_0421:  ldc.i4.1 
	IL_0422:  sub 
	IL_0423:  ldelem.i4 
	IL_0424:  brtrue IL_043d

	IL_0429:  ldloc.s 16
	IL_042b:  ldloc.s 32
	IL_042d:  ldc.i4.1 
	IL_042e:  sub 
	IL_042f:  ldloc.s 17
	IL_0431:  stelem.i4 
	IL_0432:  ldloc.s 29
	IL_0434:  ldloc.s 32
	IL_0436:  ldc.i4.1 
	IL_0437:  sub 
	IL_0438:  callvirt instance void class [mscorlib]System.Collections.Generic.Stack`1<int32>::Push(!0)
	IL_043d:  ldloc.s 33
	IL_043f:  ldloc.0 
	IL_0440:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0445:  ldc.i4.1 
	IL_0446:  sub 
	IL_0447:  bge IL_0478

	IL_044c:  ldloc.s 14
	IL_044e:  ldloc.s 32
	IL_0450:  ldc.i4.1 
	IL_0451:  add 
	IL_0452:  ldelem.u1 
	IL_0453:  brfalse IL_0478

	IL_0458:  ldloc.s 16
	IL_045a:  ldloc.s 32
	IL_045c:  ldc.i4.1 
	IL_045d:  add 
	IL_045e:  ldelem.i4 
	IL_045f:  brtrue IL_0478

	IL_0464:  ldloc.s 16
	IL_0466:  ldloc.s 32
	IL_0468:  ldc.i4.1 
	IL_0469:  add 
	IL_046a:  ldloc.s 17
	IL_046c:  stelem.i4 
	IL_046d:  ldloc.s 29
	IL_046f:  ldloc.s 32
	IL_0471:  ldc.i4.1 
	IL_0472:  add 
	IL_0473:  callvirt instance void class [mscorlib]System.Collections.Generic.Stack`1<int32>::Push(!0)
	IL_0478:  ldloc.s 34
	IL_047a:  ldc.i4.0 
	IL_047b:  ble IL_04c0

	IL_0480:  ldloc.s 14
	IL_0482:  ldloc.s 32
	IL_0484:  ldloc.0 
	IL_0485:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_048a:  sub 
	IL_048b:  ldelem.u1 
	IL_048c:  brfalse IL_04c0

	IL_0491:  ldloc.s 16
	IL_0493:  ldloc.s 32
	IL_0495:  ldloc.0 
	IL_0496:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_049b:  sub 
	IL_049c:  ldelem.i4 
	IL_049d:  brtrue IL_04c0

	IL_04a2:  ldloc.s 16
	IL_04a4:  ldloc.s 32
	IL_04a6:  ldloc.0 
	IL_04a7:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_04ac:  sub 
	IL_04ad:  ldloc.s 17
	IL_04af:  stelem.i4 
	IL_04b0:  ldloc.s 29
	IL_04b2:  ldloc.s 32
	IL_04b4:  ldloc.0 
	IL_04b5:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_04ba:  sub 
	IL_04bb:  callvirt instance void class [mscorlib]System.Collections.Generic.Stack`1<int32>::Push(!0)
	IL_04c0:  ldloc.s 34
	IL_04c2:  ldloc.0 
	IL_04c3:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_04c8:  ldc.i4.1 
	IL_04c9:  sub 
	IL_04ca:  bge IL_050f

	IL_04cf:  ldloc.s 14
	IL_04d1:  ldloc.s 32
	IL_04d3:  ldloc.0 
	IL_04d4:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_04d9:  add 
	IL_04da:  ldelem.u1 
	IL_04db:  brfalse IL_050f

	IL_04e0:  ldloc.s 16
	IL_04e2:  ldloc.s 32
	IL_04e4:  ldloc.0 
	IL_04e5:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_04ea:  add 
	IL_04eb:  ldelem.i4 
	IL_04ec:  brtrue IL_050f

	IL_04f1:  ldloc.s 16
	IL_04f3:  ldloc.s 32
	IL_04f5:  ldloc.0 
	IL_04f6:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_04fb:  add 
	IL_04fc:  ldloc.s 17
	IL_04fe:  stelem.i4 
	IL_04ff:  ldloc.s 29
	IL_0501:  ldloc.s 32
	IL_0503:  ldloc.0 
	IL_0504:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0509:  add 
	IL_050a:  callvirt instance void class [mscorlib]System.Collections.Generic.Stack`1<int32>::Push(!0)
	IL_050f:  ldloc.s 29
	IL_0511:  callvirt instance int32 class [mscorlib]System.Collections.Generic.Stack`1<int32>::get_Count()
	IL_0516:  ldc.i4.0 
	IL_0517:  bgt IL_03d1

	IL_051c:  ldloc.s 18
	IL_051e:  ldloc.s 30
	IL_0520:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0525:  conv.r8 
	IL_0526:  div 
	IL_0527:  stloc.s 35
	IL_0529:  ldloc.s 19
	IL_052b:  ldloc.s 30
	IL_052d:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_0532:  conv.r8 
	IL_0533:  div 
	IL_0534:  stloc.s 36
	IL_0536:  ldloc.s 30
	IL_0538:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_053d:  conv.r8 
	IL_053e:  ldloc.0 
	IL_053f:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0544:  conv.r8 
	IL_0545:  ldc.r8 0.02
	IL_054e:  mul 
	IL_054f:  blt IL_05b2

	IL_0554:  ldloc.s 35
	IL_0556:  ldloc.0 
	IL_0557:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_055c:  conv.r8 
	IL_055d:  ldc.r8 2.
	IL_0566:  div 
	IL_0567:  sub 
	IL_0568:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_056d:  ldloc.0 
	IL_056e:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0573:  conv.r8 
	IL_0574:  ldc.r8 0.29999999999999999
	IL_057d:  mul 
	IL_057e:  bgt IL_05b2

	IL_0583:  ldloc.s 36
	IL_0585:  ldloc.0 
	IL_0586:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_058b:  conv.r8 
	IL_058c:  ldc.r8 2.
	IL_0595:  div 
	IL_0596:  sub 
	IL_0597:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_059c:  ldloc.0 
	IL_059d:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_05a2:  conv.r8 
	IL_05a3:  ldc.r8 0.29999999999999999
	IL_05ac:  mul 
	IL_05ad:  ble.un IL_05b7

	IL_05b2:  br IL_0687

	IL_05b7:  ldloc.s 20
	IL_05b9:  ldloc.s 30
	IL_05bb:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<int32>::get_Count()
	IL_05c0:  add 
	IL_05c1:  stloc.s 20
	IL_05c3:  ldloc.s 30
	IL_05c5:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<int32>::GetEnumerator()
	IL_05ca:  stloc.s 38
	.try { // 0
	  IL_05cc:  br IL_0668

	  IL_05d1:  ldloca.s 38
	  IL_05d3:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::get_Current()
	  IL_05d8:  stloc.s 37
	  IL_05da:  ldloc.s 37
	  IL_05dc:  ldloc.0 
	  IL_05dd:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	  IL_05e2:  rem 
	  IL_05e3:  stloc.s 39
	  IL_05e5:  ldloc.s 37
	  IL_05e7:  ldloc.0 
	  IL_05e8:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	  IL_05ed:  div 
	  IL_05ee:  stloc.s 40
	  IL_05f0:  ldloc.s 39
	  IL_05f2:  ldloc.s 40
	  IL_05f4:  add 
	  IL_05f5:  conv.r8 
	  IL_05f6:  stloc.s 41
	  IL_05f8:  ldloc.s 39
	  IL_05fa:  ldloc.s 40
	  IL_05fc:  sub 
	  IL_05fd:  conv.r8 
	  IL_05fe:  stloc.s 42
	  IL_0600:  ldloc.s 41
	  IL_0602:  ldloc.s 21
	  IL_0604:  bge.un IL_061a

	  IL_0609:  ldloc.s 41
	  IL_060b:  stloc.s 21
	  IL_060d:  ldloca.s 25
	  IL_060f:  ldloc.s 39
	  IL_0611:  conv.r4 
	  IL_0612:  ldloc.s 40
	  IL_0614:  conv.r4 
	  IL_0615:  call instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	  IL_061a:  ldloc.s 41
	  IL_061c:  ldloc.s 22
	  IL_061e:  ble.un IL_0634

	  IL_0623:  ldloc.s 41
	  IL_0625:  stloc.s 22
	  IL_0627:  ldloca.s 27
	  IL_0629:  ldloc.s 39
	  IL_062b:  conv.r4 
	  IL_062c:  ldloc.s 40
	  IL_062e:  conv.r4 
	  IL_062f:  call instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	  IL_0634:  ldloc.s 42
	  IL_0636:  ldloc.s 23
	  IL_0638:  ble.un IL_064e

	  IL_063d:  ldloc.s 42
	  IL_063f:  stloc.s 23
	  IL_0641:  ldloca.s 26
	  IL_0643:  ldloc.s 39
	  IL_0645:  conv.r4 
	  IL_0646:  ldloc.s 40
	  IL_0648:  conv.r4 
	  IL_0649:  call instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	  IL_064e:  ldloc.s 42
	  IL_0650:  ldloc.s 24
	  IL_0652:  bge.un IL_0668

	  IL_0657:  ldloc.s 42
	  IL_0659:  stloc.s 24
	  IL_065b:  ldloca.s 28
	  IL_065d:  ldloc.s 39
	  IL_065f:  conv.r4 
	  IL_0660:  ldloc.s 40
	  IL_0662:  conv.r4 
	  IL_0663:  call instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	  IL_0668:  ldloca.s 38
	  IL_066a:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>::MoveNext()
	  IL_066f:  brtrue IL_05d1

	  IL_0674:  leave IL_0687

	} // end .try 0
	finally  { // 0
	  IL_0679:  ldloca.s 38
	  IL_067b:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<int32>
	  IL_0681:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0686:  endfinally 
	} // end handler 0
	IL_0687:  ldloc.s 31
	IL_0689:  ldc.i4.1 
	IL_068a:  add 
	IL_068b:  stloc.s 31
	IL_068d:  ldloc.s 31
	IL_068f:  ldloc.0 
	IL_0690:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0695:  blt IL_0388

	IL_069a:  ldloc.s 20
	IL_069c:  conv.r8 
	IL_069d:  ldloc.0 
	IL_069e:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_06a3:  conv.r8 
	IL_06a4:  ldc.r8 0.059999999999999998
	IL_06ad:  mul 
	IL_06ae:  bge.un IL_06b5

	IL_06b3:  ldnull 
	IL_06b4:  ret 
	IL_06b5:  ldc.i4.4 
	IL_06b6:  newarr [System.Drawing]System.Drawing.PointF
	IL_06bb:  dup 
	IL_06bc:  ldc.i4.0 
	IL_06bd:  ldelema [System.Drawing]System.Drawing.PointF
	IL_06c2:  ldloc.s 25
	IL_06c4:  stobj [System.Drawing]System.Drawing.PointF
	IL_06c9:  dup 
	IL_06ca:  ldc.i4.1 
	IL_06cb:  ldelema [System.Drawing]System.Drawing.PointF
	IL_06d0:  ldloc.s 26
	IL_06d2:  stobj [System.Drawing]System.Drawing.PointF
	IL_06d7:  dup 
	IL_06d8:  ldc.i4.2 
	IL_06d9:  ldelema [System.Drawing]System.Drawing.PointF
	IL_06de:  ldloc.s 27
	IL_06e0:  stobj [System.Drawing]System.Drawing.PointF
	IL_06e5:  dup 
	IL_06e6:  ldc.i4.3 
	IL_06e7:  ldelema [System.Drawing]System.Drawing.PointF
	IL_06ec:  ldloc.s 28
	IL_06ee:  stobj [System.Drawing]System.Drawing.PointF
	IL_06f3:  stloc.s 43
	IL_06f5:  ldloc.s 13
	IL_06f7:  ldc.r4 0.029999999329447746
	IL_06fc:  ldc.r4 0.019999999552965164
	IL_0701:  ldc.r4 0.34999999403953552
	IL_0706:  callvirt instance !3 class [mscorlib]System.Func`4<float32, float32, float32, bool[]>::Invoke(!0, !1, !2)
	IL_070b:  stloc.s 44
	IL_070d:  ldc.i4.3 
	IL_070e:  ldloc.0 
	IL_070f:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0714:  ldc.i4 160
	IL_0719:  div 
	IL_071a:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_071f:  stloc.s 45
	IL_0721:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::'.ctor'()
	IL_0726:  stloc.s 46
	IL_0728:  ldc.i4.0 
	IL_0729:  stloc.s 47
	IL_072b:  br IL_0979

	IL_0730:  ldloc.s 43
	IL_0732:  ldloc.s 47
	IL_0734:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0739:  ldobj [System.Drawing]System.Drawing.PointF
	IL_073e:  stloc.s 48
	IL_0740:  ldloc.s 43
	IL_0742:  ldloc.s 47
	IL_0744:  ldc.i4.1 
	IL_0745:  add 
	IL_0746:  ldc.i4.4 
	IL_0747:  rem 
	IL_0748:  ldelema [System.Drawing]System.Drawing.PointF
	IL_074d:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0752:  stloc.s 49
	IL_0754:  ldloca.s 49
	IL_0756:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_075b:  ldloca.s 48
	IL_075d:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0762:  sub 
	IL_0763:  stloc.s 50
	IL_0765:  ldloca.s 49
	IL_0767:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_076c:  ldloca.s 48
	IL_076e:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0773:  sub 
	IL_0774:  stloc.s 51
	IL_0776:  ldloc.s 50
	IL_0778:  ldloc.s 50
	IL_077a:  mul 
	IL_077b:  ldloc.s 51
	IL_077d:  ldloc.s 51
	IL_077f:  mul 
	IL_0780:  add 
	IL_0781:  conv.r8 
	IL_0782:  call float64 class [mscorlib]System.Math::Sqrt(float64)
	IL_0787:  conv.r4 
	IL_0788:  stloc.s 52
	IL_078a:  ldloc.s 52
	IL_078c:  ldc.r4 5.
	IL_0791:  bge.un IL_07aa

	IL_0796:  ldloc.s 43
	IL_0798:  ldloc.0 
	IL_0799:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_079e:  ldloc.0 
	IL_079f:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_07a4:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Img::Norm(valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_07a9:  ret 
	IL_07aa:  ldloc.s 51
	IL_07ac:  ldloc.s 52
	IL_07ae:  div 
	IL_07af:  stloc.s 53
	IL_07b1:  ldloc.s 50
	IL_07b3:  neg 
	IL_07b4:  ldloc.s 52
	IL_07b6:  div 
	IL_07b7:  stloc.s 54
	IL_07b9:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'()
	IL_07be:  stloc.s 55
	IL_07c0:  ldc.i4.0 
	IL_07c1:  stloc.s 56
	IL_07c3:  br IL_092a

	IL_07c8:  ldc.r4 0.05000000074505806
	IL_07cd:  ldc.r4 0.89999997615814209
	IL_07d2:  ldloc.s 56
	IL_07d4:  conv.r4 
	IL_07d5:  mul 
	IL_07d6:  ldc.r4 39.
	IL_07db:  div 
	IL_07dc:  add 
	IL_07dd:  stloc.s 57
	IL_07df:  ldloca.s 48
	IL_07e1:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_07e6:  ldloc.s 50
	IL_07e8:  ldloc.s 57
	IL_07ea:  mul 
	IL_07eb:  add 
	IL_07ec:  stloc.s 58
	IL_07ee:  ldloca.s 48
	IL_07f0:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_07f5:  ldloc.s 51
	IL_07f7:  ldloc.s 57
	IL_07f9:  mul 
	IL_07fa:  add 
	IL_07fb:  stloc.s 59
	IL_07fd:  ldc.i4.0 
	IL_07fe:  stloc.s 60
	IL_0800:  ldloca.s 62
	IL_0802:  initobj valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>
	IL_0808:  ldloc.s 62
	IL_080a:  stloc.s 61
	IL_080c:  ldloc.0 
	IL_080d:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0812:  ldloc.0 
	IL_0813:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_0818:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_081d:  conv.r8 
	IL_081e:  ldc.r8 0.34999999999999998
	IL_0827:  mul 
	IL_0828:  conv.i4 
	IL_0829:  stloc.s 63
	IL_082b:  ldc.i4.0 
	IL_082c:  stloc.s 64
	IL_082e:  br IL_0901

	IL_0833:  ldloc.s 58
	IL_0835:  ldloc.s 53
	IL_0837:  ldloc.s 64
	IL_0839:  conv.r4 
	IL_083a:  mul 
	IL_083b:  add 
	IL_083c:  conv.r8 
	IL_083d:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0842:  conv.i4 
	IL_0843:  stloc.s 65
	IL_0845:  ldloc.s 59
	IL_0847:  ldloc.s 54
	IL_0849:  ldloc.s 64
	IL_084b:  conv.r4 
	IL_084c:  mul 
	IL_084d:  add 
	IL_084e:  conv.r8 
	IL_084f:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_0854:  conv.i4 
	IL_0855:  stloc.s 66
	IL_0857:  ldloc.s 65
	IL_0859:  ldc.i4.0 
	IL_085a:  blt IL_0881

	IL_085f:  ldloc.s 66
	IL_0861:  ldc.i4.0 
	IL_0862:  blt IL_0881

	IL_0867:  ldloc.s 65
	IL_0869:  ldloc.0 
	IL_086a:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_086f:  bge IL_0881

	IL_0874:  ldloc.s 66
	IL_0876:  ldloc.0 
	IL_0877:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_087c:  blt IL_08a8

	IL_0881:  ldloc.s 58
	IL_0883:  ldloc.s 53
	IL_0885:  ldloc.s 64
	IL_0887:  ldc.i4.1 
	IL_0888:  sub 
	IL_0889:  conv.r4 
	IL_088a:  mul 
	IL_088b:  add 
	IL_088c:  ldloc.s 59
	IL_088e:  ldloc.s 54
	IL_0890:  ldloc.s 64
	IL_0892:  ldc.i4.1 
	IL_0893:  sub 
	IL_0894:  conv.r4 
	IL_0895:  mul 
	IL_0896:  add 
	IL_0897:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_089c:  newobj instance void valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(!0)
	IL_08a1:  stloc.s 61
	IL_08a3:  br IL_090a

	IL_08a8:  ldloc.s 44
	IL_08aa:  ldloc.s 66
	IL_08ac:  ldloc.0 
	IL_08ad:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_08b2:  mul 
	IL_08b3:  ldloc.s 65
	IL_08b5:  add 
	IL_08b6:  ldelem.u1 
	IL_08b7:  brtrue IL_08f8

	IL_08bc:  ldloc.s 60
	IL_08be:  ldc.i4.1 
	IL_08bf:  add 
	IL_08c0:  dup 
	IL_08c1:  stloc.s 60
	IL_08c3:  ldloc.s 45
	IL_08c5:  blt IL_08f3

	IL_08ca:  ldloc.s 58
	IL_08cc:  ldloc.s 53
	IL_08ce:  ldloc.s 64
	IL_08d0:  ldloc.s 45
	IL_08d2:  sub 
	IL_08d3:  conv.r4 
	IL_08d4:  mul 
	IL_08d5:  add 
	IL_08d6:  ldloc.s 59
	IL_08d8:  ldloc.s 54
	IL_08da:  ldloc.s 64
	IL_08dc:  ldloc.s 45
	IL_08de:  sub 
	IL_08df:  conv.r4 
	IL_08e0:  mul 
	IL_08e1:  add 
	IL_08e2:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_08e7:  newobj instance void valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(!0)
	IL_08ec:  stloc.s 61
	IL_08ee:  br IL_090a

	IL_08f3:  br IL_08fb

	IL_08f8:  ldc.i4.0 
	IL_08f9:  stloc.s 60
	IL_08fb:  ldloc.s 64
	IL_08fd:  ldc.i4.1 
	IL_08fe:  add 
	IL_08ff:  stloc.s 64
	IL_0901:  ldloc.s 64
	IL_0903:  ldloc.s 63
	IL_0905:  blt IL_0833

	IL_090a:  ldloca.s 61
	IL_090c:  call instance bool valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::get_HasValue()
	IL_0911:  brfalse IL_0924

	IL_0916:  ldloc.s 55
	IL_0918:  ldloca.s 61
	IL_091a:  call instance !0 valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Value()
	IL_091f:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::Add(!0)
	IL_0924:  ldloc.s 56
	IL_0926:  ldc.i4.1 
	IL_0927:  add 
	IL_0928:  stloc.s 56
	IL_092a:  ldloc.s 56
	IL_092c:  ldc.i4.s 0x28
	IL_092e:  blt IL_07c8

	IL_0933:  ldloc.s 55
	IL_0935:  ldc.r4 2.5
	IL_093a:  ldloc.0 
	IL_093b:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0940:  conv.r4 
	IL_0941:  mul 
	IL_0942:  ldc.r4 640.
	IL_0947:  div 
	IL_0948:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Img::FitLine(class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>, float32)
	IL_094d:  stloc.s 67
	IL_094f:  ldloc.s 67
	IL_0951:  brtrue IL_096a

	IL_0956:  ldloc.s 43
	IL_0958:  ldloc.0 
	IL_0959:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_095e:  ldloc.0 
	IL_095f:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_0964:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Img::Norm(valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_0969:  ret 
	IL_096a:  ldloc.s 46
	IL_096c:  ldloc.s 67
	IL_096e:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::Add(!0)
	IL_0973:  ldloc.s 47
	IL_0975:  ldc.i4.1 
	IL_0976:  add 
	IL_0977:  stloc.s 47
	IL_0979:  ldloc.s 47
	IL_097b:  ldc.i4.4 
	IL_097c:  blt IL_0730

	IL_0981:  ldc.i4.4 
	IL_0982:  newarr [System.Drawing]System.Drawing.PointF
	IL_0987:  stloc.s 68
	IL_0989:  ldc.i4.0 
	IL_098a:  stloc.s 69
	IL_098c:  br IL_09ec

	IL_0991:  ldloc.s 46
	IL_0993:  ldloc.s 69
	IL_0995:  ldc.i4.3 
	IL_0996:  add 
	IL_0997:  ldc.i4.4 
	IL_0998:  rem 
	IL_0999:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::get_Item(int32)
	IL_099e:  ldloc.s 46
	IL_09a0:  ldloc.s 69
	IL_09a2:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::get_Item(int32)
	IL_09a7:  call valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF> class SaryoPhoto.Img::Intersect(valuetype [System.Drawing]System.Drawing.PointF[], valuetype [System.Drawing]System.Drawing.PointF[])
	IL_09ac:  stloc.s 70
	IL_09ae:  ldloca.s 70
	IL_09b0:  call instance bool valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::get_HasValue()
	IL_09b5:  ldc.i4.0 
	IL_09b6:  ceq 
	IL_09b8:  brfalse IL_09d1

	IL_09bd:  ldloc.s 43
	IL_09bf:  ldloc.0 
	IL_09c0:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_09c5:  ldloc.0 
	IL_09c6:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_09cb:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Img::Norm(valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_09d0:  ret 
	IL_09d1:  ldloc.s 68
	IL_09d3:  ldloc.s 69
	IL_09d5:  ldelema [System.Drawing]System.Drawing.PointF
	IL_09da:  ldloca.s 70
	IL_09dc:  call instance !0 valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Value()
	IL_09e1:  stobj [System.Drawing]System.Drawing.PointF
	IL_09e6:  ldloc.s 69
	IL_09e8:  ldc.i4.1 
	IL_09e9:  add 
	IL_09ea:  stloc.s 69
	IL_09ec:  ldloc.s 69
	IL_09ee:  ldc.i4.4 
	IL_09ef:  blt IL_0991

	IL_09f4:  ldloc.s 68
	IL_09f6:  ldloc.0 
	IL_09f7:  ldftn instance bool class SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::'<>m__8'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_09fd:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, bool>::'.ctor'(object, native int)
	IL_0a02:  call bool class [System.Core]System.Linq.Enumerable::All<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0a07:  brfalse IL_0a48

	IL_0a0c:  ldloc.s 68
	IL_0a0e:  call float64 class SaryoPhoto.Img::Area(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0a13:  ldc.r8 0.14999999999999999
	IL_0a1c:  ldloc.0 
	IL_0a1d:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0a22:  conv.r8 
	IL_0a23:  mul 
	IL_0a24:  ble.un IL_0a48

	IL_0a29:  ldloc.s 68
	IL_0a2b:  call float64 class SaryoPhoto.Img::Area(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0a30:  ldloc.s 43
	IL_0a32:  call float64 class SaryoPhoto.Img::Area(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0a37:  ldc.r8 0.94999999999999996
	IL_0a40:  mul 
	IL_0a41:  clt.un 
	IL_0a43:  ldc.i4.0 
	IL_0a44:  ceq 
	IL_0a46:  br.s IL_0a49

	IL_0a48:  ldc.i4.0 
	IL_0a49:  stloc.s 71
	IL_0a4b:  ldloc.s 71
	IL_0a4d:  brfalse IL_0a59

	IL_0a52:  ldloc.s 68
	IL_0a54:  br IL_0a5b

	IL_0a59:  ldloc.s 43
	IL_0a5b:  ldloc.0 
	IL_0a5c:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0a61:  ldloc.0 
	IL_0a62:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_0a67:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Img::Norm(valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_0a6c:  ret 
    } // end of method Img::AutoCorners

    // method line 23
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] Norm (valuetype [System.Drawing]System.Drawing.PointF[] q, int32 w, int32 h)  cil managed 
    {
        // Method begins at RVA 0x3dd4
	// Code size 44 (0x2c)
	.maxstack 3
	.locals init (
		class SaryoPhoto.Img/'<Norm>c__AnonStorey5'	V_0)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<Norm>c__AnonStorey5'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 SaryoPhoto.Img/'<Norm>c__AnonStorey5'::w
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld int32 SaryoPhoto.Img/'<Norm>c__AnonStorey5'::h
	IL_0014:  ldarg.0 
	IL_0015:  ldloc.0 
	IL_0016:  ldftn instance valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img/'<Norm>c__AnonStorey5'::'<>m__0'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_001c:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(object, native int)
	IL_0021:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0026:  call !!0[] class [System.Core]System.Linq.Enumerable::ToArray<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_002b:  ret 
    } // end of method Img::Norm

    // method line 24
    .method public static hidebysig 
           default float64 Area (valuetype [System.Drawing]System.Drawing.PointF[] q)  cil managed 
    {
        // Method begins at RVA 0x3e0c
	// Code size 114 (0x72)
	.maxstack 4
	.locals init (
		float64	V_0,
		int32	V_1,
		valuetype [System.Drawing]System.Drawing.PointF	V_2,
		valuetype [System.Drawing]System.Drawing.PointF	V_3)
	IL_0000:  ldc.r8 0.
	IL_0009:  stloc.0 
	IL_000a:  ldc.i4.0 
	IL_000b:  stloc.1 
	IL_000c:  br IL_0058

	IL_0011:  ldarg.0 
	IL_0012:  ldloc.1 
	IL_0013:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0018:  ldobj [System.Drawing]System.Drawing.PointF
	IL_001d:  stloc.2 
	IL_001e:  ldarg.0 
	IL_001f:  ldloc.1 
	IL_0020:  ldc.i4.1 
	IL_0021:  add 
	IL_0022:  ldarg.0 
	IL_0023:  ldlen 
	IL_0024:  conv.i4 
	IL_0025:  rem 
	IL_0026:  ldelema [System.Drawing]System.Drawing.PointF
	IL_002b:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0030:  stloc.3 
	IL_0031:  ldloc.0 
	IL_0032:  ldloca.s 2
	IL_0034:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0039:  ldloca.s 3
	IL_003b:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0040:  mul 
	IL_0041:  ldloca.s 3
	IL_0043:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0048:  ldloca.s 2
	IL_004a:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_004f:  mul 
	IL_0050:  sub 
	IL_0051:  conv.r8 
	IL_0052:  add 
	IL_0053:  stloc.0 
	IL_0054:  ldloc.1 
	IL_0055:  ldc.i4.1 
	IL_0056:  add 
	IL_0057:  stloc.1 
	IL_0058:  ldloc.1 
	IL_0059:  ldarg.0 
	IL_005a:  ldlen 
	IL_005b:  conv.i4 
	IL_005c:  blt IL_0011

	IL_0061:  ldloc.0 
	IL_0062:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_0067:  ldc.r8 2.
	IL_0070:  div 
	IL_0071:  ret 
    } // end of method Img::Area

    // method line 25
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] FitLine (class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> pts, float32 tol)  cil managed 
    {
        // Method begins at RVA 0x3e8c
	// Code size 652 (0x28c)
	.maxstack 4
	.locals init (
		class SaryoPhoto.Img/'<FitLine>c__AnonStorey6'	V_0,
		int32	V_1,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>	V_2,
		class SaryoPhoto.Img/'<FitLine>c__AnonStorey7'	V_3,
		int32	V_4,
		class SaryoPhoto.Img/'<FitLine>c__AnonStorey8'	V_5,
		float32	V_6,
		valuetype [System.Drawing]System.Drawing.PointF	V_7,
		valuetype [System.Drawing]System.Drawing.PointF	V_8,
		float32	V_9,
		valuetype [System.Drawing]System.Drawing.PointF	V_10,
		valuetype [System.Drawing]System.Drawing.PointF	V_11,
		float32	V_12,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>	V_13,
		float64	V_14,
		float64	V_15,
		float64	V_16,
		float64	V_17)
	IL_0000:  newobj instance void class SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.1 
	IL_000f:  stfld float32 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::tol
	IL_0014:  ldloc.0 
	IL_0015:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_001a:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Count()
	IL_001f:  ldc.i4.4 
	IL_0020:  bge IL_0027

	IL_0025:  ldnull 
	IL_0026:  ret 
	IL_0027:  ldc.i4.m1 
	IL_0028:  stloc.1 
	IL_0029:  ldnull 
	IL_002a:  stloc.2 
	IL_002b:  newobj instance void class SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::'.ctor'()
	IL_0030:  stloc.3 
	IL_0031:  ldloc.3 
	IL_0032:  ldc.i4.0 
	IL_0033:  stfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_0038:  br IL_0169

	IL_003d:  ldloc.3 
	IL_003e:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_0043:  ldc.i4.1 
	IL_0044:  add 
	IL_0045:  stloc.s 4
	IL_0047:  br IL_0149

	IL_004c:  newobj instance void class SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'.ctor'()
	IL_0051:  stloc.s 5
	IL_0053:  ldloc.s 5
	IL_0055:  ldloc.0 
	IL_0056:  stfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey6' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$6'
	IL_005b:  ldloc.s 5
	IL_005d:  ldloc.3 
	IL_005e:  stfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey7' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$7'
	IL_0063:  ldloc.0 
	IL_0064:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_0069:  ldloc.s 4
	IL_006b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Item(int32)
	IL_0070:  stloc.s 7
	IL_0072:  ldloca.s 7
	IL_0074:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0079:  ldloc.0 
	IL_007a:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_007f:  ldloc.3 
	IL_0080:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_0085:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Item(int32)
	IL_008a:  stloc.s 8
	IL_008c:  ldloca.s 8
	IL_008e:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0093:  sub 
	IL_0094:  stloc.s 6
	IL_0096:  ldloc.0 
	IL_0097:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_009c:  ldloc.s 4
	IL_009e:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Item(int32)
	IL_00a3:  stloc.s 10
	IL_00a5:  ldloca.s 10
	IL_00a7:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00ac:  ldloc.0 
	IL_00ad:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_00b2:  ldloc.3 
	IL_00b3:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_00b8:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Item(int32)
	IL_00bd:  stloc.s 11
	IL_00bf:  ldloca.s 11
	IL_00c1:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00c6:  sub 
	IL_00c7:  stloc.s 9
	IL_00c9:  ldloc.s 6
	IL_00cb:  ldloc.s 6
	IL_00cd:  mul 
	IL_00ce:  ldloc.s 9
	IL_00d0:  ldloc.s 9
	IL_00d2:  mul 
	IL_00d3:  add 
	IL_00d4:  conv.r8 
	IL_00d5:  call float64 class [mscorlib]System.Math::Sqrt(float64)
	IL_00da:  conv.r4 
	IL_00db:  stloc.s 12
	IL_00dd:  ldloc.s 12
	IL_00df:  conv.r8 
	IL_00e0:  ldc.r8 0.001
	IL_00e9:  bge.un IL_00f3

	IL_00ee:  br IL_0143

	IL_00f3:  ldloc.s 5
	IL_00f5:  ldloc.s 9
	IL_00f7:  neg 
	IL_00f8:  ldloc.s 12
	IL_00fa:  div 
	IL_00fb:  stfld float32 SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::nx
	IL_0100:  ldloc.s 5
	IL_0102:  ldloc.s 6
	IL_0104:  ldloc.s 12
	IL_0106:  div 
	IL_0107:  stfld float32 SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::ny
	IL_010c:  ldloc.0 
	IL_010d:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_0112:  ldloc.s 5
	IL_0114:  ldftn instance bool class SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>m__0'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_011a:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, bool>::'.ctor'(object, native int)
	IL_011f:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> class [System.Core]System.Linq.Enumerable::Where<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0124:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0129:  stloc.s 13
	IL_012b:  ldloc.s 13
	IL_012d:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Count()
	IL_0132:  ldloc.1 
	IL_0133:  ble IL_0143

	IL_0138:  ldloc.s 13
	IL_013a:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Count()
	IL_013f:  stloc.1 
	IL_0140:  ldloc.s 13
	IL_0142:  stloc.2 
	IL_0143:  ldloc.s 4
	IL_0145:  ldc.i4.1 
	IL_0146:  add 
	IL_0147:  stloc.s 4
	IL_0149:  ldloc.s 4
	IL_014b:  ldloc.0 
	IL_014c:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_0151:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Count()
	IL_0156:  blt IL_004c

	IL_015b:  ldloc.3 
	IL_015c:  ldloc.3 
	IL_015d:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_0162:  ldc.i4.1 
	IL_0163:  add 
	IL_0164:  stfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_0169:  ldloc.3 
	IL_016a:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_016f:  ldloc.0 
	IL_0170:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_0175:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Count()
	IL_017a:  blt IL_003d

	IL_017f:  ldloc.2 
	IL_0180:  brfalse IL_0191

	IL_0185:  ldloc.2 
	IL_0186:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Count()
	IL_018b:  ldc.i4.3 
	IL_018c:  bge IL_0193

	IL_0191:  ldnull 
	IL_0192:  ret 
	IL_0193:  ldloc.0 
	IL_0194:  ldloc.2 
	IL_0195:  ldsfld class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> SaryoPhoto.Img::'<>f__am$cache1'
	IL_019a:  brtrue.s IL_01ad

	IL_019c:  ldnull 
	IL_019d:  ldftn float32 class SaryoPhoto.Img::'<FitLine>m__1'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_01a3:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, float32>::'.ctor'(object, native int)
	IL_01a8:  stsfld class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> SaryoPhoto.Img::'<>f__am$cache1'
	IL_01ad:  ldsfld class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> SaryoPhoto.Img::'<>f__am$cache1'
	IL_01b2:  call float32 class [System.Core]System.Linq.Enumerable::Average<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_01b7:  conv.r8 
	IL_01b8:  stfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::mx
	IL_01bd:  ldloc.0 
	IL_01be:  ldloc.2 
	IL_01bf:  ldsfld class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> SaryoPhoto.Img::'<>f__am$cache2'
	IL_01c4:  brtrue.s IL_01d7

	IL_01c6:  ldnull 
	IL_01c7:  ldftn float32 class SaryoPhoto.Img::'<FitLine>m__2'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_01cd:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, float32>::'.ctor'(object, native int)
	IL_01d2:  stsfld class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> SaryoPhoto.Img::'<>f__am$cache2'
	IL_01d7:  ldsfld class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF,float32> SaryoPhoto.Img::'<>f__am$cache2'
	IL_01dc:  call float32 class [System.Core]System.Linq.Enumerable::Average<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float32>)
	IL_01e1:  conv.r8 
	IL_01e2:  stfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::my
	IL_01e7:  ldloc.2 
	IL_01e8:  ldloc.0 
	IL_01e9:  ldftn instance float64 class SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::'<>m__0'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_01ef:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, float64>::'.ctor'(object, native int)
	IL_01f4:  call float64 class [System.Core]System.Linq.Enumerable::Sum<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float64>)
	IL_01f9:  stloc.s 14
	IL_01fb:  ldloc.2 
	IL_01fc:  ldloc.0 
	IL_01fd:  ldftn instance float64 class SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::'<>m__1'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_0203:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, float64>::'.ctor'(object, native int)
	IL_0208:  call float64 class [System.Core]System.Linq.Enumerable::Sum<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float64>)
	IL_020d:  stloc.s 15
	IL_020f:  ldloc.2 
	IL_0210:  ldloc.0 
	IL_0211:  ldftn instance float64 class SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::'<>m__2'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_0217:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, float64>::'.ctor'(object, native int)
	IL_021c:  call float64 class [System.Core]System.Linq.Enumerable::Sum<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,float64>)
	IL_0221:  stloc.s 16
	IL_0223:  ldc.r8 0.5
	IL_022c:  ldc.r8 2.
	IL_0235:  ldloc.s 16
	IL_0237:  mul 
	IL_0238:  ldloc.s 14
	IL_023a:  ldloc.s 15
	IL_023c:  sub 
	IL_023d:  call float64 class [mscorlib]System.Math::Atan2(float64, float64)
	IL_0242:  mul 
	IL_0243:  stloc.s 17
	IL_0245:  ldc.i4.2 
	IL_0246:  newarr [System.Drawing]System.Drawing.PointF
	IL_024b:  dup 
	IL_024c:  ldc.i4.0 
	IL_024d:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0252:  ldloc.0 
	IL_0253:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::mx
	IL_0258:  conv.r4 
	IL_0259:  ldloc.0 
	IL_025a:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::my
	IL_025f:  conv.r4 
	IL_0260:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0265:  stobj [System.Drawing]System.Drawing.PointF
	IL_026a:  dup 
	IL_026b:  ldc.i4.1 
	IL_026c:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0271:  ldloc.s 17
	IL_0273:  call float64 class [mscorlib]System.Math::Cos(float64)
	IL_0278:  conv.r4 
	IL_0279:  ldloc.s 17
	IL_027b:  call float64 class [mscorlib]System.Math::Sin(float64)
	IL_0280:  conv.r4 
	IL_0281:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0286:  stobj [System.Drawing]System.Drawing.PointF
	IL_028b:  ret 
    } // end of method Img::FitLine

    // method line 26
    .method public static hidebysig 
           default valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF> Intersect (valuetype [System.Drawing]System.Drawing.PointF[] a, valuetype [System.Drawing]System.Drawing.PointF[] b)  cil managed 
    {
        // Method begins at RVA 0x4124
	// Code size 249 (0xf9)
	.maxstack 4
	.locals init (
		float64	V_0,
		valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>	V_1,
		float64	V_2,
		float64	V_3,
		float64	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0007:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_000c:  ldarg.1 
	IL_000d:  ldc.i4.1 
	IL_000e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0013:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0018:  neg 
	IL_0019:  mul 
	IL_001a:  ldarg.1 
	IL_001b:  ldc.i4.1 
	IL_001c:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0021:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0026:  neg 
	IL_0027:  ldarg.0 
	IL_0028:  ldc.i4.1 
	IL_0029:  ldelema [System.Drawing]System.Drawing.PointF
	IL_002e:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0033:  mul 
	IL_0034:  sub 
	IL_0035:  conv.r8 
	IL_0036:  stloc.0 
	IL_0037:  ldloc.0 
	IL_0038:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_003d:  ldc.r8 9.9999999999999995e-07
	IL_0046:  bge.un IL_0055

	IL_004b:  ldloca.s 1
	IL_004d:  initobj valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>
	IL_0053:  ldloc.1 
	IL_0054:  ret 
	IL_0055:  ldarg.1 
	IL_0056:  ldc.i4.0 
	IL_0057:  ldelema [System.Drawing]System.Drawing.PointF
	IL_005c:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0061:  ldarg.0 
	IL_0062:  ldc.i4.0 
	IL_0063:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0068:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_006d:  sub 
	IL_006e:  conv.r8 
	IL_006f:  stloc.2 
	IL_0070:  ldarg.1 
	IL_0071:  ldc.i4.0 
	IL_0072:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0077:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_007c:  ldarg.0 
	IL_007d:  ldc.i4.0 
	IL_007e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0083:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0088:  sub 
	IL_0089:  conv.r8 
	IL_008a:  stloc.3 
	IL_008b:  ldloc.2 
	IL_008c:  ldarg.1 
	IL_008d:  ldc.i4.1 
	IL_008e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0093:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0098:  neg 
	IL_0099:  conv.r8 
	IL_009a:  mul 
	IL_009b:  ldarg.1 
	IL_009c:  ldc.i4.1 
	IL_009d:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00a2:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_00a7:  neg 
	IL_00a8:  conv.r8 
	IL_00a9:  ldloc.3 
	IL_00aa:  mul 
	IL_00ab:  sub 
	IL_00ac:  ldloc.0 
	IL_00ad:  div 
	IL_00ae:  stloc.s 4
	IL_00b0:  ldarg.0 
	IL_00b1:  ldc.i4.0 
	IL_00b2:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00b7:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_00bc:  conv.r8 
	IL_00bd:  ldarg.0 
	IL_00be:  ldc.i4.1 
	IL_00bf:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00c4:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_00c9:  conv.r8 
	IL_00ca:  ldloc.s 4
	IL_00cc:  mul 
	IL_00cd:  add 
	IL_00ce:  conv.r4 
	IL_00cf:  ldarg.0 
	IL_00d0:  ldc.i4.0 
	IL_00d1:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00d6:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00db:  conv.r8 
	IL_00dc:  ldarg.0 
	IL_00dd:  ldc.i4.1 
	IL_00de:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00e3:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00e8:  conv.r8 
	IL_00e9:  ldloc.s 4
	IL_00eb:  mul 
	IL_00ec:  add 
	IL_00ed:  conv.r4 
	IL_00ee:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_00f3:  newobj instance void valuetype [mscorlib]System.Nullable`1<valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(!0)
	IL_00f8:  ret 
    } // end of method Img::Intersect

    // method line 27
    .method public static hidebysig 
           default bool[] Dilate (bool[] a, int32 w, int32 h, int32 r)  cil managed 
    {
        // Method begins at RVA 0x4229
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldarg.2 
	IL_0003:  ldarg.3 
	IL_0004:  ldc.i4.1 
	IL_0005:  call bool[] class SaryoPhoto.Img::Morph(bool[], int32, int32, int32, bool)
	IL_000a:  ret 
    } // end of method Img::Dilate

    // method line 28
    .method public static hidebysig 
           default bool[] Erode (bool[] a, int32 w, int32 h, int32 r)  cil managed 
    {
        // Method begins at RVA 0x4235
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldarg.2 
	IL_0003:  ldarg.3 
	IL_0004:  ldc.i4.0 
	IL_0005:  call bool[] class SaryoPhoto.Img::Morph(bool[], int32, int32, int32, bool)
	IL_000a:  ret 
    } // end of method Img::Erode

    // method line 29
    .method public static hidebysig 
           default bool[] Morph (bool[] a, int32 w, int32 h, int32 r, bool dil)  cil managed 
    {
        // Method begins at RVA 0x4244
	// Code size 346 (0x15a)
	.maxstack 4
	.locals init (
		bool[]	V_0,
		bool[]	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		int32	V_12)
	IL_0000:  ldarg.0 
	IL_0001:  ldlen 
	IL_0002:  conv.i4 
	IL_0003:  newarr [mscorlib]System.Boolean
	IL_0008:  stloc.0 
	IL_0009:  ldarg.0 
	IL_000a:  ldlen 
	IL_000b:  conv.i4 
	IL_000c:  newarr [mscorlib]System.Boolean
	IL_0011:  stloc.1 
	IL_0012:  ldc.i4.0 
	IL_0013:  stloc.2 
	IL_0014:  br IL_00a8

	IL_0019:  ldc.i4.0 
	IL_001a:  stloc.3 
	IL_001b:  ldloc.2 
	IL_001c:  ldarg.1 
	IL_001d:  mul 
	IL_001e:  stloc.s 4
	IL_0020:  ldarg.3 
	IL_0021:  neg 
	IL_0022:  stloc.s 5
	IL_0024:  br IL_009c

	IL_0029:  ldloc.s 5
	IL_002b:  ldarg.3 
	IL_002c:  add 
	IL_002d:  stloc.s 6
	IL_002f:  ldloc.s 5
	IL_0031:  ldarg.3 
	IL_0032:  sub 
	IL_0033:  ldc.i4.1 
	IL_0034:  sub 
	IL_0035:  stloc.s 7
	IL_0037:  ldloc.s 6
	IL_0039:  ldarg.1 
	IL_003a:  bge IL_0059

	IL_003f:  ldloc.s 6
	IL_0041:  ldc.i4.0 
	IL_0042:  blt IL_0059

	IL_0047:  ldarg.0 
	IL_0048:  ldloc.s 4
	IL_004a:  ldloc.s 6
	IL_004c:  add 
	IL_004d:  ldelem.u1 
	IL_004e:  ldarg.s 4
	IL_0050:  bne.un IL_0059

	IL_0055:  ldloc.3 
	IL_0056:  ldc.i4.1 
	IL_0057:  add 
	IL_0058:  stloc.3 
	IL_0059:  ldloc.s 7
	IL_005b:  ldc.i4.0 
	IL_005c:  blt IL_0073

	IL_0061:  ldarg.0 
	IL_0062:  ldloc.s 4
	IL_0064:  ldloc.s 7
	IL_0066:  add 
	IL_0067:  ldelem.u1 
	IL_0068:  ldarg.s 4
	IL_006a:  bne.un IL_0073

	IL_006f:  ldloc.3 
	IL_0070:  ldc.i4.1 
	IL_0071:  sub 
	IL_0072:  stloc.3 
	IL_0073:  ldloc.s 5
	IL_0075:  ldc.i4.0 
	IL_0076:  blt IL_0096

	IL_007b:  ldloc.0 
	IL_007c:  ldloc.s 4
	IL_007e:  ldloc.s 5
	IL_0080:  add 
	IL_0081:  ldarg.s 4
	IL_0083:  brfalse IL_0091

	IL_0088:  ldloc.3 
	IL_0089:  ldc.i4.0 
	IL_008a:  cgt 
	IL_008c:  br IL_0095

	IL_0091:  ldloc.3 
	IL_0092:  ldc.i4.0 
	IL_0093:  ceq 
	IL_0095:  stelem.i1 
	IL_0096:  ldloc.s 5
	IL_0098:  ldc.i4.1 
	IL_0099:  add 
	IL_009a:  stloc.s 5
	IL_009c:  ldloc.s 5
	IL_009e:  ldarg.1 
	IL_009f:  blt IL_0029

	IL_00a4:  ldloc.2 
	IL_00a5:  ldc.i4.1 
	IL_00a6:  add 
	IL_00a7:  stloc.2 
	IL_00a8:  ldloc.2 
	IL_00a9:  ldarg.2 
	IL_00aa:  blt IL_0019

	IL_00af:  ldc.i4.0 
	IL_00b0:  stloc.s 8
	IL_00b2:  br IL_0150

	IL_00b7:  ldc.i4.0 
	IL_00b8:  stloc.s 9
	IL_00ba:  ldarg.3 
	IL_00bb:  neg 
	IL_00bc:  stloc.s 10
	IL_00be:  br IL_0142

	IL_00c3:  ldloc.s 10
	IL_00c5:  ldarg.3 
	IL_00c6:  add 
	IL_00c7:  stloc.s 11
	IL_00c9:  ldloc.s 10
	IL_00cb:  ldarg.3 
	IL_00cc:  sub 
	IL_00cd:  ldc.i4.1 
	IL_00ce:  sub 
	IL_00cf:  stloc.s 12
	IL_00d1:  ldloc.s 11
	IL_00d3:  ldarg.2 
	IL_00d4:  bge IL_00f7

	IL_00d9:  ldloc.s 11
	IL_00db:  ldc.i4.0 
	IL_00dc:  blt IL_00f7

	IL_00e1:  ldloc.0 
	IL_00e2:  ldloc.s 11
	IL_00e4:  ldarg.1 
	IL_00e5:  mul 
	IL_00e6:  ldloc.s 8
	IL_00e8:  add 
	IL_00e9:  ldelem.u1 
	IL_00ea:  ldarg.s 4
	IL_00ec:  bne.un IL_00f7

	IL_00f1:  ldloc.s 9
	IL_00f3:  ldc.i4.1 
	IL_00f4:  add 
	IL_00f5:  stloc.s 9
	IL_00f7:  ldloc.s 12
	IL_00f9:  ldc.i4.0 
	IL_00fa:  blt IL_0115

	IL_00ff:  ldloc.0 
	IL_0100:  ldloc.s 12
	IL_0102:  ldarg.1 
	IL_0103:  mul 
	IL_0104:  ldloc.s 8
	IL_0106:  add 
	IL_0107:  ldelem.u1 
	IL_0108:  ldarg.s 4
	IL_010a:  bne.un IL_0115

	IL_010f:  ldloc.s 9
	IL_0111:  ldc.i4.1 
	IL_0112:  sub 
	IL_0113:  stloc.s 9
	IL_0115:  ldloc.s 10
	IL_0117:  ldc.i4.0 
	IL_0118:  blt IL_013c

	IL_011d:  ldloc.1 
	IL_011e:  ldloc.s 10
	IL_0120:  ldarg.1 
	IL_0121:  mul 
	IL_0122:  ldloc.s 8
	IL_0124:  add 
	IL_0125:  ldarg.s 4
	IL_0127:  brfalse IL_0136

	IL_012c:  ldloc.s 9
	IL_012e:  ldc.i4.0 
	IL_012f:  cgt 
	IL_0131:  br IL_013b

	IL_0136:  ldloc.s 9
	IL_0138:  ldc.i4.0 
	IL_0139:  ceq 
	IL_013b:  stelem.i1 
	IL_013c:  ldloc.s 10
	IL_013e:  ldc.i4.1 
	IL_013f:  add 
	IL_0140:  stloc.s 10
	IL_0142:  ldloc.s 10
	IL_0144:  ldarg.2 
	IL_0145:  blt IL_00c3

	IL_014a:  ldloc.s 8
	IL_014c:  ldc.i4.1 
	IL_014d:  add 
	IL_014e:  stloc.s 8
	IL_0150:  ldloc.s 8
	IL_0152:  ldarg.1 
	IL_0153:  blt IL_00b7

	IL_0158:  ldloc.1 
	IL_0159:  ret 
    } // end of method Img::Morph

    // method line 30
    .method public static hidebysig 
           default float32 AutoGutter (class SaryoPhoto.Px p, valuetype [System.Drawing]System.Drawing.PointF[] quadPx)  cil managed 
    {
        // Method begins at RVA 0x43ac
	// Code size 350 (0x15e)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Px	V_0,
		float64[]	V_1,
		int32	V_2,
		float64	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8,
		float64	V_9,
		int32	V_10,
		float64	V_11,
		int32	V_12,
		int32	V_13)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  ldc.i4 400
	IL_0007:  ldc.i4 300
	IL_000c:  call class SaryoPhoto.Px class SaryoPhoto.Img::Warp(class SaryoPhoto.Px, valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_0011:  stloc.0 
	IL_0012:  ldc.i4 400
	IL_0017:  newarr [mscorlib]System.Double
	IL_001c:  stloc.1 
	IL_001d:  ldc.i4.0 
	IL_001e:  stloc.2 
	IL_001f:  br IL_0097

	IL_0024:  ldc.r8 0.
	IL_002d:  stloc.3 
	IL_002e:  ldc.i4.s 0x24
	IL_0030:  stloc.s 4
	IL_0032:  br IL_007e

	IL_0037:  ldloc.s 4
	IL_0039:  ldc.i4 400
	IL_003e:  mul 
	IL_003f:  ldloc.2 
	IL_0040:  add 
	IL_0041:  ldc.i4.3 
	IL_0042:  mul 
	IL_0043:  stloc.s 5
	IL_0045:  ldloc.3 
	IL_0046:  ldloc.0 
	IL_0047:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_004c:  ldloc.s 5
	IL_004e:  ldelem.u1 
	IL_004f:  ldc.i4.s 0x1d
	IL_0051:  mul 
	IL_0052:  ldloc.0 
	IL_0053:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0058:  ldloc.s 5
	IL_005a:  ldc.i4.1 
	IL_005b:  add 
	IL_005c:  ldelem.u1 
	IL_005d:  ldc.i4 150
	IL_0062:  mul 
	IL_0063:  add 
	IL_0064:  ldloc.0 
	IL_0065:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_006a:  ldloc.s 5
	IL_006c:  ldc.i4.2 
	IL_006d:  add 
	IL_006e:  ldelem.u1 
	IL_006f:  ldc.i4.s 0x4d
	IL_0071:  mul 
	IL_0072:  add 
	IL_0073:  ldc.i4.8 
	IL_0074:  shr 
	IL_0075:  conv.r8 
	IL_0076:  add 
	IL_0077:  stloc.3 
	IL_0078:  ldloc.s 4
	IL_007a:  ldc.i4.1 
	IL_007b:  add 
	IL_007c:  stloc.s 4
	IL_007e:  ldloc.s 4
	IL_0080:  conv.r8 
	IL_0081:  ldc.r8 264.
	IL_008a:  blt IL_0037

	IL_008f:  ldloc.1 
	IL_0090:  ldloc.2 
	IL_0091:  ldloc.3 
	IL_0092:  stelem.r8 
	IL_0093:  ldloc.2 
	IL_0094:  ldc.i4.1 
	IL_0095:  add 
	IL_0096:  stloc.2 
	IL_0097:  ldloc.2 
	IL_0098:  ldc.i4 400
	IL_009d:  blt IL_0024

	IL_00a2:  ldc.i4 152
	IL_00a7:  stloc.s 6
	IL_00a9:  ldc.i4 248
	IL_00ae:  stloc.s 7
	IL_00b0:  ldc.i4 200
	IL_00b5:  stloc.s 8
	IL_00b7:  ldc.r8 1.7976931348623157e+308
	IL_00c0:  stloc.s 9
	IL_00c2:  ldloc.s 6
	IL_00c4:  stloc.s 10
	IL_00c6:  br IL_0145

	IL_00cb:  ldc.r8 0.
	IL_00d4:  stloc.s 11
	IL_00d6:  ldc.i4.0 
	IL_00d7:  stloc.s 12
	IL_00d9:  ldc.i4.s 0xfffffffd
	IL_00db:  stloc.s 13
	IL_00dd:  br IL_00fa

	IL_00e2:  ldloc.s 11
	IL_00e4:  ldloc.1 
	IL_00e5:  ldloc.s 10
	IL_00e7:  ldloc.s 13
	IL_00e9:  add 
	IL_00ea:  ldelem.r8 
	IL_00eb:  add 
	IL_00ec:  stloc.s 11
	IL_00ee:  ldloc.s 12
	IL_00f0:  ldc.i4.1 
	IL_00f1:  add 
	IL_00f2:  stloc.s 12
	IL_00f4:  ldloc.s 13
	IL_00f6:  ldc.i4.1 
	IL_00f7:  add 
	IL_00f8:  stloc.s 13
	IL_00fa:  ldloc.s 13
	IL_00fc:  ldc.i4.3 
	IL_00fd:  ble IL_00e2

	IL_0102:  ldloc.s 11
	IL_0104:  ldloc.s 12
	IL_0106:  conv.r8 
	IL_0107:  div 
	IL_0108:  stloc.s 11
	IL_010a:  ldloc.s 11
	IL_010c:  ldloc.s 10
	IL_010e:  conv.r8 
	IL_010f:  ldc.r8 200.
	IL_0118:  sub 
	IL_0119:  call float64 class [mscorlib]System.Math::Abs(float64)
	IL_011e:  ldc.r8 0.002
	IL_0127:  mul 
	IL_0128:  ldloc.s 11
	IL_012a:  mul 
	IL_012b:  add 
	IL_012c:  stloc.s 11
	IL_012e:  ldloc.s 11
	IL_0130:  ldloc.s 9
	IL_0132:  bge.un IL_013f

	IL_0137:  ldloc.s 11
	IL_0139:  stloc.s 9
	IL_013b:  ldloc.s 10
	IL_013d:  stloc.s 8
	IL_013f:  ldloc.s 10
	IL_0141:  ldc.i4.1 
	IL_0142:  add 
	IL_0143:  stloc.s 10
	IL_0145:  ldloc.s 10
	IL_0147:  ldloc.s 7
	IL_0149:  ble IL_00cb

	IL_014e:  ldloc.s 8
	IL_0150:  conv.r4 
	IL_0151:  ldc.r4 0.5
	IL_0156:  add 
	IL_0157:  ldc.r4 400.
	IL_015c:  div 
	IL_015d:  ret 
    } // end of method Img::AutoGutter

    // method line 31
    .method public static hidebysig 
           default void Save (class [System.Drawing]System.Drawing.Bitmap b, string path, int32 jpgQuality)  cil managed 
    {
        // Method begins at RVA 0x4518
	// Code size 276 (0x114)
	.maxstack 4
	.locals init (
		string	V_0,
		class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo	V_1,
		class [System.Drawing]System.Drawing.Imaging.EncoderParameters	V_2,
		class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo	V_3,
		class [System.Drawing]System.Drawing.Imaging.EncoderParameters	V_4)
	IL_0000:  ldarg.1 
	IL_0001:  call string class [mscorlib]System.IO.Path::GetExtension(string)
	IL_0006:  callvirt instance string string::ToLowerInvariant()
	IL_000b:  stloc.0 
	IL_000c:  ldloc.0 
	IL_000d:  ldstr ".tif"
	IL_0012:  call bool string::op_Equality(string, string)
	IL_0017:  brtrue IL_002c

	IL_001c:  ldloc.0 
	IL_001d:  ldstr ".tiff"
	IL_0022:  call bool string::op_Equality(string, string)
	IL_0027:  brfalse IL_008f

	IL_002c:  call class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo[] class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo::GetImageEncoders()
	IL_0031:  ldsfld class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> SaryoPhoto.Img::'<>f__am$cache3'
	IL_0036:  brtrue.s IL_0049

	IL_0038:  ldnull 
	IL_0039:  ldftn bool class SaryoPhoto.Img::'<Save>m__3'(class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo)
	IL_003f:  newobj instance void class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo, bool>::'.ctor'(object, native int)
	IL_0044:  stsfld class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> SaryoPhoto.Img::'<>f__am$cache3'
	IL_0049:  ldsfld class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> SaryoPhoto.Img::'<>f__am$cache3'
	IL_004e:  call !!0 class [System.Core]System.Linq.Enumerable::First<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_0053:  stloc.1 
	IL_0054:  ldc.i4.1 
	IL_0055:  newobj instance void class [System.Drawing]System.Drawing.Imaging.EncoderParameters::'.ctor'(int32)
	IL_005a:  stloc.2 
	.try { // 0
	  IL_005b:  ldloc.2 
	  IL_005c:  callvirt instance class [System.Drawing]System.Drawing.Imaging.EncoderParameter[] class [System.Drawing]System.Drawing.Imaging.EncoderParameters::get_Param()
	  IL_0061:  ldc.i4.0 
	  IL_0062:  ldsfld class [System.Drawing]System.Drawing.Imaging.Encoder [System.Drawing]System.Drawing.Imaging.Encoder::Compression
	  IL_0067:  ldc.i4.2 
	  IL_0068:  conv.i8 
	  IL_0069:  newobj instance void class [System.Drawing]System.Drawing.Imaging.EncoderParameter::'.ctor'(class [System.Drawing]System.Drawing.Imaging.Encoder, int64)
	  IL_006e:  stelem.ref 
	  IL_006f:  ldarg.0 
	  IL_0070:  ldarg.1 
	  IL_0071:  ldloc.1 
	  IL_0072:  ldloc.2 
	  IL_0073:  callvirt instance void class [System.Drawing]System.Drawing.Image::Save(string, class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo, class [System.Drawing]System.Drawing.Imaging.EncoderParameters)
	  IL_0078:  leave IL_008a

	} // end .try 0
	finally  { // 0
	  IL_007d:  ldloc.2 
	  IL_007e:  brfalse IL_0089

	  IL_0083:  ldloc.2 
	  IL_0084:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0089:  endfinally 
	} // end handler 0
	IL_008a:  br IL_0113

	IL_008f:  ldloc.0 
	IL_0090:  ldstr ".png"
	IL_0095:  call bool string::op_Equality(string, string)
	IL_009a:  brfalse IL_00b0

	IL_009f:  ldarg.0 
	IL_00a0:  ldarg.1 
	IL_00a1:  call class [System.Drawing]System.Drawing.Imaging.ImageFormat class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Png()
	IL_00a6:  callvirt instance void class [System.Drawing]System.Drawing.Image::Save(string, class [System.Drawing]System.Drawing.Imaging.ImageFormat)
	IL_00ab:  br IL_0113

	IL_00b0:  call class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo[] class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo::GetImageEncoders()
	IL_00b5:  ldsfld class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> SaryoPhoto.Img::'<>f__am$cache4'
	IL_00ba:  brtrue.s IL_00cd

	IL_00bc:  ldnull 
	IL_00bd:  ldftn bool class SaryoPhoto.Img::'<Save>m__4'(class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo)
	IL_00c3:  newobj instance void class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo, bool>::'.ctor'(object, native int)
	IL_00c8:  stsfld class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> SaryoPhoto.Img::'<>f__am$cache4'
	IL_00cd:  ldsfld class [mscorlib]System.Func`2<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo,bool> SaryoPhoto.Img::'<>f__am$cache4'
	IL_00d2:  call !!0 class [System.Core]System.Linq.Enumerable::First<class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,bool>)
	IL_00d7:  stloc.3 
	IL_00d8:  ldc.i4.1 
	IL_00d9:  newobj instance void class [System.Drawing]System.Drawing.Imaging.EncoderParameters::'.ctor'(int32)
	IL_00de:  stloc.s 4
	.try { // 1
	  IL_00e0:  ldloc.s 4
	  IL_00e2:  callvirt instance class [System.Drawing]System.Drawing.Imaging.EncoderParameter[] class [System.Drawing]System.Drawing.Imaging.EncoderParameters::get_Param()
	  IL_00e7:  ldc.i4.0 
	  IL_00e8:  ldsfld class [System.Drawing]System.Drawing.Imaging.Encoder [System.Drawing]System.Drawing.Imaging.Encoder::Quality
	  IL_00ed:  ldarg.2 
	  IL_00ee:  conv.i8 
	  IL_00ef:  newobj instance void class [System.Drawing]System.Drawing.Imaging.EncoderParameter::'.ctor'(class [System.Drawing]System.Drawing.Imaging.Encoder, int64)
	  IL_00f4:  stelem.ref 
	  IL_00f5:  ldarg.0 
	  IL_00f6:  ldarg.1 
	  IL_00f7:  ldloc.3 
	  IL_00f8:  ldloc.s 4
	  IL_00fa:  callvirt instance void class [System.Drawing]System.Drawing.Image::Save(string, class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo, class [System.Drawing]System.Drawing.Imaging.EncoderParameters)
	  IL_00ff:  leave IL_0113

	} // end .try 1
	finally  { // 1
	  IL_0104:  ldloc.s 4
	  IL_0106:  brfalse IL_0112

	  IL_010b:  ldloc.s 4
	  IL_010d:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0112:  endfinally 
	} // end handler 1
	IL_0113:  ret 
    } // end of method Img::Save

    // method line 32
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x4654
	// Code size 60 (0x3c)
	.maxstack 8
	IL_0000:  ldc.i4.6 
	IL_0001:  newarr [mscorlib]System.String
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldstr ".jpg"
	IL_000d:  stelem.ref 
	IL_000e:  dup 
	IL_000f:  ldc.i4.1 
	IL_0010:  ldstr ".jpeg"
	IL_0015:  stelem.ref 
	IL_0016:  dup 
	IL_0017:  ldc.i4.2 
	IL_0018:  ldstr ".png"
	IL_001d:  stelem.ref 
	IL_001e:  dup 
	IL_001f:  ldc.i4.3 
	IL_0020:  ldstr ".tif"
	IL_0025:  stelem.ref 
	IL_0026:  dup 
	IL_0027:  ldc.i4.4 
	IL_0028:  ldstr ".tiff"
	IL_002d:  stelem.ref 
	IL_002e:  dup 
	IL_002f:  ldc.i4.5 
	IL_0030:  ldstr ".bmp"
	IL_0035:  stelem.ref 
	IL_0036:  stsfld string[] SaryoPhoto.Img::Exts
	IL_003b:  ret 
    } // end of method Img::.cctor

    // method line 33
    .method public static hidebysig 
           default float32 '<AutoCorners>m__0' (float32 v)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x4691
	// Code size 2 (0x2)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ret 
    } // end of method Img::<AutoCorners>m__0

    // method line 34
    .method public static hidebysig 
           default float32 '<FitLine>m__1' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x4694
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarga.s 0
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  ret 
    } // end of method Img::<FitLine>m__1

    // method line 35
    .method public static hidebysig 
           default float32 '<FitLine>m__2' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x469d
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarga.s 0
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0007:  ret 
    } // end of method Img::<FitLine>m__2

    // method line 36
    .method public static hidebysig 
           default bool '<Save>m__3' (class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x46a6
	// Code size 22 (0x16)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo::get_FormatID()
	IL_0006:  call class [System.Drawing]System.Drawing.Imaging.ImageFormat class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Tiff()
	IL_000b:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Guid()
	IL_0010:  call bool valuetype [mscorlib]System.Guid::op_Equality(valuetype [mscorlib]System.Guid, valuetype [mscorlib]System.Guid)
	IL_0015:  ret 
    } // end of method Img::<Save>m__3

    // method line 37
    .method public static hidebysig 
           default bool '<Save>m__4' (class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x46bd
	// Code size 22 (0x16)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.ImageCodecInfo::get_FormatID()
	IL_0006:  call class [System.Drawing]System.Drawing.Imaging.ImageFormat class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Jpeg()
	IL_000b:  callvirt instance valuetype [mscorlib]System.Guid class [System.Drawing]System.Drawing.Imaging.ImageFormat::get_Guid()
	IL_0010:  call bool valuetype [mscorlib]System.Guid::op_Equality(valuetype [mscorlib]System.Guid, valuetype [mscorlib]System.Guid)
	IL_0015:  ret 
    } // end of method Img::<Save>m__4

  .class nested public auto ansi beforefieldinit BgGrid
  	extends [mscorlib]System.Object
  {
    .field  public  int32 Bs
    .field  public  int32 Gw
    .field  public  int32 Gh
    .field  public  float32[][] Ch

    // method line 38
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x46d4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method BgGrid::.ctor

    // method line 39
    .method public hidebysig 
           instance default float32 At (int32 ch, int32 x, int32 y)  cil managed 
    {
        // Method begins at RVA 0x46dc
	// Code size 303 (0x12f)
	.maxstack 5
	.locals init (
		float32	V_0,
		float32	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		float32	V_6,
		float32	V_7,
		float32[]	V_8,
		float32	V_9,
		float32	V_10)
	IL_0000:  ldarg.2 
	IL_0001:  conv.r4 
	IL_0002:  ldc.r4 0.5
	IL_0007:  add 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_000e:  conv.r4 
	IL_000f:  div 
	IL_0010:  ldc.r4 0.5
	IL_0015:  sub 
	IL_0016:  stloc.0 
	IL_0017:  ldarg.3 
	IL_0018:  conv.r4 
	IL_0019:  ldc.r4 0.5
	IL_001e:  add 
	IL_001f:  ldarg.0 
	IL_0020:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0025:  conv.r4 
	IL_0026:  div 
	IL_0027:  ldc.r4 0.5
	IL_002c:  sub 
	IL_002d:  stloc.1 
	IL_002e:  ldloc.0 
	IL_002f:  ldc.r4 0.
	IL_0034:  bge.un IL_003f

	IL_0039:  ldc.r4 0.
	IL_003e:  stloc.0 
	IL_003f:  ldloc.1 
	IL_0040:  ldc.r4 0.
	IL_0045:  bge.un IL_0050

	IL_004a:  ldc.r4 0.
	IL_004f:  stloc.1 
	IL_0050:  ldloc.0 
	IL_0051:  ldarg.0 
	IL_0052:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0057:  ldc.i4.1 
	IL_0058:  sub 
	IL_0059:  conv.r4 
	IL_005a:  ble.un IL_0069

	IL_005f:  ldarg.0 
	IL_0060:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0065:  ldc.i4.1 
	IL_0066:  sub 
	IL_0067:  conv.r4 
	IL_0068:  stloc.0 
	IL_0069:  ldloc.1 
	IL_006a:  ldarg.0 
	IL_006b:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_0070:  ldc.i4.1 
	IL_0071:  sub 
	IL_0072:  conv.r4 
	IL_0073:  ble.un IL_0082

	IL_0078:  ldarg.0 
	IL_0079:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_007e:  ldc.i4.1 
	IL_007f:  sub 
	IL_0080:  conv.r4 
	IL_0081:  stloc.1 
	IL_0082:  ldloc.0 
	IL_0083:  conv.i4 
	IL_0084:  stloc.2 
	IL_0085:  ldloc.1 
	IL_0086:  conv.i4 
	IL_0087:  stloc.3 
	IL_0088:  ldarg.0 
	IL_0089:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_008e:  ldc.i4.1 
	IL_008f:  sub 
	IL_0090:  ldloc.2 
	IL_0091:  ldc.i4.1 
	IL_0092:  add 
	IL_0093:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0098:  stloc.s 4
	IL_009a:  ldarg.0 
	IL_009b:  ldfld int32 SaryoPhoto.Img/BgGrid::Gh
	IL_00a0:  ldc.i4.1 
	IL_00a1:  sub 
	IL_00a2:  ldloc.3 
	IL_00a3:  ldc.i4.1 
	IL_00a4:  add 
	IL_00a5:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_00aa:  stloc.s 5
	IL_00ac:  ldloc.0 
	IL_00ad:  ldloc.2 
	IL_00ae:  conv.r4 
	IL_00af:  sub 
	IL_00b0:  stloc.s 6
	IL_00b2:  ldloc.1 
	IL_00b3:  ldloc.3 
	IL_00b4:  conv.r4 
	IL_00b5:  sub 
	IL_00b6:  stloc.s 7
	IL_00b8:  ldarg.0 
	IL_00b9:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_00be:  ldarg.1 
	IL_00bf:  ldelem.ref 
	IL_00c0:  stloc.s 8
	IL_00c2:  ldloc.s 8
	IL_00c4:  ldloc.3 
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_00cb:  mul 
	IL_00cc:  ldloc.2 
	IL_00cd:  add 
	IL_00ce:  ldelem.r4 
	IL_00cf:  ldloc.s 8
	IL_00d1:  ldloc.3 
	IL_00d2:  ldarg.0 
	IL_00d3:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_00d8:  mul 
	IL_00d9:  ldloc.s 4
	IL_00db:  add 
	IL_00dc:  ldelem.r4 
	IL_00dd:  ldloc.s 8
	IL_00df:  ldloc.3 
	IL_00e0:  ldarg.0 
	IL_00e1:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_00e6:  mul 
	IL_00e7:  ldloc.2 
	IL_00e8:  add 
	IL_00e9:  ldelem.r4 
	IL_00ea:  sub 
	IL_00eb:  ldloc.s 6
	IL_00ed:  mul 
	IL_00ee:  add 
	IL_00ef:  stloc.s 9
	IL_00f1:  ldloc.s 8
	IL_00f3:  ldloc.s 5
	IL_00f5:  ldarg.0 
	IL_00f6:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_00fb:  mul 
	IL_00fc:  ldloc.2 
	IL_00fd:  add 
	IL_00fe:  ldelem.r4 
	IL_00ff:  ldloc.s 8
	IL_0101:  ldloc.s 5
	IL_0103:  ldarg.0 
	IL_0104:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0109:  mul 
	IL_010a:  ldloc.s 4
	IL_010c:  add 
	IL_010d:  ldelem.r4 
	IL_010e:  ldloc.s 8
	IL_0110:  ldloc.s 5
	IL_0112:  ldarg.0 
	IL_0113:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0118:  mul 
	IL_0119:  ldloc.2 
	IL_011a:  add 
	IL_011b:  ldelem.r4 
	IL_011c:  sub 
	IL_011d:  ldloc.s 6
	IL_011f:  mul 
	IL_0120:  add 
	IL_0121:  stloc.s 10
	IL_0123:  ldloc.s 9
	IL_0125:  ldloc.s 10
	IL_0127:  ldloc.s 9
	IL_0129:  sub 
	IL_012a:  ldloc.s 7
	IL_012c:  mul 
	IL_012d:  add 
	IL_012e:  ret 
    } // end of method BgGrid::At

  } // end of class BgGrid

  .class nested public auto ansi sealed beforefieldinit '<Warp>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 ow
    .field  public  float64[] H
    .field  public  int32 sw
    .field  public  int32 sh
    .field  public  unsigned int8[] O
    .field  public  unsigned int8[] S

    // method line 258
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x4817
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Warp>c__AnonStorey0::.ctor

    // method line 259
    .method public hidebysig 
           instance default void '<>m__0' (int32 y)  cil managed 
    {
        // Method begins at RVA 0x4820
	// Code size 694 (0x2b6)
	.maxstack 8
	.locals init (
		float64	V_0,
		int32	V_1,
		int32	V_2,
		float64	V_3,
		float64	V_4,
		float64	V_5,
		float64	V_6,
		unsigned int8	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		float64	V_12,
		float64	V_13,
		int32	V_14,
		int32	V_15,
		int32	V_16,
		int32	V_17,
		int32	V_18,
		float64	V_19,
		float64	V_20)
	IL_0000:  ldarg.1 
	IL_0001:  conv.r8 
	IL_0002:  ldc.r8 0.5
	IL_000b:  add 
	IL_000c:  stloc.0 
	IL_000d:  ldarg.1 
	IL_000e:  ldarg.0 
	IL_000f:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::ow
	IL_0014:  mul 
	IL_0015:  ldc.i4.3 
	IL_0016:  mul 
	IL_0017:  stloc.1 
	IL_0018:  ldc.i4.0 
	IL_0019:  stloc.2 
	IL_001a:  br IL_02a9

	IL_001f:  ldloc.2 
	IL_0020:  conv.r8 
	IL_0021:  ldc.r8 0.5
	IL_002a:  add 
	IL_002b:  stloc.3 
	IL_002c:  ldarg.0 
	IL_002d:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0032:  ldc.i4.6 
	IL_0033:  ldelem.r8 
	IL_0034:  ldloc.3 
	IL_0035:  mul 
	IL_0036:  ldarg.0 
	IL_0037:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_003c:  ldc.i4.7 
	IL_003d:  ldelem.r8 
	IL_003e:  ldloc.0 
	IL_003f:  mul 
	IL_0040:  add 
	IL_0041:  ldarg.0 
	IL_0042:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0047:  ldc.i4.8 
	IL_0048:  ldelem.r8 
	IL_0049:  add 
	IL_004a:  stloc.s 4
	IL_004c:  ldarg.0 
	IL_004d:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0052:  ldc.i4.0 
	IL_0053:  ldelem.r8 
	IL_0054:  ldloc.3 
	IL_0055:  mul 
	IL_0056:  ldarg.0 
	IL_0057:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_005c:  ldc.i4.1 
	IL_005d:  ldelem.r8 
	IL_005e:  ldloc.0 
	IL_005f:  mul 
	IL_0060:  add 
	IL_0061:  ldarg.0 
	IL_0062:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0067:  ldc.i4.2 
	IL_0068:  ldelem.r8 
	IL_0069:  add 
	IL_006a:  ldloc.s 4
	IL_006c:  div 
	IL_006d:  ldc.r8 0.5
	IL_0076:  sub 
	IL_0077:  stloc.s 5
	IL_0079:  ldarg.0 
	IL_007a:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_007f:  ldc.i4.3 
	IL_0080:  ldelem.r8 
	IL_0081:  ldloc.3 
	IL_0082:  mul 
	IL_0083:  ldarg.0 
	IL_0084:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0089:  ldc.i4.4 
	IL_008a:  ldelem.r8 
	IL_008b:  ldloc.0 
	IL_008c:  mul 
	IL_008d:  add 
	IL_008e:  ldarg.0 
	IL_008f:  ldfld float64[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::H
	IL_0094:  ldc.i4.5 
	IL_0095:  ldelem.r8 
	IL_0096:  add 
	IL_0097:  ldloc.s 4
	IL_0099:  div 
	IL_009a:  ldc.r8 0.5
	IL_00a3:  sub 
	IL_00a4:  stloc.s 6
	IL_00a6:  ldloc.s 5
	IL_00a8:  ldc.r8 -1.
	IL_00b1:  blt IL_00e2

	IL_00b6:  ldloc.s 6
	IL_00b8:  ldc.r8 -1.
	IL_00c1:  blt IL_00e2

	IL_00c6:  ldloc.s 5
	IL_00c8:  ldarg.0 
	IL_00c9:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_00ce:  conv.r8 
	IL_00cf:  bgt IL_00e2

	IL_00d4:  ldloc.s 6
	IL_00d6:  ldarg.0 
	IL_00d7:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sh
	IL_00dc:  conv.r8 
	IL_00dd:  ble.un IL_0112

	IL_00e2:  ldarg.0 
	IL_00e3:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::O
	IL_00e8:  ldloc.1 
	IL_00e9:  ldarg.0 
	IL_00ea:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::O
	IL_00ef:  ldloc.1 
	IL_00f0:  ldc.i4.1 
	IL_00f1:  add 
	IL_00f2:  ldarg.0 
	IL_00f3:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::O
	IL_00f8:  ldloc.1 
	IL_00f9:  ldc.i4.2 
	IL_00fa:  add 
	IL_00fb:  ldc.i4 255
	IL_0100:  dup 
	IL_0101:  stloc.s 7
	IL_0103:  stelem.i1 
	IL_0104:  ldloc.s 7
	IL_0106:  dup 
	IL_0107:  stloc.s 7
	IL_0109:  stelem.i1 
	IL_010a:  ldloc.s 7
	IL_010c:  stelem.i1 
	IL_010d:  br IL_02a1

	IL_0112:  ldloc.s 5
	IL_0114:  ldc.r8 0.
	IL_011d:  bge.un IL_012d

	IL_0122:  ldc.r8 0.
	IL_012b:  stloc.s 5
	IL_012d:  ldloc.s 6
	IL_012f:  ldc.r8 0.
	IL_0138:  bge.un IL_0148

	IL_013d:  ldc.r8 0.
	IL_0146:  stloc.s 6
	IL_0148:  ldloc.s 5
	IL_014a:  ldarg.0 
	IL_014b:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_0150:  ldc.i4.1 
	IL_0151:  sub 
	IL_0152:  conv.r8 
	IL_0153:  ble.un IL_0163

	IL_0158:  ldarg.0 
	IL_0159:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_015e:  ldc.i4.1 
	IL_015f:  sub 
	IL_0160:  conv.r8 
	IL_0161:  stloc.s 5
	IL_0163:  ldloc.s 6
	IL_0165:  ldarg.0 
	IL_0166:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sh
	IL_016b:  ldc.i4.1 
	IL_016c:  sub 
	IL_016d:  conv.r8 
	IL_016e:  ble.un IL_017e

	IL_0173:  ldarg.0 
	IL_0174:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sh
	IL_0179:  ldc.i4.1 
	IL_017a:  sub 
	IL_017b:  conv.r8 
	IL_017c:  stloc.s 6
	IL_017e:  ldloc.s 5
	IL_0180:  conv.i4 
	IL_0181:  stloc.s 8
	IL_0183:  ldloc.s 6
	IL_0185:  conv.i4 
	IL_0186:  stloc.s 9
	IL_0188:  ldloc.s 8
	IL_018a:  ldc.i4.1 
	IL_018b:  add 
	IL_018c:  ldarg.0 
	IL_018d:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_0192:  bge IL_01a0

	IL_0197:  ldloc.s 8
	IL_0199:  ldc.i4.1 
	IL_019a:  add 
	IL_019b:  br IL_01a2

	IL_01a0:  ldloc.s 8
	IL_01a2:  stloc.s 10
	IL_01a4:  ldloc.s 9
	IL_01a6:  ldc.i4.1 
	IL_01a7:  add 
	IL_01a8:  ldarg.0 
	IL_01a9:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sh
	IL_01ae:  bge IL_01bc

	IL_01b3:  ldloc.s 9
	IL_01b5:  ldc.i4.1 
	IL_01b6:  add 
	IL_01b7:  br IL_01be

	IL_01bc:  ldloc.s 9
	IL_01be:  stloc.s 11
	IL_01c0:  ldloc.s 5
	IL_01c2:  ldloc.s 8
	IL_01c4:  conv.r8 
	IL_01c5:  sub 
	IL_01c6:  stloc.s 12
	IL_01c8:  ldloc.s 6
	IL_01ca:  ldloc.s 9
	IL_01cc:  conv.r8 
	IL_01cd:  sub 
	IL_01ce:  stloc.s 13
	IL_01d0:  ldloc.s 9
	IL_01d2:  ldarg.0 
	IL_01d3:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_01d8:  mul 
	IL_01d9:  ldloc.s 8
	IL_01db:  add 
	IL_01dc:  ldc.i4.3 
	IL_01dd:  mul 
	IL_01de:  stloc.s 14
	IL_01e0:  ldloc.s 9
	IL_01e2:  ldarg.0 
	IL_01e3:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_01e8:  mul 
	IL_01e9:  ldloc.s 10
	IL_01eb:  add 
	IL_01ec:  ldc.i4.3 
	IL_01ed:  mul 
	IL_01ee:  stloc.s 15
	IL_01f0:  ldloc.s 11
	IL_01f2:  ldarg.0 
	IL_01f3:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_01f8:  mul 
	IL_01f9:  ldloc.s 8
	IL_01fb:  add 
	IL_01fc:  ldc.i4.3 
	IL_01fd:  mul 
	IL_01fe:  stloc.s 16
	IL_0200:  ldloc.s 11
	IL_0202:  ldarg.0 
	IL_0203:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::sw
	IL_0208:  mul 
	IL_0209:  ldloc.s 10
	IL_020b:  add 
	IL_020c:  ldc.i4.3 
	IL_020d:  mul 
	IL_020e:  stloc.s 17
	IL_0210:  ldc.i4.0 
	IL_0211:  stloc.s 18
	IL_0213:  br IL_0299

	IL_0218:  ldarg.0 
	IL_0219:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_021e:  ldloc.s 14
	IL_0220:  ldloc.s 18
	IL_0222:  add 
	IL_0223:  ldelem.u1 
	IL_0224:  conv.r8 
	IL_0225:  ldarg.0 
	IL_0226:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_022b:  ldloc.s 15
	IL_022d:  ldloc.s 18
	IL_022f:  add 
	IL_0230:  ldelem.u1 
	IL_0231:  ldarg.0 
	IL_0232:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_0237:  ldloc.s 14
	IL_0239:  ldloc.s 18
	IL_023b:  add 
	IL_023c:  ldelem.u1 
	IL_023d:  sub 
	IL_023e:  conv.r8 
	IL_023f:  ldloc.s 12
	IL_0241:  mul 
	IL_0242:  add 
	IL_0243:  stloc.s 19
	IL_0245:  ldarg.0 
	IL_0246:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_024b:  ldloc.s 16
	IL_024d:  ldloc.s 18
	IL_024f:  add 
	IL_0250:  ldelem.u1 
	IL_0251:  conv.r8 
	IL_0252:  ldarg.0 
	IL_0253:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_0258:  ldloc.s 17
	IL_025a:  ldloc.s 18
	IL_025c:  add 
	IL_025d:  ldelem.u1 
	IL_025e:  ldarg.0 
	IL_025f:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::S
	IL_0264:  ldloc.s 16
	IL_0266:  ldloc.s 18
	IL_0268:  add 
	IL_0269:  ldelem.u1 
	IL_026a:  sub 
	IL_026b:  conv.r8 
	IL_026c:  ldloc.s 12
	IL_026e:  mul 
	IL_026f:  add 
	IL_0270:  stloc.s 20
	IL_0272:  ldarg.0 
	IL_0273:  ldfld unsigned int8[] SaryoPhoto.Img/'<Warp>c__AnonStorey0'::O
	IL_0278:  ldloc.1 
	IL_0279:  ldloc.s 18
	IL_027b:  add 
	IL_027c:  ldloc.s 19
	IL_027e:  ldloc.s 20
	IL_0280:  ldloc.s 19
	IL_0282:  sub 
	IL_0283:  ldloc.s 13
	IL_0285:  mul 
	IL_0286:  add 
	IL_0287:  ldc.r8 0.5
	IL_0290:  add 
	IL_0291:  conv.u1 
	IL_0292:  stelem.i1 
	IL_0293:  ldloc.s 18
	IL_0295:  ldc.i4.1 
	IL_0296:  add 
	IL_0297:  stloc.s 18
	IL_0299:  ldloc.s 18
	IL_029b:  ldc.i4.3 
	IL_029c:  blt IL_0218

	IL_02a1:  ldloc.2 
	IL_02a2:  ldc.i4.1 
	IL_02a3:  add 
	IL_02a4:  stloc.2 
	IL_02a5:  ldloc.1 
	IL_02a6:  ldc.i4.3 
	IL_02a7:  add 
	IL_02a8:  stloc.1 
	IL_02a9:  ldloc.2 
	IL_02aa:  ldarg.0 
	IL_02ab:  ldfld int32 SaryoPhoto.Img/'<Warp>c__AnonStorey0'::ow
	IL_02b0:  blt IL_001f

	IL_02b5:  ret 
    } // end of method <Warp>c__AnonStorey0::<>m__0

  } // end of class <Warp>c__AnonStorey0

  .class nested public auto ansi sealed beforefieldinit '<Background>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class SaryoPhoto.Img/BgGrid g
    .field  public  class SaryoPhoto.Px p
    .field  public  int32 step

    // method line 260
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x4ae2
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Background>c__AnonStorey1::.ctor

    // method line 261
    .method public hidebysig 
           instance default void '<>m__0' (int32 gy)  cil managed 
    {
        // Method begins at RVA 0x4aec
	// Code size 695 (0x2b7)
	.maxstack 5
	.locals init (
		int32[]	V_0,
		float64[]	V_1,
		int32	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		int32	V_6,
		int32	V_7,
		int32	V_8,
		int32	V_9,
		int32	V_10,
		int32	V_11,
		float64	V_12,
		float64	V_13,
		float64	V_14,
		float64	V_15,
		int32	V_16,
		int32	V_17)
	IL_0000:  ldc.i4 256
	IL_0005:  newarr [mscorlib]System.Int32
	IL_000a:  stloc.0 
	IL_000b:  ldc.i4 768
	IL_0010:  newarr [mscorlib]System.Double
	IL_0015:  stloc.1 
	IL_0016:  ldc.i4.0 
	IL_0017:  stloc.2 
	IL_0018:  br IL_02a5

	IL_001d:  ldloc.0 
	IL_001e:  ldc.i4.0 
	IL_001f:  ldc.i4 256
	IL_0024:  call void class [mscorlib]System.Array::Clear(class [mscorlib]System.Array, int32, int32)
	IL_0029:  ldloc.1 
	IL_002a:  ldc.i4.0 
	IL_002b:  ldloc.1 
	IL_002c:  ldlen 
	IL_002d:  conv.i4 
	IL_002e:  call void class [mscorlib]System.Array::Clear(class [mscorlib]System.Array, int32, int32)
	IL_0033:  ldc.i4.0 
	IL_0034:  stloc.3 
	IL_0035:  ldarg.0 
	IL_0036:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_003b:  ldfld int32 SaryoPhoto.Px::H
	IL_0040:  ldarg.1 
	IL_0041:  ldc.i4.1 
	IL_0042:  add 
	IL_0043:  ldarg.0 
	IL_0044:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0049:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_004e:  mul 
	IL_004f:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0054:  stloc.s 4
	IL_0056:  ldarg.0 
	IL_0057:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_005c:  ldfld int32 SaryoPhoto.Px::W
	IL_0061:  ldloc.2 
	IL_0062:  ldc.i4.1 
	IL_0063:  add 
	IL_0064:  ldarg.0 
	IL_0065:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_006a:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_006f:  mul 
	IL_0070:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0075:  stloc.s 5
	IL_0077:  ldarg.1 
	IL_0078:  ldarg.0 
	IL_0079:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_007e:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0083:  mul 
	IL_0084:  stloc.s 6
	IL_0086:  br IL_0183

	IL_008b:  ldloc.2 
	IL_008c:  ldarg.0 
	IL_008d:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0092:  ldfld int32 SaryoPhoto.Img/BgGrid::Bs
	IL_0097:  mul 
	IL_0098:  stloc.s 7
	IL_009a:  br IL_016f

	IL_009f:  ldloc.s 6
	IL_00a1:  ldarg.0 
	IL_00a2:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_00a7:  ldfld int32 SaryoPhoto.Px::W
	IL_00ac:  mul 
	IL_00ad:  ldloc.s 7
	IL_00af:  add 
	IL_00b0:  ldc.i4.3 
	IL_00b1:  mul 
	IL_00b2:  stloc.s 8
	IL_00b4:  ldarg.0 
	IL_00b5:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_00ba:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00bf:  ldloc.s 8
	IL_00c1:  ldelem.u1 
	IL_00c2:  ldc.i4.s 0x1d
	IL_00c4:  mul 
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_00cb:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00d0:  ldloc.s 8
	IL_00d2:  ldc.i4.1 
	IL_00d3:  add 
	IL_00d4:  ldelem.u1 
	IL_00d5:  ldc.i4 150
	IL_00da:  mul 
	IL_00db:  add 
	IL_00dc:  ldarg.0 
	IL_00dd:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_00e2:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00e7:  ldloc.s 8
	IL_00e9:  ldc.i4.2 
	IL_00ea:  add 
	IL_00eb:  ldelem.u1 
	IL_00ec:  ldc.i4.s 0x4d
	IL_00ee:  mul 
	IL_00ef:  add 
	IL_00f0:  ldc.i4.8 
	IL_00f1:  shr 
	IL_00f2:  stloc.s 9
	IL_00f4:  ldloc.0 
	IL_00f5:  ldloc.s 9
	IL_00f7:  ldelema [mscorlib]System.Int32
	IL_00fc:  dup 
	IL_00fd:  ldind.i4 
	IL_00fe:  ldc.i4.1 
	IL_00ff:  add 
	IL_0100:  stind.i4 
	IL_0101:  ldloc.1 
	IL_0102:  ldloc.s 9
	IL_0104:  ldc.i4.3 
	IL_0105:  mul 
	IL_0106:  ldelema [mscorlib]System.Double
	IL_010b:  dup 
	IL_010c:  ldind.r8 
	IL_010d:  ldarg.0 
	IL_010e:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0113:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0118:  ldloc.s 8
	IL_011a:  ldelem.u1 
	IL_011b:  conv.r8 
	IL_011c:  add 
	IL_011d:  stind.r8 
	IL_011e:  ldloc.1 
	IL_011f:  ldloc.s 9
	IL_0121:  ldc.i4.3 
	IL_0122:  mul 
	IL_0123:  ldc.i4.1 
	IL_0124:  add 
	IL_0125:  ldelema [mscorlib]System.Double
	IL_012a:  dup 
	IL_012b:  ldind.r8 
	IL_012c:  ldarg.0 
	IL_012d:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0132:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0137:  ldloc.s 8
	IL_0139:  ldc.i4.1 
	IL_013a:  add 
	IL_013b:  ldelem.u1 
	IL_013c:  conv.r8 
	IL_013d:  add 
	IL_013e:  stind.r8 
	IL_013f:  ldloc.1 
	IL_0140:  ldloc.s 9
	IL_0142:  ldc.i4.3 
	IL_0143:  mul 
	IL_0144:  ldc.i4.2 
	IL_0145:  add 
	IL_0146:  ldelema [mscorlib]System.Double
	IL_014b:  dup 
	IL_014c:  ldind.r8 
	IL_014d:  ldarg.0 
	IL_014e:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<Background>c__AnonStorey1'::p
	IL_0153:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0158:  ldloc.s 8
	IL_015a:  ldc.i4.2 
	IL_015b:  add 
	IL_015c:  ldelem.u1 
	IL_015d:  conv.r8 
	IL_015e:  add 
	IL_015f:  stind.r8 
	IL_0160:  ldloc.3 
	IL_0161:  ldc.i4.1 
	IL_0162:  add 
	IL_0163:  stloc.3 
	IL_0164:  ldloc.s 7
	IL_0166:  ldarg.0 
	IL_0167:  ldfld int32 SaryoPhoto.Img/'<Background>c__AnonStorey1'::step
	IL_016c:  add 
	IL_016d:  stloc.s 7
	IL_016f:  ldloc.s 7
	IL_0171:  ldloc.s 5
	IL_0173:  blt IL_009f

	IL_0178:  ldloc.s 6
	IL_017a:  ldarg.0 
	IL_017b:  ldfld int32 SaryoPhoto.Img/'<Background>c__AnonStorey1'::step
	IL_0180:  add 
	IL_0181:  stloc.s 6
	IL_0183:  ldloc.s 6
	IL_0185:  ldloc.s 4
	IL_0187:  blt IL_008b

	IL_018c:  ldc.i4.1 
	IL_018d:  ldloc.3 
	IL_018e:  ldc.i4.s 0x0a
	IL_0190:  div 
	IL_0191:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_0196:  stloc.s 10
	IL_0198:  ldc.i4.0 
	IL_0199:  stloc.s 11
	IL_019b:  ldc.r8 0.
	IL_01a4:  stloc.s 12
	IL_01a6:  ldc.r8 0.
	IL_01af:  stloc.s 13
	IL_01b1:  ldc.r8 0.
	IL_01ba:  stloc.s 14
	IL_01bc:  ldc.r8 0.
	IL_01c5:  stloc.s 15
	IL_01c7:  ldc.i4 255
	IL_01cc:  stloc.s 16
	IL_01ce:  br IL_0223

	IL_01d3:  ldloc.0 
	IL_01d4:  ldloc.s 16
	IL_01d6:  ldelem.i4 
	IL_01d7:  brtrue IL_01e1

	IL_01dc:  br IL_021d

	IL_01e1:  ldloc.s 11
	IL_01e3:  ldloc.0 
	IL_01e4:  ldloc.s 16
	IL_01e6:  ldelem.i4 
	IL_01e7:  add 
	IL_01e8:  stloc.s 11
	IL_01ea:  ldloc.s 12
	IL_01ec:  ldloc.1 
	IL_01ed:  ldloc.s 16
	IL_01ef:  ldc.i4.3 
	IL_01f0:  mul 
	IL_01f1:  ldelem.r8 
	IL_01f2:  add 
	IL_01f3:  stloc.s 12
	IL_01f5:  ldloc.s 13
	IL_01f7:  ldloc.1 
	IL_01f8:  ldloc.s 16
	IL_01fa:  ldc.i4.3 
	IL_01fb:  mul 
	IL_01fc:  ldc.i4.1 
	IL_01fd:  add 
	IL_01fe:  ldelem.r8 
	IL_01ff:  add 
	IL_0200:  stloc.s 13
	IL_0202:  ldloc.s 14
	IL_0204:  ldloc.1 
	IL_0205:  ldloc.s 16
	IL_0207:  ldc.i4.3 
	IL_0208:  mul 
	IL_0209:  ldc.i4.2 
	IL_020a:  add 
	IL_020b:  ldelem.r8 
	IL_020c:  add 
	IL_020d:  stloc.s 14
	IL_020f:  ldloc.s 15
	IL_0211:  ldloc.s 16
	IL_0213:  conv.r8 
	IL_0214:  ldloc.0 
	IL_0215:  ldloc.s 16
	IL_0217:  ldelem.i4 
	IL_0218:  conv.r8 
	IL_0219:  mul 
	IL_021a:  add 
	IL_021b:  stloc.s 15
	IL_021d:  ldloc.s 16
	IL_021f:  ldc.i4.1 
	IL_0220:  sub 
	IL_0221:  stloc.s 16
	IL_0223:  ldloc.s 16
	IL_0225:  ldc.i4.0 
	IL_0226:  blt IL_0234

	IL_022b:  ldloc.s 11
	IL_022d:  ldloc.s 10
	IL_022f:  blt IL_01d3

	IL_0234:  ldarg.1 
	IL_0235:  ldarg.0 
	IL_0236:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_023b:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_0240:  mul 
	IL_0241:  ldloc.2 
	IL_0242:  add 
	IL_0243:  stloc.s 17
	IL_0245:  ldarg.0 
	IL_0246:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_024b:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_0250:  ldc.i4.0 
	IL_0251:  ldelem.ref 
	IL_0252:  ldloc.s 17
	IL_0254:  ldloc.s 12
	IL_0256:  ldloc.s 11
	IL_0258:  conv.r8 
	IL_0259:  div 
	IL_025a:  conv.r4 
	IL_025b:  stelem.r4 
	IL_025c:  ldarg.0 
	IL_025d:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0262:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_0267:  ldc.i4.1 
	IL_0268:  ldelem.ref 
	IL_0269:  ldloc.s 17
	IL_026b:  ldloc.s 13
	IL_026d:  ldloc.s 11
	IL_026f:  conv.r8 
	IL_0270:  div 
	IL_0271:  conv.r4 
	IL_0272:  stelem.r4 
	IL_0273:  ldarg.0 
	IL_0274:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0279:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_027e:  ldc.i4.2 
	IL_027f:  ldelem.ref 
	IL_0280:  ldloc.s 17
	IL_0282:  ldloc.s 14
	IL_0284:  ldloc.s 11
	IL_0286:  conv.r8 
	IL_0287:  div 
	IL_0288:  conv.r4 
	IL_0289:  stelem.r4 
	IL_028a:  ldarg.0 
	IL_028b:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_0290:  ldfld float32[][] SaryoPhoto.Img/BgGrid::Ch
	IL_0295:  ldc.i4.3 
	IL_0296:  ldelem.ref 
	IL_0297:  ldloc.s 17
	IL_0299:  ldloc.s 15
	IL_029b:  ldloc.s 11
	IL_029d:  conv.r8 
	IL_029e:  div 
	IL_029f:  conv.r4 
	IL_02a0:  stelem.r4 
	IL_02a1:  ldloc.2 
	IL_02a2:  ldc.i4.1 
	IL_02a3:  add 
	IL_02a4:  stloc.2 
	IL_02a5:  ldloc.2 
	IL_02a6:  ldarg.0 
	IL_02a7:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<Background>c__AnonStorey1'::g
	IL_02ac:  ldfld int32 SaryoPhoto.Img/BgGrid::Gw
	IL_02b1:  blt IL_001d

	IL_02b6:  ret 
    } // end of method <Background>c__AnonStorey1::<>m__0

  } // end of class <Background>c__AnonStorey1

  .class nested public auto ansi sealed beforefieldinit '<EnhanceColor>c__AnonStorey2'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class SaryoPhoto.Px p
    .field  public  bool whiten
    .field  public  bool even
    .field  public  class SaryoPhoto.Img/BgGrid bg
    .field  public  float32 gB
    .field  public  float32 gG
    .field  public  float32 gR
    .field  public  float32 gY
    .field  public  class SaryoPhoto.Px o

    // method line 262
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x4daf
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <EnhanceColor>c__AnonStorey2::.ctor

    // method line 263
    .method public hidebysig 
           instance default void '<>m__0' (int32 y)  cil managed 
    {
        // Method begins at RVA 0x4db8
	// Code size 489 (0x1e9)
	.maxstack 5
	.locals init (
		int32	V_0,
		int32	V_1,
		float32	V_2,
		float32	V_3,
		float32	V_4,
		float32	V_5,
		float32	V_6,
		float32	V_7,
		float32	V_8,
		float32	V_9)
	IL_0000:  ldarg.1 
	IL_0001:  ldarg.0 
	IL_0002:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_0007:  ldfld int32 SaryoPhoto.Px::W
	IL_000c:  mul 
	IL_000d:  ldc.i4.3 
	IL_000e:  mul 
	IL_000f:  stloc.0 
	IL_0010:  ldc.i4.0 
	IL_0011:  stloc.1 
	IL_0012:  br IL_01d7

	IL_0017:  ldarg.0 
	IL_0018:  ldfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::whiten
	IL_001d:  brfalse IL_00d3

	IL_0022:  ldarg.0 
	IL_0023:  ldfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::even
	IL_0028:  brfalse IL_0040

	IL_002d:  ldarg.0 
	IL_002e:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_0033:  ldc.i4.0 
	IL_0034:  ldloc.1 
	IL_0035:  ldarg.1 
	IL_0036:  callvirt instance float32 class SaryoPhoto.Img/BgGrid::At(int32, int32, int32)
	IL_003b:  br IL_0046

	IL_0040:  ldarg.0 
	IL_0041:  ldfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gB
	IL_0046:  stloc.s 5
	IL_0048:  ldarg.0 
	IL_0049:  ldfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::even
	IL_004e:  brfalse IL_0066

	IL_0053:  ldarg.0 
	IL_0054:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_0059:  ldc.i4.1 
	IL_005a:  ldloc.1 
	IL_005b:  ldarg.1 
	IL_005c:  callvirt instance float32 class SaryoPhoto.Img/BgGrid::At(int32, int32, int32)
	IL_0061:  br IL_006c

	IL_0066:  ldarg.0 
	IL_0067:  ldfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gG
	IL_006c:  stloc.s 6
	IL_006e:  ldarg.0 
	IL_006f:  ldfld bool SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::even
	IL_0074:  brfalse IL_008c

	IL_0079:  ldarg.0 
	IL_007a:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_007f:  ldc.i4.2 
	IL_0080:  ldloc.1 
	IL_0081:  ldarg.1 
	IL_0082:  callvirt instance float32 class SaryoPhoto.Img/BgGrid::At(int32, int32, int32)
	IL_0087:  br IL_0092

	IL_008c:  ldarg.0 
	IL_008d:  ldfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gR
	IL_0092:  stloc.s 7
	IL_0094:  ldc.r4 238.
	IL_0099:  ldc.r4 20.
	IL_009e:  ldloc.s 5
	IL_00a0:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_00a5:  div 
	IL_00a6:  stloc.2 
	IL_00a7:  ldc.r4 238.
	IL_00ac:  ldc.r4 20.
	IL_00b1:  ldloc.s 6
	IL_00b3:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_00b8:  div 
	IL_00b9:  stloc.3 
	IL_00ba:  ldc.r4 238.
	IL_00bf:  ldc.r4 20.
	IL_00c4:  ldloc.s 7
	IL_00c6:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_00cb:  div 
	IL_00cc:  stloc.s 4
	IL_00ce:  br IL_012b

	IL_00d3:  ldarg.0 
	IL_00d4:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::bg
	IL_00d9:  ldc.i4.3 
	IL_00da:  ldloc.1 
	IL_00db:  ldarg.1 
	IL_00dc:  callvirt instance float32 class SaryoPhoto.Img/BgGrid::At(int32, int32, int32)
	IL_00e1:  stloc.s 8
	IL_00e3:  ldarg.0 
	IL_00e4:  ldfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gY
	IL_00e9:  ldc.r4 200.
	IL_00ee:  bge.un IL_010e

	IL_00f3:  ldc.r4 238.
	IL_00f8:  ldarg.0 
	IL_00f9:  ldfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gY
	IL_00fe:  ldc.r4 1.1200000047683716
	IL_0103:  mul 
	IL_0104:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0109:  br IL_0114

	IL_010e:  ldarg.0 
	IL_010f:  ldfld float32 SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::gY
	IL_0114:  ldc.r4 20.
	IL_0119:  ldloc.s 8
	IL_011b:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_0120:  div 
	IL_0121:  stloc.s 9
	IL_0123:  ldloc.s 9
	IL_0125:  dup 
	IL_0126:  stloc.s 4
	IL_0128:  dup 
	IL_0129:  stloc.3 
	IL_012a:  stloc.2 
	IL_012b:  ldloc.2 
	IL_012c:  ldc.r4 0.60000002384185791
	IL_0131:  ldc.r4 3.
	IL_0136:  call float32 class SaryoPhoto.Img::Clamp(float32, float32, float32)
	IL_013b:  stloc.2 
	IL_013c:  ldloc.3 
	IL_013d:  ldc.r4 0.60000002384185791
	IL_0142:  ldc.r4 3.
	IL_0147:  call float32 class SaryoPhoto.Img::Clamp(float32, float32, float32)
	IL_014c:  stloc.3 
	IL_014d:  ldloc.s 4
	IL_014f:  ldc.r4 0.60000002384185791
	IL_0154:  ldc.r4 3.
	IL_0159:  call float32 class SaryoPhoto.Img::Clamp(float32, float32, float32)
	IL_015e:  stloc.s 4
	IL_0160:  ldarg.0 
	IL_0161:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_0166:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_016b:  ldloc.0 
	IL_016c:  ldarg.0 
	IL_016d:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_0172:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0177:  ldloc.0 
	IL_0178:  ldelem.u1 
	IL_0179:  conv.r4 
	IL_017a:  ldloc.2 
	IL_017b:  mul 
	IL_017c:  call unsigned int8 class SaryoPhoto.Img::B(float32)
	IL_0181:  stelem.i1 
	IL_0182:  ldarg.0 
	IL_0183:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_0188:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_018d:  ldloc.0 
	IL_018e:  ldc.i4.1 
	IL_018f:  add 
	IL_0190:  ldarg.0 
	IL_0191:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_0196:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_019b:  ldloc.0 
	IL_019c:  ldc.i4.1 
	IL_019d:  add 
	IL_019e:  ldelem.u1 
	IL_019f:  conv.r4 
	IL_01a0:  ldloc.3 
	IL_01a1:  mul 
	IL_01a2:  call unsigned int8 class SaryoPhoto.Img::B(float32)
	IL_01a7:  stelem.i1 
	IL_01a8:  ldarg.0 
	IL_01a9:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::o
	IL_01ae:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_01b3:  ldloc.0 
	IL_01b4:  ldc.i4.2 
	IL_01b5:  add 
	IL_01b6:  ldarg.0 
	IL_01b7:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_01bc:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_01c1:  ldloc.0 
	IL_01c2:  ldc.i4.2 
	IL_01c3:  add 
	IL_01c4:  ldelem.u1 
	IL_01c5:  conv.r4 
	IL_01c6:  ldloc.s 4
	IL_01c8:  mul 
	IL_01c9:  call unsigned int8 class SaryoPhoto.Img::B(float32)
	IL_01ce:  stelem.i1 
	IL_01cf:  ldloc.1 
	IL_01d0:  ldc.i4.1 
	IL_01d1:  add 
	IL_01d2:  stloc.1 
	IL_01d3:  ldloc.0 
	IL_01d4:  ldc.i4.3 
	IL_01d5:  add 
	IL_01d6:  stloc.0 
	IL_01d7:  ldloc.1 
	IL_01d8:  ldarg.0 
	IL_01d9:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceColor>c__AnonStorey2'::p
	IL_01de:  ldfld int32 SaryoPhoto.Px::W
	IL_01e3:  blt IL_0017

	IL_01e8:  ret 
    } // end of method <EnhanceColor>c__AnonStorey2::<>m__0

  } // end of class <EnhanceColor>c__AnonStorey2

  .class nested public auto ansi sealed beforefieldinit '<EnhanceBW>c__AnonStorey3'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class SaryoPhoto.Px p
    .field  public  class SaryoPhoto.Img/BgGrid bg
    .field  public  float32 black
    .field  public  float32 white
    .field  public  class SaryoPhoto.Px o

    // method line 264
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x4fad
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <EnhanceBW>c__AnonStorey3::.ctor

    // method line 265
    .method public hidebysig 
           instance default void '<>m__0' (int32 y)  cil managed 
    {
        // Method begins at RVA 0x4fb8
	// Code size 241 (0xf1)
	.maxstack 8
	.locals init (
		int32	V_0,
		int32	V_1,
		float32	V_2,
		float32	V_3,
		float32	V_4,
		unsigned int8	V_5,
		unsigned int8	V_6)
	IL_0000:  ldarg.1 
	IL_0001:  ldarg.0 
	IL_0002:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_0007:  ldfld int32 SaryoPhoto.Px::W
	IL_000c:  mul 
	IL_000d:  ldc.i4.3 
	IL_000e:  mul 
	IL_000f:  stloc.0 
	IL_0010:  ldc.i4.0 
	IL_0011:  stloc.1 
	IL_0012:  br IL_00df

	IL_0017:  ldarg.0 
	IL_0018:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_001d:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0022:  ldloc.0 
	IL_0023:  ldelem.u1 
	IL_0024:  ldc.i4.s 0x1d
	IL_0026:  mul 
	IL_0027:  ldarg.0 
	IL_0028:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_002d:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0032:  ldloc.0 
	IL_0033:  ldc.i4.1 
	IL_0034:  add 
	IL_0035:  ldelem.u1 
	IL_0036:  ldc.i4 150
	IL_003b:  mul 
	IL_003c:  add 
	IL_003d:  ldarg.0 
	IL_003e:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_0043:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_0048:  ldloc.0 
	IL_0049:  ldc.i4.2 
	IL_004a:  add 
	IL_004b:  ldelem.u1 
	IL_004c:  ldc.i4.s 0x4d
	IL_004e:  mul 
	IL_004f:  add 
	IL_0050:  conv.r4 
	IL_0051:  ldc.r4 256.
	IL_0056:  div 
	IL_0057:  stloc.2 
	IL_0058:  ldloc.2 
	IL_0059:  ldc.r4 20.
	IL_005e:  ldarg.0 
	IL_005f:  ldfld class SaryoPhoto.Img/BgGrid SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::bg
	IL_0064:  ldc.i4.3 
	IL_0065:  ldloc.1 
	IL_0066:  ldarg.1 
	IL_0067:  callvirt instance float32 class SaryoPhoto.Img/BgGrid::At(int32, int32, int32)
	IL_006c:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_0071:  div 
	IL_0072:  ldc.r4 255.
	IL_0077:  mul 
	IL_0078:  stloc.3 
	IL_0079:  ldloc.3 
	IL_007a:  ldarg.0 
	IL_007b:  ldfld float32 SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::black
	IL_0080:  sub 
	IL_0081:  ldc.r4 255.
	IL_0086:  mul 
	IL_0087:  ldarg.0 
	IL_0088:  ldfld float32 SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::white
	IL_008d:  ldarg.0 
	IL_008e:  ldfld float32 SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::black
	IL_0093:  sub 
	IL_0094:  div 
	IL_0095:  stloc.s 4
	IL_0097:  ldloc.s 4
	IL_0099:  call unsigned int8 class SaryoPhoto.Img::B(float32)
	IL_009e:  stloc.s 5
	IL_00a0:  ldarg.0 
	IL_00a1:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::o
	IL_00a6:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00ab:  ldloc.0 
	IL_00ac:  ldarg.0 
	IL_00ad:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::o
	IL_00b2:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00b7:  ldloc.0 
	IL_00b8:  ldc.i4.1 
	IL_00b9:  add 
	IL_00ba:  ldarg.0 
	IL_00bb:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::o
	IL_00c0:  ldfld unsigned int8[] SaryoPhoto.Px::D
	IL_00c5:  ldloc.0 
	IL_00c6:  ldc.i4.2 
	IL_00c7:  add 
	IL_00c8:  ldloc.s 5
	IL_00ca:  dup 
	IL_00cb:  stloc.s 6
	IL_00cd:  stelem.i1 
	IL_00ce:  ldloc.s 6
	IL_00d0:  dup 
	IL_00d1:  stloc.s 6
	IL_00d3:  stelem.i1 
	IL_00d4:  ldloc.s 6
	IL_00d6:  stelem.i1 
	IL_00d7:  ldloc.1 
	IL_00d8:  ldc.i4.1 
	IL_00d9:  add 
	IL_00da:  stloc.1 
	IL_00db:  ldloc.0 
	IL_00dc:  ldc.i4.3 
	IL_00dd:  add 
	IL_00de:  stloc.0 
	IL_00df:  ldloc.1 
	IL_00e0:  ldarg.0 
	IL_00e1:  ldfld class SaryoPhoto.Px SaryoPhoto.Img/'<EnhanceBW>c__AnonStorey3'::p
	IL_00e6:  ldfld int32 SaryoPhoto.Px::W
	IL_00eb:  blt IL_0017

	IL_00f0:  ret 
    } // end of method <EnhanceBW>c__AnonStorey3::<>m__0

  } // end of class <EnhanceBW>c__AnonStorey3

  .class nested public auto ansi sealed beforefieldinit '<AutoCorners>c__AnonStorey4'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  float32[] Y
    .field  public  float32 med
    .field  public  float32[] rn
    .field  public  float32[] gn
    .field  public  float32 mr
    .field  public  float32 mg
    .field  public  int32 n
    .field  public  float32 my
    .field  public  float32 yhi
    .field  public  int32 w
    .field  public  int32 h

    // method line 266
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x50b5
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::.ctor

    // method line 267
    .method public hidebysig 
           instance default float32 '<>m__0' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x50bd
	// Code size 9 (0x9)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__0

    // method line 268
    .method public hidebysig 
           instance default bool '<>m__1' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x50c7
	// Code size 20 (0x14)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::med
	IL_000e:  clt.un 
	IL_0010:  ldc.i4.0 
	IL_0011:  ceq 
	IL_0013:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__1

    // method line 269
    .method public hidebysig 
           instance default float32 '<>m__2' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x50dc
	// Code size 9 (0x9)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::rn
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__2

    // method line 270
    .method public hidebysig 
           instance default float32 '<>m__3' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x50e6
	// Code size 9 (0x9)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::gn
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__3

    // method line 271
    .method public hidebysig 
           instance default float32 '<>m__4' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x50f0
	// Code size 9 (0x9)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__4

    // method line 272
    .method public hidebysig 
           instance default float32 '<>m__5' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x50fa
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::rn
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mr
	IL_000e:  sub 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::rn
	IL_0015:  ldarg.1 
	IL_0016:  ldelem.r4 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mr
	IL_001d:  sub 
	IL_001e:  mul 
	IL_001f:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__5

    // method line 273
    .method public hidebysig 
           instance default float32 '<>m__6' (int32 i)  cil managed 
    {
        // Method begins at RVA 0x511b
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::gn
	IL_0006:  ldarg.1 
	IL_0007:  ldelem.r4 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mg
	IL_000e:  sub 
	IL_000f:  ldarg.0 
	IL_0010:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::gn
	IL_0015:  ldarg.1 
	IL_0016:  ldelem.r4 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mg
	IL_001d:  sub 
	IL_001e:  mul 
	IL_001f:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__6

    // method line 274
    .method public hidebysig 
           instance default bool[] '<>m__7' (float32 tr, float32 tg, float32 lo)  cil managed 
    {
        // Method begins at RVA 0x513c
	// Code size 132 (0x84)
	.maxstack 5
	.locals init (
		bool[]	V_0,
		int32	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_0006:  newarr [mscorlib]System.Boolean
	IL_000b:  stloc.0 
	IL_000c:  ldc.i4.0 
	IL_000d:  stloc.1 
	IL_000e:  br IL_0076

	IL_0013:  ldloc.0 
	IL_0014:  ldloc.1 
	IL_0015:  ldarg.0 
	IL_0016:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::rn
	IL_001b:  ldloc.1 
	IL_001c:  ldelem.r4 
	IL_001d:  ldarg.0 
	IL_001e:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mr
	IL_0023:  sub 
	IL_0024:  call float32 class [mscorlib]System.Math::Abs(float32)
	IL_0029:  ldarg.1 
	IL_002a:  bge.un IL_0070

	IL_002f:  ldarg.0 
	IL_0030:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::gn
	IL_0035:  ldloc.1 
	IL_0036:  ldelem.r4 
	IL_0037:  ldarg.0 
	IL_0038:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::mg
	IL_003d:  sub 
	IL_003e:  call float32 class [mscorlib]System.Math::Abs(float32)
	IL_0043:  ldarg.2 
	IL_0044:  bge.un IL_0070

	IL_0049:  ldarg.0 
	IL_004a:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_004f:  ldloc.1 
	IL_0050:  ldelem.r4 
	IL_0051:  ldarg.0 
	IL_0052:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::my
	IL_0057:  ldarg.3 
	IL_0058:  mul 
	IL_0059:  ble.un IL_0070

	IL_005e:  ldarg.0 
	IL_005f:  ldfld float32[] SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::Y
	IL_0064:  ldloc.1 
	IL_0065:  ldelem.r4 
	IL_0066:  ldarg.0 
	IL_0067:  ldfld float32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::yhi
	IL_006c:  clt 
	IL_006e:  br.s IL_0071

	IL_0070:  ldc.i4.0 
	IL_0071:  stelem.i1 
	IL_0072:  ldloc.1 
	IL_0073:  ldc.i4.1 
	IL_0074:  add 
	IL_0075:  stloc.1 
	IL_0076:  ldloc.1 
	IL_0077:  ldarg.0 
	IL_0078:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::n
	IL_007d:  blt IL_0013

	IL_0082:  ldloc.0 
	IL_0083:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__7

    // method line 275
    .method public hidebysig 
           instance default bool '<>m__8' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        // Method begins at RVA 0x51cc
	// Code size 121 (0x79)
	.maxstack 3
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  conv.r8 
	IL_0008:  ldc.r8 -0.050000000000000003
	IL_0011:  ldarg.0 
	IL_0012:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0017:  conv.r8 
	IL_0018:  mul 
	IL_0019:  ble.un IL_0077

	IL_001e:  ldarga.s 1
	IL_0020:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0025:  conv.r8 
	IL_0026:  ldc.r8 1.05
	IL_002f:  ldarg.0 
	IL_0030:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::w
	IL_0035:  conv.r8 
	IL_0036:  mul 
	IL_0037:  bge.un IL_0077

	IL_003c:  ldarga.s 1
	IL_003e:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0043:  conv.r8 
	IL_0044:  ldc.r8 -0.050000000000000003
	IL_004d:  ldarg.0 
	IL_004e:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_0053:  conv.r8 
	IL_0054:  mul 
	IL_0055:  ble.un IL_0077

	IL_005a:  ldarga.s 1
	IL_005c:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0061:  conv.r8 
	IL_0062:  ldc.r8 1.05
	IL_006b:  ldarg.0 
	IL_006c:  ldfld int32 SaryoPhoto.Img/'<AutoCorners>c__AnonStorey4'::h
	IL_0071:  conv.r8 
	IL_0072:  mul 
	IL_0073:  clt 
	IL_0075:  br.s IL_0078

	IL_0077:  ldc.i4.0 
	IL_0078:  ret 
    } // end of method <AutoCorners>c__AnonStorey4::<>m__8

  } // end of class <AutoCorners>c__AnonStorey4

  .class nested public auto ansi sealed beforefieldinit '<Norm>c__AnonStorey5'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 w
    .field  public  int32 h

    // method line 276
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5251
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Norm>c__AnonStorey5::.ctor

    // method line 277
    .method public hidebysig 
           instance default valuetype [System.Drawing]System.Drawing.PointF '<>m__0' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        // Method begins at RVA 0x525c
	// Code size 76 (0x4c)
	.maxstack 5
	IL_0000:  ldc.r4 0.
	IL_0005:  ldc.r4 1.
	IL_000a:  ldarga.s 1
	IL_000c:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0011:  ldarg.0 
	IL_0012:  ldfld int32 SaryoPhoto.Img/'<Norm>c__AnonStorey5'::w
	IL_0017:  conv.r4 
	IL_0018:  div 
	IL_0019:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_001e:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_0023:  ldc.r4 0.
	IL_0028:  ldc.r4 1.
	IL_002d:  ldarga.s 1
	IL_002f:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0034:  ldarg.0 
	IL_0035:  ldfld int32 SaryoPhoto.Img/'<Norm>c__AnonStorey5'::h
	IL_003a:  conv.r4 
	IL_003b:  div 
	IL_003c:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0041:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_0046:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_004b:  ret 
    } // end of method <Norm>c__AnonStorey5::<>m__0

  } // end of class <Norm>c__AnonStorey5

  .class nested public auto ansi sealed beforefieldinit '<FitLine>c__AnonStorey6'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> pts
    .field  public  float32 tol
    .field  public  float64 mx
    .field  public  float64 my

    // method line 278
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x52b4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <FitLine>c__AnonStorey6::.ctor

    // method line 279
    .method public hidebysig 
           instance default float64 '<>m__0' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        // Method begins at RVA 0x52bc
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  conv.r8 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::mx
	IL_000e:  sub 
	IL_000f:  ldarga.s 1
	IL_0011:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0016:  conv.r8 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::mx
	IL_001d:  sub 
	IL_001e:  mul 
	IL_001f:  ret 
    } // end of method <FitLine>c__AnonStorey6::<>m__0

    // method line 280
    .method public hidebysig 
           instance default float64 '<>m__1' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        // Method begins at RVA 0x52dd
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0007:  conv.r8 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::my
	IL_000e:  sub 
	IL_000f:  ldarga.s 1
	IL_0011:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0016:  conv.r8 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::my
	IL_001d:  sub 
	IL_001e:  mul 
	IL_001f:  ret 
    } // end of method <FitLine>c__AnonStorey6::<>m__1

    // method line 281
    .method public hidebysig 
           instance default float64 '<>m__2' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        // Method begins at RVA 0x52fe
	// Code size 32 (0x20)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  conv.r8 
	IL_0008:  ldarg.0 
	IL_0009:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::mx
	IL_000e:  sub 
	IL_000f:  ldarga.s 1
	IL_0011:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0016:  conv.r8 
	IL_0017:  ldarg.0 
	IL_0018:  ldfld float64 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::my
	IL_001d:  sub 
	IL_001e:  mul 
	IL_001f:  ret 
    } // end of method <FitLine>c__AnonStorey6::<>m__2

  } // end of class <FitLine>c__AnonStorey6

  .class nested public auto ansi sealed beforefieldinit '<FitLine>c__AnonStorey7'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 i

    // method line 282
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x531f
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <FitLine>c__AnonStorey7::.ctor

  } // end of class <FitLine>c__AnonStorey7

  .class nested public auto ansi sealed beforefieldinit '<FitLine>c__AnonStorey8'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  float32 nx
    .field  public  float32 ny
    .field  public  class SaryoPhoto.Img/'<FitLine>c__AnonStorey6' '<>f__ref$6'
    .field  public  class SaryoPhoto.Img/'<FitLine>c__AnonStorey7' '<>f__ref$7'

    // method line 283
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5327
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <FitLine>c__AnonStorey8::.ctor

    // method line 284
    .method public hidebysig 
           instance default bool '<>m__0' (valuetype [System.Drawing]System.Drawing.PointF t)  cil managed 
    {
        // Method begins at RVA 0x5330
	// Code size 120 (0x78)
	.maxstack 4
	.locals init (
		valuetype [System.Drawing]System.Drawing.PointF	V_0,
		valuetype [System.Drawing]System.Drawing.PointF	V_1)
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  ldarg.0 
	IL_0008:  ldfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey6' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$6'
	IL_000d:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_0012:  ldarg.0 
	IL_0013:  ldfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey7' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$7'
	IL_0018:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_001d:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Item(int32)
	IL_0022:  stloc.0 
	IL_0023:  ldloca.s 0
	IL_0025:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_002a:  sub 
	IL_002b:  ldarg.0 
	IL_002c:  ldfld float32 SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::nx
	IL_0031:  mul 
	IL_0032:  ldarga.s 1
	IL_0034:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0039:  ldarg.0 
	IL_003a:  ldfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey6' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$6'
	IL_003f:  ldfld class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF> SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::pts
	IL_0044:  ldarg.0 
	IL_0045:  ldfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey7' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$7'
	IL_004a:  ldfld int32 SaryoPhoto.Img/'<FitLine>c__AnonStorey7'::i
	IL_004f:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF>::get_Item(int32)
	IL_0054:  stloc.1 
	IL_0055:  ldloca.s 1
	IL_0057:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_005c:  sub 
	IL_005d:  ldarg.0 
	IL_005e:  ldfld float32 SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::ny
	IL_0063:  mul 
	IL_0064:  add 
	IL_0065:  call float32 class [mscorlib]System.Math::Abs(float32)
	IL_006a:  ldarg.0 
	IL_006b:  ldfld class SaryoPhoto.Img/'<FitLine>c__AnonStorey6' SaryoPhoto.Img/'<FitLine>c__AnonStorey8'::'<>f__ref$6'
	IL_0070:  ldfld float32 SaryoPhoto.Img/'<FitLine>c__AnonStorey6'::tol
	IL_0075:  clt 
	IL_0077:  ret 
    } // end of method <FitLine>c__AnonStorey8::<>m__0

  } // end of class <FitLine>c__AnonStorey8

  } // end of class SaryoPhoto.Img
}

.namespace SaryoPhoto
{
  .class public auto ansi beforefieldinit Photo
  	extends [mscorlib]System.Object
  {
    .field  public  string Path
    .field  public  int32 Rot
    .field  public  valuetype [System.Drawing]System.Drawing.PointF[] P
    .field  public  bool GutterSet
    .field  public  bool Auto
    .field  public  string State

    // method line 40
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x53b4
	// Code size 18 (0x12)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldsfld string [mscorlib]System.String::Empty
	IL_0006:  stfld string SaryoPhoto.Photo::State
	IL_000b:  ldarg.0 
	IL_000c:  call instance void object::'.ctor'()
	IL_0011:  ret 
    } // end of method Photo::.ctor

    // method line 41
    .method public virtual hidebysig 
           instance default string ToString ()  cil managed 
    {
        // Method begins at RVA 0x53c7
	// Code size 60 (0x3c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoPhoto.Photo::State
	IL_0006:  callvirt instance int32 string::get_Length()
	IL_000b:  ldc.i4.0 
	IL_000c:  ble IL_0026

	IL_0011:  ldarg.0 
	IL_0012:  ldfld string SaryoPhoto.Photo::State
	IL_0017:  ldstr "  "
	IL_001c:  call string string::Concat(string, string)
	IL_0021:  br IL_002b

	IL_0026:  ldsfld string [mscorlib]System.String::Empty
	IL_002b:  ldarg.0 
	IL_002c:  ldfld string SaryoPhoto.Photo::Path
	IL_0031:  call string class [mscorlib]System.IO.Path::GetFileName(string)
	IL_0036:  call string string::Concat(string, string)
	IL_003b:  ret 
    } // end of method Photo::ToString

  } // end of class SaryoPhoto.Photo
}

.namespace SaryoPhoto
{
  .class public auto ansi beforefieldinit Options
  	extends [mscorlib]System.Object
  {
    .field  public  bool Split
    .field  public  bool RightFirst
    .field  public  bool Color
    .field  public  bool Even
    .field  public  bool Whiten
    .field  public  bool Bw
    .field  public  int32 BwStrength
    .field  public  string Format
    .field  public  int32 Quality
    .field  public  bool AutoNew
    .field  public  int32 Margin

    // method line 42
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x5404
	// Code size 68 (0x44)
	.maxstack 2
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.1 
	IL_0002:  stfld bool SaryoPhoto.Options::Split
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.1 
	IL_0009:  stfld bool SaryoPhoto.Options::RightFirst
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4.1 
	IL_0010:  stfld bool SaryoPhoto.Options::Color
	IL_0015:  ldarg.0 
	IL_0016:  ldc.i4.1 
	IL_0017:  stfld bool SaryoPhoto.Options::Even
	IL_001c:  ldarg.0 
	IL_001d:  ldc.i4.3 
	IL_001e:  stfld int32 SaryoPhoto.Options::BwStrength
	IL_0023:  ldarg.0 
	IL_0024:  ldstr "jpg"
	IL_0029:  stfld string SaryoPhoto.Options::Format
	IL_002e:  ldarg.0 
	IL_002f:  ldc.i4.s 0x5c
	IL_0031:  stfld int32 SaryoPhoto.Options::Quality
	IL_0036:  ldarg.0 
	IL_0037:  ldc.i4.1 
	IL_0038:  stfld bool SaryoPhoto.Options::AutoNew
	IL_003d:  ldarg.0 
	IL_003e:  call instance void object::'.ctor'()
	IL_0043:  ret 
    } // end of method Options::.ctor

  } // end of class SaryoPhoto.Options
}

.namespace SaryoPhoto
{
  .class public auto ansi abstract sealed beforefieldinit Pipeline
  	extends [mscorlib]System.Object
  {
    .field public static literal  int32 WorkSide = int32(0x00000960)
    .field  public static initonly  valuetype [System.Drawing]System.Drawing.PointF[] Unit
    .field  public static  class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 43
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] Full ()  cil managed 
    {
        // Method begins at RVA 0x5454
	// Code size 125 (0x7d)
	.maxstack 4
	IL_0000:  ldc.i4.4 
	IL_0001:  newarr [System.Drawing]System.Drawing.PointF
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelema [System.Drawing]System.Drawing.PointF
	IL_000d:  ldc.r4 0.
	IL_0012:  ldc.r4 0.
	IL_0017:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_001c:  stobj [System.Drawing]System.Drawing.PointF
	IL_0021:  dup 
	IL_0022:  ldc.i4.1 
	IL_0023:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0028:  ldc.r4 1.
	IL_002d:  ldc.r4 0.
	IL_0032:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0037:  stobj [System.Drawing]System.Drawing.PointF
	IL_003c:  dup 
	IL_003d:  ldc.i4.2 
	IL_003e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0043:  ldc.r4 1.
	IL_0048:  ldc.r4 1.
	IL_004d:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0052:  stobj [System.Drawing]System.Drawing.PointF
	IL_0057:  dup 
	IL_0058:  ldc.i4.3 
	IL_0059:  ldelema [System.Drawing]System.Drawing.PointF
	IL_005e:  ldc.r4 0.
	IL_0063:  ldc.r4 1.
	IL_0068:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_006d:  stobj [System.Drawing]System.Drawing.PointF
	IL_0072:  ldc.r4 0.5
	IL_0077:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Six(valuetype [System.Drawing]System.Drawing.PointF[], float32)
	IL_007c:  ret 
    } // end of method Pipeline::Full

    // method line 44
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] Six (valuetype [System.Drawing]System.Drawing.PointF[] q4, float32 t)  cil managed 
    {
        // Method begins at RVA 0x54e0
	// Code size 282 (0x11a)
	.maxstack 5
	.locals init (
		float64[]	V_0)
	IL_0000:  ldc.i4.4 
	IL_0001:  newarr [System.Drawing]System.Drawing.PointF
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelema [System.Drawing]System.Drawing.PointF
	IL_000d:  ldc.r4 0.
	IL_0012:  ldc.r4 0.
	IL_0017:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_001c:  stobj [System.Drawing]System.Drawing.PointF
	IL_0021:  dup 
	IL_0022:  ldc.i4.1 
	IL_0023:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0028:  ldc.r4 1.
	IL_002d:  ldc.r4 0.
	IL_0032:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0037:  stobj [System.Drawing]System.Drawing.PointF
	IL_003c:  dup 
	IL_003d:  ldc.i4.2 
	IL_003e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0043:  ldc.r4 1.
	IL_0048:  ldc.r4 1.
	IL_004d:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0052:  stobj [System.Drawing]System.Drawing.PointF
	IL_0057:  dup 
	IL_0058:  ldc.i4.3 
	IL_0059:  ldelema [System.Drawing]System.Drawing.PointF
	IL_005e:  ldc.r4 0.
	IL_0063:  ldc.r4 1.
	IL_0068:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_006d:  stobj [System.Drawing]System.Drawing.PointF
	IL_0072:  ldarg.0 
	IL_0073:  call float64[] class SaryoPhoto.Img::Homography(valuetype [System.Drawing]System.Drawing.PointF[], valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0078:  stloc.0 
	IL_0079:  ldc.i4.6 
	IL_007a:  newarr [System.Drawing]System.Drawing.PointF
	IL_007f:  dup 
	IL_0080:  ldc.i4.0 
	IL_0081:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0086:  ldarg.0 
	IL_0087:  ldc.i4.0 
	IL_0088:  ldelema [System.Drawing]System.Drawing.PointF
	IL_008d:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0092:  stobj [System.Drawing]System.Drawing.PointF
	IL_0097:  dup 
	IL_0098:  ldc.i4.1 
	IL_0099:  ldelema [System.Drawing]System.Drawing.PointF
	IL_009e:  ldloc.0 
	IL_009f:  ldarg.1 
	IL_00a0:  conv.r8 
	IL_00a1:  ldc.r8 0.
	IL_00aa:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_00af:  stobj [System.Drawing]System.Drawing.PointF
	IL_00b4:  dup 
	IL_00b5:  ldc.i4.2 
	IL_00b6:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00bb:  ldarg.0 
	IL_00bc:  ldc.i4.1 
	IL_00bd:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00c2:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00c7:  stobj [System.Drawing]System.Drawing.PointF
	IL_00cc:  dup 
	IL_00cd:  ldc.i4.3 
	IL_00ce:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00d3:  ldarg.0 
	IL_00d4:  ldc.i4.2 
	IL_00d5:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00da:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00df:  stobj [System.Drawing]System.Drawing.PointF
	IL_00e4:  dup 
	IL_00e5:  ldc.i4.4 
	IL_00e6:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00eb:  ldloc.0 
	IL_00ec:  ldarg.1 
	IL_00ed:  conv.r8 
	IL_00ee:  ldc.r8 1.
	IL_00f7:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_00fc:  stobj [System.Drawing]System.Drawing.PointF
	IL_0101:  dup 
	IL_0102:  ldc.i4.5 
	IL_0103:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0108:  ldarg.0 
	IL_0109:  ldc.i4.3 
	IL_010a:  ldelema [System.Drawing]System.Drawing.PointF
	IL_010f:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0114:  stobj [System.Drawing]System.Drawing.PointF
	IL_0119:  ret 
    } // end of method Pipeline::Six

    // method line 45
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] Four (valuetype [System.Drawing]System.Drawing.PointF[] p)  cil managed 
    {
        // Method begins at RVA 0x5608
	// Code size 103 (0x67)
	.maxstack 4
	IL_0000:  ldc.i4.4 
	IL_0001:  newarr [System.Drawing]System.Drawing.PointF
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelema [System.Drawing]System.Drawing.PointF
	IL_000d:  ldarg.0 
	IL_000e:  ldc.i4.0 
	IL_000f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0014:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0019:  stobj [System.Drawing]System.Drawing.PointF
	IL_001e:  dup 
	IL_001f:  ldc.i4.1 
	IL_0020:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0025:  ldarg.0 
	IL_0026:  ldc.i4.2 
	IL_0027:  ldelema [System.Drawing]System.Drawing.PointF
	IL_002c:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0031:  stobj [System.Drawing]System.Drawing.PointF
	IL_0036:  dup 
	IL_0037:  ldc.i4.2 
	IL_0038:  ldelema [System.Drawing]System.Drawing.PointF
	IL_003d:  ldarg.0 
	IL_003e:  ldc.i4.3 
	IL_003f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0044:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0049:  stobj [System.Drawing]System.Drawing.PointF
	IL_004e:  dup 
	IL_004f:  ldc.i4.3 
	IL_0050:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0055:  ldarg.0 
	IL_0056:  ldc.i4.5 
	IL_0057:  ldelema [System.Drawing]System.Drawing.PointF
	IL_005c:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0061:  stobj [System.Drawing]System.Drawing.PointF
	IL_0066:  ret 
    } // end of method Pipeline::Four

    // method line 46
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] Expand (valuetype [System.Drawing]System.Drawing.PointF[] p, float32 m)  cil managed 
    {
        // Method begins at RVA 0x567c
	// Code size 314 (0x13a)
	.maxstack 6
	.locals init (
		valuetype [System.Drawing]System.Drawing.PointF[]	V_0,
		float64[]	V_1,
		float64[]	V_2,
		float32	V_3,
		valuetype [System.Drawing]System.Drawing.PointF	V_4,
		float32	V_5,
		valuetype [System.Drawing]System.Drawing.PointF	V_6)
	IL_0000:  ldarg.1 
	IL_0001:  call float32 class [mscorlib]System.Math::Abs(float32)
	IL_0006:  conv.r8 
	IL_0007:  ldc.r8 0.0001
	IL_0010:  bge.un IL_0017

	IL_0015:  ldarg.0 
	IL_0016:  ret 
	IL_0017:  ldarg.0 
	IL_0018:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Four(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_001d:  stloc.0 
	IL_001e:  ldsfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Pipeline::Unit
	IL_0023:  ldloc.0 
	IL_0024:  call float64[] class SaryoPhoto.Img::Homography(valuetype [System.Drawing]System.Drawing.PointF[], valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0029:  stloc.1 
	IL_002a:  ldloc.0 
	IL_002b:  ldsfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Pipeline::Unit
	IL_0030:  call float64[] class SaryoPhoto.Img::Homography(valuetype [System.Drawing]System.Drawing.PointF[], valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0035:  stloc.2 
	IL_0036:  ldloc.2 
	IL_0037:  ldarg.0 
	IL_0038:  ldc.i4.1 
	IL_0039:  ldelema [System.Drawing]System.Drawing.PointF
	IL_003e:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0043:  conv.r8 
	IL_0044:  ldarg.0 
	IL_0045:  ldc.i4.1 
	IL_0046:  ldelema [System.Drawing]System.Drawing.PointF
	IL_004b:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0050:  conv.r8 
	IL_0051:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_0056:  stloc.s 4
	IL_0058:  ldloca.s 4
	IL_005a:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_005f:  stloc.3 
	IL_0060:  ldloc.2 
	IL_0061:  ldarg.0 
	IL_0062:  ldc.i4.4 
	IL_0063:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0068:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_006d:  conv.r8 
	IL_006e:  ldarg.0 
	IL_006f:  ldc.i4.4 
	IL_0070:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0075:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_007a:  conv.r8 
	IL_007b:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_0080:  stloc.s 6
	IL_0082:  ldloca.s 6
	IL_0084:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0089:  stloc.s 5
	IL_008b:  ldc.i4.6 
	IL_008c:  newarr [System.Drawing]System.Drawing.PointF
	IL_0091:  dup 
	IL_0092:  ldc.i4.0 
	IL_0093:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0098:  ldloc.1 
	IL_0099:  ldarg.1 
	IL_009a:  neg 
	IL_009b:  conv.r8 
	IL_009c:  ldarg.1 
	IL_009d:  neg 
	IL_009e:  conv.r8 
	IL_009f:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_00a4:  stobj [System.Drawing]System.Drawing.PointF
	IL_00a9:  dup 
	IL_00aa:  ldc.i4.1 
	IL_00ab:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00b0:  ldloc.1 
	IL_00b1:  ldloc.3 
	IL_00b2:  conv.r8 
	IL_00b3:  ldarg.1 
	IL_00b4:  neg 
	IL_00b5:  conv.r8 
	IL_00b6:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_00bb:  stobj [System.Drawing]System.Drawing.PointF
	IL_00c0:  dup 
	IL_00c1:  ldc.i4.2 
	IL_00c2:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00c7:  ldloc.1 
	IL_00c8:  ldc.r4 1.
	IL_00cd:  ldarg.1 
	IL_00ce:  add 
	IL_00cf:  conv.r8 
	IL_00d0:  ldarg.1 
	IL_00d1:  neg 
	IL_00d2:  conv.r8 
	IL_00d3:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_00d8:  stobj [System.Drawing]System.Drawing.PointF
	IL_00dd:  dup 
	IL_00de:  ldc.i4.3 
	IL_00df:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00e4:  ldloc.1 
	IL_00e5:  ldc.r4 1.
	IL_00ea:  ldarg.1 
	IL_00eb:  add 
	IL_00ec:  conv.r8 
	IL_00ed:  ldc.r4 1.
	IL_00f2:  ldarg.1 
	IL_00f3:  add 
	IL_00f4:  conv.r8 
	IL_00f5:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_00fa:  stobj [System.Drawing]System.Drawing.PointF
	IL_00ff:  dup 
	IL_0100:  ldc.i4.4 
	IL_0101:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0106:  ldloc.1 
	IL_0107:  ldloc.s 5
	IL_0109:  conv.r8 
	IL_010a:  ldc.r4 1.
	IL_010f:  ldarg.1 
	IL_0110:  add 
	IL_0111:  conv.r8 
	IL_0112:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_0117:  stobj [System.Drawing]System.Drawing.PointF
	IL_011c:  dup 
	IL_011d:  ldc.i4.5 
	IL_011e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0123:  ldloc.1 
	IL_0124:  ldarg.1 
	IL_0125:  neg 
	IL_0126:  conv.r8 
	IL_0127:  ldc.r4 1.
	IL_012c:  ldarg.1 
	IL_012d:  add 
	IL_012e:  conv.r8 
	IL_012f:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_0134:  stobj [System.Drawing]System.Drawing.PointF
	IL_0139:  ret 
    } // end of method Pipeline::Expand

    // method line 47
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF[] ToPx (valuetype [System.Drawing]System.Drawing.PointF[] n, int32 w, int32 h)  cil managed 
    {
        // Method begins at RVA 0x57c4
	// Code size 44 (0x2c)
	.maxstack 3
	.locals init (
		class SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'	V_0)
	IL_0000:  newobj instance void class SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.1 
	IL_0008:  stfld int32 SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'::w
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld int32 SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'::h
	IL_0014:  ldarg.0 
	IL_0015:  ldloc.0 
	IL_0016:  ldftn instance valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'::'<>m__0'(valuetype [System.Drawing]System.Drawing.PointF)
	IL_001c:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(object, native int)
	IL_0021:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0026:  call !!0[] class [System.Core]System.Linq.Enumerable::ToArray<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_002b:  ret 
    } // end of method Pipeline::ToPx

    // method line 48
    .method public static hidebysig 
           default void AutoFind (class SaryoPhoto.Photo ph, class SaryoPhoto.Px work, bool corners, bool gutter)  cil managed 
    {
        // Method begins at RVA 0x57fc
	// Code size 469 (0x1d5)
	.maxstack 6
	.locals init (
		valuetype [System.Drawing]System.Drawing.PointF[]	V_0,
		class SaryoPhoto.Px	V_1,
		class [System.Drawing]System.Drawing.Bitmap	V_2,
		class [System.Drawing]System.Drawing.Bitmap	V_3,
		float32	V_4,
		float64[]	V_5,
		valuetype [System.Drawing]System.Drawing.PointF	V_6)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0006:  brfalse IL_001b

	IL_000b:  ldarg.0 
	IL_000c:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0011:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Four(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0016:  br IL_001c

	IL_001b:  ldnull 
	IL_001c:  stloc.0 
	IL_001d:  ldarg.2 
	IL_001e:  brtrue IL_0029

	IL_0023:  ldloc.0 
	IL_0024:  brtrue IL_00b9

	IL_0029:  ldarg.1 
	IL_002a:  stloc.1 
	IL_002b:  ldarg.1 
	IL_002c:  ldfld int32 SaryoPhoto.Px::W
	IL_0031:  ldarg.1 
	IL_0032:  ldfld int32 SaryoPhoto.Px::H
	IL_0037:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_003c:  ldc.i4 640
	IL_0041:  ble IL_008e

	IL_0046:  ldarg.1 
	IL_0047:  ldc.r4 0.
	IL_004c:  ldc.r4 0.
	IL_0051:  callvirt instance class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Px::ToBitmap(float32, float32)
	IL_0056:  stloc.2 
	.try { // 1
	  IL_0057:  ldloc.2 
	  IL_0058:  ldc.i4 640
	  IL_005d:  call class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Img::Shrink(class [System.Drawing]System.Drawing.Image, int32)
	  IL_0062:  stloc.3 
	  .try { // 0
	    IL_0063:  ldloc.3 
	    IL_0064:  call class SaryoPhoto.Px class SaryoPhoto.Px::From(class [System.Drawing]System.Drawing.Bitmap)
	    IL_0069:  stloc.1 
	    IL_006a:  leave IL_007c

	  } // end .try 0
	  finally  { // 0
	    IL_006f:  ldloc.3 
	    IL_0070:  brfalse IL_007b

	    IL_0075:  ldloc.3 
	    IL_0076:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_007b:  endfinally 
	  } // end handler 0
	  IL_007c:  leave IL_008e

	} // end .try 1
	finally  { // 1
	  IL_0081:  ldloc.2 
	  IL_0082:  brfalse IL_008d

	  IL_0087:  ldloc.2 
	  IL_0088:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_008d:  endfinally 
	} // end handler 1
	IL_008e:  ldarg.2 
	IL_008f:  brfalse IL_009f

	IL_0094:  ldloc.1 
	IL_0095:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Img::AutoCorners(class SaryoPhoto.Px)
	IL_009a:  br IL_00a0

	IL_009f:  ldnull 
	IL_00a0:  dup 
	IL_00a1:  brtrue IL_00b1

	IL_00a6:  pop 
	IL_00a7:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Full()
	IL_00ac:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Four(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_00b1:  stloc.0 
	IL_00b2:  ldarg.0 
	IL_00b3:  ldarg.2 
	IL_00b4:  stfld bool SaryoPhoto.Photo::Auto
	IL_00b9:  ldc.r4 0.5
	IL_00be:  stloc.s 4
	IL_00c0:  ldarg.3 
	IL_00c1:  brfalse IL_00f7

	.try { // 2
	  IL_00c6:  ldarg.1 
	  IL_00c7:  ldloc.0 
	  IL_00c8:  ldarg.1 
	  IL_00c9:  ldfld int32 SaryoPhoto.Px::W
	  IL_00ce:  ldarg.1 
	  IL_00cf:  ldfld int32 SaryoPhoto.Px::H
	  IL_00d4:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::ToPx(valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	  IL_00d9:  call float32 class SaryoPhoto.Img::AutoGutter(class SaryoPhoto.Px, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_00de:  stloc.s 4
	  IL_00e0:  leave IL_00eb

	} // end .try 2
	catch class [mscorlib]System.Object { // 2
	  IL_00e5:  pop 
	  IL_00e6:  leave IL_00eb

	} // end handler 2
	IL_00eb:  ldarg.0 
	IL_00ec:  ldc.i4.1 
	IL_00ed:  stfld bool SaryoPhoto.Photo::GutterSet
	IL_00f2:  br IL_01c6

	IL_00f7:  ldarg.0 
	IL_00f8:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00fd:  brfalse IL_01c6

	IL_0102:  ldloc.0 
	IL_0103:  ldc.i4.4 
	IL_0104:  newarr [System.Drawing]System.Drawing.PointF
	IL_0109:  dup 
	IL_010a:  ldc.i4.0 
	IL_010b:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0110:  ldc.r4 0.
	IL_0115:  ldc.r4 0.
	IL_011a:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_011f:  stobj [System.Drawing]System.Drawing.PointF
	IL_0124:  dup 
	IL_0125:  ldc.i4.1 
	IL_0126:  ldelema [System.Drawing]System.Drawing.PointF
	IL_012b:  ldc.r4 1.
	IL_0130:  ldc.r4 0.
	IL_0135:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_013a:  stobj [System.Drawing]System.Drawing.PointF
	IL_013f:  dup 
	IL_0140:  ldc.i4.2 
	IL_0141:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0146:  ldc.r4 1.
	IL_014b:  ldc.r4 1.
	IL_0150:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0155:  stobj [System.Drawing]System.Drawing.PointF
	IL_015a:  dup 
	IL_015b:  ldc.i4.3 
	IL_015c:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0161:  ldc.r4 0.
	IL_0166:  ldc.r4 1.
	IL_016b:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0170:  stobj [System.Drawing]System.Drawing.PointF
	IL_0175:  call float64[] class SaryoPhoto.Img::Homography(valuetype [System.Drawing]System.Drawing.PointF[], valuetype [System.Drawing]System.Drawing.PointF[])
	IL_017a:  stloc.s 5
	IL_017c:  ldc.r4 0.05000000074505806
	IL_0181:  ldc.r4 0.94999998807907104
	IL_0186:  ldloc.s 5
	IL_0188:  ldarg.0 
	IL_0189:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_018e:  ldc.i4.1 
	IL_018f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0194:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0199:  conv.r8 
	IL_019a:  ldarg.0 
	IL_019b:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_01a0:  ldc.i4.1 
	IL_01a1:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01a6:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_01ab:  conv.r8 
	IL_01ac:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Img::Map(float64[], float64, float64)
	IL_01b1:  stloc.s 6
	IL_01b3:  ldloca.s 6
	IL_01b5:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_01ba:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_01bf:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_01c4:  stloc.s 4
	IL_01c6:  ldarg.0 
	IL_01c7:  ldloc.0 
	IL_01c8:  ldloc.s 4
	IL_01ca:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Six(valuetype [System.Drawing]System.Drawing.PointF[], float32)
	IL_01cf:  stfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_01d4:  ret 
    } // end of method Pipeline::AutoFind

    // method line 49
    .method public static hidebysig 
           default class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px> Pages (class SaryoPhoto.Px img, valuetype [System.Drawing]System.Drawing.PointF[] p6, class SaryoPhoto.Options o)  cil managed 
    {
        // Method begins at RVA 0x5a08
	// Code size 467 (0x1d3)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'	V_0,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_1,
		class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>	V_2,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_3,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_4)
	IL_0000:  newobj instance void class SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  stfld class SaryoPhoto.Px SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'::img
	IL_000d:  ldarg.1 
	IL_000e:  ldarg.2 
	IL_000f:  ldfld int32 SaryoPhoto.Options::Margin
	IL_0014:  conv.r4 
	IL_0015:  ldc.r4 100.
	IL_001a:  div 
	IL_001b:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Expand(valuetype [System.Drawing]System.Drawing.PointF[], float32)
	IL_0020:  ldloc.0 
	IL_0021:  ldfld class SaryoPhoto.Px SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'::img
	IL_0026:  ldfld int32 SaryoPhoto.Px::W
	IL_002b:  ldloc.0 
	IL_002c:  ldfld class SaryoPhoto.Px SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'::img
	IL_0031:  ldfld int32 SaryoPhoto.Px::H
	IL_0036:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::ToPx(valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_003b:  stloc.1 
	IL_003c:  newobj instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::'.ctor'()
	IL_0041:  stloc.2 
	IL_0042:  ldarg.2 
	IL_0043:  ldfld bool SaryoPhoto.Options::Split
	IL_0048:  brfalse IL_014f

	IL_004d:  ldc.i4.4 
	IL_004e:  newarr [System.Drawing]System.Drawing.PointF
	IL_0053:  dup 
	IL_0054:  ldc.i4.0 
	IL_0055:  ldelema [System.Drawing]System.Drawing.PointF
	IL_005a:  ldloc.1 
	IL_005b:  ldc.i4.0 
	IL_005c:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0061:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0066:  stobj [System.Drawing]System.Drawing.PointF
	IL_006b:  dup 
	IL_006c:  ldc.i4.1 
	IL_006d:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0072:  ldloc.1 
	IL_0073:  ldc.i4.1 
	IL_0074:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0079:  ldobj [System.Drawing]System.Drawing.PointF
	IL_007e:  stobj [System.Drawing]System.Drawing.PointF
	IL_0083:  dup 
	IL_0084:  ldc.i4.2 
	IL_0085:  ldelema [System.Drawing]System.Drawing.PointF
	IL_008a:  ldloc.1 
	IL_008b:  ldc.i4.4 
	IL_008c:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0091:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0096:  stobj [System.Drawing]System.Drawing.PointF
	IL_009b:  dup 
	IL_009c:  ldc.i4.3 
	IL_009d:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00a2:  ldloc.1 
	IL_00a3:  ldc.i4.5 
	IL_00a4:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00a9:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00ae:  stobj [System.Drawing]System.Drawing.PointF
	IL_00b3:  stloc.3 
	IL_00b4:  ldc.i4.4 
	IL_00b5:  newarr [System.Drawing]System.Drawing.PointF
	IL_00ba:  dup 
	IL_00bb:  ldc.i4.0 
	IL_00bc:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00c1:  ldloc.1 
	IL_00c2:  ldc.i4.1 
	IL_00c3:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00c8:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00cd:  stobj [System.Drawing]System.Drawing.PointF
	IL_00d2:  dup 
	IL_00d3:  ldc.i4.1 
	IL_00d4:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00d9:  ldloc.1 
	IL_00da:  ldc.i4.2 
	IL_00db:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00e0:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00e5:  stobj [System.Drawing]System.Drawing.PointF
	IL_00ea:  dup 
	IL_00eb:  ldc.i4.2 
	IL_00ec:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00f1:  ldloc.1 
	IL_00f2:  ldc.i4.3 
	IL_00f3:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00f8:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00fd:  stobj [System.Drawing]System.Drawing.PointF
	IL_0102:  dup 
	IL_0103:  ldc.i4.3 
	IL_0104:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0109:  ldloc.1 
	IL_010a:  ldc.i4.4 
	IL_010b:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0110:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0115:  stobj [System.Drawing]System.Drawing.PointF
	IL_011a:  stloc.s 4
	IL_011c:  ldarg.2 
	IL_011d:  ldfld bool SaryoPhoto.Options::RightFirst
	IL_0122:  brfalse IL_013b

	IL_0127:  ldloc.2 
	IL_0128:  ldloc.s 4
	IL_012a:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::Add(!0)
	IL_012f:  ldloc.2 
	IL_0130:  ldloc.3 
	IL_0131:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::Add(!0)
	IL_0136:  br IL_014a

	IL_013b:  ldloc.2 
	IL_013c:  ldloc.3 
	IL_013d:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::Add(!0)
	IL_0142:  ldloc.2 
	IL_0143:  ldloc.s 4
	IL_0145:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::Add(!0)
	IL_014a:  br IL_01bb

	IL_014f:  ldloc.2 
	IL_0150:  ldc.i4.4 
	IL_0151:  newarr [System.Drawing]System.Drawing.PointF
	IL_0156:  dup 
	IL_0157:  ldc.i4.0 
	IL_0158:  ldelema [System.Drawing]System.Drawing.PointF
	IL_015d:  ldloc.1 
	IL_015e:  ldc.i4.0 
	IL_015f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0164:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0169:  stobj [System.Drawing]System.Drawing.PointF
	IL_016e:  dup 
	IL_016f:  ldc.i4.1 
	IL_0170:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0175:  ldloc.1 
	IL_0176:  ldc.i4.2 
	IL_0177:  ldelema [System.Drawing]System.Drawing.PointF
	IL_017c:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0181:  stobj [System.Drawing]System.Drawing.PointF
	IL_0186:  dup 
	IL_0187:  ldc.i4.2 
	IL_0188:  ldelema [System.Drawing]System.Drawing.PointF
	IL_018d:  ldloc.1 
	IL_018e:  ldc.i4.3 
	IL_018f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0194:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0199:  stobj [System.Drawing]System.Drawing.PointF
	IL_019e:  dup 
	IL_019f:  ldc.i4.3 
	IL_01a0:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01a5:  ldloc.1 
	IL_01a6:  ldc.i4.5 
	IL_01a7:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01ac:  ldobj [System.Drawing]System.Drawing.PointF
	IL_01b1:  stobj [System.Drawing]System.Drawing.PointF
	IL_01b6:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<valuetype [System.Drawing]System.Drawing.PointF[]>::Add(!0)
	IL_01bb:  ldloc.2 
	IL_01bc:  ldloc.0 
	IL_01bd:  ldftn instance class SaryoPhoto.Px class SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'::'<>m__0'(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_01c3:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF[], class SaryoPhoto.Px>::'.ctor'(object, native int)
	IL_01c8:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [System.Drawing]System.Drawing.PointF[], class SaryoPhoto.Px> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_01cd:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SaryoPhoto.Px> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_01d2:  ret 
    } // end of method Pipeline::Pages

    // method line 50
    .method public static hidebysig 
           default int32 SaveOne (class SaryoPhoto.Photo ph, class SaryoPhoto.Options o)  cil managed 
    {
        // Method begins at RVA 0x5be8
	// Code size 580 (0x244)
	.maxstack 4
	.locals init (
		float32	V_0,
		float32	V_1,
		class SaryoPhoto.Px	V_2,
		class [System.Drawing]System.Drawing.Bitmap	V_3,
		float32	V_4,
		class [System.Drawing]System.Drawing.Bitmap	V_5,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>	V_6,
		string	V_7,
		string	V_8,
		string	V_9,
		int32	V_10,
		int32	V_11,
		string	V_12,
		string	V_13,
		class [System.Drawing]System.Drawing.Bitmap	V_14,
		string	V_15,
		class [System.Drawing]System.Drawing.Bitmap	V_16)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld string SaryoPhoto.Photo::Path
	IL_0006:  ldloca.s 0
	IL_0008:  ldloca.s 1
	IL_000a:  call class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Img::Load(string, [out] float32&, [out] float32&)
	IL_000f:  ldarg.0 
	IL_0010:  ldfld int32 SaryoPhoto.Photo::Rot
	IL_0015:  call class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Img::Rotated(class [System.Drawing]System.Drawing.Bitmap, int32)
	IL_001a:  stloc.3 
	.try { // 1
	  IL_001b:  ldarg.0 
	  IL_001c:  ldfld int32 SaryoPhoto.Photo::Rot
	  IL_0021:  ldc.i4.2 
	  IL_0022:  rem 
	  IL_0023:  ldc.i4.1 
	  IL_0024:  bne.un IL_0031

	  IL_0029:  ldloc.0 
	  IL_002a:  stloc.s 4
	  IL_002c:  ldloc.1 
	  IL_002d:  stloc.0 
	  IL_002e:  ldloc.s 4
	  IL_0030:  stloc.1 
	  IL_0031:  ldarg.0 
	  IL_0032:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	  IL_0037:  brfalse IL_0052

	  IL_003c:  ldarg.1 
	  IL_003d:  ldfld bool SaryoPhoto.Options::Split
	  IL_0042:  brfalse IL_00ab

	  IL_0047:  ldarg.0 
	  IL_0048:  ldfld bool SaryoPhoto.Photo::GutterSet
	  IL_004d:  brtrue IL_00ab

	  IL_0052:  ldloc.3 
	  IL_0053:  ldc.i4 2400
	  IL_0058:  call class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Img::Shrink(class [System.Drawing]System.Drawing.Image, int32)
	  IL_005d:  stloc.s 5
	  .try { // 0
	    IL_005f:  ldarg.0 
	    IL_0060:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	    IL_0065:  brtrue IL_0088

	    IL_006a:  ldarg.0 
	    IL_006b:  ldloc.s 5
	    IL_006d:  call class SaryoPhoto.Px class SaryoPhoto.Px::From(class [System.Drawing]System.Drawing.Bitmap)
	    IL_0072:  ldarg.1 
	    IL_0073:  ldfld bool SaryoPhoto.Options::AutoNew
	    IL_0078:  ldarg.1 
	    IL_0079:  ldfld bool SaryoPhoto.Options::Split
	    IL_007e:  call void class SaryoPhoto.Pipeline::AutoFind(class SaryoPhoto.Photo, class SaryoPhoto.Px, bool, bool)
	    IL_0083:  br IL_0097

	    IL_0088:  ldarg.0 
	    IL_0089:  ldloc.s 5
	    IL_008b:  call class SaryoPhoto.Px class SaryoPhoto.Px::From(class [System.Drawing]System.Drawing.Bitmap)
	    IL_0090:  ldc.i4.0 
	    IL_0091:  ldc.i4.1 
	    IL_0092:  call void class SaryoPhoto.Pipeline::AutoFind(class SaryoPhoto.Photo, class SaryoPhoto.Px, bool, bool)
	    IL_0097:  leave IL_00ab

	  } // end .try 0
	  finally  { // 0
	    IL_009c:  ldloc.s 5
	    IL_009e:  brfalse IL_00aa

	    IL_00a3:  ldloc.s 5
	    IL_00a5:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00aa:  endfinally 
	  } // end handler 0
	  IL_00ab:  ldloc.3 
	  IL_00ac:  call class SaryoPhoto.Px class SaryoPhoto.Px::From(class [System.Drawing]System.Drawing.Bitmap)
	  IL_00b1:  stloc.2 
	  IL_00b2:  leave IL_00c4

	} // end .try 1
	finally  { // 1
	  IL_00b7:  ldloc.3 
	  IL_00b8:  brfalse IL_00c3

	  IL_00bd:  ldloc.3 
	  IL_00be:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00c3:  endfinally 
	} // end handler 1
	IL_00c4:  ldloc.2 
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00cb:  ldarg.1 
	IL_00cc:  call class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px> class SaryoPhoto.Pipeline::Pages(class SaryoPhoto.Px, valuetype [System.Drawing]System.Drawing.PointF[], class SaryoPhoto.Options)
	IL_00d1:  stloc.s 6
	IL_00d3:  ldnull 
	IL_00d4:  stloc.2 
	IL_00d5:  ldarg.0 
	IL_00d6:  ldfld string SaryoPhoto.Photo::Path
	IL_00db:  call string class [mscorlib]System.IO.Path::GetDirectoryName(string)
	IL_00e0:  stloc.s 7
	IL_00e2:  ldarg.0 
	IL_00e3:  ldfld string SaryoPhoto.Photo::Path
	IL_00e8:  call string class [mscorlib]System.IO.Path::GetFileNameWithoutExtension(string)
	IL_00ed:  stloc.s 8
	IL_00ef:  ldstr "."
	IL_00f4:  ldarg.1 
	IL_00f5:  ldfld string SaryoPhoto.Options::Format
	IL_00fa:  call string string::Concat(string, string)
	IL_00ff:  stloc.s 9
	IL_0101:  ldc.i4.0 
	IL_0102:  stloc.s 10
	IL_0104:  ldc.i4.0 
	IL_0105:  stloc.s 11
	IL_0107:  br IL_0233

	IL_010c:  ldloc.s 8
	IL_010e:  ldloc.s 6
	IL_0110:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::get_Count()
	IL_0115:  ldc.i4.1 
	IL_0116:  ble IL_0133

	IL_011b:  ldstr "_"
	IL_0120:  ldloc.s 11
	IL_0122:  ldc.i4.1 
	IL_0123:  add 
	IL_0124:  box [mscorlib]System.Int32
	IL_0129:  call string string::Concat(object, object)
	IL_012e:  br IL_0138

	IL_0133:  ldsfld string [mscorlib]System.String::Empty
	IL_0138:  ldloc.s 9
	IL_013a:  call string string::Concat(string, string, string)
	IL_013f:  stloc.s 12
	IL_0141:  ldarg.1 
	IL_0142:  ldfld bool SaryoPhoto.Options::Color
	IL_0147:  brfalse IL_01b5

	IL_014c:  ldloc.s 7
	IL_014e:  ldstr bytearray (
	5f 00 f4 bc 15 c8 ec ce ec b7 01 )               // _..........
	
	IL_0153:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_0158:  stloc.s 13
	IL_015a:  ldloc.s 13
	IL_015c:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	IL_0161:  pop 
	IL_0162:  ldloc.s 6
	IL_0164:  ldloc.s 11
	IL_0166:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::get_Item(int32)
	IL_016b:  ldarg.1 
	IL_016c:  ldfld bool SaryoPhoto.Options::Even
	IL_0171:  ldarg.1 
	IL_0172:  ldfld bool SaryoPhoto.Options::Whiten
	IL_0177:  call class SaryoPhoto.Px class SaryoPhoto.Img::EnhanceColor(class SaryoPhoto.Px, bool, bool)
	IL_017c:  ldloc.0 
	IL_017d:  ldloc.1 
	IL_017e:  callvirt instance class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Px::ToBitmap(float32, float32)
	IL_0183:  stloc.s 14
	.try { // 2
	  IL_0185:  ldloc.s 14
	  IL_0187:  ldloc.s 13
	  IL_0189:  ldloc.s 12
	  IL_018b:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_0190:  ldarg.1 
	  IL_0191:  ldfld int32 SaryoPhoto.Options::Quality
	  IL_0196:  call void class SaryoPhoto.Img::Save(class [System.Drawing]System.Drawing.Bitmap, string, int32)
	  IL_019b:  leave IL_01af

	} // end .try 2
	finally  { // 2
	  IL_01a0:  ldloc.s 14
	  IL_01a2:  brfalse IL_01ae

	  IL_01a7:  ldloc.s 14
	  IL_01a9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01ae:  endfinally 
	} // end handler 2
	IL_01af:  ldloc.s 10
	IL_01b1:  ldc.i4.1 
	IL_01b2:  add 
	IL_01b3:  stloc.s 10
	IL_01b5:  ldarg.1 
	IL_01b6:  ldfld bool SaryoPhoto.Options::Bw
	IL_01bb:  brfalse IL_0223

	IL_01c0:  ldloc.s 7
	IL_01c2:  ldstr bytearray (
	5f 00 f4 bc 15 c8 51 d7 31 bc 01 )               // _.....Q.1..
	
	IL_01c7:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	IL_01cc:  stloc.s 15
	IL_01ce:  ldloc.s 15
	IL_01d0:  call class [mscorlib]System.IO.DirectoryInfo class [mscorlib]System.IO.Directory::CreateDirectory(string)
	IL_01d5:  pop 
	IL_01d6:  ldloc.s 6
	IL_01d8:  ldloc.s 11
	IL_01da:  callvirt instance !0 class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::get_Item(int32)
	IL_01df:  ldarg.1 
	IL_01e0:  ldfld int32 SaryoPhoto.Options::BwStrength
	IL_01e5:  call class SaryoPhoto.Px class SaryoPhoto.Img::EnhanceBW(class SaryoPhoto.Px, int32)
	IL_01ea:  ldloc.0 
	IL_01eb:  ldloc.1 
	IL_01ec:  callvirt instance class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Px::ToBitmap(float32, float32)
	IL_01f1:  stloc.s 16
	.try { // 3
	  IL_01f3:  ldloc.s 16
	  IL_01f5:  ldloc.s 15
	  IL_01f7:  ldloc.s 12
	  IL_01f9:  call string class [mscorlib]System.IO.Path::Combine(string, string)
	  IL_01fe:  ldarg.1 
	  IL_01ff:  ldfld int32 SaryoPhoto.Options::Quality
	  IL_0204:  call void class SaryoPhoto.Img::Save(class [System.Drawing]System.Drawing.Bitmap, string, int32)
	  IL_0209:  leave IL_021d

	} // end .try 3
	finally  { // 3
	  IL_020e:  ldloc.s 16
	  IL_0210:  brfalse IL_021c

	  IL_0215:  ldloc.s 16
	  IL_0217:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_021c:  endfinally 
	} // end handler 3
	IL_021d:  ldloc.s 10
	IL_021f:  ldc.i4.1 
	IL_0220:  add 
	IL_0221:  stloc.s 10
	IL_0223:  ldloc.s 6
	IL_0225:  ldloc.s 11
	IL_0227:  ldnull 
	IL_0228:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::set_Item(int32, !0)
	IL_022d:  ldloc.s 11
	IL_022f:  ldc.i4.1 
	IL_0230:  add 
	IL_0231:  stloc.s 11
	IL_0233:  ldloc.s 11
	IL_0235:  ldloc.s 6
	IL_0237:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::get_Count()
	IL_023c:  blt IL_010c

	IL_0241:  ldloc.s 10
	IL_0243:  ret 
    } // end of method Pipeline::SaveOne

    // method line 51
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Bitmap Preview (class SaryoPhoto.Px work, valuetype [System.Drawing]System.Drawing.PointF[] p6, class SaryoPhoto.Options o, bool bw, int32 maxSide)  cil managed 
    {
        // Method begins at RVA 0x5e6c
	// Code size 446 (0x1be)
	.maxstack 5
	.locals init (
		class SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'	V_0,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>	V_1,
		class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>	V_2,
		int32	V_3,
		int32	V_4,
		int32	V_5,
		class [System.Drawing]System.Drawing.Bitmap	V_6,
		class [System.Drawing]System.Drawing.Graphics	V_7,
		int32	V_8,
		class SaryoPhoto.Px	V_9,
		valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoPhoto.Px>	V_10,
		class [System.Drawing]System.Drawing.Bitmap	V_11,
		class [System.Drawing]System.Drawing.Bitmap	V_12)
	IL_0000:  newobj instance void class SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::'.ctor'()
	IL_0005:  stloc.0 
	IL_0006:  ldloc.0 
	IL_0007:  ldarg.3 
	IL_0008:  stfld bool SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::bw
	IL_000d:  ldloc.0 
	IL_000e:  ldarg.2 
	IL_000f:  stfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_0014:  ldarg.0 
	IL_0015:  ldarg.1 
	IL_0016:  ldloc.0 
	IL_0017:  ldfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_001c:  call class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px> class SaryoPhoto.Pipeline::Pages(class SaryoPhoto.Px, valuetype [System.Drawing]System.Drawing.PointF[], class SaryoPhoto.Options)
	IL_0021:  stloc.1 
	IL_0022:  ldloc.1 
	IL_0023:  ldloc.0 
	IL_0024:  ldftn instance class SaryoPhoto.Px class SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::'<>m__0'(class SaryoPhoto.Px)
	IL_002a:  newobj instance void class [mscorlib]System.Func`2<class SaryoPhoto.Px, class SaryoPhoto.Px>::'.ctor'(object, native int)
	IL_002f:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<class SaryoPhoto.Px, class SaryoPhoto.Px> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0034:  call class [mscorlib]System.Collections.Generic.List`1<!!0> class [System.Core]System.Linq.Enumerable::ToList<class SaryoPhoto.Px> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0039:  stloc.2 
	IL_003a:  ldloc.0 
	IL_003b:  ldfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_0040:  ldfld bool SaryoPhoto.Options::Split
	IL_0045:  brfalse IL_0060

	IL_004a:  ldloc.0 
	IL_004b:  ldfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_0050:  ldfld bool SaryoPhoto.Options::RightFirst
	IL_0055:  brfalse IL_0060

	IL_005a:  ldloc.2 
	IL_005b:  callvirt instance void class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::Reverse()
	IL_0060:  ldloc.2 
	IL_0061:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::get_Count()
	IL_0066:  ldc.i4.1 
	IL_0067:  ble IL_0073

	IL_006c:  ldc.i4.s 0x0c
	IL_006e:  br IL_0074

	IL_0073:  ldc.i4.0 
	IL_0074:  stloc.3 
	IL_0075:  ldloc.2 
	IL_0076:  ldsfld class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> SaryoPhoto.Pipeline::'<>f__am$cache0'
	IL_007b:  brtrue.s IL_008e

	IL_007d:  ldnull 
	IL_007e:  ldftn int32 class SaryoPhoto.Pipeline::'<Preview>m__0'(class SaryoPhoto.Px)
	IL_0084:  newobj instance void class [mscorlib]System.Func`2<class SaryoPhoto.Px, int32>::'.ctor'(object, native int)
	IL_0089:  stsfld class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> SaryoPhoto.Pipeline::'<>f__am$cache0'
	IL_008e:  ldsfld class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> SaryoPhoto.Pipeline::'<>f__am$cache0'
	IL_0093:  call int32 class [System.Core]System.Linq.Enumerable::Max<class SaryoPhoto.Px> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	IL_0098:  stloc.s 4
	IL_009a:  ldloc.2 
	IL_009b:  ldsfld class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> SaryoPhoto.Pipeline::'<>f__am$cache1'
	IL_00a0:  brtrue.s IL_00b3

	IL_00a2:  ldnull 
	IL_00a3:  ldftn int32 class SaryoPhoto.Pipeline::'<Preview>m__1'(class SaryoPhoto.Px)
	IL_00a9:  newobj instance void class [mscorlib]System.Func`2<class SaryoPhoto.Px, int32>::'.ctor'(object, native int)
	IL_00ae:  stsfld class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> SaryoPhoto.Pipeline::'<>f__am$cache1'
	IL_00b3:  ldsfld class [mscorlib]System.Func`2<class SaryoPhoto.Px,int32> SaryoPhoto.Pipeline::'<>f__am$cache1'
	IL_00b8:  call int32 class [System.Core]System.Linq.Enumerable::Sum<class SaryoPhoto.Px> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,int32>)
	IL_00bd:  ldloc.3 
	IL_00be:  ldloc.2 
	IL_00bf:  callvirt instance int32 class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::get_Count()
	IL_00c4:  ldc.i4.1 
	IL_00c5:  sub 
	IL_00c6:  mul 
	IL_00c7:  add 
	IL_00c8:  stloc.s 5
	IL_00ca:  ldloc.s 5
	IL_00cc:  ldloc.s 4
	IL_00ce:  ldc.i4 137224
	IL_00d3:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32, valuetype [System.Drawing]System.Drawing.Imaging.PixelFormat)
	IL_00d8:  stloc.s 6
	IL_00da:  ldloc.s 6
	IL_00dc:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	IL_00e1:  stloc.s 7
	.try { // 2
	  IL_00e3:  ldloc.s 7
	  IL_00e5:  ldc.i4 236
	  IL_00ea:  ldc.i4 232
	  IL_00ef:  ldc.i4 243
	  IL_00f4:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	  IL_00f9:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	  IL_00fe:  ldc.i4.0 
	  IL_00ff:  stloc.s 8
	  IL_0101:  ldloc.2 
	  IL_0102:  callvirt instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class SaryoPhoto.Px>::GetEnumerator()
	  IL_0107:  stloc.s 10
	  .try { // 1
	    IL_0109:  br IL_0163

	    IL_010e:  ldloca.s 10
	    IL_0110:  call instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoPhoto.Px>::get_Current()
	    IL_0115:  stloc.s 9
	    IL_0117:  ldloc.s 9
	    IL_0119:  ldc.r4 0.
	    IL_011e:  ldc.r4 0.
	    IL_0123:  callvirt instance class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Px::ToBitmap(float32, float32)
	    IL_0128:  stloc.s 11
	    .try { // 0
	      IL_012a:  ldloc.s 7
	      IL_012c:  ldloc.s 11
	      IL_012e:  ldloc.s 8
	      IL_0130:  ldloc.s 4
	      IL_0132:  ldloc.s 9
	      IL_0134:  ldfld int32 SaryoPhoto.Px::H
	      IL_0139:  sub 
	      IL_013a:  ldc.i4.2 
	      IL_013b:  div 
	      IL_013c:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImageUnscaled(class [System.Drawing]System.Drawing.Image, int32, int32)
	      IL_0141:  leave IL_0155

	    } // end .try 0
	    finally  { // 0
	      IL_0146:  ldloc.s 11
	      IL_0148:  brfalse IL_0154

	      IL_014d:  ldloc.s 11
	      IL_014f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_0154:  endfinally 
	    } // end handler 0
	    IL_0155:  ldloc.s 8
	    IL_0157:  ldloc.s 9
	    IL_0159:  ldfld int32 SaryoPhoto.Px::W
	    IL_015e:  ldloc.3 
	    IL_015f:  add 
	    IL_0160:  add 
	    IL_0161:  stloc.s 8
	    IL_0163:  ldloca.s 10
	    IL_0165:  call instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoPhoto.Px>::MoveNext()
	    IL_016a:  brtrue IL_010e

	    IL_016f:  leave IL_0182

	  } // end .try 1
	  finally  { // 1
	    IL_0174:  ldloca.s 10
	    IL_0176:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class SaryoPhoto.Px>
	    IL_017c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0181:  endfinally 
	  } // end handler 1
	  IL_0182:  leave IL_0196

	} // end .try 2
	finally  { // 2
	  IL_0187:  ldloc.s 7
	  IL_0189:  brfalse IL_0195

	  IL_018e:  ldloc.s 7
	  IL_0190:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0195:  endfinally 
	} // end handler 2
	IL_0196:  ldloc.s 5
	IL_0198:  ldloc.s 4
	IL_019a:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_019f:  ldarg.s 4
	IL_01a1:  bgt IL_01a9

	IL_01a6:  ldloc.s 6
	IL_01a8:  ret 
	IL_01a9:  ldloc.s 6
	IL_01ab:  ldarg.s 4
	IL_01ad:  call class [System.Drawing]System.Drawing.Bitmap class SaryoPhoto.Img::Shrink(class [System.Drawing]System.Drawing.Image, int32)
	IL_01b2:  stloc.s 12
	IL_01b4:  ldloc.s 6
	IL_01b6:  callvirt instance void class [System.Drawing]System.Drawing.Image::Dispose()
	IL_01bb:  ldloc.s 12
	IL_01bd:  ret 
    } // end of method Pipeline::Preview

    // method line 52
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x6060
	// Code size 120 (0x78)
	.maxstack 4
	IL_0000:  ldc.i4.4 
	IL_0001:  newarr [System.Drawing]System.Drawing.PointF
	IL_0006:  dup 
	IL_0007:  ldc.i4.0 
	IL_0008:  ldelema [System.Drawing]System.Drawing.PointF
	IL_000d:  ldc.r4 0.
	IL_0012:  ldc.r4 0.
	IL_0017:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_001c:  stobj [System.Drawing]System.Drawing.PointF
	IL_0021:  dup 
	IL_0022:  ldc.i4.1 
	IL_0023:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0028:  ldc.r4 1.
	IL_002d:  ldc.r4 0.
	IL_0032:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0037:  stobj [System.Drawing]System.Drawing.PointF
	IL_003c:  dup 
	IL_003d:  ldc.i4.2 
	IL_003e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0043:  ldc.r4 1.
	IL_0048:  ldc.r4 1.
	IL_004d:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0052:  stobj [System.Drawing]System.Drawing.PointF
	IL_0057:  dup 
	IL_0058:  ldc.i4.3 
	IL_0059:  ldelema [System.Drawing]System.Drawing.PointF
	IL_005e:  ldc.r4 0.
	IL_0063:  ldc.r4 1.
	IL_0068:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_006d:  stobj [System.Drawing]System.Drawing.PointF
	IL_0072:  stsfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Pipeline::Unit
	IL_0077:  ret 
    } // end of method Pipeline::.cctor

    // method line 53
    .method public static hidebysig 
           default int32 '<Preview>m__0' (class SaryoPhoto.Px x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x60e4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoPhoto.Px::H
	IL_0006:  ret 
    } // end of method Pipeline::<Preview>m__0

    // method line 54
    .method public static hidebysig 
           default int32 '<Preview>m__1' (class SaryoPhoto.Px x)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x60ec
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 SaryoPhoto.Px::W
	IL_0006:  ret 
    } // end of method Pipeline::<Preview>m__1

  .class nested public auto ansi sealed beforefieldinit '<ToPx>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  int32 w
    .field  public  int32 h

    // method line 285
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x60f4
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <ToPx>c__AnonStorey0::.ctor

    // method line 286
    .method public hidebysig 
           instance default valuetype [System.Drawing]System.Drawing.PointF '<>m__0' (valuetype [System.Drawing]System.Drawing.PointF q)  cil managed 
    {
        // Method begins at RVA 0x60fc
	// Code size 36 (0x24)
	.maxstack 8
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  ldarg.0 
	IL_0008:  ldfld int32 SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'::w
	IL_000d:  conv.r4 
	IL_000e:  mul 
	IL_000f:  ldarga.s 1
	IL_0011:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0016:  ldarg.0 
	IL_0017:  ldfld int32 SaryoPhoto.Pipeline/'<ToPx>c__AnonStorey0'::h
	IL_001c:  conv.r4 
	IL_001d:  mul 
	IL_001e:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0023:  ret 
    } // end of method <ToPx>c__AnonStorey0::<>m__0

  } // end of class <ToPx>c__AnonStorey0

  .class nested public auto ansi sealed beforefieldinit '<Pages>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class SaryoPhoto.Px img

    // method line 287
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x6121
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Pages>c__AnonStorey1::.ctor

    // method line 288
    .method public hidebysig 
           instance default class SaryoPhoto.Px '<>m__0' (valuetype [System.Drawing]System.Drawing.PointF[] q)  cil managed 
    {
        // Method begins at RVA 0x612c
	// Code size 34 (0x22)
	.maxstack 4
	.locals init (
		valuetype [System.Drawing]System.Drawing.Size	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  call valuetype [System.Drawing]System.Drawing.Size class SaryoPhoto.Img::QuadSize(valuetype [System.Drawing]System.Drawing.PointF[])
	IL_0006:  stloc.0 
	IL_0007:  ldarg.0 
	IL_0008:  ldfld class SaryoPhoto.Px SaryoPhoto.Pipeline/'<Pages>c__AnonStorey1'::img
	IL_000d:  ldarg.1 
	IL_000e:  ldloca.s 0
	IL_0010:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_0015:  ldloca.s 0
	IL_0017:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	IL_001c:  call class SaryoPhoto.Px class SaryoPhoto.Img::Warp(class SaryoPhoto.Px, valuetype [System.Drawing]System.Drawing.PointF[], int32, int32)
	IL_0021:  ret 
    } // end of method <Pages>c__AnonStorey1::<>m__0

  } // end of class <Pages>c__AnonStorey1

  .class nested public auto ansi sealed beforefieldinit '<Preview>c__AnonStorey2'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  bool bw
    .field  public  class SaryoPhoto.Options o

    // method line 289
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x615a
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <Preview>c__AnonStorey2::.ctor

    // method line 290
    .method public hidebysig 
           instance default class SaryoPhoto.Px '<>m__0' (class SaryoPhoto.Px pg)  cil managed 
    {
        // Method begins at RVA 0x6164
	// Code size 64 (0x40)
	.maxstack 3
	.locals init (
		class SaryoPhoto.Px	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::bw
	IL_0006:  brfalse IL_0021

	IL_000b:  ldarg.1 
	IL_000c:  ldarg.0 
	IL_000d:  ldfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_0012:  ldfld int32 SaryoPhoto.Options::BwStrength
	IL_0017:  call class SaryoPhoto.Px class SaryoPhoto.Img::EnhanceBW(class SaryoPhoto.Px, int32)
	IL_001c:  br IL_003d

	IL_0021:  ldarg.1 
	IL_0022:  ldarg.0 
	IL_0023:  ldfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_0028:  ldfld bool SaryoPhoto.Options::Even
	IL_002d:  ldarg.0 
	IL_002e:  ldfld class SaryoPhoto.Options SaryoPhoto.Pipeline/'<Preview>c__AnonStorey2'::o
	IL_0033:  ldfld bool SaryoPhoto.Options::Whiten
	IL_0038:  call class SaryoPhoto.Px class SaryoPhoto.Img::EnhanceColor(class SaryoPhoto.Px, bool, bool)
	IL_003d:  stloc.0 
	IL_003e:  ldloc.0 
	IL_003f:  ret 
    } // end of method <Preview>c__AnonStorey2::<>m__0

  } // end of class <Preview>c__AnonStorey2

  } // end of class SaryoPhoto.Pipeline
}

.namespace SaryoPhoto
{
  .class public auto ansi beforefieldinit Canvas
  	extends [System.Windows.Forms]System.Windows.Forms.Control
  {
    .field  public  class [System.Drawing]System.Drawing.Bitmap img
    .field  public  class [System.Drawing]System.Drawing.Bitmap disp
    .field  public  class SaryoPhoto.Photo ph
    .field  public  valuetype [System.Drawing]System.Drawing.RectangleF ir
    .field  public  int32 drag
    .field  public  int32 hover
    .field  public  int32 sel
    .field  public  bool ShowGutter
    .field  public  float32 MarginPct
    .field  public  class [mscorlib]System.Action PointsChanged
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class [mscorlib]System.Diagnostics.DebuggerBrowsableAttribute::'.ctor'(valuetype [mscorlib]System.Diagnostics.DebuggerBrowsableState) =  (01 00 00 00 00 00 00 00 ) // ........

    .field  public  class [System.Drawing]System.Drawing.Image Badge

    // method line 108
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xa6d4
	// Code size 96 (0x60)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  ldc.i4.m1 
	IL_0002:  stfld int32 SaryoPhoto.Canvas::drag
	IL_0007:  ldarg.0 
	IL_0008:  ldc.i4.m1 
	IL_0009:  stfld int32 SaryoPhoto.Canvas::hover
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4.m1 
	IL_0010:  stfld int32 SaryoPhoto.Canvas::sel
	IL_0015:  ldarg.0 
	IL_0016:  ldc.i4.1 
	IL_0017:  stfld bool SaryoPhoto.Canvas::ShowGutter
	IL_001c:  ldarg.0 
	IL_001d:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::'.ctor'()
	IL_0022:  ldarg.0 
	IL_0023:  ldc.i4.1 
	IL_0024:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_DoubleBuffered(bool)
	IL_0029:  ldarg.0 
	IL_002a:  ldc.i4 139282
	IL_002f:  ldc.i4.1 
	IL_0030:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::SetStyle(valuetype [System.Windows.Forms]System.Windows.Forms.ControlStyles, bool)
	IL_0035:  ldarg.0 
	IL_0036:  ldc.i4 244
	IL_003b:  ldc.i4 241
	IL_0040:  ldc.i4 248
	IL_0045:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_004a:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_BackColor(valuetype [System.Drawing]System.Drawing.Color)
	IL_004f:  ldarg.0 
	IL_0050:  ldstr "badge.png"
	IL_0055:  call class [System.Drawing]System.Drawing.Image class Themed.Th::Resource(string)
	IL_005a:  stfld class [System.Drawing]System.Drawing.Image SaryoPhoto.Canvas::Badge
	IL_005f:  ret 
    } // end of method Canvas::.ctor

    // method line 109
    .method public hidebysig specialname 
           instance default void add_PointsChanged (class [mscorlib]System.Action 'value')  cil managed 
    {
        // Method begins at RVA 0xa740
	// Code size 42 (0x2a)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Action	V_0,
		class [mscorlib]System.Action	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  stloc.1 
	IL_0009:  ldarg.0 
	IL_000a:  ldflda class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_000f:  ldloc.1 
	IL_0010:  ldarg.1 
	IL_0011:  call class [mscorlib]System.Delegate class [mscorlib]System.Delegate::Combine(class [mscorlib]System.Delegate, class [mscorlib]System.Delegate)
	IL_0016:  castclass [mscorlib]System.Action
	IL_001b:  ldloc.0 
	IL_001c:  call !!0 class [mscorlib]System.Threading.Interlocked::CompareExchange<class [mscorlib]System.Action> ([out] !!0&, !!0, !!0)
	IL_0021:  stloc.0 
	IL_0022:  ldloc.0 
	IL_0023:  ldloc.1 
	IL_0024:  bne.un IL_0007

	IL_0029:  ret 
    } // end of method Canvas::add_PointsChanged

    // method line 110
    .method public hidebysig specialname 
           instance default void remove_PointsChanged (class [mscorlib]System.Action 'value')  cil managed 
    {
        // Method begins at RVA 0xa778
	// Code size 42 (0x2a)
	.maxstack 3
	.locals init (
		class [mscorlib]System.Action	V_0,
		class [mscorlib]System.Action	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  stloc.1 
	IL_0009:  ldarg.0 
	IL_000a:  ldflda class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_000f:  ldloc.1 
	IL_0010:  ldarg.1 
	IL_0011:  call class [mscorlib]System.Delegate class [mscorlib]System.Delegate::Remove(class [mscorlib]System.Delegate, class [mscorlib]System.Delegate)
	IL_0016:  castclass [mscorlib]System.Action
	IL_001b:  ldloc.0 
	IL_001c:  call !!0 class [mscorlib]System.Threading.Interlocked::CompareExchange<class [mscorlib]System.Action> ([out] !!0&, !!0, !!0)
	IL_0021:  stloc.0 
	IL_0022:  ldloc.0 
	IL_0023:  ldloc.1 
	IL_0024:  bne.un IL_0007

	IL_0029:  ret 
    } // end of method Canvas::remove_PointsChanged

    // method line 111
    .method public hidebysig 
           instance default void SetImage (class [System.Drawing]System.Drawing.Bitmap b, class SaryoPhoto.Photo p)  cil managed 
    {
        // Method begins at RVA 0xa7ae
	// Code size 41 (0x29)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_0007:  ldarg.0 
	IL_0008:  ldarg.2 
	IL_0009:  stfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_000e:  ldarg.0 
	IL_000f:  ldc.i4.m1 
	IL_0010:  stfld int32 SaryoPhoto.Canvas::drag
	IL_0015:  ldarg.0 
	IL_0016:  ldc.i4.m1 
	IL_0017:  stfld int32 SaryoPhoto.Canvas::sel
	IL_001c:  ldarg.0 
	IL_001d:  call instance void class SaryoPhoto.Canvas::MakeDisp()
	IL_0022:  ldarg.0 
	IL_0023:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0028:  ret 
    } // end of method Canvas::SetImage

    // method line 112
    .method public virtual hidebysig 
           instance default void OnResize (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0xa7d8
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnResize(class [mscorlib]System.EventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class SaryoPhoto.Canvas::MakeDisp()
	IL_000d:  ret 
    } // end of method Canvas::OnResize

    // method line 113
    .method public hidebysig 
           instance default void MakeDisp ()  cil managed 
    {
        // Method begins at RVA 0xa7e8
	// Code size 331 (0x14b)
	.maxstack 6
	.locals init (
		float32	V_0,
		float32	V_1,
		float32	V_2,
		float32	V_3,
		class [System.Drawing]System.Drawing.Graphics	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_0006:  brfalse IL_001d

	IL_000b:  ldarg.0 
	IL_000c:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_0011:  callvirt instance void class [System.Drawing]System.Drawing.Image::Dispose()
	IL_0016:  ldarg.0 
	IL_0017:  ldnull 
	IL_0018:  stfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_001d:  ldarg.0 
	IL_001e:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_0023:  brfalse IL_0042

	IL_0028:  ldarg.0 
	IL_0029:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_002e:  ldc.i4.s 0x14
	IL_0030:  blt IL_0042

	IL_0035:  ldarg.0 
	IL_0036:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_003b:  ldc.i4.s 0x14
	IL_003d:  bge IL_0043

	IL_0042:  ret 
	IL_0043:  ldc.r4 14.
	IL_0048:  stloc.0 
	IL_0049:  ldarg.0 
	IL_004a:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_004f:  conv.r4 
	IL_0050:  ldc.r4 2.
	IL_0055:  ldloc.0 
	IL_0056:  mul 
	IL_0057:  sub 
	IL_0058:  ldarg.0 
	IL_0059:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_005e:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0063:  conv.r4 
	IL_0064:  div 
	IL_0065:  ldarg.0 
	IL_0066:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_006b:  conv.r4 
	IL_006c:  ldc.r4 2.
	IL_0071:  ldloc.0 
	IL_0072:  mul 
	IL_0073:  sub 
	IL_0074:  ldarg.0 
	IL_0075:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_007a:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_007f:  conv.r4 
	IL_0080:  div 
	IL_0081:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_0086:  stloc.1 
	IL_0087:  ldarg.0 
	IL_0088:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_008d:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_0092:  conv.r4 
	IL_0093:  ldloc.1 
	IL_0094:  mul 
	IL_0095:  stloc.2 
	IL_0096:  ldarg.0 
	IL_0097:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_009c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_00a1:  conv.r4 
	IL_00a2:  ldloc.1 
	IL_00a3:  mul 
	IL_00a4:  stloc.3 
	IL_00a5:  ldarg.0 
	IL_00a6:  ldarg.0 
	IL_00a7:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_00ac:  conv.r4 
	IL_00ad:  ldloc.2 
	IL_00ae:  sub 
	IL_00af:  ldc.r4 2.
	IL_00b4:  div 
	IL_00b5:  ldarg.0 
	IL_00b6:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_00bb:  conv.r4 
	IL_00bc:  ldloc.3 
	IL_00bd:  sub 
	IL_00be:  ldc.r4 2.
	IL_00c3:  div 
	IL_00c4:  ldloc.2 
	IL_00c5:  ldloc.3 
	IL_00c6:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00cb:  stfld valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_00d0:  ldarg.0 
	IL_00d1:  ldc.i4.1 
	IL_00d2:  ldloc.2 
	IL_00d3:  conv.r8 
	IL_00d4:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_00d9:  conv.i4 
	IL_00da:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_00df:  ldc.i4.1 
	IL_00e0:  ldloc.3 
	IL_00e1:  conv.r8 
	IL_00e2:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_00e7:  conv.i4 
	IL_00e8:  call int32 class [mscorlib]System.Math::Max(int32, int32)
	IL_00ed:  newobj instance void class [System.Drawing]System.Drawing.Bitmap::'.ctor'(int32, int32)
	IL_00f2:  stfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_00f7:  ldarg.0 
	IL_00f8:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_00fd:  call class [System.Drawing]System.Drawing.Graphics class [System.Drawing]System.Drawing.Graphics::FromImage(class [System.Drawing]System.Drawing.Image)
	IL_0102:  stloc.s 4
	.try { // 0
	  IL_0104:  ldloc.s 4
	  IL_0106:  ldc.i4.6 
	  IL_0107:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	  IL_010c:  ldloc.s 4
	  IL_010e:  ldarg.0 
	  IL_010f:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	  IL_0114:  ldc.i4.0 
	  IL_0115:  ldc.i4.0 
	  IL_0116:  ldarg.0 
	  IL_0117:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	  IL_011c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	  IL_0121:  ldarg.0 
	  IL_0122:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	  IL_0127:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	  IL_012c:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_0131:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.Rectangle)
	  IL_0136:  leave IL_014a

	} // end .try 0
	finally  { // 0
	  IL_013b:  ldloc.s 4
	  IL_013d:  brfalse IL_0149

	  IL_0142:  ldloc.s 4
	  IL_0144:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0149:  endfinally 
	} // end handler 0
	IL_014a:  ret 
    } // end of method Canvas::MakeDisp

    // method line 114
    .method public hidebysig 
           instance default valuetype [System.Drawing]System.Drawing.PointF ToScreen (valuetype [System.Drawing]System.Drawing.PointF n)  cil managed 
    {
        // Method begins at RVA 0xa950
	// Code size 68 (0x44)
	.maxstack 4
	IL_0000:  ldarg.0 
	IL_0001:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0006:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_000b:  ldarga.s 1
	IL_000d:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0012:  ldarg.0 
	IL_0013:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0018:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_001d:  mul 
	IL_001e:  add 
	IL_001f:  ldarg.0 
	IL_0020:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0025:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_002a:  ldarga.s 1
	IL_002c:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0031:  ldarg.0 
	IL_0032:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0037:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_003c:  mul 
	IL_003d:  add 
	IL_003e:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0043:  ret 
    } // end of method Canvas::ToScreen

    // method line 115
    .method public hidebysig 
           instance default valuetype [System.Drawing]System.Drawing.PointF ToNorm (valuetype [System.Drawing]System.Drawing.Point p)  cil managed 
    {
        // Method begins at RVA 0xa9a0
	// Code size 80 (0x50)
	.maxstack 3
	IL_0000:  ldarga.s 1
	IL_0002:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_X()
	IL_0007:  conv.r4 
	IL_0008:  ldarg.0 
	IL_0009:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_000e:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0013:  sub 
	IL_0014:  ldarg.0 
	IL_0015:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_001a:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_001f:  div 
	IL_0020:  call float32 class SaryoPhoto.Canvas::Clamp(float32)
	IL_0025:  ldarga.s 1
	IL_0027:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_Y()
	IL_002c:  conv.r4 
	IL_002d:  ldarg.0 
	IL_002e:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0033:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0038:  sub 
	IL_0039:  ldarg.0 
	IL_003a:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_003f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0044:  div 
	IL_0045:  call float32 class SaryoPhoto.Canvas::Clamp(float32)
	IL_004a:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_004f:  ret 
    } // end of method Canvas::ToNorm

    // method line 116
    .method public static hidebysig 
           default float32 Clamp (float32 v)  cil managed 
    {
        // Method begins at RVA 0xa9fc
	// Code size 44 (0x2c)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldc.r4 0.
	IL_0006:  bge.un IL_0015

	IL_000b:  ldc.r4 0.
	IL_0010:  br IL_002b

	IL_0015:  ldarg.0 
	IL_0016:  ldc.r4 1.
	IL_001b:  ble.un IL_002a

	IL_0020:  ldc.r4 1.
	IL_0025:  br IL_002b

	IL_002a:  ldarg.0 
	IL_002b:  ret 
    } // end of method Canvas::Clamp

    // method line 117
    .method public hidebysig 
           instance default class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> Handles ()  cil managed 
    {
        // Method begins at RVA 0xaa29
	// Code size 51 (0x33)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld bool SaryoPhoto.Canvas::ShowGutter
	IL_0006:  brfalse IL_0021

	IL_000b:  ldc.i4.6 
	IL_000c:  newarr [mscorlib]System.Int32
	IL_0011:  dup 
	IL_0012:  ldtoken field valuetype '<PrivateImplementationDetails>'/'$ArrayType=24' '<PrivateImplementationDetails>'::'$field-DB17E883A647963A26D973378923EF4649801319'
	IL_0017:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_001c:  br IL_0032

	IL_0021:  ldc.i4.4 
	IL_0022:  newarr [mscorlib]System.Int32
	IL_0027:  dup 
	IL_0028:  ldtoken field valuetype '<PrivateImplementationDetails>'/'$ArrayType=16' '<PrivateImplementationDetails>'::'$field-B7463E121B746C9C4CAE4787FEB60ED0706BA039'
	IL_002d:  call void class [mscorlib]System.Runtime.CompilerServices.RuntimeHelpers::InitializeArray(class [mscorlib]System.Array, valuetype [mscorlib]System.RuntimeFieldHandle)
	IL_0032:  ret 
    } // end of method Canvas::Handles

    // method line 118
    .method public hidebysig 
           instance default int32 HitTest (valuetype [System.Drawing]System.Drawing.Point p)  cil managed 
    {
        // Method begins at RVA 0xaa60
	// Code size 209 (0xd1)
	.maxstack 4
	.locals init (
		int32	V_0,
		float64	V_1,
		int32	V_2,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<int32>	V_3,
		valuetype [System.Drawing]System.Drawing.PointF	V_4,
		float64	V_5)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0006:  brfalse IL_001b

	IL_000b:  ldarg.0 
	IL_000c:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0011:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0016:  brtrue IL_001d

	IL_001b:  ldc.i4.m1 
	IL_001c:  ret 
	IL_001d:  ldc.i4.m1 
	IL_001e:  stloc.0 
	IL_001f:  ldc.r8 324.
	IL_0028:  stloc.1 
	IL_0029:  ldarg.0 
	IL_002a:  call instance class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> class SaryoPhoto.Canvas::Handles()
	IL_002f:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<int32>::GetEnumerator()
	IL_0034:  stloc.3 
	.try { // 0
	  IL_0035:  br IL_00b2

	  IL_003a:  ldloc.3 
	  IL_003b:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<int32>::get_Current()
	  IL_0040:  stloc.2 
	  IL_0041:  ldarg.0 
	  IL_0042:  ldarg.0 
	  IL_0043:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	  IL_0048:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	  IL_004d:  ldloc.2 
	  IL_004e:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_0053:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_0058:  call instance valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::ToScreen(valuetype [System.Drawing]System.Drawing.PointF)
	  IL_005d:  stloc.s 4
	  IL_005f:  ldloca.s 4
	  IL_0061:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	  IL_0066:  ldarga.s 1
	  IL_0068:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_X()
	  IL_006d:  conv.r4 
	  IL_006e:  sub 
	  IL_006f:  ldloca.s 4
	  IL_0071:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	  IL_0076:  ldarga.s 1
	  IL_0078:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_X()
	  IL_007d:  conv.r4 
	  IL_007e:  sub 
	  IL_007f:  mul 
	  IL_0080:  ldloca.s 4
	  IL_0082:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	  IL_0087:  ldarga.s 1
	  IL_0089:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_Y()
	  IL_008e:  conv.r4 
	  IL_008f:  sub 
	  IL_0090:  ldloca.s 4
	  IL_0092:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	  IL_0097:  ldarga.s 1
	  IL_0099:  call instance int32 valuetype [System.Drawing]System.Drawing.Point::get_Y()
	  IL_009e:  conv.r4 
	  IL_009f:  sub 
	  IL_00a0:  mul 
	  IL_00a1:  add 
	  IL_00a2:  conv.r8 
	  IL_00a3:  stloc.s 5
	  IL_00a5:  ldloc.s 5
	  IL_00a7:  ldloc.1 
	  IL_00a8:  bge.un IL_00b2

	  IL_00ad:  ldloc.s 5
	  IL_00af:  stloc.1 
	  IL_00b0:  ldloc.2 
	  IL_00b1:  stloc.0 
	  IL_00b2:  ldloc.3 
	  IL_00b3:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_00b8:  brtrue IL_003a

	  IL_00bd:  leave IL_00cf

	} // end .try 0
	finally  { // 0
	  IL_00c2:  ldloc.3 
	  IL_00c3:  brfalse IL_00ce

	  IL_00c8:  ldloc.3 
	  IL_00c9:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00ce:  endfinally 
	} // end handler 0
	IL_00cf:  ldloc.0 
	IL_00d0:  ret 
    } // end of method Canvas::HitTest

    // method line 119
    .method public virtual hidebysig 
           instance default void OnMouseDown (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xab50
	// Code size 68 (0x44)
	.maxstack 3
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseDown(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::Focus()
	IL_000d:  pop 
	IL_000e:  ldarg.1 
	IL_000f:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.MouseButtons class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Button()
	IL_0014:  ldc.i4 1048576
	IL_0019:  beq IL_001f

	IL_001e:  ret 
	IL_001f:  ldarg.0 
	IL_0020:  ldarg.0 
	IL_0021:  ldarg.1 
	IL_0022:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_0027:  call instance int32 class SaryoPhoto.Canvas::HitTest(valuetype [System.Drawing]System.Drawing.Point)
	IL_002c:  stfld int32 SaryoPhoto.Canvas::drag
	IL_0031:  ldarg.0 
	IL_0032:  ldarg.0 
	IL_0033:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0038:  stfld int32 SaryoPhoto.Canvas::sel
	IL_003d:  ldarg.0 
	IL_003e:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0043:  ret 
    } // end of method Canvas::OnMouseDown

    // method line 120
    .method public virtual hidebysig 
           instance default void OnMouseMove (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xaba0
	// Code size 191 (0xbf)
	.maxstack 3
	.locals init (
		valuetype [System.Drawing]System.Drawing.PointF	V_0,
		int32	V_1)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseMove(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_000d:  ldc.i4.0 
	IL_000e:  blt IL_007c

	IL_0013:  ldarg.0 
	IL_0014:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0019:  brfalse IL_007c

	IL_001e:  ldarg.0 
	IL_001f:  ldarg.1 
	IL_0020:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_0025:  call instance valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::ToNorm(valuetype [System.Drawing]System.Drawing.Point)
	IL_002a:  stloc.0 
	IL_002b:  ldarg.0 
	IL_002c:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0031:  ldc.i4.1 
	IL_0032:  beq IL_0043

	IL_0037:  ldarg.0 
	IL_0038:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_003d:  ldc.i4.4 
	IL_003e:  bne.un IL_0055

	IL_0043:  ldarg.0 
	IL_0044:  ldarg.0 
	IL_0045:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_004a:  ldloc.0 
	IL_004b:  call instance void class SaryoPhoto.Canvas::MoveGutter(int32, valuetype [System.Drawing]System.Drawing.PointF)
	IL_0050:  br IL_0071

	IL_0055:  ldarg.0 
	IL_0056:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_005b:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0060:  ldarg.0 
	IL_0061:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0066:  ldelema [System.Drawing]System.Drawing.PointF
	IL_006b:  ldloc.0 
	IL_006c:  stobj [System.Drawing]System.Drawing.PointF
	IL_0071:  ldarg.0 
	IL_0072:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0077:  br IL_00be

	IL_007c:  ldarg.0 
	IL_007d:  ldarg.1 
	IL_007e:  callvirt instance valuetype [System.Drawing]System.Drawing.Point class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs::get_Location()
	IL_0083:  call instance int32 class SaryoPhoto.Canvas::HitTest(valuetype [System.Drawing]System.Drawing.Point)
	IL_0088:  stloc.1 
	IL_0089:  ldloc.1 
	IL_008a:  ldarg.0 
	IL_008b:  ldfld int32 SaryoPhoto.Canvas::hover
	IL_0090:  beq IL_00be

	IL_0095:  ldarg.0 
	IL_0096:  ldloc.1 
	IL_0097:  stfld int32 SaryoPhoto.Canvas::hover
	IL_009c:  ldarg.0 
	IL_009d:  ldloc.1 
	IL_009e:  ldc.i4.0 
	IL_009f:  blt IL_00ae

	IL_00a4:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_SizeAll()
	IL_00a9:  br IL_00b3

	IL_00ae:  call class [System.Windows.Forms]System.Windows.Forms.Cursor class [System.Windows.Forms]System.Windows.Forms.Cursors::get_Default()
	IL_00b3:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.Control::set_Cursor(class [System.Windows.Forms]System.Windows.Forms.Cursor)
	IL_00b8:  ldarg.0 
	IL_00b9:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_00be:  ret 
    } // end of method Canvas::OnMouseMove

    // method line 121
    .method public hidebysig 
           instance default void MoveGutter (int32 i, valuetype [System.Drawing]System.Drawing.PointF n)  cil managed 
    {
        // Method begins at RVA 0xac6c
	// Code size 301 (0x12d)
	.maxstack 5
	.locals init (
		valuetype [System.Drawing]System.Drawing.PointF	V_0,
		valuetype [System.Drawing]System.Drawing.PointF	V_1,
		float32	V_2,
		float32	V_3,
		float32	V_4,
		float32	V_5)
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  bne.un IL_0022

	IL_0007:  ldarg.0 
	IL_0008:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_000d:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0012:  ldc.i4.0 
	IL_0013:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0018:  ldobj [System.Drawing]System.Drawing.PointF
	IL_001d:  br IL_0038

	IL_0022:  ldarg.0 
	IL_0023:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0028:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_002d:  ldc.i4.5 
	IL_002e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0033:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0038:  stloc.0 
	IL_0039:  ldarg.1 
	IL_003a:  ldc.i4.1 
	IL_003b:  bne.un IL_005b

	IL_0040:  ldarg.0 
	IL_0041:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0046:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_004b:  ldc.i4.2 
	IL_004c:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0051:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0056:  br IL_0071

	IL_005b:  ldarg.0 
	IL_005c:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0061:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0066:  ldc.i4.3 
	IL_0067:  ldelema [System.Drawing]System.Drawing.PointF
	IL_006c:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0071:  stloc.1 
	IL_0072:  ldloca.s 1
	IL_0074:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0079:  ldloca.s 0
	IL_007b:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0080:  sub 
	IL_0081:  stloc.2 
	IL_0082:  ldloca.s 1
	IL_0084:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0089:  ldloca.s 0
	IL_008b:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0090:  sub 
	IL_0091:  stloc.3 
	IL_0092:  ldloc.2 
	IL_0093:  ldloc.2 
	IL_0094:  mul 
	IL_0095:  ldloc.3 
	IL_0096:  ldloc.3 
	IL_0097:  mul 
	IL_0098:  add 
	IL_0099:  stloc.s 4
	IL_009b:  ldloc.s 4
	IL_009d:  conv.r8 
	IL_009e:  ldc.r8 1.0000000000000001e-09
	IL_00a7:  bge.un IL_00ad

	IL_00ac:  ret 
	IL_00ad:  ldarga.s 2
	IL_00af:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_00b4:  ldloca.s 0
	IL_00b6:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_00bb:  sub 
	IL_00bc:  ldloc.2 
	IL_00bd:  mul 
	IL_00be:  ldarga.s 2
	IL_00c0:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00c5:  ldloca.s 0
	IL_00c7:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00cc:  sub 
	IL_00cd:  ldloc.3 
	IL_00ce:  mul 
	IL_00cf:  add 
	IL_00d0:  ldloc.s 4
	IL_00d2:  div 
	IL_00d3:  stloc.s 5
	IL_00d5:  ldc.r4 0.029999999329447746
	IL_00da:  ldc.r4 0.97000002861022949
	IL_00df:  ldloc.s 5
	IL_00e1:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_00e6:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_00eb:  stloc.s 5
	IL_00ed:  ldarg.0 
	IL_00ee:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_00f3:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00f8:  ldarg.1 
	IL_00f9:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00fe:  ldloca.s 0
	IL_0100:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0105:  ldloc.2 
	IL_0106:  ldloc.s 5
	IL_0108:  mul 
	IL_0109:  add 
	IL_010a:  ldloca.s 0
	IL_010c:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0111:  ldloc.3 
	IL_0112:  ldloc.s 5
	IL_0114:  mul 
	IL_0115:  add 
	IL_0116:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_011b:  stobj [System.Drawing]System.Drawing.PointF
	IL_0120:  ldarg.0 
	IL_0121:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0126:  ldc.i4.1 
	IL_0127:  stfld bool SaryoPhoto.Photo::GutterSet
	IL_012c:  ret 
    } // end of method Canvas::MoveGutter

    // method line 122
    .method public virtual hidebysig 
           instance default void OnMouseUp (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xada8
	// Code size 265 (0x109)
	.maxstack 5
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnMouseUp(class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_000d:  ldc.i4.0 
	IL_000e:  blt IL_0108

	IL_0013:  ldarg.0 
	IL_0014:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0019:  ldc.i4.1 
	IL_001a:  beq IL_00e5

	IL_001f:  ldarg.0 
	IL_0020:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0025:  ldc.i4.4 
	IL_0026:  beq IL_00e5

	IL_002b:  ldarg.0 
	IL_002c:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0031:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0036:  ldc.i4.1 
	IL_0037:  ldelema [System.Drawing]System.Drawing.PointF
	IL_003c:  ldarg.0 
	IL_003d:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0042:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0047:  ldc.i4.0 
	IL_0048:  ldelema [System.Drawing]System.Drawing.PointF
	IL_004d:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0052:  ldarg.0 
	IL_0053:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0058:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_005d:  ldc.i4.2 
	IL_005e:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0063:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0068:  ldarg.0 
	IL_0069:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_006e:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0073:  ldc.i4.1 
	IL_0074:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0079:  ldobj [System.Drawing]System.Drawing.PointF
	IL_007e:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::Along(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_0083:  stobj [System.Drawing]System.Drawing.PointF
	IL_0088:  ldarg.0 
	IL_0089:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_008e:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0093:  ldc.i4.4 
	IL_0094:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0099:  ldarg.0 
	IL_009a:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_009f:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00a4:  ldc.i4.5 
	IL_00a5:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00aa:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00af:  ldarg.0 
	IL_00b0:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_00b5:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00ba:  ldc.i4.3 
	IL_00bb:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00c0:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_00cb:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00d0:  ldc.i4.4 
	IL_00d1:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00d6:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00db:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::Along(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_00e0:  stobj [System.Drawing]System.Drawing.PointF
	IL_00e5:  ldarg.0 
	IL_00e6:  ldc.i4.m1 
	IL_00e7:  stfld int32 SaryoPhoto.Canvas::drag
	IL_00ec:  ldarg.0 
	IL_00ed:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_00f2:  ldarg.0 
	IL_00f3:  ldfld class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_00f8:  brfalse IL_0108

	IL_00fd:  ldarg.0 
	IL_00fe:  ldfld class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_0103:  callvirt instance void class [mscorlib]System.Action::Invoke()
	IL_0108:  ret 
    } // end of method Canvas::OnMouseUp

    // method line 123
    .method public virtual hidebysig 
           instance default bool IsInputKey (valuetype [System.Windows.Forms]System.Windows.Forms.Keys k)  cil managed 
    {
        // Method begins at RVA 0xaec0
	// Code size 51 (0x33)
	.maxstack 2
	.locals init (
		valuetype [System.Windows.Forms]System.Windows.Forms.Keys	V_0)
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4 65535
	IL_0006:  and 
	IL_0007:  stloc.0 
	IL_0008:  ldloc.0 
	IL_0009:  ldc.i4.s 0x25
	IL_000b:  beq IL_0031

	IL_0010:  ldloc.0 
	IL_0011:  ldc.i4.s 0x27
	IL_0013:  beq IL_0031

	IL_0018:  ldloc.0 
	IL_0019:  ldc.i4.s 0x26
	IL_001b:  beq IL_0031

	IL_0020:  ldloc.0 
	IL_0021:  ldc.i4.s 0x28
	IL_0023:  beq IL_0031

	IL_0028:  ldarg.0 
	IL_0029:  ldarg.1 
	IL_002a:  call instance bool class [System.Windows.Forms]System.Windows.Forms.Control::IsInputKey(valuetype [System.Windows.Forms]System.Windows.Forms.Keys)
	IL_002f:  br.s IL_0032

	IL_0031:  ldc.i4.1 
	IL_0032:  ret 
    } // end of method Canvas::IsInputKey

    // method line 124
    .method public virtual hidebysig 
           instance default void OnKeyDown (class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xaf00
	// Code size 564 (0x234)
	.maxstack 5
	.locals init (
		float32	V_0,
		float32	V_1,
		float32	V_2,
		valuetype [System.Drawing]System.Drawing.PointF	V_3,
		valuetype [System.Drawing]System.Drawing.PointF	V_4)
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::OnKeyDown(class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs)
	IL_0007:  ldarg.0 
	IL_0008:  ldfld int32 SaryoPhoto.Canvas::sel
	IL_000d:  ldc.i4.0 
	IL_000e:  blt IL_0043

	IL_0013:  ldarg.0 
	IL_0014:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0019:  brfalse IL_0043

	IL_001e:  ldarg.0 
	IL_001f:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0024:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0029:  brfalse IL_0043

	IL_002e:  ldarg.0 
	IL_002f:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0034:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0039:  ldc.r4 1.
	IL_003e:  bge.un IL_0044

	IL_0043:  ret 
	IL_0044:  ldarg.1 
	IL_0045:  callvirt instance bool class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_Shift()
	IL_004a:  brfalse IL_0055

	IL_004f:  ldc.i4.6 
	IL_0050:  br IL_0056

	IL_0055:  ldc.i4.1 
	IL_0056:  conv.r4 
	IL_0057:  stloc.0 
	IL_0058:  ldc.r4 0.
	IL_005d:  stloc.1 
	IL_005e:  ldc.r4 0.
	IL_0063:  stloc.2 
	IL_0064:  ldarg.1 
	IL_0065:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.Keys class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_KeyCode()
	IL_006a:  ldc.i4.s 0x25
	IL_006c:  bne.un IL_0079

	IL_0071:  ldloc.0 
	IL_0072:  neg 
	IL_0073:  stloc.1 
	IL_0074:  br IL_00b7

	IL_0079:  ldarg.1 
	IL_007a:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.Keys class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_KeyCode()
	IL_007f:  ldc.i4.s 0x27
	IL_0081:  bne.un IL_008d

	IL_0086:  ldloc.0 
	IL_0087:  stloc.1 
	IL_0088:  br IL_00b7

	IL_008d:  ldarg.1 
	IL_008e:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.Keys class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_KeyCode()
	IL_0093:  ldc.i4.s 0x26
	IL_0095:  bne.un IL_00a2

	IL_009a:  ldloc.0 
	IL_009b:  neg 
	IL_009c:  stloc.2 
	IL_009d:  br IL_00b7

	IL_00a2:  ldarg.1 
	IL_00a3:  callvirt instance valuetype [System.Windows.Forms]System.Windows.Forms.Keys class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::get_KeyCode()
	IL_00a8:  ldc.i4.s 0x28
	IL_00aa:  bne.un IL_00b6

	IL_00af:  ldloc.0 
	IL_00b0:  stloc.2 
	IL_00b1:  br IL_00b7

	IL_00b6:  ret 
	IL_00b7:  ldarg.1 
	IL_00b8:  ldc.i4.1 
	IL_00b9:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.KeyEventArgs::set_Handled(bool)
	IL_00be:  ldarg.0 
	IL_00bf:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_00c4:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_00c9:  ldarg.0 
	IL_00ca:  ldfld int32 SaryoPhoto.Canvas::sel
	IL_00cf:  ldelema [System.Drawing]System.Drawing.PointF
	IL_00d4:  ldobj [System.Drawing]System.Drawing.PointF
	IL_00d9:  stloc.3 
	IL_00da:  ldloca.s 4
	IL_00dc:  ldloca.s 3
	IL_00de:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_00e3:  ldloc.1 
	IL_00e4:  ldarg.0 
	IL_00e5:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_00ea:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_00ef:  div 
	IL_00f0:  add 
	IL_00f1:  call float32 class SaryoPhoto.Canvas::Clamp(float32)
	IL_00f6:  ldloca.s 3
	IL_00f8:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_00fd:  ldloc.2 
	IL_00fe:  ldarg.0 
	IL_00ff:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0104:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0109:  div 
	IL_010a:  add 
	IL_010b:  call float32 class SaryoPhoto.Canvas::Clamp(float32)
	IL_0110:  call instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_0115:  ldarg.0 
	IL_0116:  ldfld int32 SaryoPhoto.Canvas::sel
	IL_011b:  ldc.i4.1 
	IL_011c:  beq IL_012d

	IL_0121:  ldarg.0 
	IL_0122:  ldfld int32 SaryoPhoto.Canvas::sel
	IL_0127:  ldc.i4.4 
	IL_0128:  bne.un IL_0140

	IL_012d:  ldarg.0 
	IL_012e:  ldarg.0 
	IL_012f:  ldfld int32 SaryoPhoto.Canvas::sel
	IL_0134:  ldloc.s 4
	IL_0136:  call instance void class SaryoPhoto.Canvas::MoveGutter(int32, valuetype [System.Drawing]System.Drawing.PointF)
	IL_013b:  br IL_0217

	IL_0140:  ldarg.0 
	IL_0141:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0146:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_014b:  ldarg.0 
	IL_014c:  ldfld int32 SaryoPhoto.Canvas::sel
	IL_0151:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0156:  ldloc.s 4
	IL_0158:  stobj [System.Drawing]System.Drawing.PointF
	IL_015d:  ldarg.0 
	IL_015e:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0163:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0168:  ldc.i4.1 
	IL_0169:  ldelema [System.Drawing]System.Drawing.PointF
	IL_016e:  ldarg.0 
	IL_016f:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0174:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0179:  ldc.i4.0 
	IL_017a:  ldelema [System.Drawing]System.Drawing.PointF
	IL_017f:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0184:  ldarg.0 
	IL_0185:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_018a:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_018f:  ldc.i4.2 
	IL_0190:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0195:  ldobj [System.Drawing]System.Drawing.PointF
	IL_019a:  ldarg.0 
	IL_019b:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_01a0:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_01a5:  ldc.i4.1 
	IL_01a6:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01ab:  ldobj [System.Drawing]System.Drawing.PointF
	IL_01b0:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::Along(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_01b5:  stobj [System.Drawing]System.Drawing.PointF
	IL_01ba:  ldarg.0 
	IL_01bb:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_01c0:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_01c5:  ldc.i4.4 
	IL_01c6:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01cb:  ldarg.0 
	IL_01cc:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_01d1:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_01d6:  ldc.i4.5 
	IL_01d7:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01dc:  ldobj [System.Drawing]System.Drawing.PointF
	IL_01e1:  ldarg.0 
	IL_01e2:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_01e7:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_01ec:  ldc.i4.3 
	IL_01ed:  ldelema [System.Drawing]System.Drawing.PointF
	IL_01f2:  ldobj [System.Drawing]System.Drawing.PointF
	IL_01f7:  ldarg.0 
	IL_01f8:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_01fd:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0202:  ldc.i4.4 
	IL_0203:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0208:  ldobj [System.Drawing]System.Drawing.PointF
	IL_020d:  call valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::Along(valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_0212:  stobj [System.Drawing]System.Drawing.PointF
	IL_0217:  ldarg.0 
	IL_0218:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_021d:  ldarg.0 
	IL_021e:  ldfld class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_0223:  brfalse IL_0233

	IL_0228:  ldarg.0 
	IL_0229:  ldfld class [mscorlib]System.Action SaryoPhoto.Canvas::PointsChanged
	IL_022e:  callvirt instance void class [mscorlib]System.Action::Invoke()
	IL_0233:  ret 
    } // end of method Canvas::OnKeyDown

    // method line 125
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.PointF Along (valuetype [System.Drawing]System.Drawing.PointF a, valuetype [System.Drawing]System.Drawing.PointF b, valuetype [System.Drawing]System.Drawing.PointF p)  cil managed 
    {
        // Method begins at RVA 0xb140
	// Code size 144 (0x90)
	.maxstack 5
	.locals init (
		float32	V_0,
		float32	V_1,
		float32	V_2,
		float32	V_3)
	IL_0000:  ldarga.s 1
	IL_0002:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0007:  ldarga.s 0
	IL_0009:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_000e:  sub 
	IL_000f:  stloc.0 
	IL_0010:  ldarga.s 1
	IL_0012:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0017:  ldarga.s 0
	IL_0019:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_001e:  sub 
	IL_001f:  stloc.1 
	IL_0020:  ldloc.0 
	IL_0021:  ldloc.0 
	IL_0022:  mul 
	IL_0023:  ldloc.1 
	IL_0024:  ldloc.1 
	IL_0025:  mul 
	IL_0026:  add 
	IL_0027:  stloc.2 
	IL_0028:  ldloc.2 
	IL_0029:  conv.r8 
	IL_002a:  ldc.r8 1.0000000000000001e-09
	IL_0033:  bge.un IL_003a

	IL_0038:  ldarg.2 
	IL_0039:  ret 
	IL_003a:  ldc.r4 0.029999999329447746
	IL_003f:  ldc.r4 0.97000002861022949
	IL_0044:  ldarga.s 2
	IL_0046:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_004b:  ldarga.s 0
	IL_004d:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0052:  sub 
	IL_0053:  ldloc.0 
	IL_0054:  mul 
	IL_0055:  ldarga.s 2
	IL_0057:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_005c:  ldarga.s 0
	IL_005e:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0063:  sub 
	IL_0064:  ldloc.1 
	IL_0065:  mul 
	IL_0066:  add 
	IL_0067:  ldloc.2 
	IL_0068:  div 
	IL_0069:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_006e:  call float32 class [mscorlib]System.Math::Max(float32, float32)
	IL_0073:  stloc.3 
	IL_0074:  ldarga.s 0
	IL_0076:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_007b:  ldloc.0 
	IL_007c:  ldloc.3 
	IL_007d:  mul 
	IL_007e:  add 
	IL_007f:  ldarga.s 0
	IL_0081:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0086:  ldloc.1 
	IL_0087:  ldloc.3 
	IL_0088:  mul 
	IL_0089:  add 
	IL_008a:  newobj instance void valuetype [System.Drawing]System.Drawing.PointF::'.ctor'(float32, float32)
	IL_008f:  ret 
    } // end of method Canvas::Along

    // method line 126
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0xb1dc
	// Code size 1855 (0x73f)
	.maxstack 7
	.locals init (
		class [System.Drawing]System.Drawing.Graphics	V_0,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_1,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_2,
		class [System.Drawing]System.Drawing.SolidBrush	V_3,
		class [System.Drawing]System.Drawing.Pen	V_4,
		class [System.Drawing]System.Drawing.Pen	V_5,
		int32	V_6,
		float32	V_7,
		class [System.Drawing]System.Drawing.Font	V_8,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_9,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_10,
		class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath	V_11,
		class [System.Drawing]System.Drawing.SolidBrush	V_12,
		valuetype [System.Drawing]System.Drawing.PointF[]	V_13,
		class [System.Drawing]System.Drawing.Pen	V_14,
		class [System.Drawing]System.Drawing.Pen	V_15,
		class [System.Drawing]System.Drawing.Pen	V_16,
		class [System.Drawing]System.Drawing.Pen	V_17,
		int32	V_18,
		class [mscorlib]System.Collections.Generic.IEnumerator`1<int32>	V_19,
		bool	V_20,
		float32	V_21,
		valuetype [System.Drawing]System.Drawing.Color	V_22,
		class [System.Drawing]System.Drawing.SolidBrush	V_23,
		class [System.Drawing]System.Drawing.Pen	V_24)
	IL_0000:  ldarg.1 
	IL_0001:  callvirt instance class [System.Drawing]System.Drawing.Graphics class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs::get_Graphics()
	IL_0006:  stloc.0 
	IL_0007:  ldloc.0 
	IL_0008:  ldarg.0 
	IL_0009:  callvirt instance valuetype [System.Drawing]System.Drawing.Color class [System.Windows.Forms]System.Windows.Forms.Control::get_BackColor()
	IL_000e:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::Clear(valuetype [System.Drawing]System.Drawing.Color)
	IL_0013:  ldarg.0 
	IL_0014:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_0019:  brtrue IL_0224

	IL_001e:  ldloc.0 
	IL_001f:  ldc.i4.4 
	IL_0020:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_0025:  ldloc.0 
	IL_0026:  ldc.i4.7 
	IL_0027:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	IL_002c:  ldarg.0 
	IL_002d:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0032:  brtrue IL_0206

	IL_0037:  ldloca.s 1
	IL_0039:  ldc.r4 24.
	IL_003e:  ldc.r4 24.
	IL_0043:  ldarg.0 
	IL_0044:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0049:  ldc.i4.s 0x30
	IL_004b:  sub 
	IL_004c:  conv.r4 
	IL_004d:  ldarg.0 
	IL_004e:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0053:  ldc.i4.s 0x30
	IL_0055:  sub 
	IL_0056:  conv.r4 
	IL_0057:  call instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_005c:  ldloc.1 
	IL_005d:  ldc.r4 16.
	IL_0062:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_0067:  stloc.2 
	.try { // 2
	  IL_0068:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	  IL_006d:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0072:  stloc.3 
	  .try { // 1
	    IL_0073:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	    IL_0078:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	    IL_007d:  ldc.r4 0.25
	    IL_0082:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::Mix(valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Drawing]System.Drawing.Color, float32)
	    IL_0087:  ldc.r4 2.
	    IL_008c:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	    IL_0091:  stloc.s 5
	    IL_0093:  ldloc.s 5
	    IL_0095:  ldc.i4.1 
	    IL_0096:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_DashStyle(valuetype [System.Drawing]System.Drawing.Drawing2D.DashStyle)
	    IL_009b:  ldloc.s 5
	    IL_009d:  stloc.s 4
	    .try { // 0
	      IL_009f:  ldloc.0 
	      IL_00a0:  ldloc.3 
	      IL_00a1:  ldloc.2 
	      IL_00a2:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	      IL_00a7:  ldloc.0 
	      IL_00a8:  ldloc.s 4
	      IL_00aa:  ldloc.2 
	      IL_00ab:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPath(class [System.Drawing]System.Drawing.Pen, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	      IL_00b0:  leave IL_00c4

	    } // end .try 0
	    finally  { // 0
	      IL_00b5:  ldloc.s 4
	      IL_00b7:  brfalse IL_00c3

	      IL_00bc:  ldloc.s 4
	      IL_00be:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	      IL_00c3:  endfinally 
	    } // end handler 0
	    IL_00c4:  leave IL_00d6

	  } // end .try 1
	  finally  { // 1
	    IL_00c9:  ldloc.3 
	    IL_00ca:  brfalse IL_00d5

	    IL_00cf:  ldloc.3 
	    IL_00d0:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_00d5:  endfinally 
	  } // end handler 1
	  IL_00d6:  leave IL_00e8

	} // end .try 2
	finally  { // 2
	  IL_00db:  ldloc.2 
	  IL_00dc:  brfalse IL_00e7

	  IL_00e1:  ldloc.2 
	  IL_00e2:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_00e7:  endfinally 
	} // end handler 2
	IL_00e8:  ldc.i4.s 0x78
	IL_00ea:  ldloca.s 1
	IL_00ec:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_00f1:  ldloca.s 1
	IL_00f3:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_00f8:  call float32 class [mscorlib]System.Math::Min(float32, float32)
	IL_00fd:  ldc.r4 0.34999999403953552
	IL_0102:  mul 
	IL_0103:  conv.i4 
	IL_0104:  call int32 class [mscorlib]System.Math::Min(int32, int32)
	IL_0109:  stloc.s 6
	IL_010b:  ldloca.s 1
	IL_010d:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0112:  ldloca.s 1
	IL_0114:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Height()
	IL_0119:  ldc.r4 2.
	IL_011e:  div 
	IL_011f:  add 
	IL_0120:  stloc.s 7
	IL_0122:  ldarg.0 
	IL_0123:  ldfld class [System.Drawing]System.Drawing.Image SaryoPhoto.Canvas::Badge
	IL_0128:  brfalse IL_0178

	IL_012d:  ldloc.s 6
	IL_012f:  ldc.i4.s 0x18
	IL_0131:  ble IL_0178

	IL_0136:  ldloc.0 
	IL_0137:  ldarg.0 
	IL_0138:  ldfld class [System.Drawing]System.Drawing.Image SaryoPhoto.Canvas::Badge
	IL_013d:  ldloca.s 1
	IL_013f:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0144:  ldloca.s 1
	IL_0146:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_014b:  ldc.r4 2.
	IL_0150:  div 
	IL_0151:  add 
	IL_0152:  ldloc.s 6
	IL_0154:  conv.r4 
	IL_0155:  ldc.r4 2.
	IL_015a:  div 
	IL_015b:  sub 
	IL_015c:  ldloc.s 7
	IL_015e:  ldloc.s 6
	IL_0160:  conv.r4 
	IL_0161:  sub 
	IL_0162:  ldc.r4 6.
	IL_0167:  sub 
	IL_0168:  ldloc.s 6
	IL_016a:  conv.r4 
	IL_016b:  ldloc.s 6
	IL_016d:  conv.r4 
	IL_016e:  newobj instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_0173:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.RectangleF)
	IL_0178:  ldstr bytearray (
	d1 b9 40 c7 20 00 e0 ac 15 b5 01 )               // ..@. ......
	
	IL_017d:  ldc.r4 12.
	IL_0182:  ldc.i4.1 
	IL_0183:  newobj instance void class [System.Drawing]System.Drawing.Font::'.ctor'(string, float32, valuetype [System.Drawing]System.Drawing.FontStyle)
	IL_0188:  stloc.s 8
	.try { // 3
	  IL_018a:  ldloc.0 
	  IL_018b:  ldstr bytearray (
	ac c0 c4 c9 74 c7 98 b0 20 00 f4 d3 54 b3 7c b9  // ....t... ...T.|.
	20 00 ec c5 30 ae d0 c5 20 00 4c b0 b4 c5 e4 b2  //  ...0... .L.....
	20 00 93 b1 3c c7 38 c1 94 c6 01 )               //  ...<.8....
	
	  IL_0190:  ldloc.s 8
	  IL_0192:  ldloca.s 1
	  IL_0194:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	  IL_0199:  conv.i4 
	  IL_019a:  ldloc.s 7
	  IL_019c:  conv.i4 
	  IL_019d:  ldc.i4.8 
	  IL_019e:  add 
	  IL_019f:  ldloca.s 1
	  IL_01a1:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	  IL_01a6:  conv.i4 
	  IL_01a7:  ldc.i4.s 0x1c
	  IL_01a9:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	  IL_01ae:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	  IL_01b3:  ldc.i4.1 
	  IL_01b4:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	  IL_01b9:  leave IL_01cd

	} // end .try 3
	finally  { // 3
	  IL_01be:  ldloc.s 8
	  IL_01c0:  brfalse IL_01cc

	  IL_01c5:  ldloc.s 8
	  IL_01c7:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01cc:  endfinally 
	} // end handler 3
	IL_01cd:  ldloc.0 
	IL_01ce:  ldstr bytearray (
	6a 00 70 00 67 00 20 00 b7 00 20 00 70 00 6e 00  // j.p.g. ... .p.n.
	67 00 20 00 b7 00 20 00 74 00 69 00 66 00 20 00  // g. ... .t.i.f. .
	b7 00 20 00 62 00 6d 00 70 00 01 )               // .. .b.m.p..
	
	IL_01d3:  ldarg.0 
	IL_01d4:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_01d9:  ldloca.s 1
	IL_01db:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_01e0:  conv.i4 
	IL_01e1:  ldloc.s 7
	IL_01e3:  conv.i4 
	IL_01e4:  ldc.i4.s 0x26
	IL_01e6:  add 
	IL_01e7:  ldloca.s 1
	IL_01e9:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_01ee:  conv.i4 
	IL_01ef:  ldc.i4.s 0x18
	IL_01f1:  newobj instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_01f6:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sub
	IL_01fb:  ldc.i4.1 
	IL_01fc:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0201:  br IL_0223

	IL_0206:  ldloc.0 
	IL_0207:  ldstr bytearray (
	88 bd ec b7 24 c6 94 b2 20 00 11 c9 26 20 01 )   // ....$... ...& .
	
	IL_020c:  ldarg.0 
	IL_020d:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0212:  ldarg.0 
	IL_0213:  call instance valuetype [System.Drawing]System.Drawing.Rectangle class [System.Windows.Forms]System.Windows.Forms.Control::get_ClientRectangle()
	IL_0218:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sub
	IL_021d:  ldc.i4.5 
	IL_021e:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0223:  ret 
	IL_0224:  ldloc.0 
	IL_0225:  ldarg.0 
	IL_0226:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::disp
	IL_022b:  ldarg.0 
	IL_022c:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0231:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_X()
	IL_0236:  conv.r8 
	IL_0237:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_023c:  conv.i4 
	IL_023d:  ldarg.0 
	IL_023e:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0243:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Y()
	IL_0248:  conv.r8 
	IL_0249:  call float64 class [mscorlib]System.Math::Round(float64)
	IL_024e:  conv.i4 
	IL_024f:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImageUnscaled(class [System.Drawing]System.Drawing.Image, int32, int32)
	IL_0254:  ldarg.0 
	IL_0255:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_025a:  brfalse IL_026f

	IL_025f:  ldarg.0 
	IL_0260:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0265:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_026a:  brtrue IL_0270

	IL_026f:  ret 
	IL_0270:  ldloc.0 
	IL_0271:  ldc.i4.4 
	IL_0272:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_SmoothingMode(valuetype [System.Drawing]System.Drawing.Drawing2D.SmoothingMode)
	IL_0277:  ldarg.0 
	IL_0278:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_027d:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0282:  ldarg.0 
	IL_0283:  ldftn instance valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::ToScreen(valuetype [System.Drawing]System.Drawing.PointF)
	IL_0289:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(object, native int)
	IL_028e:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_0293:  call !!0[] class [System.Core]System.Linq.Enumerable::ToArray<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_0298:  stloc.s 9
	IL_029a:  ldc.i4.4 
	IL_029b:  newarr [System.Drawing]System.Drawing.PointF
	IL_02a0:  dup 
	IL_02a1:  ldc.i4.0 
	IL_02a2:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02a7:  ldloc.s 9
	IL_02a9:  ldc.i4.0 
	IL_02aa:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02af:  ldobj [System.Drawing]System.Drawing.PointF
	IL_02b4:  stobj [System.Drawing]System.Drawing.PointF
	IL_02b9:  dup 
	IL_02ba:  ldc.i4.1 
	IL_02bb:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02c0:  ldloc.s 9
	IL_02c2:  ldc.i4.2 
	IL_02c3:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02c8:  ldobj [System.Drawing]System.Drawing.PointF
	IL_02cd:  stobj [System.Drawing]System.Drawing.PointF
	IL_02d2:  dup 
	IL_02d3:  ldc.i4.2 
	IL_02d4:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02d9:  ldloc.s 9
	IL_02db:  ldc.i4.3 
	IL_02dc:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02e1:  ldobj [System.Drawing]System.Drawing.PointF
	IL_02e6:  stobj [System.Drawing]System.Drawing.PointF
	IL_02eb:  dup 
	IL_02ec:  ldc.i4.3 
	IL_02ed:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02f2:  ldloc.s 9
	IL_02f4:  ldc.i4.5 
	IL_02f5:  ldelema [System.Drawing]System.Drawing.PointF
	IL_02fa:  ldobj [System.Drawing]System.Drawing.PointF
	IL_02ff:  stobj [System.Drawing]System.Drawing.PointF
	IL_0304:  stloc.s 10
	IL_0306:  newobj instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::'.ctor'()
	IL_030b:  stloc.s 11
	.try { // 5
	  IL_030d:  ldloc.s 11
	  IL_030f:  ldarg.0 
	  IL_0310:  ldfld valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	  IL_0315:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddRectangle(valuetype [System.Drawing]System.Drawing.RectangleF)
	  IL_031a:  ldloc.s 11
	  IL_031c:  ldloc.s 10
	  IL_031e:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::AddPolygon(valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_0323:  ldloc.s 11
	  IL_0325:  ldc.i4.0 
	  IL_0326:  callvirt instance void class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath::set_FillMode(valuetype [System.Drawing]System.Drawing.Drawing2D.FillMode)
	  IL_032b:  ldc.i4.s 0x6e
	  IL_032d:  ldc.i4.0 
	  IL_032e:  ldc.i4.0 
	  IL_032f:  ldc.i4.0 
	  IL_0330:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32, int32)
	  IL_0335:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_033a:  stloc.s 12
	  .try { // 4
	    IL_033c:  ldloc.0 
	    IL_033d:  ldloc.s 12
	    IL_033f:  ldloc.s 11
	    IL_0341:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_0346:  leave IL_035a

	  } // end .try 4
	  finally  { // 4
	    IL_034b:  ldloc.s 12
	    IL_034d:  brfalse IL_0359

	    IL_0352:  ldloc.s 12
	    IL_0354:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0359:  endfinally 
	  } // end handler 4
	  IL_035a:  leave IL_036e

	} // end .try 5
	finally  { // 5
	  IL_035f:  ldloc.s 11
	  IL_0361:  brfalse IL_036d

	  IL_0366:  ldloc.s 11
	  IL_0368:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_036d:  endfinally 
	} // end handler 5
	IL_036e:  ldarg.0 
	IL_036f:  ldfld float32 SaryoPhoto.Canvas::MarginPct
	IL_0374:  call float32 class [mscorlib]System.Math::Abs(float32)
	IL_0379:  ldc.r4 0.0099999997764825821
	IL_037e:  ble.un IL_046e

	IL_0383:  ldarg.0 
	IL_0384:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0389:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_038e:  ldarg.0 
	IL_038f:  ldfld float32 SaryoPhoto.Canvas::MarginPct
	IL_0394:  ldc.r4 100.
	IL_0399:  div 
	IL_039a:  call valuetype [System.Drawing]System.Drawing.PointF[] class SaryoPhoto.Pipeline::Expand(valuetype [System.Drawing]System.Drawing.PointF[], float32)
	IL_039f:  ldarg.0 
	IL_03a0:  ldftn instance valuetype [System.Drawing]System.Drawing.PointF class SaryoPhoto.Canvas::ToScreen(valuetype [System.Drawing]System.Drawing.PointF)
	IL_03a6:  newobj instance void class [mscorlib]System.Func`2<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF>::'.ctor'(object, native int)
	IL_03ab:  call class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> class [System.Core]System.Linq.Enumerable::Select<valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>, class [mscorlib]System.Func`2<!!0,!!1>)
	IL_03b0:  call !!0[] class [System.Core]System.Linq.Enumerable::ToArray<valuetype [System.Drawing]System.Drawing.PointF> (class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
	IL_03b5:  stloc.s 13
	IL_03b7:  ldc.i4 230
	IL_03bc:  ldc.i4 255
	IL_03c1:  ldc.i4 255
	IL_03c6:  ldc.i4 255
	IL_03cb:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32, int32)
	IL_03d0:  ldc.r4 1.5
	IL_03d5:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_03da:  stloc.s 5
	IL_03dc:  ldloc.s 5
	IL_03de:  ldc.i4.2 
	IL_03df:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_DashStyle(valuetype [System.Drawing]System.Drawing.Drawing2D.DashStyle)
	IL_03e4:  ldloc.s 5
	IL_03e6:  stloc.s 14
	.try { // 6
	  IL_03e8:  ldloc.0 
	  IL_03e9:  ldloc.s 14
	  IL_03eb:  ldc.i4.4 
	  IL_03ec:  newarr [System.Drawing]System.Drawing.PointF
	  IL_03f1:  dup 
	  IL_03f2:  ldc.i4.0 
	  IL_03f3:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_03f8:  ldloc.s 13
	  IL_03fa:  ldc.i4.0 
	  IL_03fb:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_0400:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_0405:  stobj [System.Drawing]System.Drawing.PointF
	  IL_040a:  dup 
	  IL_040b:  ldc.i4.1 
	  IL_040c:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_0411:  ldloc.s 13
	  IL_0413:  ldc.i4.2 
	  IL_0414:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_0419:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_041e:  stobj [System.Drawing]System.Drawing.PointF
	  IL_0423:  dup 
	  IL_0424:  ldc.i4.2 
	  IL_0425:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_042a:  ldloc.s 13
	  IL_042c:  ldc.i4.3 
	  IL_042d:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_0432:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_0437:  stobj [System.Drawing]System.Drawing.PointF
	  IL_043c:  dup 
	  IL_043d:  ldc.i4.3 
	  IL_043e:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_0443:  ldloc.s 13
	  IL_0445:  ldc.i4.5 
	  IL_0446:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_044b:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_0450:  stobj [System.Drawing]System.Drawing.PointF
	  IL_0455:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPolygon(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_045a:  leave IL_046e

	} // end .try 6
	finally  { // 6
	  IL_045f:  ldloc.s 14
	  IL_0461:  brfalse IL_046d

	  IL_0466:  ldloc.s 14
	  IL_0468:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_046d:  endfinally 
	} // end handler 6
	IL_046e:  ldc.i4 160
	IL_0473:  ldc.i4.0 
	IL_0474:  ldc.i4.0 
	IL_0475:  ldc.i4.0 
	IL_0476:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32, int32)
	IL_047b:  ldc.r4 4.
	IL_0480:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0485:  stloc.s 15
	.try { // 7
	  IL_0487:  ldloc.0 
	  IL_0488:  ldloc.s 15
	  IL_048a:  ldloc.s 10
	  IL_048c:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPolygon(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_0491:  leave IL_04a5

	} // end .try 7
	finally  { // 7
	  IL_0496:  ldloc.s 15
	  IL_0498:  brfalse IL_04a4

	  IL_049d:  ldloc.s 15
	  IL_049f:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_04a4:  endfinally 
	} // end handler 7
	IL_04a5:  ldc.i4 255
	IL_04aa:  ldc.i4 200
	IL_04af:  ldc.i4.s 0x28
	IL_04b1:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_04b6:  ldc.r4 2.
	IL_04bb:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_04c0:  stloc.s 16
	.try { // 8
	  IL_04c2:  ldloc.0 
	  IL_04c3:  ldloc.s 16
	  IL_04c5:  ldloc.s 10
	  IL_04c7:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawPolygon(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.PointF[])
	  IL_04cc:  leave IL_04e0

	} // end .try 8
	finally  { // 8
	  IL_04d1:  ldloc.s 16
	  IL_04d3:  brfalse IL_04df

	  IL_04d8:  ldloc.s 16
	  IL_04da:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_04df:  endfinally 
	} // end handler 8
	IL_04e0:  ldarg.0 
	IL_04e1:  ldfld bool SaryoPhoto.Canvas::ShowGutter
	IL_04e6:  brfalse IL_054a

	IL_04eb:  ldc.i4.s 0x50
	IL_04ed:  ldc.i4 210
	IL_04f2:  ldc.i4 255
	IL_04f7:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_04fc:  ldc.r4 2.
	IL_0501:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0506:  stloc.s 5
	IL_0508:  ldloc.s 5
	IL_050a:  ldc.i4.1 
	IL_050b:  callvirt instance void class [System.Drawing]System.Drawing.Pen::set_DashStyle(valuetype [System.Drawing]System.Drawing.Drawing2D.DashStyle)
	IL_0510:  ldloc.s 5
	IL_0512:  stloc.s 17
	.try { // 9
	  IL_0514:  ldloc.0 
	  IL_0515:  ldloc.s 17
	  IL_0517:  ldloc.s 9
	  IL_0519:  ldc.i4.1 
	  IL_051a:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_051f:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_0524:  ldloc.s 9
	  IL_0526:  ldc.i4.4 
	  IL_0527:  ldelema [System.Drawing]System.Drawing.PointF
	  IL_052c:  ldobj [System.Drawing]System.Drawing.PointF
	  IL_0531:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	  IL_0536:  leave IL_054a

	} // end .try 9
	finally  { // 9
	  IL_053b:  ldloc.s 17
	  IL_053d:  brfalse IL_0549

	  IL_0542:  ldloc.s 17
	  IL_0544:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0549:  endfinally 
	} // end handler 9
	IL_054a:  ldarg.0 
	IL_054b:  call instance class [mscorlib]System.Collections.Generic.IEnumerable`1<int32> class SaryoPhoto.Canvas::Handles()
	IL_0550:  callvirt instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<int32>::GetEnumerator()
	IL_0555:  stloc.s 19
	.try { // 12
	  IL_0557:  br IL_06de

	  IL_055c:  ldloc.s 19
	  IL_055e:  callvirt instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<int32>::get_Current()
	  IL_0563:  stloc.s 18
	  IL_0565:  ldloc.s 18
	  IL_0567:  ldc.i4.1 
	  IL_0568:  beq IL_0574

	  IL_056d:  ldloc.s 18
	  IL_056f:  ldc.i4.4 
	  IL_0570:  ceq 
	  IL_0572:  br.s IL_0575

	  IL_0574:  ldc.i4.1 
	  IL_0575:  stloc.s 20
	  IL_0577:  ldloc.s 18
	  IL_0579:  ldarg.0 
	  IL_057a:  ldfld int32 SaryoPhoto.Canvas::drag
	  IL_057f:  beq IL_059e

	  IL_0584:  ldloc.s 18
	  IL_0586:  ldarg.0 
	  IL_0587:  ldfld int32 SaryoPhoto.Canvas::hover
	  IL_058c:  beq IL_059e

	  IL_0591:  ldloc.s 18
	  IL_0593:  ldarg.0 
	  IL_0594:  ldfld int32 SaryoPhoto.Canvas::sel
	  IL_0599:  bne.un IL_05a5

	  IL_059e:  ldc.i4.s 0x09
	  IL_05a0:  br IL_05a6

	  IL_05a5:  ldc.i4.7 
	  IL_05a6:  conv.r4 
	  IL_05a7:  stloc.s 21
	  IL_05a9:  ldloc.s 20
	  IL_05ab:  brfalse IL_05c6

	  IL_05b0:  ldc.i4.s 0x50
	  IL_05b2:  ldc.i4 210
	  IL_05b7:  ldc.i4 255
	  IL_05bc:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	  IL_05c1:  br IL_05d7

	  IL_05c6:  ldc.i4 255
	  IL_05cb:  ldc.i4 200
	  IL_05d0:  ldc.i4.s 0x28
	  IL_05d2:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	  IL_05d7:  stloc.s 22
	  IL_05d9:  ldloc.s 18
	  IL_05db:  ldarg.0 
	  IL_05dc:  ldfld int32 SaryoPhoto.Canvas::drag
	  IL_05e1:  bne.un IL_05f0

	  IL_05e6:  ldc.i4 220
	  IL_05eb:  br IL_05f5

	  IL_05f0:  ldc.i4 150
	  IL_05f5:  ldloc.s 22
	  IL_05f7:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, valuetype [System.Drawing]System.Drawing.Color)
	  IL_05fc:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_0601:  stloc.s 23
	  .try { // 10
	    IL_0603:  ldloc.0 
	    IL_0604:  ldloc.s 23
	    IL_0606:  ldloc.s 9
	    IL_0608:  ldloc.s 18
	    IL_060a:  ldelema [System.Drawing]System.Drawing.PointF
	    IL_060f:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	    IL_0614:  ldloc.s 21
	    IL_0616:  sub 
	    IL_0617:  ldloc.s 9
	    IL_0619:  ldloc.s 18
	    IL_061b:  ldelema [System.Drawing]System.Drawing.PointF
	    IL_0620:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	    IL_0625:  ldloc.s 21
	    IL_0627:  sub 
	    IL_0628:  ldc.r4 2.
	    IL_062d:  ldloc.s 21
	    IL_062f:  mul 
	    IL_0630:  ldc.r4 2.
	    IL_0635:  ldloc.s 21
	    IL_0637:  mul 
	    IL_0638:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillEllipse(class [System.Drawing]System.Drawing.Brush, float32, float32, float32, float32)
	    IL_063d:  leave IL_0651

	  } // end .try 10
	  finally  { // 10
	    IL_0642:  ldloc.s 23
	    IL_0644:  brfalse IL_0650

	    IL_0649:  ldloc.s 23
	    IL_064b:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_0650:  endfinally 
	  } // end handler 10
	  IL_0651:  ldloc.s 18
	  IL_0653:  ldarg.0 
	  IL_0654:  ldfld int32 SaryoPhoto.Canvas::sel
	  IL_0659:  bne.un IL_0668

	  IL_065e:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	  IL_0663:  br IL_066d

	  IL_0668:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_Black()
	  IL_066d:  ldloc.s 18
	  IL_066f:  ldarg.0 
	  IL_0670:  ldfld int32 SaryoPhoto.Canvas::sel
	  IL_0675:  bne.un IL_0684

	  IL_067a:  ldc.r4 2.5
	  IL_067f:  br IL_0689

	  IL_0684:  ldc.r4 1.5
	  IL_0689:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	  IL_068e:  stloc.s 24
	  .try { // 11
	    IL_0690:  ldloc.0 
	    IL_0691:  ldloc.s 24
	    IL_0693:  ldloc.s 9
	    IL_0695:  ldloc.s 18
	    IL_0697:  ldelema [System.Drawing]System.Drawing.PointF
	    IL_069c:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	    IL_06a1:  ldloc.s 21
	    IL_06a3:  sub 
	    IL_06a4:  ldloc.s 9
	    IL_06a6:  ldloc.s 18
	    IL_06a8:  ldelema [System.Drawing]System.Drawing.PointF
	    IL_06ad:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	    IL_06b2:  ldloc.s 21
	    IL_06b4:  sub 
	    IL_06b5:  ldc.r4 2.
	    IL_06ba:  ldloc.s 21
	    IL_06bc:  mul 
	    IL_06bd:  ldc.r4 2.
	    IL_06c2:  ldloc.s 21
	    IL_06c4:  mul 
	    IL_06c5:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawEllipse(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	    IL_06ca:  leave IL_06de

	  } // end .try 11
	  finally  { // 11
	    IL_06cf:  ldloc.s 24
	    IL_06d1:  brfalse IL_06dd

	    IL_06d6:  ldloc.s 24
	    IL_06d8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_06dd:  endfinally 
	  } // end handler 11
	  IL_06de:  ldloc.s 19
	  IL_06e0:  callvirt instance bool class [mscorlib]System.Collections.IEnumerator::MoveNext()
	  IL_06e5:  brtrue IL_055c

	  IL_06ea:  leave IL_06fe

	} // end .try 12
	finally  { // 12
	  IL_06ef:  ldloc.s 19
	  IL_06f1:  brfalse IL_06fd

	  IL_06f6:  ldloc.s 19
	  IL_06f8:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_06fd:  endfinally 
	} // end handler 12
	IL_06fe:  ldarg.0 
	IL_06ff:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0704:  ldc.i4.0 
	IL_0705:  blt IL_073e

	IL_070a:  ldarg.0 
	IL_070b:  ldloc.0 
	IL_070c:  ldloc.s 9
	IL_070e:  ldarg.0 
	IL_070f:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_0714:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0719:  ldobj [System.Drawing]System.Drawing.PointF
	IL_071e:  ldarg.0 
	IL_071f:  ldfld class SaryoPhoto.Photo SaryoPhoto.Canvas::ph
	IL_0724:  ldfld valuetype [System.Drawing]System.Drawing.PointF[] SaryoPhoto.Photo::P
	IL_0729:  ldarg.0 
	IL_072a:  ldfld int32 SaryoPhoto.Canvas::drag
	IL_072f:  ldelema [System.Drawing]System.Drawing.PointF
	IL_0734:  ldobj [System.Drawing]System.Drawing.PointF
	IL_0739:  call instance void class SaryoPhoto.Canvas::DrawLoupe(class [System.Drawing]System.Drawing.Graphics, valuetype [System.Drawing]System.Drawing.PointF, valuetype [System.Drawing]System.Drawing.PointF)
	IL_073e:  ret 
    } // end of method Canvas::OnPaint

    // method line 127
    .method public hidebysig 
           instance default void DrawLoupe (class [System.Drawing]System.Drawing.Graphics g, valuetype [System.Drawing]System.Drawing.PointF scr, valuetype [System.Drawing]System.Drawing.PointF n)  cil managed 
    {
        // Method begins at RVA 0xba64
	// Code size 381 (0x17d)
	.maxstack 7
	.locals init (
		float32	V_0,
		float32	V_1,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_2,
		float32	V_3,
		float32	V_4,
		valuetype [System.Drawing]System.Drawing.RectangleF	V_5,
		class [System.Drawing]System.Drawing.Pen	V_6,
		class [System.Drawing]System.Drawing.Pen	V_7)
	IL_0000:  ldarg.0 
	IL_0001:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_0006:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_000b:  conv.r4 
	IL_000c:  ldarg.0 
	IL_000d:  ldflda valuetype [System.Drawing]System.Drawing.RectangleF SaryoPhoto.Canvas::ir
	IL_0012:  call instance float32 valuetype [System.Drawing]System.Drawing.RectangleF::get_Width()
	IL_0017:  div 
	IL_0018:  stloc.0 
	IL_0019:  ldc.r4 100.
	IL_001e:  ldloc.0 
	IL_001f:  mul 
	IL_0020:  ldc.r4 2.2000000476837158
	IL_0025:  div 
	IL_0026:  stloc.1 
	IL_0027:  ldloca.s 2
	IL_0029:  ldarga.s 3
	IL_002b:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_0030:  ldarg.0 
	IL_0031:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_0036:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Width()
	IL_003b:  conv.r4 
	IL_003c:  mul 
	IL_003d:  ldloc.1 
	IL_003e:  sub 
	IL_003f:  ldarga.s 3
	IL_0041:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_Y()
	IL_0046:  ldarg.0 
	IL_0047:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_004c:  callvirt instance int32 class [System.Drawing]System.Drawing.Image::get_Height()
	IL_0051:  conv.r4 
	IL_0052:  mul 
	IL_0053:  ldloc.1 
	IL_0054:  sub 
	IL_0055:  ldloc.1 
	IL_0056:  ldc.r4 2.
	IL_005b:  mul 
	IL_005c:  ldloc.1 
	IL_005d:  ldc.r4 2.
	IL_0062:  mul 
	IL_0063:  call instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_0068:  ldarga.s 2
	IL_006a:  call instance float32 valuetype [System.Drawing]System.Drawing.PointF::get_X()
	IL_006f:  ldarg.0 
	IL_0070:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0075:  ldc.i4.2 
	IL_0076:  div 
	IL_0077:  conv.r4 
	IL_0078:  bge.un IL_0091

	IL_007d:  ldarg.0 
	IL_007e:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0083:  ldc.i4 200
	IL_0088:  sub 
	IL_0089:  ldc.i4.s 0x0c
	IL_008b:  sub 
	IL_008c:  br IL_0093

	IL_0091:  ldc.i4.s 0x0c
	IL_0093:  conv.r4 
	IL_0094:  stloc.3 
	IL_0095:  ldc.r4 12.
	IL_009a:  stloc.s 4
	IL_009c:  ldloca.s 5
	IL_009e:  ldloc.3 
	IL_009f:  ldloc.s 4
	IL_00a1:  ldc.r4 200.
	IL_00a6:  ldc.r4 200.
	IL_00ab:  call instance void valuetype [System.Drawing]System.Drawing.RectangleF::'.ctor'(float32, float32, float32, float32)
	IL_00b0:  ldarg.1 
	IL_00b1:  ldc.i4.3 
	IL_00b2:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::set_InterpolationMode(valuetype [System.Drawing]System.Drawing.Drawing2D.InterpolationMode)
	IL_00b7:  ldarg.1 
	IL_00b8:  call class [System.Drawing]System.Drawing.Brush class [System.Drawing]System.Drawing.Brushes::get_Black()
	IL_00bd:  ldloc.s 5
	IL_00bf:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillRectangle(class [System.Drawing]System.Drawing.Brush, valuetype [System.Drawing]System.Drawing.RectangleF)
	IL_00c4:  ldarg.1 
	IL_00c5:  ldarg.0 
	IL_00c6:  ldfld class [System.Drawing]System.Drawing.Bitmap SaryoPhoto.Canvas::img
	IL_00cb:  ldloc.s 5
	IL_00cd:  ldloc.2 
	IL_00ce:  ldc.i4.2 
	IL_00cf:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawImage(class [System.Drawing]System.Drawing.Image, valuetype [System.Drawing]System.Drawing.RectangleF, valuetype [System.Drawing]System.Drawing.RectangleF, valuetype [System.Drawing]System.Drawing.GraphicsUnit)
	IL_00d4:  ldc.i4 255
	IL_00d9:  ldc.i4.s 0x3c
	IL_00db:  ldc.i4.s 0x3c
	IL_00dd:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::FromArgb(int32, int32, int32)
	IL_00e2:  ldc.r4 1.
	IL_00e7:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_00ec:  stloc.s 6
	.try { // 0
	  IL_00ee:  ldarg.1 
	  IL_00ef:  ldloc.s 6
	  IL_00f1:  ldloc.3 
	  IL_00f2:  ldc.r4 100.
	  IL_00f7:  add 
	  IL_00f8:  ldloc.s 4
	  IL_00fa:  ldloc.3 
	  IL_00fb:  ldc.r4 100.
	  IL_0100:  add 
	  IL_0101:  ldloc.s 4
	  IL_0103:  ldc.r4 200.
	  IL_0108:  add 
	  IL_0109:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_010e:  ldarg.1 
	  IL_010f:  ldloc.s 6
	  IL_0111:  ldloc.3 
	  IL_0112:  ldloc.s 4
	  IL_0114:  ldc.r4 100.
	  IL_0119:  add 
	  IL_011a:  ldloc.3 
	  IL_011b:  ldc.r4 200.
	  IL_0120:  add 
	  IL_0121:  ldloc.s 4
	  IL_0123:  ldc.r4 100.
	  IL_0128:  add 
	  IL_0129:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawLine(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_012e:  leave IL_0142

	} // end .try 0
	finally  { // 0
	  IL_0133:  ldloc.s 6
	  IL_0135:  brfalse IL_0141

	  IL_013a:  ldloc.s 6
	  IL_013c:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0141:  endfinally 
	} // end handler 0
	IL_0142:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0147:  ldc.r4 2.
	IL_014c:  newobj instance void class [System.Drawing]System.Drawing.Pen::'.ctor'(valuetype [System.Drawing]System.Drawing.Color, float32)
	IL_0151:  stloc.s 7
	.try { // 1
	  IL_0153:  ldarg.1 
	  IL_0154:  ldloc.s 7
	  IL_0156:  ldloc.3 
	  IL_0157:  ldloc.s 4
	  IL_0159:  ldc.r4 200.
	  IL_015e:  ldc.r4 200.
	  IL_0163:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::DrawRectangle(class [System.Drawing]System.Drawing.Pen, float32, float32, float32, float32)
	  IL_0168:  leave IL_017c

	} // end .try 1
	finally  { // 1
	  IL_016d:  ldloc.s 7
	  IL_016f:  brfalse IL_017b

	  IL_0174:  ldloc.s 7
	  IL_0176:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_017b:  endfinally 
	} // end handler 1
	IL_017c:  ret 
    } // end of method Canvas::DrawLoupe

	.event [mscorlib]System.Action PointsChanged
	{
		.addon instance default void SaryoPhoto.Canvas::add_PointsChanged (class [mscorlib]System.Action 'value') 
		.removeon instance default void SaryoPhoto.Canvas::remove_PointsChanged (class [mscorlib]System.Action 'value') 
	}
  } // end of class SaryoPhoto.Canvas
}

.namespace SaryoPhoto
{
  .class public auto ansi beforefieldinit Natural
  	extends [mscorlib]System.Object
  	implements class [mscorlib]System.Collections.Generic.IComparer`1<string>  {
    .field  public static initonly  class SaryoPhoto.Natural Instance

    // method line 128
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0xbc0c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method Natural::.ctor

    // method line 129
    .method public final virtual hidebysig newslot 
           instance default int32 Compare (string a, string b)  cil managed 
    {
        // Method begins at RVA 0xbc14
	// Code size 353 (0x161)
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
		char	V_8,
		char	V_9,
		int32	V_10)
	IL_0000:  ldc.i4.0 
	IL_0001:  stloc.0 
	IL_0002:  ldc.i4.0 
	IL_0003:  stloc.1 
	IL_0004:  br IL_012f

	IL_0009:  ldarg.1 
	IL_000a:  ldloc.0 
	IL_000b:  callvirt instance char string::get_Chars(int32)
	IL_0010:  call bool char::IsDigit(char)
	IL_0015:  brfalse IL_00f8

	IL_001a:  ldarg.2 
	IL_001b:  ldloc.1 
	IL_001c:  callvirt instance char string::get_Chars(int32)
	IL_0021:  call bool char::IsDigit(char)
	IL_0026:  brfalse IL_00f8

	IL_002b:  ldloc.0 
	IL_002c:  stloc.2 
	IL_002d:  ldloc.1 
	IL_002e:  stloc.3 
	IL_002f:  br IL_0038

	IL_0034:  ldloc.0 
	IL_0035:  ldc.i4.1 
	IL_0036:  add 
	IL_0037:  stloc.0 
	IL_0038:  ldloc.0 
	IL_0039:  ldarg.1 
	IL_003a:  callvirt instance int32 string::get_Length()
	IL_003f:  bge IL_0055

	IL_0044:  ldarg.1 
	IL_0045:  ldloc.0 
	IL_0046:  callvirt instance char string::get_Chars(int32)
	IL_004b:  call bool char::IsDigit(char)
	IL_0050:  brtrue IL_0034

	IL_0055:  br IL_005e

	IL_005a:  ldloc.1 
	IL_005b:  ldc.i4.1 
	IL_005c:  add 
	IL_005d:  stloc.1 
	IL_005e:  ldloc.1 
	IL_005f:  ldarg.2 
	IL_0060:  callvirt instance int32 string::get_Length()
	IL_0065:  bge IL_007b

	IL_006a:  ldarg.2 
	IL_006b:  ldloc.1 
	IL_006c:  callvirt instance char string::get_Chars(int32)
	IL_0071:  call bool char::IsDigit(char)
	IL_0076:  brtrue IL_005a

	IL_007b:  ldarg.1 
	IL_007c:  ldloc.2 
	IL_007d:  ldloc.0 
	IL_007e:  ldloc.2 
	IL_007f:  sub 
	IL_0080:  callvirt instance string string::Substring(int32, int32)
	IL_0085:  ldc.i4.1 
	IL_0086:  newarr [mscorlib]System.Char
	IL_008b:  dup 
	IL_008c:  ldc.i4.0 
	IL_008d:  ldc.i4.s 0x30
	IL_008f:  stelem.i2 
	IL_0090:  callvirt instance string string::TrimStart(char[])
	IL_0095:  stloc.s 4
	IL_0097:  ldarg.2 
	IL_0098:  ldloc.3 
	IL_0099:  ldloc.1 
	IL_009a:  ldloc.3 
	IL_009b:  sub 
	IL_009c:  callvirt instance string string::Substring(int32, int32)
	IL_00a1:  ldc.i4.1 
	IL_00a2:  newarr [mscorlib]System.Char
	IL_00a7:  dup 
	IL_00a8:  ldc.i4.0 
	IL_00a9:  ldc.i4.s 0x30
	IL_00ab:  stelem.i2 
	IL_00ac:  callvirt instance string string::TrimStart(char[])
	IL_00b1:  stloc.s 5
	IL_00b3:  ldloc.s 4
	IL_00b5:  callvirt instance int32 string::get_Length()
	IL_00ba:  ldloc.s 5
	IL_00bc:  callvirt instance int32 string::get_Length()
	IL_00c1:  beq IL_00de

	IL_00c6:  ldloc.s 4
	IL_00c8:  callvirt instance int32 string::get_Length()
	IL_00cd:  stloc.s 6
	IL_00cf:  ldloca.s 6
	IL_00d1:  ldloc.s 5
	IL_00d3:  callvirt instance int32 string::get_Length()
	IL_00d8:  call instance int32 int32::CompareTo(int32)
	IL_00dd:  ret 
	IL_00de:  ldloc.s 4
	IL_00e0:  ldloc.s 5
	IL_00e2:  call int32 string::CompareOrdinal(string, string)
	IL_00e7:  stloc.s 7
	IL_00e9:  ldloc.s 7
	IL_00eb:  brfalse IL_00f3

	IL_00f0:  ldloc.s 7
	IL_00f2:  ret 
	IL_00f3:  br IL_012f

	IL_00f8:  ldarg.1 
	IL_00f9:  ldloc.0 
	IL_00fa:  callvirt instance char string::get_Chars(int32)
	IL_00ff:  call char char::ToUpperInvariant(char)
	IL_0104:  stloc.s 8
	IL_0106:  ldarg.2 
	IL_0107:  ldloc.1 
	IL_0108:  callvirt instance char string::get_Chars(int32)
	IL_010d:  call char char::ToUpperInvariant(char)
	IL_0112:  stloc.s 9
	IL_0114:  ldloc.s 8
	IL_0116:  ldloc.s 9
	IL_0118:  beq IL_0127

	IL_011d:  ldloca.s 8
	IL_011f:  ldloc.s 9
	IL_0121:  call instance int32 char::CompareTo(char)
	IL_0126:  ret 
	IL_0127:  ldloc.0 
	IL_0128:  ldc.i4.1 
	IL_0129:  add 
	IL_012a:  stloc.0 
	IL_012b:  ldloc.1 
	IL_012c:  ldc.i4.1 
	IL_012d:  add 
	IL_012e:  stloc.1 
	IL_012f:  ldloc.0 
	IL_0130:  ldarg.1 
	IL_0131:  callvirt instance int32 string::get_Length()
	IL_0136:  bge IL_0147

	IL_013b:  ldloc.1 
	IL_013c:  ldarg.2 
	IL_013d:  callvirt instance int32 string::get_Length()
	IL_0142:  blt IL_0009

	IL_0147:  ldarg.1 
	IL_0148:  callvirt instance int32 string::get_Length()
	IL_014d:  ldloc.0 
	IL_014e:  sub 
	IL_014f:  stloc.s 10
	IL_0151:  ldloca.s 10
	IL_0153:  ldarg.2 
	IL_0154:  callvirt instance int32 string::get_Length()
	IL_0159:  ldloc.1 
	IL_015a:  sub 
	IL_015b:  call instance int32 int32::CompareTo(int32)
	IL_0160:  ret 
    } // end of method Natural::Compare

    // method line 130
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0xbd81
	// Code size 11 (0xb)
	.maxstack 8
	IL_0000:  newobj instance void class SaryoPhoto.Natural::'.ctor'()
	IL_0005:  stsfld class SaryoPhoto.Natural SaryoPhoto.Natural::Instance
	IL_000a:  ret 
    } // end of method Natural::.cctor

  } // end of class SaryoPhoto.Natural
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
    .field  public static  valuetype [System.Drawing]System.Drawing.Color OnAccent
    .field  public static  valuetype [System.Drawing]System.Drawing.Color Point
    .field  public static  valuetype [System.Drawing]System.Drawing.Color PointDark
    .field  public static  valuetype [System.Drawing]System.Drawing.Color PointLight
    .field  public static  class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventHandler '<>f__am$cache0'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static  class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventHandler '<>f__am$cache1'
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....


    // method line 208
    .method public static hidebysig specialname 
           default valuetype [System.Drawing]System.Drawing.Color get_P ()  cil managed 
    {
        // Method begins at RVA 0xfbdc
	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldsflda valuetype [System.Drawing]System.Drawing.Color Themed.Th::Point
	IL_0005:  call instance bool valuetype [System.Drawing]System.Drawing.Color::get_IsEmpty()
	IL_000a:  brfalse IL_0019

	IL_000f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0014:  br IL_001e

	IL_0019:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Point
	IL_001e:  ret 
    } // end of method Th::get_P

    // method line 209
    .method public static hidebysig specialname 
           default valuetype [System.Drawing]System.Drawing.Color get_PD ()  cil managed 
    {
        // Method begins at RVA 0xfbfc
	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldsflda valuetype [System.Drawing]System.Drawing.Color Themed.Th::PointDark
	IL_0005:  call instance bool valuetype [System.Drawing]System.Drawing.Color::get_IsEmpty()
	IL_000a:  brfalse IL_0019

	IL_000f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_0014:  br IL_001e

	IL_0019:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::PointDark
	IL_001e:  ret 
    } // end of method Th::get_PD

    // method line 210
    .method public static hidebysig specialname 
           default valuetype [System.Drawing]System.Drawing.Color get_PL ()  cil managed 
    {
        // Method begins at RVA 0xfc1c
	// Code size 31 (0x1f)
	.maxstack 8
	IL_0000:  ldsflda valuetype [System.Drawing]System.Drawing.Color Themed.Th::PointLight
	IL_0005:  call instance bool valuetype [System.Drawing]System.Drawing.Color::get_IsEmpty()
	IL_000a:  brfalse IL_0019

	IL_000f:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0014:  br IL_001e

	IL_0019:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::PointLight
	IL_001e:  ret 
    } // end of method Th::get_PL

    // method line 211
    .method public static hidebysig specialname 
           default valuetype [System.Drawing]System.Drawing.Color get_OnP ()  cil managed 
    {
        // Method begins at RVA 0xfc3c
	// Code size 102 (0x66)
	.maxstack 3
	.locals init (
		valuetype [System.Drawing]System.Drawing.Color	V_0)
	IL_0000:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_P()
	IL_0005:  stloc.0 
	IL_0006:  ldc.r8 0.29899999999999999
	IL_000f:  ldloca.s 0
	IL_0011:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_R()
	IL_0016:  conv.r8 
	IL_0017:  mul 
	IL_0018:  ldc.r8 0.58699999999999997
	IL_0021:  ldloca.s 0
	IL_0023:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_G()
	IL_0028:  conv.r8 
	IL_0029:  mul 
	IL_002a:  add 
	IL_002b:  ldc.r8 0.114
	IL_0034:  ldloca.s 0
	IL_0036:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_B()
	IL_003b:  conv.r8 
	IL_003c:  mul 
	IL_003d:  add 
	IL_003e:  ldc.r8 255.
	IL_0047:  div 
	IL_0048:  ldc.r8 0.62
	IL_0051:  ble.un IL_0060

	IL_0056:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_005b:  br IL_0065

	IL_0060:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0065:  ret 
    } // end of method Th::get_OnP

    // method line 212
    .method public static hidebysig 
           default void Init (valuetype [System.Drawing]System.Drawing.Color accent, valuetype [System.Drawing]System.Drawing.Color dark, valuetype [System.Drawing]System.Drawing.Color light)  cil managed 
    {
        // Method begins at RVA 0xfcb0
	// Code size 121 (0x79)
	.maxstack 3
	.locals init (
		float64	V_0)
	IL_0000:  ldarg.0 
	IL_0001:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Accent
	IL_0006:  ldarg.1 
	IL_0007:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentDark
	IL_000c:  ldarg.2 
	IL_000d:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::AccentLight
	IL_0012:  ldc.r8 0.29899999999999999
	IL_001b:  ldarga.s 0
	IL_001d:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_R()
	IL_0022:  conv.r8 
	IL_0023:  mul 
	IL_0024:  ldc.r8 0.58699999999999997
	IL_002d:  ldarga.s 0
	IL_002f:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_G()
	IL_0034:  conv.r8 
	IL_0035:  mul 
	IL_0036:  add 
	IL_0037:  ldc.r8 0.114
	IL_0040:  ldarga.s 0
	IL_0042:  call instance unsigned int8 valuetype [System.Drawing]System.Drawing.Color::get_B()
	IL_0047:  conv.r8 
	IL_0048:  mul 
	IL_0049:  add 
	IL_004a:  ldc.r8 255.
	IL_0053:  div 
	IL_0054:  stloc.0 
	IL_0055:  ldloc.0 
	IL_0056:  ldc.r8 0.62
	IL_005f:  ble.un IL_006e

	IL_0064:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Text
	IL_0069:  br IL_0073

	IL_006e:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_0073:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::OnAccent
	IL_0078:  ret 
    } // end of method Th::Init

    // method line 213
    .method public static hidebysig 
           default valuetype [System.Drawing]System.Drawing.Color Mix (valuetype [System.Drawing]System.Drawing.Color a, valuetype [System.Drawing]System.Drawing.Color b, float32 t)  cil managed 
    {
        // Method begins at RVA 0xfd38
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

    // method line 214
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath Round (valuetype [System.Drawing]System.Drawing.RectangleF r, float32 rad)  cil managed 
    {
        // Method begins at RVA 0xfda0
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

    // method line 215
    .method public static hidebysig 
           default class [System.Drawing]System.Drawing.Image Resource (string name)  cil managed 
    {
        // Method begins at RVA 0xfe88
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

    // method line 216
    .method public static hidebysig 
           default void Style (class [System.Windows.Forms]System.Windows.Forms.Control c)  cil managed 
    {
        // Method begins at RVA 0xfed4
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

    // method line 217
    .method public static hidebysig 
           default void StyleListBox (class [System.Windows.Forms]System.Windows.Forms.ListBox lb)  cil managed 
    {
        // Method begins at RVA 0x10020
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

    // method line 218
    .method public static hidebysig 
           default void StyleList (class [System.Windows.Forms]System.Windows.Forms.ListView lv)  cil managed 
    {
        // Method begins at RVA 0x100a0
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

    // method line 219
    .method public static hidebysig 
           default void StyleGrid (class [System.Windows.Forms]System.Windows.Forms.DataGridView g)  cil managed 
    {
        // Method begins at RVA 0x10158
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

    // method line 220
    .method public static hidebysig specialname rtspecialname 
           default void '.cctor' ()  cil managed 
    {
        // Method begins at RVA 0x10240
	// Code size 230 (0xe6)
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
	IL_00bd:  call valuetype [System.Drawing]System.Drawing.Color valuetype [System.Drawing]System.Drawing.Color::get_White()
	IL_00c2:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::OnAccent
	IL_00c7:  ldsfld valuetype [System.Drawing]System.Drawing.Color [System.Drawing]System.Drawing.Color::Empty
	IL_00cc:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Point
	IL_00d1:  ldsfld valuetype [System.Drawing]System.Drawing.Color [System.Drawing]System.Drawing.Color::Empty
	IL_00d6:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::PointDark
	IL_00db:  ldsfld valuetype [System.Drawing]System.Drawing.Color [System.Drawing]System.Drawing.Color::Empty
	IL_00e0:  stsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::PointLight
	IL_00e5:  ret 
    } // end of method Th::.cctor

    // method line 221
    .method public static hidebysig 
           default void '<StyleList>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x10332
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewItemEventArgs::set_DrawDefault(bool)
	IL_0007:  ret 
    } // end of method Th::<StyleList>m__0

    // method line 222
    .method public static hidebysig 
           default void '<StyleList>m__1' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x1033b
	// Code size 8 (0x8)
	.maxstack 8
	IL_0000:  ldarg.1 
	IL_0001:  ldc.i4.1 
	IL_0002:  callvirt instance void class [System.Windows.Forms]System.Windows.Forms.DrawListViewSubItemEventArgs::set_DrawDefault(bool)
	IL_0007:  ret 
    } // end of method Th::<StyleList>m__1

	.property valuetype [System.Drawing]System.Drawing.Color P ()
	{
		.get default valuetype [System.Drawing]System.Drawing.Color Themed.Th::get_P () 
	}
	.property valuetype [System.Drawing]System.Drawing.Color PD ()
	{
		.get default valuetype [System.Drawing]System.Drawing.Color Themed.Th::get_PD () 
	}
	.property valuetype [System.Drawing]System.Drawing.Color PL ()
	{
		.get default valuetype [System.Drawing]System.Drawing.Color Themed.Th::get_PL () 
	}
	.property valuetype [System.Drawing]System.Drawing.Color OnP ()
	{
		.get default valuetype [System.Drawing]System.Drawing.Color Themed.Th::get_OnP () 
	}
  .class nested public auto ansi sealed beforefieldinit '<StyleListBox>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [System.Windows.Forms]System.Windows.Forms.ListBox lb

    // method line 377
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x10344
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <StyleListBox>c__AnonStorey0::.ctor

    // method line 378
    .method public hidebysig 
           instance default void '<>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawItemEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x1034c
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

  .class nested public auto ansi sealed beforefieldinit '<StyleList>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [System.Windows.Forms]System.Windows.Forms.ListView lv

    // method line 379
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x1046c
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <StyleList>c__AnonStorey1::.ctor

    // method line 380
    .method public hidebysig 
           instance default void '<>m__0' (object s, class [System.Windows.Forms]System.Windows.Forms.DrawListViewColumnHeaderEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x10474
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
    .field  public  valuetype Themed.RButton/Kinds kind
    .field  public  bool hot
    .field  public  bool down

    // method line 223
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x10600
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

    // method line 224
    .method public hidebysig specialname 
           instance default valuetype Themed.RButton/Kinds get_Kind ()  cil managed 
    {
        // Method begins at RVA 0x1063d
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0006:  ret 
    } // end of method RButton::get_Kind

    // method line 225
    .method public hidebysig specialname 
           instance default void set_Kind (valuetype Themed.RButton/Kinds 'value')  cil managed 
    {
        // Method begins at RVA 0x10645
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldarg.1 
	IL_0002:  stfld valuetype Themed.RButton/Kinds Themed.RButton::kind
	IL_0007:  ldarg.0 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_000d:  ret 
    } // end of method RButton::set_Kind

    // method line 226
    .method public virtual hidebysig 
           instance default void OnMouseEnter (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x10654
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

    // method line 227
    .method public virtual hidebysig 
           instance default void OnMouseLeave (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x1066a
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

    // method line 228
    .method public virtual hidebysig 
           instance default void OnMouseDown (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x10687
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

    // method line 229
    .method public virtual hidebysig 
           instance default void OnMouseUp (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x1069d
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

    // method line 230
    .method public virtual hidebysig 
           instance default void OnEnabledChanged (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x106b3
	// Code size 14 (0xe)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0006:  ldarg.0 
	IL_0007:  ldarg.1 
	IL_0008:  call instance void class [System.Windows.Forms]System.Windows.Forms.ButtonBase::OnEnabledChanged(class [mscorlib]System.EventArgs)
	IL_000d:  ret 
    } // end of method RButton::OnEnabledChanged

    // method line 231
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x106c4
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

	IL_0069:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_P()
	IL_006e:  stloc.2 
	IL_006f:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_P()
	IL_0074:  stloc.3 
	IL_0075:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_OnP()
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
    .field  public  int32 max
    .field  public  int32 val

    // method line 232
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x10a38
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

    // method line 233
    .method public hidebysig specialname 
           instance default int32 get_Maximum ()  cil managed 
    {
        // Method begins at RVA 0x10a54
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.ThinBar::max
	IL_0006:  ret 
    } // end of method ThinBar::get_Maximum

    // method line 234
    .method public hidebysig specialname 
           instance default void set_Maximum (int32 'value')  cil managed 
    {
        // Method begins at RVA 0x10a5c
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

    // method line 235
    .method public hidebysig specialname 
           instance default int32 get_Value ()  cil managed 
    {
        // Method begins at RVA 0x10a71
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.ThinBar::val
	IL_0006:  ret 
    } // end of method ThinBar::get_Value

    // method line 236
    .method public hidebysig specialname 
           instance default void set_Value (int32 'value')  cil managed 
    {
        // Method begins at RVA 0x10a79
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

    // method line 237
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x10a9c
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

    // method line 238
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (string text)  cil managed 
    {
        // Method begins at RVA 0x10c10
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
    .field  public  int32 sel
    .field  public  class [mscorlib]System.EventHandler SelectedIndexChanged
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .custom instance void class [mscorlib]System.Diagnostics.DebuggerBrowsableAttribute::'.ctor'(valuetype [mscorlib]System.Diagnostics.DebuggerBrowsableState) =  (01 00 00 00 00 00 00 00 ) // ........


    // method line 239
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x10c31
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

    // method line 240
    .method public hidebysig specialname 
           instance default void add_SelectedIndexChanged (class [mscorlib]System.EventHandler 'value')  cil managed 
    {
        // Method begins at RVA 0x10c58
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

    // method line 241
    .method public hidebysig specialname 
           instance default void remove_SelectedIndexChanged (class [mscorlib]System.EventHandler 'value')  cil managed 
    {
        // Method begins at RVA 0x10c90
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

    // method line 242
    .method public hidebysig 
           instance default void AddPage (class Themed.Page p)  cil managed 
    {
        // Method begins at RVA 0x10cc6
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

    // method line 243
    .method public hidebysig specialname 
           instance default int32 get_SelectedIndex ()  cil managed 
    {
        // Method begins at RVA 0x10cfa
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  ldfld int32 Themed.PageHost::sel
	IL_0006:  ret 
    } // end of method PageHost::get_SelectedIndex

    // method line 244
    .method public hidebysig specialname 
           instance default void set_SelectedIndex (int32 'value')  cil managed 
    {
        // Method begins at RVA 0x10d04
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

    // method line 245
    .method public hidebysig specialname 
           instance default class Themed.Page get_SelectedTab ()  cil managed 
    {
        // Method begins at RVA 0x10d8f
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

    // method line 246
    .method public hidebysig specialname 
           instance default void set_SelectedTab (class Themed.Page 'value')  cil managed 
    {
        // Method begins at RVA 0x10db4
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
    .field  public initonly  class Themed.PageHost tabs
    .field  public  int32 hot
    .field  public  valuetype [System.Drawing]System.Drawing.Rectangle[] rects

    // method line 247
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class Themed.PageHost t)  cil managed 
    {
        // Method begins at RVA 0x10dc8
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

    // method line 248
    .method public hidebysig 
           instance default void Layout2 (class [System.Drawing]System.Drawing.Graphics g)  cil managed 
    {
        // Method begins at RVA 0x10e28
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

    // method line 249
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x10ef8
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

	  IL_0147:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::OnAccent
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

    // method line 250
    .method public virtual hidebysig 
           instance default void OnMouseMove (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x110b0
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

    // method line 251
    .method public virtual hidebysig 
           instance default void OnMouseLeave (class [mscorlib]System.EventArgs e)  cil managed 
    {
        // Method begins at RVA 0x11107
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

    // method line 252
    .method public virtual hidebysig 
           instance default void OnMouseClick (class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x11120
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

    // method line 253
    .method public hidebysig 
           instance default void '<TabStrip>m__0' (object s, class [mscorlib]System.EventArgs e)  cil managed 
    {
        .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

        // Method begins at RVA 0x11181
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void class [System.Windows.Forms]System.Windows.Forms.Control::Invalidate()
	IL_0006:  ret 
    } // end of method TabStrip::<TabStrip>m__0

  .class nested public auto ansi sealed beforefieldinit '<OnMouseMove>c__AnonStorey0'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e

    // method line 381
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x11189
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <OnMouseMove>c__AnonStorey0::.ctor

    // method line 382
    .method public hidebysig 
           instance default bool '<>m__0' (valuetype [System.Drawing]System.Drawing.Rectangle r)  cil managed 
    {
        // Method begins at RVA 0x11191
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

  .class nested public auto ansi sealed beforefieldinit '<OnMouseClick>c__AnonStorey1'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public  class [System.Windows.Forms]System.Windows.Forms.MouseEventArgs e

    // method line 383
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' ()  cil managed 
    {
        // Method begins at RVA 0x111a5
	// Code size 7 (0x7)
	.maxstack 8
	IL_0000:  ldarg.0 
	IL_0001:  call instance void object::'.ctor'()
	IL_0006:  ret 
    } // end of method <OnMouseClick>c__AnonStorey1::.ctor

    // method line 384
    .method public hidebysig 
           instance default bool '<>m__0' (valuetype [System.Drawing]System.Drawing.Rectangle r)  cil managed 
    {
        // Method begins at RVA 0x111ad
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
    .field  public initonly  class [System.Drawing]System.Drawing.Image badge
    .field  public initonly  string title
    .field  public initonly  string 'sub'
    .field  public initonly  string ver

    // method line 254
    .method public hidebysig specialname rtspecialname 
           instance default void '.ctor' (class [System.Drawing]System.Drawing.Image badge, string title, string 'sub', string ver)  cil managed 
    {
        // Method begins at RVA 0x111c1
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

    // method line 255
    .method public virtual hidebysig 
           instance default void OnPaint (class [System.Windows.Forms]System.Windows.Forms.PaintEventArgs e)  cil managed 
    {
        // Method begins at RVA 0x111f4
	// Code size 536 (0x218)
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
	IL_0020:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_P()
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
	  IL_0118:  ldc.i4 2048
	  IL_011d:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	  IL_0122:  ldloc.0 
	  IL_0123:  ldarg.0 
	  IL_0124:  ldfld string Themed.HeaderPanel::'sub'
	  IL_0129:  ldarg.0 
	  IL_012a:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	  IL_012f:  ldloc.s 4
	  IL_0131:  ldc.i4.1 
	  IL_0132:  sub 
	  IL_0133:  ldloc.s 7
	  IL_0135:  ldloca.s 6
	  IL_0137:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Height()
	  IL_013c:  add 
	  IL_013d:  ldc.i4.2 
	  IL_013e:  sub 
	  IL_013f:  newobj instance void valuetype [System.Drawing]System.Drawing.Point::'.ctor'(int32, int32)
	  IL_0144:  ldsfld valuetype [System.Drawing]System.Drawing.Color Themed.Th::Sub
	  IL_0149:  ldc.i4 2048
	  IL_014e:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Point, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	  IL_0153:  leave IL_0167

	} // end .try 2
	finally  { // 2
	  IL_0158:  ldloc.s 5
	  IL_015a:  brfalse IL_0166

	  IL_015f:  ldloc.s 5
	  IL_0161:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_0166:  endfinally 
	} // end handler 2
	IL_0167:  ldloc.0 
	IL_0168:  ldarg.0 
	IL_0169:  ldfld string Themed.HeaderPanel::ver
	IL_016e:  ldarg.0 
	IL_016f:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_0174:  call valuetype [System.Drawing]System.Drawing.Size class [System.Windows.Forms]System.Windows.Forms.TextRenderer::MeasureText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font)
	IL_0179:  stloc.s 8
	IL_017b:  ldloca.s 9
	IL_017d:  ldarg.0 
	IL_017e:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Width()
	IL_0183:  ldloca.s 8
	IL_0185:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_018a:  sub 
	IL_018b:  ldc.i4.s 0x1e
	IL_018d:  sub 
	IL_018e:  ldarg.0 
	IL_018f:  call instance int32 class [System.Windows.Forms]System.Windows.Forms.Control::get_Height()
	IL_0194:  ldc.i4.s 0x16
	IL_0196:  sub 
	IL_0197:  ldc.i4.2 
	IL_0198:  div 
	IL_0199:  ldc.i4.2 
	IL_019a:  add 
	IL_019b:  ldloca.s 8
	IL_019d:  call instance int32 valuetype [System.Drawing]System.Drawing.Size::get_Width()
	IL_01a2:  ldc.i4.s 0x10
	IL_01a4:  add 
	IL_01a5:  ldc.i4.s 0x16
	IL_01a7:  call instance void valuetype [System.Drawing]System.Drawing.Rectangle::'.ctor'(int32, int32, int32, int32)
	IL_01ac:  ldloc.s 9
	IL_01ae:  call valuetype [System.Drawing]System.Drawing.RectangleF valuetype [System.Drawing]System.Drawing.RectangleF::op_Implicit(valuetype [System.Drawing]System.Drawing.Rectangle)
	IL_01b3:  ldc.r4 11.
	IL_01b8:  call class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath class Themed.Th::Round(valuetype [System.Drawing]System.Drawing.RectangleF, float32)
	IL_01bd:  stloc.s 10
	.try { // 4
	  IL_01bf:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_PL()
	  IL_01c4:  newobj instance void class [System.Drawing]System.Drawing.SolidBrush::'.ctor'(valuetype [System.Drawing]System.Drawing.Color)
	  IL_01c9:  stloc.s 11
	  .try { // 3
	    IL_01cb:  ldloc.0 
	    IL_01cc:  ldloc.s 11
	    IL_01ce:  ldloc.s 10
	    IL_01d0:  callvirt instance void class [System.Drawing]System.Drawing.Graphics::FillPath(class [System.Drawing]System.Drawing.Brush, class [System.Drawing]System.Drawing.Drawing2D.GraphicsPath)
	    IL_01d5:  leave IL_01e9

	  } // end .try 3
	  finally  { // 3
	    IL_01da:  ldloc.s 11
	    IL_01dc:  brfalse IL_01e8

	    IL_01e1:  ldloc.s 11
	    IL_01e3:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	    IL_01e8:  endfinally 
	  } // end handler 3
	  IL_01e9:  leave IL_01fd

	} // end .try 4
	finally  { // 4
	  IL_01ee:  ldloc.s 10
	  IL_01f0:  brfalse IL_01fc

	  IL_01f5:  ldloc.s 10
	  IL_01f7:  callvirt instance void class [mscorlib]System.IDisposable::Dispose()
	  IL_01fc:  endfinally 
	} // end handler 4
	IL_01fd:  ldloc.0 
	IL_01fe:  ldarg.0 
	IL_01ff:  ldfld string Themed.HeaderPanel::ver
	IL_0204:  ldarg.0 
	IL_0205:  callvirt instance class [System.Drawing]System.Drawing.Font class [System.Windows.Forms]System.Windows.Forms.Control::get_Font()
	IL_020a:  ldloc.s 9
	IL_020c:  call valuetype [System.Drawing]System.Drawing.Color class Themed.Th::get_PD()
	IL_0211:  ldc.i4.5 
	IL_0212:  call void class [System.Windows.Forms]System.Windows.Forms.TextRenderer::DrawText(class [System.Drawing]System.Drawing.IDeviceContext, string, class [System.Drawing]System.Drawing.Font, valuetype [System.Drawing]System.Drawing.Rectangle, valuetype [System.Drawing]System.Drawing.Color, valuetype [System.Windows.Forms]System.Windows.Forms.TextFormatFlags)
	IL_0217:  ret 
    } // end of method HeaderPanel::OnPaint

  } // end of class Themed.HeaderPanel
}

  .class public auto ansi abstract sealed beforefieldinit '<PrivateImplementationDetails>'
  	extends [mscorlib]System.Object
  {
    .custom instance void class [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::'.ctor'() =  (01 00 00 00 ) // ....

    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'$ArrayType=24' '$field-DB17E883A647963A26D973378923EF4649801319' at D_00020000
    .field  public static initonly  valuetype '<PrivateImplementationDetails>'/'$ArrayType=16' '$field-B7463E121B746C9C4CAE4787FEB60ED0706BA039' at D_00020018

  .class nested public sequential ansi sealed beforefieldinit '$ArrayType=24'
  	extends [mscorlib]System.ValueType
  {
    .pack 1
    .size 24

  } // end of class $ArrayType=24

  .class nested public sequential ansi sealed beforefieldinit '$ArrayType=16'
  	extends [mscorlib]System.ValueType
  {
    .pack 1
    .size 16

  } // end of class $ArrayType=16

  } // end of class <PrivateImplementationDetails>
.data D_00020000 = bytearray (00 00 00 00 01 00 00 00 02 00 00 00 03 00 00 00 04 00 00 00 05 00 00 00)
.data D_00020018 = bytearray (00 00 00 00 02 00 00 00 03 00 00 00 05 00 00 00)
