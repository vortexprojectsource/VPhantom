
//  Microsoft (R) .NET Framework IL Disassembler.  Version 4.8.3928.0
//  Copyright (c) Microsoft Corporation.  All rights reserved.



// Metadata version: v2.0.50727
.module extern kernel32.dll
.module extern VphnProxyStub.dll
.module extern advapi32.dll
.assembly extern mscorlib
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern System
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern 'VP-Common'
{
  .ver 1:0:0:0
}
.assembly extern System.Windows.Forms
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly 'VP-ComRegistrar'
{
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) 
  .custom instance void [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                                                                                                             63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 )       // ceptionThrows.

  // --- The following custom attribute is added automatically, do not uncomment -------
  //  .custom instance void [mscorlib]System.Diagnostics.DebuggableAttribute::.ctor(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) = ( 01 00 02 00 00 00 00 00 ) 

  .custom instance void [mscorlib]System.Reflection.AssemblyTitleAttribute::.ctor(string)  = ( 01 00 14 56 50 68 61 6E 74 6F 6D 20 43 4F 4D 20 55 74 69 6C 69 74 79 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCompanyAttribute::.ctor(string)  = ( 01 00 10 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyProductAttribute::.ctor(string)  = ( 01 00 08 56 50 68 61 6E 74 6F 6D 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCopyrightAttribute::.ctor(string)  = ( 01 00 24 43 6F 70 79 72 69 67 68 74 20 32 30 32 35 2D 32 30 32 36 20 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyFileVersionAttribute::.ctor(string)  = ( 01 00 05 31 2E 30 2E 30 00 00 )
  .hash algorithm 0x00008004
  .ver 1:0:0:0
}
.module 'VP-ComRegistrar.exe'
// MVID: {BF2E0E20-1EA9-4851-BF7F-E5DEADE8710D}
.imagebase 0x00400000
.file alignment 0x00000200
.stackreserve 0x00100000
.subsystem 0x0002       // WINDOWS_GUI
.corflags 0x00000001    //  ILONLY
// Image base: 0x000001F779910000


// =============== CLASS MEMBERS DECLARATION ===================

.class public auto ansi beforefieldinit VPhantom.ComRegistrar.FixUpOle
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested private RegBase
         extends [mscorlib]System.Enum
  {
    .field public specialname rtspecialname int32 value__
    .field public static literal valuetype VPhantom.ComRegistrar.FixUpOle/RegBase CLASSES_ROOT = int32(0x00000000)
    .field public static literal valuetype VPhantom.ComRegistrar.FixUpOle/RegBase CURRENT_USER = int32(0x00000001)
    .field public static literal valuetype VPhantom.ComRegistrar.FixUpOle/RegBase LOCAL_MACHINE = int32(0x00000002)
  } // end of class RegBase

  .field private static string olePath
  .field private static uint32 MAX_BUFF
  .field private static string[] oleKeyPathsClassesRoot
  .field private static string[] oleKeyPathsCurrentUser
  .field private static string[] oleKeyPathsLocalMachine
  .method private hidebysig static pinvokeimpl("kernel32.dll" winapi) 
          uint32  GetSystemDirectory([out] class [mscorlib]System.Text.StringBuilder lpBuffer,
                                     uint32 uSize) cil managed preservesig
  {
  }
  .method private hidebysig static pinvokeimpl("kernel32.dll" lasterr winapi) 
          bool  marshal( bool)  IsWow64Process([in] native int hProcess,
                                               [out] bool& wow64Process) cil managed preservesig
  {
  }
  .method public hidebysig static bool  IsOs64Bit() cil managed
  {
    // Code size       27 (0x1b)
    .maxstack  8
    IL_0000:  call       int32 [mscorlib]System.IntPtr::get_Size()
    IL_0005:  ldc.i4.8
    IL_0006:  beq.s      IL_0017

    IL_0008:  call       int32 [mscorlib]System.IntPtr::get_Size()
    IL_000d:  ldc.i4.4
    IL_000e:  bne.un.s   IL_0019

    IL_0010:  call       bool VPhantom.ComRegistrar.FixUpOle::InternalCheckIsWow64()
    IL_0015:  brfalse.s  IL_0019

    IL_0017:  ldc.i4.1
    IL_0018:  ret

    IL_0019:  ldc.i4.0
    IL_001a:  ret
  } // end of method FixUpOle::IsOs64Bit

  .method private hidebysig static bool  InternalCheckIsWow64() cil managed
  {
    // Code size       97 (0x61)
    .maxstack  2
    .locals init (class [System]System.Diagnostics.Process V_0,
             bool V_1,
             bool V_2)
    IL_0000:  call       class [mscorlib]System.OperatingSystem [mscorlib]System.Environment::get_OSVersion()
    IL_0005:  callvirt   instance class [mscorlib]System.Version [mscorlib]System.OperatingSystem::get_Version()
    IL_000a:  callvirt   instance int32 [mscorlib]System.Version::get_Major()
    IL_000f:  ldc.i4.5
    IL_0010:  bne.un.s   IL_0024

    IL_0012:  call       class [mscorlib]System.OperatingSystem [mscorlib]System.Environment::get_OSVersion()
    IL_0017:  callvirt   instance class [mscorlib]System.Version [mscorlib]System.OperatingSystem::get_Version()
    IL_001c:  callvirt   instance int32 [mscorlib]System.Version::get_Minor()
    IL_0021:  ldc.i4.1
    IL_0022:  bge.s      IL_0036

    IL_0024:  call       class [mscorlib]System.OperatingSystem [mscorlib]System.Environment::get_OSVersion()
    IL_0029:  callvirt   instance class [mscorlib]System.Version [mscorlib]System.OperatingSystem::get_Version()
    IL_002e:  callvirt   instance int32 [mscorlib]System.Version::get_Major()
    IL_0033:  ldc.i4.6
    IL_0034:  blt.s      IL_005d

    IL_0036:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::GetCurrentProcess()
    IL_003b:  stloc.0
    .try
    {
      IL_003c:  ldloc.0
      IL_003d:  callvirt   instance native int [System]System.Diagnostics.Process::get_Handle()
      IL_0042:  ldloca.s   V_1
      IL_0044:  call       bool VPhantom.ComRegistrar.FixUpOle::IsWow64Process(native int,
                                                                                 bool&)
      IL_0049:  brtrue.s   IL_004f

      IL_004b:  ldc.i4.0
      IL_004c:  stloc.2
      IL_004d:  leave.s    IL_005f

      IL_004f:  ldloc.1
      IL_0050:  stloc.2
      IL_0051:  leave.s    IL_005f

    }  // end .try
    finally
    {
      IL_0053:  ldloc.0
      IL_0054:  brfalse.s  IL_005c

      IL_0056:  ldloc.0
      IL_0057:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_005c:  endfinally
    }  // end handler
    IL_005d:  ldc.i4.0
    IL_005e:  ret

    IL_005f:  ldloc.2
    IL_0060:  ret
  } // end of method FixUpOle::InternalCheckIsWow64

  .method public hidebysig static bool  FixOle(string arg) cil managed
  {
    // Code size       385 (0x181)
    .maxstack  5
    .locals init (bool V_0,
             string[] V_1,
             int32 V_2,
             string V_3,
             class [mscorlib]Microsoft.Win32.RegistryKey V_4,
             string V_5,
             string V_6,
             class [mscorlib]Microsoft.Win32.RegistryKey V_7,
             string V_8,
             string V_9,
             class [mscorlib]Microsoft.Win32.RegistryKey V_10,
             string V_11)
    IL_0000:  ldc.i4.1
    IL_0001:  stloc.0
    IL_0002:  ldarg.0
    IL_0003:  brfalse.s  IL_0014

    IL_0005:  ldarg.0
    IL_0006:  ldstr      "s"
    IL_000b:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0010:  brfalse.s  IL_0014

    IL_0012:  ldc.i4.0
    IL_0013:  stloc.0
    IL_0014:  newobj     instance void [mscorlib]System.Text.StringBuilder::.ctor()
    IL_0019:  dup
    IL_001a:  ldsfld     uint32 VPhantom.ComRegistrar.FixUpOle::MAX_BUFF
    IL_001f:  call       uint32 VPhantom.ComRegistrar.FixUpOle::GetSystemDirectory(class [mscorlib]System.Text.StringBuilder,
                                                                                     uint32)
    IL_0024:  pop
    IL_0025:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_002a:  ldstr      "oleaut32.dll"
    IL_002f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0034:  stsfld     string VPhantom.ComRegistrar.FixUpOle::olePath
    IL_0039:  ldsfld     string[] VPhantom.ComRegistrar.FixUpOle::oleKeyPathsClassesRoot
    IL_003e:  stloc.1
    IL_003f:  ldc.i4.0
    IL_0040:  stloc.2
    IL_0041:  br.s       IL_009d

    IL_0043:  ldloc.1
    IL_0044:  ldloc.2
    IL_0045:  ldelem.ref
    IL_0046:  stloc.3
    IL_0047:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::ClassesRoot
    IL_004c:  ldloc.3
    IL_004d:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
    IL_0052:  stloc.s    V_4
    IL_0054:  ldloc.s    V_4
    IL_0056:  brfalse.s  IL_0099

    IL_0058:  ldloc.s    V_4
    IL_005a:  ldnull
    IL_005b:  callvirt   instance object [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
    IL_0060:  castclass  [mscorlib]System.String
    IL_0065:  stloc.s    V_5
    IL_0067:  ldloc.s    V_5
    IL_0069:  brfalse.s  IL_0099

    IL_006b:  ldloc.s    V_5
    IL_006d:  ldsfld     string VPhantom.ComRegistrar.FixUpOle::olePath
    IL_0072:  callvirt   instance bool [mscorlib]System.String::Equals(string)
    IL_0077:  brtrue.s   IL_0099

    IL_0079:  ldstr      "Trying to fix: classes root - {0}"
    IL_007e:  ldc.i4.1
    IL_007f:  newarr     [mscorlib]System.Object
    IL_0084:  dup
    IL_0085:  ldc.i4.0
    IL_0086:  ldloc.3
    IL_0087:  stelem.ref
    IL_0088:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_008d:  ldc.i4.0
    IL_008e:  ldloc.3
    IL_008f:  ldloc.0
    IL_0090:  call       bool VPhantom.ComRegistrar.FixUpOle::WriteTrustedRegistry(int32,
                                                                                     string,
                                                                                     bool)
    IL_0095:  brtrue.s   IL_0099

    IL_0097:  ldc.i4.0
    IL_0098:  ret

    IL_0099:  ldloc.2
    IL_009a:  ldc.i4.1
    IL_009b:  add
    IL_009c:  stloc.2
    IL_009d:  ldloc.2
    IL_009e:  ldloc.1
    IL_009f:  ldlen
    IL_00a0:  conv.i4
    IL_00a1:  blt.s      IL_0043

    IL_00a3:  ldsfld     string[] VPhantom.ComRegistrar.FixUpOle::oleKeyPathsCurrentUser
    IL_00a8:  stloc.1
    IL_00a9:  ldc.i4.0
    IL_00aa:  stloc.2
    IL_00ab:  br.s       IL_010b

    IL_00ad:  ldloc.1
    IL_00ae:  ldloc.2
    IL_00af:  ldelem.ref
    IL_00b0:  stloc.s    V_6
    IL_00b2:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::CurrentUser
    IL_00b7:  ldloc.s    V_6
    IL_00b9:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
    IL_00be:  stloc.s    V_7
    IL_00c0:  ldloc.s    V_7
    IL_00c2:  brfalse.s  IL_0107

    IL_00c4:  ldloc.s    V_7
    IL_00c6:  ldnull
    IL_00c7:  callvirt   instance object [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
    IL_00cc:  castclass  [mscorlib]System.String
    IL_00d1:  stloc.s    V_8
    IL_00d3:  ldloc.s    V_8
    IL_00d5:  brfalse.s  IL_0107

    IL_00d7:  ldloc.s    V_8
    IL_00d9:  ldsfld     string VPhantom.ComRegistrar.FixUpOle::olePath
    IL_00de:  callvirt   instance bool [mscorlib]System.String::Equals(string)
    IL_00e3:  brtrue.s   IL_0107

    IL_00e5:  ldstr      "Trying to fix: current user - {0}"
    IL_00ea:  ldc.i4.1
    IL_00eb:  newarr     [mscorlib]System.Object
    IL_00f0:  dup
    IL_00f1:  ldc.i4.0
    IL_00f2:  ldloc.s    V_6
    IL_00f4:  stelem.ref
    IL_00f5:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_00fa:  ldc.i4.1
    IL_00fb:  ldloc.s    V_6
    IL_00fd:  ldloc.0
    IL_00fe:  call       bool VPhantom.ComRegistrar.FixUpOle::WriteTrustedRegistry(int32,
                                                                                     string,
                                                                                     bool)
    IL_0103:  brtrue.s   IL_0107

    IL_0105:  ldc.i4.0
    IL_0106:  ret

    IL_0107:  ldloc.2
    IL_0108:  ldc.i4.1
    IL_0109:  add
    IL_010a:  stloc.2
    IL_010b:  ldloc.2
    IL_010c:  ldloc.1
    IL_010d:  ldlen
    IL_010e:  conv.i4
    IL_010f:  blt.s      IL_00ad

    IL_0111:  ldsfld     string[] VPhantom.ComRegistrar.FixUpOle::oleKeyPathsLocalMachine
    IL_0116:  stloc.1
    IL_0117:  ldc.i4.0
    IL_0118:  stloc.2
    IL_0119:  br.s       IL_0179

    IL_011b:  ldloc.1
    IL_011c:  ldloc.2
    IL_011d:  ldelem.ref
    IL_011e:  stloc.s    V_9
    IL_0120:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::LocalMachine
    IL_0125:  ldloc.s    V_9
    IL_0127:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
    IL_012c:  stloc.s    V_10
    IL_012e:  ldloc.s    V_10
    IL_0130:  brfalse.s  IL_0175

    IL_0132:  ldloc.s    V_10
    IL_0134:  ldnull
    IL_0135:  callvirt   instance object [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
    IL_013a:  castclass  [mscorlib]System.String
    IL_013f:  stloc.s    V_11
    IL_0141:  ldloc.s    V_11
    IL_0143:  brfalse.s  IL_0175

    IL_0145:  ldloc.s    V_11
    IL_0147:  ldsfld     string VPhantom.ComRegistrar.FixUpOle::olePath
    IL_014c:  callvirt   instance bool [mscorlib]System.String::Equals(string)
    IL_0151:  brtrue.s   IL_0175

    IL_0153:  ldstr      "Trying to fix: local machine - {0}"
    IL_0158:  ldc.i4.1
    IL_0159:  newarr     [mscorlib]System.Object
    IL_015e:  dup
    IL_015f:  ldc.i4.0
    IL_0160:  ldloc.s    V_9
    IL_0162:  stelem.ref
    IL_0163:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0168:  ldc.i4.2
    IL_0169:  ldloc.s    V_9
    IL_016b:  ldloc.0
    IL_016c:  call       bool VPhantom.ComRegistrar.FixUpOle::WriteTrustedRegistry(int32,
                                                                                     string,
                                                                                     bool)
    IL_0171:  brtrue.s   IL_0175

    IL_0173:  ldc.i4.0
    IL_0174:  ret

    IL_0175:  ldloc.2
    IL_0176:  ldc.i4.1
    IL_0177:  add
    IL_0178:  stloc.2
    IL_0179:  ldloc.2
    IL_017a:  ldloc.1
    IL_017b:  ldlen
    IL_017c:  conv.i4
    IL_017d:  blt.s      IL_011b

    IL_017f:  ldc.i4.1
    IL_0180:  ret
  } // end of method FixUpOle::FixOle

  .method public hidebysig static bool  WriteTrustedRegistry(int32 regType,
                                                             string regPath,
                                                             bool blAdd) cil managed
  {
    // Code size       398 (0x18e)
    .maxstack  5
    .locals init (class [mscorlib]System.Security.Principal.WindowsIdentity V_0,
             class [mscorlib]Microsoft.Win32.RegistryKey V_1,
             class [mscorlib]System.Security.AccessControl.RegistrySecurity V_2,
             class [mscorlib]System.Security.Principal.SecurityIdentifier V_3,
             class [mscorlib]System.Security.AccessControl.RegistryAccessRule V_4,
             bool V_5)
    .try
    {
      IL_0000:  call       class [mscorlib]System.Security.Principal.WindowsIdentity [mscorlib]System.Security.Principal.WindowsIdentity::GetCurrent()
      IL_0005:  stloc.0
      IL_0006:  ldstr      "SeTakeOwnershipPrivilege"
      IL_000b:  ldc.i4.1
      IL_000c:  call       bool VPhantom.ComRegistrar.Trust::MySetPrivilege(string,
                                                                              bool)
      IL_0011:  brtrue.s   IL_0025

      IL_0013:  ldstr      "Failed to take ownership privilege"
      IL_0018:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_001d:  ldc.i4.0
      IL_001e:  stloc.s    V_5
      IL_0020:  leave      IL_018b

      IL_0025:  ldstr      "SeRestorePrivilege"
      IL_002a:  ldc.i4.1
      IL_002b:  call       bool VPhantom.ComRegistrar.Trust::MySetPrivilege(string,
                                                                              bool)
      IL_0030:  brtrue.s   IL_0044

      IL_0032:  ldstr      "Failed to restore ownership privilege"
      IL_0037:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_003c:  ldc.i4.0
      IL_003d:  stloc.s    V_5
      IL_003f:  leave      IL_018b

      IL_0044:  ldnull
      IL_0045:  stloc.1
      IL_0046:  ldarg.0
      IL_0047:  switch     ( 
                            IL_005a,
                            IL_006e,
                            IL_0082)
      IL_0058:  br.s       IL_0094

      IL_005a:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::ClassesRoot
      IL_005f:  ldarg.1
      IL_0060:  ldc.i4.2
      IL_0061:  ldc.i4     0x80000
      IL_0066:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string,
                                                                                                                                  valuetype [mscorlib]Microsoft.Win32.RegistryKeyPermissionCheck,
                                                                                                                                  valuetype [mscorlib]System.Security.AccessControl.RegistryRights)
      IL_006b:  stloc.1
      IL_006c:  br.s       IL_0094

      IL_006e:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::CurrentUser
      IL_0073:  ldarg.1
      IL_0074:  ldc.i4.2
      IL_0075:  ldc.i4     0x80000
      IL_007a:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string,
                                                                                                                                  valuetype [mscorlib]Microsoft.Win32.RegistryKeyPermissionCheck,
                                                                                                                                  valuetype [mscorlib]System.Security.AccessControl.RegistryRights)
      IL_007f:  stloc.1
      IL_0080:  br.s       IL_0094

      IL_0082:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::LocalMachine
      IL_0087:  ldarg.1
      IL_0088:  ldc.i4.2
      IL_0089:  ldc.i4     0x80000
      IL_008e:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string,
                                                                                                                                  valuetype [mscorlib]Microsoft.Win32.RegistryKeyPermissionCheck,
                                                                                                                                  valuetype [mscorlib]System.Security.AccessControl.RegistryRights)
      IL_0093:  stloc.1
      IL_0094:  ldloc.1
      IL_0095:  brtrue.s   IL_009f

      IL_0097:  ldc.i4.1
      IL_0098:  stloc.s    V_5
      IL_009a:  leave      IL_018b

      IL_009f:  ldloc.1
      IL_00a0:  ldc.i4.s   15
      IL_00a2:  callvirt   instance class [mscorlib]System.Security.AccessControl.RegistrySecurity [mscorlib]Microsoft.Win32.RegistryKey::GetAccessControl(valuetype [mscorlib]System.Security.AccessControl.AccessControlSections)
      IL_00a7:  stloc.2
      IL_00a8:  ldloc.2
      IL_00a9:  ldtoken    [mscorlib]System.Security.Principal.SecurityIdentifier
      IL_00ae:  call       class [mscorlib]System.Type [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
      IL_00b3:  callvirt   instance class [mscorlib]System.Security.Principal.IdentityReference [mscorlib]System.Security.AccessControl.ObjectSecurity::GetOwner(class [mscorlib]System.Type)
      IL_00b8:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00bd:  newobj     instance void [mscorlib]System.Security.Principal.SecurityIdentifier::.ctor(string)
      IL_00c2:  stloc.3
      IL_00c3:  ldloc.2
      IL_00c4:  ldloc.0
      IL_00c5:  callvirt   instance class [mscorlib]System.Security.Principal.SecurityIdentifier [mscorlib]System.Security.Principal.WindowsIdentity::get_User()
      IL_00ca:  callvirt   instance void [mscorlib]System.Security.AccessControl.ObjectSecurity::SetOwner(class [mscorlib]System.Security.Principal.IdentityReference)
      IL_00cf:  ldloc.1
      IL_00d0:  ldloc.2
      IL_00d1:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::SetAccessControl(class [mscorlib]System.Security.AccessControl.RegistrySecurity)
      IL_00d6:  ldloc.0
      IL_00d7:  callvirt   instance class [mscorlib]System.Security.Principal.SecurityIdentifier [mscorlib]System.Security.Principal.WindowsIdentity::get_User()
      IL_00dc:  ldc.i4     0xf003f
      IL_00e1:  ldc.i4.1
      IL_00e2:  ldc.i4.0
      IL_00e3:  ldc.i4.0
      IL_00e4:  newobj     instance void [mscorlib]System.Security.AccessControl.RegistryAccessRule::.ctor(class [mscorlib]System.Security.Principal.IdentityReference,
                                                                                                           valuetype [mscorlib]System.Security.AccessControl.RegistryRights,
                                                                                                           valuetype [mscorlib]System.Security.AccessControl.InheritanceFlags,
                                                                                                           valuetype [mscorlib]System.Security.AccessControl.PropagationFlags,
                                                                                                           valuetype [mscorlib]System.Security.AccessControl.AccessControlType)
      IL_00e9:  stloc.s    V_4
      IL_00eb:  ldloc.2
      IL_00ec:  ldloc.s    V_4
      IL_00ee:  callvirt   instance void [mscorlib]System.Security.AccessControl.RegistrySecurity::AddAccessRule(class [mscorlib]System.Security.AccessControl.RegistryAccessRule)
      IL_00f3:  ldloc.1
      IL_00f4:  ldloc.2
      IL_00f5:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::SetAccessControl(class [mscorlib]System.Security.AccessControl.RegistrySecurity)
      IL_00fa:  ldloc.1
      IL_00fb:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::Close()
      IL_0100:  ldarg.0
      IL_0101:  switch     ( 
                            IL_0114,
                            IL_0123,
                            IL_0132)
      IL_0112:  br.s       IL_013f

      IL_0114:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::ClassesRoot
      IL_0119:  ldarg.1
      IL_011a:  ldc.i4.1
      IL_011b:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string,
                                                                                                                                  bool)
      IL_0120:  stloc.1
      IL_0121:  br.s       IL_013f

      IL_0123:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::CurrentUser
      IL_0128:  ldarg.1
      IL_0129:  ldc.i4.1
      IL_012a:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string,
                                                                                                                                  bool)
      IL_012f:  stloc.1
      IL_0130:  br.s       IL_013f

      IL_0132:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::LocalMachine
      IL_0137:  ldarg.1
      IL_0138:  ldc.i4.1
      IL_0139:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string,
                                                                                                                                  bool)
      IL_013e:  stloc.1
      IL_013f:  ldarg.2
      IL_0140:  brfalse.s  IL_0150

      IL_0142:  ldloc.1
      IL_0143:  ldnull
      IL_0144:  ldsfld     string VPhantom.ComRegistrar.FixUpOle::olePath
      IL_0149:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::SetValue(string,
                                                                                         object)
      IL_014e:  br.s       IL_015c

      IL_0150:  ldloc.1
      IL_0151:  ldnull
      IL_0152:  ldstr      "oleaut32.dll"
      IL_0157:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::SetValue(string,
                                                                                         object)
      IL_015c:  ldloc.2
      IL_015d:  ldloc.3
      IL_015e:  callvirt   instance void [mscorlib]System.Security.AccessControl.ObjectSecurity::SetOwner(class [mscorlib]System.Security.Principal.IdentityReference)
      IL_0163:  ldloc.1
      IL_0164:  ldloc.2
      IL_0165:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::SetAccessControl(class [mscorlib]System.Security.AccessControl.RegistrySecurity)
      IL_016a:  ldloc.2
      IL_016b:  ldloc.s    V_4
      IL_016d:  callvirt   instance bool [mscorlib]System.Security.AccessControl.RegistrySecurity::RemoveAccessRule(class [mscorlib]System.Security.AccessControl.RegistryAccessRule)
      IL_0172:  pop
      IL_0173:  ldloc.1
      IL_0174:  ldloc.2
      IL_0175:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::SetAccessControl(class [mscorlib]System.Security.AccessControl.RegistrySecurity)
      IL_017a:  ldloc.1
      IL_017b:  callvirt   instance void [mscorlib]Microsoft.Win32.RegistryKey::Close()
      IL_0180:  ldc.i4.1
      IL_0181:  stloc.s    V_5
      IL_0183:  leave.s    IL_018b

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0185:  pop
      IL_0186:  ldc.i4.0
      IL_0187:  stloc.s    V_5
      IL_0189:  leave.s    IL_018b

    }  // end handler
    IL_018b:  ldloc.s    V_5
    IL_018d:  ret
  } // end of method FixUpOle::WriteTrustedRegistry

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method FixUpOle::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       185 (0xb9)
    .maxstack  4
    IL_0000:  ldc.i4.s   64
    IL_0002:  stsfld     uint32 VPhantom.ComRegistrar.FixUpOle::MAX_BUFF
    IL_0007:  ldc.i4.6
    IL_0008:  newarr     [mscorlib]System.String
    IL_000d:  dup
    IL_000e:  ldc.i4.0
    IL_000f:  ldstr      "CLSID\\{00020420-0000-0000-C000-000000000046}\\InProcServer32"
    IL_0014:  stelem.ref
    IL_0015:  dup
    IL_0016:  ldc.i4.1
    IL_0017:  ldstr      "CLSID\\{00020421-0000-0000-C000-000000000046}\\InProcServer32"
    IL_001c:  stelem.ref
    IL_001d:  dup
    IL_001e:  ldc.i4.2
    IL_001f:  ldstr      "CLSID\\{00020422-0000-0000-C000-000000000046}\\InProcServer32"
    IL_0024:  stelem.ref
    IL_0025:  dup
    IL_0026:  ldc.i4.3
    IL_0027:  ldstr      "CLSID\\{00020423-0000-0000-C000-000000000046}\\InProcServer32"
    IL_002c:  stelem.ref
    IL_002d:  dup
    IL_002e:  ldc.i4.4
    IL_002f:  ldstr      "CLSID\\{00020424-0000-0000-C000-000000000046}\\InProcServer32"
    IL_0034:  stelem.ref
    IL_0035:  dup
    IL_0036:  ldc.i4.5
    IL_0037:  ldstr      "CLSID\\{00020425-0000-0000-C000-000000000046}\\InProcServer32"
    IL_003c:  stelem.ref
    IL_003d:  stsfld     string[] VPhantom.ComRegistrar.FixUpOle::oleKeyPathsClassesRoot
    IL_0042:  ldc.i4.6
    IL_0043:  newarr     [mscorlib]System.String
    IL_0048:  dup
    IL_0049:  ldc.i4.0
    IL_004a:  ldstr      "Software\\Classes\\CLSID\\{00020420-0000-0000-C000-000000000046}\\InProcServer32"
    IL_004f:  stelem.ref
    IL_0050:  dup
    IL_0051:  ldc.i4.1
    IL_0052:  ldstr      "Software\\Classes\\CLSID\\{00020421-0000-0000-C000-000000000046}\\InProcServer32"
    IL_0057:  stelem.ref
    IL_0058:  dup
    IL_0059:  ldc.i4.2
    IL_005a:  ldstr      "Software\\Classes\\CLSID\\{00020422-0000-0000-C000-000000000046}\\InProcServer32"
    IL_005f:  stelem.ref
    IL_0060:  dup
    IL_0061:  ldc.i4.3
    IL_0062:  ldstr      "Software\\Classes\\CLSID\\{00020423-0000-0000-C000-000000000046}\\InProcServer32"
    IL_0067:  stelem.ref
    IL_0068:  dup
    IL_0069:  ldc.i4.4
    IL_006a:  ldstr      "Software\\Classes\\CLSID\\{00020424-0000-0000-C000-000000000046}\\InProcServer32"
    IL_006f:  stelem.ref
    IL_0070:  dup
    IL_0071:  ldc.i4.5
    IL_0072:  ldstr      "Software\\Classes\\CLSID\\{00020425-0000-0000-C000-000000000046}\\InProcServer32"
    IL_0077:  stelem.ref
    IL_0078:  stsfld     string[] VPhantom.ComRegistrar.FixUpOle::oleKeyPathsCurrentUser
    IL_007d:  ldc.i4.6
    IL_007e:  newarr     [mscorlib]System.String
    IL_0083:  dup
    IL_0084:  ldc.i4.0
    IL_0085:  ldstr      "SOFTWARE\\Classes\\CLSID\\{00020420-0000-0000-C000-000000000046}\\InprocServer32"
    IL_008a:  stelem.ref
    IL_008b:  dup
    IL_008c:  ldc.i4.1
    IL_008d:  ldstr      "SOFTWARE\\Classes\\CLSID\\{00020421-0000-0000-C000-000000000046}\\InprocServer32"
    IL_0092:  stelem.ref
    IL_0093:  dup
    IL_0094:  ldc.i4.2
    IL_0095:  ldstr      "SOFTWARE\\Classes\\CLSID\\{00020422-0000-0000-C000-000000000046}\\InprocServer32"
    IL_009a:  stelem.ref
    IL_009b:  dup
    IL_009c:  ldc.i4.3
    IL_009d:  ldstr      "SOFTWARE\\Classes\\CLSID\\{00020423-0000-0000-C000-000000000046}\\InprocServer32"
    IL_00a2:  stelem.ref
    IL_00a3:  dup
    IL_00a4:  ldc.i4.4
    IL_00a5:  ldstr      "SOFTWARE\\Classes\\CLSID\\{00020424-0000-0000-C000-000000000046}\\InprocServer32"
    IL_00aa:  stelem.ref
    IL_00ab:  dup
    IL_00ac:  ldc.i4.5
    IL_00ad:  ldstr      "SOFTWARE\\Classes\\CLSID\\{00020425-0000-0000-C000-000000000046}\\InprocServer32"
    IL_00b2:  stelem.ref
    IL_00b3:  stsfld     string[] VPhantom.ComRegistrar.FixUpOle::oleKeyPathsLocalMachine
    IL_00b8:  ret
  } // end of method FixUpOle::.cctor

} // end of class VPhantom.ComRegistrar.FixUpOle

.class public auto ansi beforefieldinit VPhantom.ComRegistrar.RegComOpt
       extends ['VP-Common']VPhantom.Common.GetOpt
{
  .field public bool reg
  .field public bool unreg
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void ['VP-Common']VPhantom.Common.GetOpt::.ctor()
    IL_0006:  ret
  } // end of method RegComOpt::.ctor

} // end of class VPhantom.ComRegistrar.RegComOpt

.class public auto ansi beforefieldinit VPhantom.ComRegistrar.ComRegistrar
       extends [mscorlib]System.Object
{
  .class auto ansi serializable sealed nested private beforefieldinit '<>c'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public static initonly class VPhantom.ComRegistrar.ComRegistrar/'<>c' '<>9'
    .field public static class [System]System.Threading.ThreadExceptionEventHandler '<>9__3_0'
    .field public static class [mscorlib]System.UnhandledExceptionEventHandler '<>9__3_1'
    .method private hidebysig specialname rtspecialname static 
            void  .cctor() cil managed
    {
      // Code size       11 (0xb)
      .maxstack  8
      IL_0000:  newobj     instance void VPhantom.ComRegistrar.ComRegistrar/'<>c'::.ctor()
      IL_0005:  stsfld     class VPhantom.ComRegistrar.ComRegistrar/'<>c' VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9'
      IL_000a:  ret
    } // end of method '<>c'::.cctor

    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c'::.ctor

    .method assembly hidebysig instance void 
            '<Init>b__3_0'(object obj,
                           class [System]System.Threading.ThreadExceptionEventArgs evt) cil managed
    {
      // Code size       33 (0x21)
      .maxstack  8
      IL_0000:  ldstr      "Unhandled Exception:"
      IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_000a:  ldarg.2
      IL_000b:  callvirt   instance class [mscorlib]System.Exception [System]System.Threading.ThreadExceptionEventArgs::get_Exception()
      IL_0010:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0015:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_001a:  ldc.i4.3
      IL_001b:  call       void [mscorlib]System.Environment::Exit(int32)
      IL_0020:  ret
    } // end of method '<>c'::'<Init>b__3_0'

    .method assembly hidebysig instance void 
            '<Init>b__3_1'(object obj,
                           class [mscorlib]System.UnhandledExceptionEventArgs evt) cil managed
    {
      // Code size       33 (0x21)
      .maxstack  8
      IL_0000:  ldstr      "Unhandled Exception:"
      IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_000a:  ldarg.2
      IL_000b:  callvirt   instance object [mscorlib]System.UnhandledExceptionEventArgs::get_ExceptionObject()
      IL_0010:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0015:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_001a:  ldc.i4.3
      IL_001b:  call       void [mscorlib]System.Environment::Exit(int32)
      IL_0020:  ret
    } // end of method '<>c'::'<Init>b__3_1'

  } // end of class '<>c'

  .field private static class [mscorlib]System.Threading.Mutex sLock
  .field static assembly class VPhantom.ComRegistrar.RegComOpt sOpt
  .method public hidebysig static void  Main(string[] args) cil managed
  {
    .entrypoint
    .custom instance void [mscorlib]System.STAThreadAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       311 (0x137)
    .maxstack  6
    .locals init (uint64 V_0)
    IL_0000:  call       void VPhantom.ComRegistrar.ComRegistrar::Init()
    IL_0005:  ldsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_000a:  ldarg.0
    IL_000b:  callvirt   instance void ['VP-Common']VPhantom.Common.GetOpt::Parse(string[])
    IL_0010:  ldarg.0
    IL_0011:  ldlen
    IL_0012:  conv.i4
    IL_0013:  ldc.i4.1
    IL_0014:  bne.un.s   IL_002e

    IL_0016:  ldsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_001b:  ldfld      bool VPhantom.ComRegistrar.RegComOpt::reg
    IL_0020:  brtrue.s   IL_003e

    IL_0022:  ldsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_0027:  ldfld      bool VPhantom.ComRegistrar.RegComOpt::unreg
    IL_002c:  brtrue.s   IL_003e

    IL_002e:  ldstr      "No/invalid arguments given. Exiting"
    IL_0033:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0038:  ldc.i4.2
    IL_0039:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_003e:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsAdministrator()
    IL_0043:  brtrue.s   IL_0055

    IL_0045:  ldstr      "Not admin, exiting"
    IL_004a:  call       void ['VP-Common']VPhantom.Common.Logger::Fatal(string)
    IL_004f:  ldc.i4.4
    IL_0050:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0055:  ldstr      "Global\\VPhantom_UnRegRegCom_Lock"
    IL_005a:  ldsflda    class [mscorlib]System.Threading.Mutex VPhantom.ComRegistrar.ComRegistrar::sLock
    IL_005f:  call       bool ['VP-Common']VPhantom.Common.ProcessUtils::CheckAlreadyRunningAndTakeLock(string,
                                                                                                          class [mscorlib]System.Threading.Mutex&)
    IL_0064:  brfalse.s  IL_0076

    IL_0066:  ldstr      "Another instance of ComRegistrar is already running"
    IL_006b:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0070:  ldc.i4.1
    IL_0071:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0076:  ldarg.0
    IL_0077:  ldlen
    IL_0078:  brfalse.s  IL_0098

    IL_007a:  ldstr      "args: {0}"
    IL_007f:  ldc.i4.1
    IL_0080:  newarr     [mscorlib]System.Object
    IL_0085:  dup
    IL_0086:  ldc.i4.0
    IL_0087:  ldstr      " "
    IL_008c:  ldarg.0
    IL_008d:  call       string [mscorlib]System.String::Join(string,
                                                              string[])
    IL_0092:  stelem.ref
    IL_0093:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0098:  ldsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_009d:  ldfld      bool VPhantom.ComRegistrar.RegComOpt::reg
    IL_00a2:  brfalse.s  IL_00cc

    IL_00a4:  ldstr      "Validating oleaut registries"
    IL_00a9:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_00ae:  ldnull
    IL_00af:  call       bool VPhantom.ComRegistrar.FixUpOle::FixOle(string)
    IL_00b4:  brfalse.s  IL_00c2

    IL_00b6:  ldstr      "Oleaut Validation successful"
    IL_00bb:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_00c0:  br.s       IL_00cc

    IL_00c2:  ldstr      "Oleaut Validation failed, continuing anyway"
    IL_00c7:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_00cc:  ldsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_00d1:  ldfld      bool VPhantom.ComRegistrar.RegComOpt::reg
    IL_00d6:  brfalse.s  IL_0114

    IL_00d8:  call       uint64 VPhantom.ComRegistrar.RegisterProxyStub::DllRegisterServer()
    IL_00dd:  stloc.0
    IL_00de:  ldloc.0
    IL_00df:  brfalse.s  IL_0130

    IL_00e1:  ldstr      "Registration error: {0}"
    IL_00e6:  ldloc.0
    IL_00e7:  box        [mscorlib]System.UInt64
    IL_00ec:  call       string [mscorlib]System.String::Format(string,
                                                                object)
    IL_00f1:  pop
    IL_00f2:  ldstr      "Unable to register VphnProxyStub.dll, Error: {0}"
    IL_00f7:  ldc.i4.1
    IL_00f8:  newarr     [mscorlib]System.Object
    IL_00fd:  dup
    IL_00fe:  ldc.i4.0
    IL_00ff:  ldloc.0
    IL_0100:  box        [mscorlib]System.UInt64
    IL_0105:  stelem.ref
    IL_0106:  call       void ['VP-Common']VPhantom.Common.Logger::Fatal(string,
                                                                           object[])
    IL_010b:  ldc.i4.s   10
    IL_010d:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0112:  br.s       IL_0130

    IL_0114:  ldsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_0119:  ldfld      bool VPhantom.ComRegistrar.RegComOpt::unreg
    IL_011e:  brfalse.s  IL_0130

    IL_0120:  ldstr      "Unregistering components"
    IL_0125:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_012a:  call       uint64 VPhantom.ComRegistrar.RegisterProxyStub::DllUnregisterServer()
    IL_012f:  pop
    IL_0130:  ldc.i4.0
    IL_0131:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0136:  ret
  } // end of method ComRegistrar::Main

  .method private hidebysig static void  Init() cil managed
  {
    // Code size       99 (0x63)
    .maxstack  3
    IL_0000:  call       void ['VP-Common']VPhantom.Common.Logger::InitUserLog()
    IL_0005:  ldsfld     class [System]System.Threading.ThreadExceptionEventHandler VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9__3_0'
    IL_000a:  dup
    IL_000b:  brtrue.s   IL_0024

    IL_000d:  pop
    IL_000e:  ldsfld     class VPhantom.ComRegistrar.ComRegistrar/'<>c' VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9'
    IL_0013:  ldftn      instance void VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<Init>b__3_0'(object,
                                                                                                  class [System]System.Threading.ThreadExceptionEventArgs)
    IL_0019:  newobj     instance void [System]System.Threading.ThreadExceptionEventHandler::.ctor(object,
                                                                                                   native int)
    IL_001e:  dup
    IL_001f:  stsfld     class [System]System.Threading.ThreadExceptionEventHandler VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9__3_0'
    IL_0024:  call       void [System.Windows.Forms]System.Windows.Forms.Application::add_ThreadException(class [System]System.Threading.ThreadExceptionEventHandler)
    IL_0029:  ldc.i4.2
    IL_002a:  call       void [System.Windows.Forms]System.Windows.Forms.Application::SetUnhandledExceptionMode(valuetype [System.Windows.Forms]System.Windows.Forms.UnhandledExceptionMode)
    IL_002f:  call       class [mscorlib]System.AppDomain [mscorlib]System.AppDomain::get_CurrentDomain()
    IL_0034:  ldsfld     class [mscorlib]System.UnhandledExceptionEventHandler VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9__3_1'
    IL_0039:  dup
    IL_003a:  brtrue.s   IL_0053

    IL_003c:  pop
    IL_003d:  ldsfld     class VPhantom.ComRegistrar.ComRegistrar/'<>c' VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9'
    IL_0042:  ldftn      instance void VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<Init>b__3_1'(object,
                                                                                                  class [mscorlib]System.UnhandledExceptionEventArgs)
    IL_0048:  newobj     instance void [mscorlib]System.UnhandledExceptionEventHandler::.ctor(object,
                                                                                              native int)
    IL_004d:  dup
    IL_004e:  stsfld     class [mscorlib]System.UnhandledExceptionEventHandler VPhantom.ComRegistrar.ComRegistrar/'<>c'::'<>9__3_1'
    IL_0053:  callvirt   instance void [mscorlib]System.AppDomain::add_UnhandledException(class [mscorlib]System.UnhandledExceptionEventHandler)
    IL_0058:  call       void ['VP-Common']VPhantom.Common.ProcessUtils::LogProcessContextDetails()
    IL_005d:  call       void ['VP-Common']VPhantom.Common.ProcessUtils::LogParentProcessDetails()
    IL_0062:  ret
  } // end of method ComRegistrar::Init

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method ComRegistrar::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldnull
    IL_0001:  stsfld     class [mscorlib]System.Threading.Mutex VPhantom.ComRegistrar.ComRegistrar::sLock
    IL_0006:  newobj     instance void VPhantom.ComRegistrar.RegComOpt::.ctor()
    IL_000b:  stsfld     class VPhantom.ComRegistrar.RegComOpt VPhantom.ComRegistrar.ComRegistrar::sOpt
    IL_0010:  ret
  } // end of method ComRegistrar::.cctor

} // end of class VPhantom.ComRegistrar.ComRegistrar

.class public auto ansi beforefieldinit VPhantom.ComRegistrar.RegisterProxyStub
       extends [mscorlib]System.Object
{
  .field private static literal string PROXY_STUB_DLL = "VphnProxyStub.dll"
  .method public hidebysig static pinvokeimpl("VphnProxyStub.dll" lasterr stdcall) 
          uint64  DllRegisterServer() cil managed preservesig
  {
  }
  .method public hidebysig static pinvokeimpl("VphnProxyStub.dll" lasterr stdcall) 
          uint64  DllUnregisterServer() cil managed preservesig
  {
  }
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method RegisterProxyStub::.ctor

} // end of class VPhantom.ComRegistrar.RegisterProxyStub

.class private auto ansi beforefieldinit VPhantom.ComRegistrar.Trust
       extends [mscorlib]System.Object
{
  .class sequential ansi sealed nested public beforefieldinit LUID
         extends [mscorlib]System.ValueType
  {
    .field public int32 lowPart
    .field public int32 highPart
  } // end of class LUID

  .class sequential ansi sealed nested public beforefieldinit LUID_AND_ATTRIBUTES
         extends [mscorlib]System.ValueType
  {
    .field public valuetype VPhantom.ComRegistrar.Trust/LUID Luid
    .field public int32 Attributes
  } // end of class LUID_AND_ATTRIBUTES

  .class sequential ansi sealed nested public beforefieldinit TOKEN_PRIVILEGES
         extends [mscorlib]System.ValueType
  {
    .field public int32 PrivilegeCount
    .field public  marshal( fixed array [64]) valuetype VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES[] Privileges
  } // end of class TOKEN_PRIVILEGES

  .class auto ansi sealed nested public PrivilegeAttributes
         extends [mscorlib]System.Enum
  {
    .custom instance void [mscorlib]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public specialname rtspecialname int32 value__
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/PrivilegeAttributes Disabled = int32(0x00000000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/PrivilegeAttributes EnabledByDefault = int32(0x00000001)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/PrivilegeAttributes Enabled = int32(0x00000002)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/PrivilegeAttributes Removed = int32(0x00000004)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/PrivilegeAttributes UsedForAccess = int32(0x80000000)
  } // end of class PrivilegeAttributes

  .class auto ansi sealed nested public TokenAccessRights
         extends [mscorlib]System.Enum
  {
    .custom instance void [mscorlib]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public specialname rtspecialname int32 value__
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights AssignPrimary = int32(0x00000000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights Duplicate = int32(0x00000001)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights Impersonate = int32(0x00000004)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights Query = int32(0x00000008)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights QuerySource = int32(0x00000010)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights AdjustPrivileges = int32(0x00000020)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights AdjustGroups = int32(0x00000040)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights AdjustDefault = int32(0x00000080)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights AdjustSessionId = int32(0x00000100)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights AllAccess = int32(0x000F01FD)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights Read = int32(0x00020008)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights Write = int32(0x000200E0)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights Execute = int32(0x00020004)
  } // end of class TokenAccessRights

  .class auto ansi sealed nested assembly AccessTypeMasks
         extends [mscorlib]System.Enum
  {
    .custom instance void [mscorlib]System.FlagsAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public specialname rtspecialname int32 value__
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks Delete = int32(0x00010000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks ReadControl = int32(0x00020000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks WriteDAC = int32(0x00040000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks WriteOwner = int32(0x00080000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks Synchronize = int32(0x00100000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks StandardRightsRequired = int32(0x000F0000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks StandardRightsRead = int32(0x00020000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks StandardRightsWrite = int32(0x00020000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks StandardRightsExecute = int32(0x00020000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks StandardRightsAll = int32(0x001F0000)
    .field public static literal valuetype VPhantom.ComRegistrar.Trust/AccessTypeMasks SpecificRightsAll = int32(0x0000FFFF)
  } // end of class AccessTypeMasks

  .field public static literal string CreateToken = "SeCreateTokenPrivilege"
  .field public static literal string AssignPrimaryToken = "SeAssignPrimaryTokenPrivilege"
  .field public static literal string LockMemory = "SeLockMemoryPrivilege"
  .field public static literal string IncreaseQuota = "SeIncreaseQuotaPrivilege"
  .field public static literal string UnsolicitedInput = "SeUnsolicitedInputPrivilege"
  .field public static literal string MachineAccount = "SeMachineAccountPrivilege"
  .field public static literal string TrustedComputingBase = "SeTcbPrivilege"
  .field public static literal string Security = "SeSecurityPrivilege"
  .field public static literal string TakeOwnership = "SeTakeOwnershipPrivilege"
  .field public static literal string LoadDriver = "SeLoadDriverPrivilege"
  .field public static literal string SystemProfile = "SeSystemProfilePrivilege"
  .field public static literal string SystemTime = "SeSystemtimePrivilege"
  .field public static literal string ProfileSingleProcess = "SeProfileSingleProcessPrivilege"
  .field public static literal string IncreaseBasePriority = "SeIncreaseBasePriorityPrivilege"
  .field public static literal string CreatePageFile = "SeCreatePagefilePrivilege"
  .field public static literal string CreatePermanent = "SeCreatePermanentPrivilege"
  .field public static literal string Backup = "SeBackupPrivilege"
  .field public static literal string Restore = "SeRestorePrivilege"
  .field public static literal string Shutdown = "SeShutdownPrivilege"
  .field public static literal string Debug = "SeDebugPrivilege"
  .field public static literal string Audit = "SeAuditPrivilege"
  .field public static literal string SystemEnvironment = "SeSystemEnvironmentPrivilege"
  .field public static literal string ChangeNotify = "SeChangeNotifyPrivilege"
  .field public static literal string RemoteShutdown = "SeRemoteShutdownPrivilege"
  .field public static literal string Undock = "SeUndockPrivilege"
  .field public static literal string SyncAgent = "SeSyncAgentPrivilege"
  .field public static literal string EnableDelegation = "SeEnableDelegationPrivilege"
  .field public static literal string ManageVolume = "SeManageVolumePrivilege"
  .field public static literal string Impersonate = "SeImpersonatePrivilege"
  .field public static literal string CreateGlobal = "SeCreateGlobalPrivilege"
  .field public static literal string TrustedCredentialManagerAccess = "SeTrustedCredManAccessPrivilege"
  .field public static literal string ReserveProcessor = "SeReserveProcessorPrivilege"
  .method assembly hidebysig static pinvokeimpl("advapi32.dll" lasterr winapi) 
          bool  marshal( bool)  AdjustTokenPrivileges([in] native int accessTokenHandle,
                                                      [in] bool  marshal( bool) disableAllPrivileges,
                                                      [in] valuetype VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES& newState,
                                                      [in] int32 bufferLength,
                                                      [in][out] valuetype VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES& previousState,
                                                      [in][out] int32& returnLength) cil managed preservesig
  {
  }
  .method assembly hidebysig static pinvokeimpl("kernel32.dll" lasterr winapi) 
          bool  marshal( bool)  CloseHandle([in] native int handle) cil managed preservesig
  {
  }
  .method private hidebysig static pinvokeimpl("kernel32.dll" winapi) 
          native int  GetCurrentProcess() cil managed preservesig
  {
  }
  .method private hidebysig static pinvokeimpl("advapi32.dll" lasterr winapi) 
          bool  marshal( bool)  OpenProcessToken(native int ProcessHandle,
                                                 uint32 DesiredAccess,
                                                 [out] native int& TokenHandle) cil managed preservesig
  {
  }
  .method assembly hidebysig static pinvokeimpl("advapi32.dll" unicode lasterr winapi) 
          bool  marshal( bool)  LookupPrivilegeName([in] string systemName,
                                                    [in] valuetype VPhantom.ComRegistrar.Trust/LUID& luid,
                                                    [in][out] class [mscorlib]System.Text.StringBuilder name,
                                                    [in][out] int32& nameLength) cil managed preservesig
  {
  }
  .method assembly hidebysig static pinvokeimpl("advapi32.dll" unicode lasterr winapi) 
          bool  marshal( bool)  LookupPrivilegeValue([in] string systemName,
                                                     [in] string name,
                                                     [in][out] valuetype VPhantom.ComRegistrar.Trust/LUID& luid) cil managed preservesig
  {
  }
  .method assembly hidebysig static pinvokeimpl("advapi32.dll" lasterr winapi) 
          bool  marshal( bool)  OpenProcessToken([in] native int processHandle,
                                                 [in] valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights desiredAccess,
                                                 [in][out] native int& tokenHandle) cil managed preservesig
  {
  }
  .method assembly hidebysig static pinvokeimpl("kernel32.dll" lasterr winapi) 
          int32  GetLastError() cil managed preservesig
  {
  }
  .method public hidebysig static bool  MySetPrivilege(string sPrivilege,
                                                       bool enablePrivilege) cil managed
  {
    // Code size       199 (0xc7)
    .maxstack  6
    .locals init (valuetype VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES V_0,
             valuetype VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES V_1,
             valuetype VPhantom.ComRegistrar.Trust/LUID V_2,
             int32 V_3,
             native int V_4)
    IL_0000:  ldloca.s   V_0
    IL_0002:  initobj    VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES
    IL_0008:  ldloca.s   V_1
    IL_000a:  initobj    VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES
    IL_0010:  ldloca.s   V_2
    IL_0012:  initobj    VPhantom.ComRegistrar.Trust/LUID
    IL_0018:  ldc.i4.0
    IL_0019:  stloc.3
    IL_001a:  ldsfld     native int [mscorlib]System.IntPtr::Zero
    IL_001f:  stloc.s    V_4
    IL_0021:  call       native int VPhantom.ComRegistrar.Trust::GetCurrentProcess()
    IL_0026:  ldc.i4     0xf01fd
    IL_002b:  ldloca.s   V_4
    IL_002d:  call       bool VPhantom.ComRegistrar.Trust::OpenProcessToken(native int,
                                                                              valuetype VPhantom.ComRegistrar.Trust/TokenAccessRights,
                                                                              native int&)
    IL_0032:  brtrue.s   IL_0036

    IL_0034:  ldc.i4.0
    IL_0035:  ret

    IL_0036:  ldnull
    IL_0037:  ldarg.0
    IL_0038:  ldloca.s   V_2
    IL_003a:  call       bool VPhantom.ComRegistrar.Trust::LookupPrivilegeValue(string,
                                                                                  string,
                                                                                  valuetype VPhantom.ComRegistrar.Trust/LUID&)
    IL_003f:  brtrue.s   IL_0043

    IL_0041:  ldc.i4.0
    IL_0042:  ret

    IL_0043:  ldloca.s   V_0
    IL_0045:  ldc.i4.1
    IL_0046:  stfld      int32 VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::PrivilegeCount
    IL_004b:  ldloca.s   V_0
    IL_004d:  ldc.i4.s   64
    IL_004f:  newarr     VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES
    IL_0054:  stfld      valuetype VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES[] VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::Privileges
    IL_0059:  ldloc.0
    IL_005a:  ldfld      valuetype VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES[] VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::Privileges
    IL_005f:  ldc.i4.0
    IL_0060:  ldelema    VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES
    IL_0065:  ldloc.2
    IL_0066:  stfld      valuetype VPhantom.ComRegistrar.Trust/LUID VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES::Luid
    IL_006b:  ldarg.1
    IL_006c:  brfalse.s  IL_0082

    IL_006e:  ldloc.0
    IL_006f:  ldfld      valuetype VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES[] VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::Privileges
    IL_0074:  ldc.i4.0
    IL_0075:  ldelema    VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES
    IL_007a:  ldc.i4.2
    IL_007b:  stfld      int32 VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES::Attributes
    IL_0080:  br.s       IL_0094

    IL_0082:  ldloc.0
    IL_0083:  ldfld      valuetype VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES[] VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::Privileges
    IL_0088:  ldc.i4.0
    IL_0089:  ldelema    VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES
    IL_008e:  ldc.i4.0
    IL_008f:  stfld      int32 VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES::Attributes
    IL_0094:  ldloca.s   V_1
    IL_0096:  ldc.i4.s   64
    IL_0098:  stfld      int32 VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::PrivilegeCount
    IL_009d:  ldloca.s   V_1
    IL_009f:  ldc.i4.s   64
    IL_00a1:  newarr     VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES
    IL_00a6:  stfld      valuetype VPhantom.ComRegistrar.Trust/LUID_AND_ATTRIBUTES[] VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES::Privileges
    IL_00ab:  ldloc.s    V_4
    IL_00ad:  ldc.i4.0
    IL_00ae:  ldloca.s   V_0
    IL_00b0:  ldc.i4.s   16
    IL_00b2:  ldloca.s   V_1
    IL_00b4:  ldloca.s   V_3
    IL_00b6:  call       bool VPhantom.ComRegistrar.Trust::AdjustTokenPrivileges(native int,
                                                                                   bool,
                                                                                   valuetype VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES&,
                                                                                   int32,
                                                                                   valuetype VPhantom.ComRegistrar.Trust/TOKEN_PRIVILEGES&,
                                                                                   int32&)
    IL_00bb:  brtrue.s   IL_00c5

    IL_00bd:  call       int32 VPhantom.ComRegistrar.Trust::GetLastError()
    IL_00c2:  pop
    IL_00c3:  ldc.i4.0
    IL_00c4:  ret

    IL_00c5:  ldc.i4.1
    IL_00c6:  ret
  } // end of method Trust::MySetPrivilege

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method Trust::.ctor

} // end of class VPhantom.ComRegistrar.Trust


// =============================================================

// *********** DISASSEMBLY COMPLETE ***********************
// WARNING: Created Win32 resource file C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\il_dump\VP-ComRegistrar.exe.res
