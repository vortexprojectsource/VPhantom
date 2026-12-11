
//  Microsoft (R) .NET Framework IL Disassembler.  Version 4.8.3928.0
//  Copyright (c) Microsoft Corporation.  All rights reserved.



// Metadata version: v2.0.50727
.module extern kernel32.dll
.assembly extern mscorlib
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern PresentationFramework
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 3:0:0:0
}
.assembly extern PresentationCore
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 3:0:0:0
}
.assembly extern WindowsBase
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 3:0:0:0
}
.assembly extern System
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern Newtonsoft.Json
{
  .publickeytoken = (30 AD 4F E6 B2 A6 AE ED )                         // 0.O.....
  .ver 12:0:0:0
}
.assembly extern 'VP-Common'
{
  .ver 1:0:0:0
}
.assembly extern System.Core
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 3:5:0:0
}
.assembly extern System.Management
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 2:0:0:0
}
.assembly extern System.Windows.Forms
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern System.Web
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 2:0:0:0
}
.assembly 'VP-LogCollector'
{
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) 
  .custom instance void [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                                                                                                             63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 )       // ceptionThrows.

  // --- The following custom attribute is added automatically, do not uncomment -------
  //  .custom instance void [mscorlib]System.Diagnostics.DebuggableAttribute::.ctor(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) = ( 01 00 02 00 00 00 00 00 ) 

  .custom instance void [mscorlib]System.Reflection.AssemblyTitleAttribute::.ctor(string)  = ( 01 00 16 56 50 68 61 6E 74 6F 6D 20 4C 6F 67 20 43 6F 6C 6C 65 63 74 6F 72 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCompanyAttribute::.ctor(string)  = ( 01 00 10 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyProductAttribute::.ctor(string)  = ( 01 00 08 56 50 68 61 6E 74 6F 6D 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCopyrightAttribute::.ctor(string)  = ( 01 00 24 43 6F 70 79 72 69 67 68 74 20 32 30 32 35 2D 32 30 32 36 20 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyFileVersionAttribute::.ctor(string)  = ( 01 00 05 31 2E 30 2E 30 00 00 )
  .custom instance void [mscorlib]System.Runtime.InteropServices.ComVisibleAttribute::.ctor(bool) = ( 01 00 00 00 00 ) 
  .custom instance void [PresentationFramework]System.Windows.ThemeInfoAttribute::.ctor(valuetype [PresentationFramework]System.Windows.ResourceDictionaryLocation,
                                                                                        valuetype [PresentationFramework]System.Windows.ResourceDictionaryLocation) = ( 01 00 00 00 00 00 01 00 00 00 00 00 ) 
  .custom instance void [PresentationCore]System.Windows.Resources.AssemblyAssociatedContentFileAttribute::.ctor(string) = ( 01 00 0F 70 72 6F 64 75 63 74 6C 6F 67 6F 2E 69   // ...productlogo.i
                                                                                                                             63 6F 00 00 )                                     // co..
  .hash algorithm 0x00008004
  .ver 1:0:0:0
}
.mresource public 'VP-LogCollector.g.resources'
{
  // Offset: 0x00000000 Length: 0x00005D43
  // WARNING: managed resource file 'VP-LogCollector.g.resources' created
}
.module 'VP-LogCollector.exe'
// MVID: {0510BCB1-6B5C-46F9-9185-1DAD07D4591B}
.imagebase 0x00400000
.file alignment 0x00000200
.stackreserve 0x00100000
.subsystem 0x0002       // WINDOWS_GUI
.corflags 0x00000001    //  ILONLY
// Image base: 0x0000024DDCB50000


// =============== CLASS MEMBERS DECLARATION ===================

.class public auto ansi beforefieldinit VPhantom.LogCollector.App
       extends [PresentationFramework]System.Windows.Application
       implements [WindowsBase]System.Windows.Markup.IComponentConnector
{
  .field static assembly string sAppArgs
  .field private static class [mscorlib]System.Threading.Mutex sLogCollectorLock
  .field static assembly class VPhantom.LogCollector.Opt sOpt
  .field private bool _contentLoaded
  .method private hidebysig static void  Main(string[] args) cil managed
  {
    .entrypoint
    .custom instance void [mscorlib]System.STAThreadAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       243 (0xf3)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0,
             int32 V_1)
    IL_0000:  call       void ['VP-Common']VPhantom.Common.SecurityProtocolTypeExtensions::SetSecurityProtocol()
    IL_0005:  ldstr      ","
    IL_000a:  ldarg.0
    IL_000b:  call       string [mscorlib]System.String::Join(string,
                                                              string[])
    IL_0010:  stsfld     string VPhantom.LogCollector.App::sAppArgs
    IL_0015:  call       void VPhantom.LogCollector.App::InitExceptionAndLogging()
    IL_001a:  ldarg.0
    IL_001b:  call       void VPhantom.LogCollector.App::LogArgs(string[])
    IL_0020:  ldarg.0
    IL_0021:  call       void VPhantom.LogCollector.App::PrintAndParseArgs(string[])
    .try
    {
      .try
      {
        IL_0026:  ldstr      "LogCollector"
        IL_002b:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::ApiInit(string)
        IL_0030:  pop
        IL_0031:  leave.s    IL_0090

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_0033:  stloc.0
        IL_0034:  ldstr      "Error in BridgeApiInit -> LogCollector. Ex: {0}"
        IL_0039:  ldc.i4.1
        IL_003a:  newarr     [mscorlib]System.Object
        IL_003f:  dup
        IL_0040:  ldc.i4.0
        IL_0041:  ldloc.0
        IL_0042:  callvirt   instance string [mscorlib]System.Exception::get_Message()
        IL_0047:  stelem.ref
        IL_0048:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                               object[])
        IL_004d:  leave.s    IL_0090

      }  // end handler
    }  // end .try
    finally
    {
      IL_004f:  ldstr      "BridgeApiInit) return code: {0}"
      IL_0054:  ldc.i4.1
      IL_0055:  newarr     [mscorlib]System.Object
      IL_005a:  dup
      IL_005b:  ldc.i4.0
      IL_005c:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_0061:  box        [mscorlib]System.Int32
      IL_0066:  stelem.ref
      IL_0067:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_006c:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_0071:  brfalse.s  IL_008f

      IL_0073:  ldstr      "log_collection_bridge_api_init_fail"
      IL_0078:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_007d:  stloc.1
      IL_007e:  ldloca.s   V_1
      IL_0080:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
      IL_0085:  call       instance string [mscorlib]System.Int32::ToString(class [mscorlib]System.IFormatProvider)
      IL_008a:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                       string)
      IL_008f:  endfinally
    }  // end handler
    IL_0090:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0095:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_009a:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_009f:  call       string ['VP-Common']VPhantom.Common.ConfReader::GetValidatedVmName(string)
    IL_00a4:  callvirt   instance void VPhantom.LogCollector.Opt::set_instance(string)
    IL_00a9:  ldstr      "log_collection_started"
    IL_00ae:  ldnull
    IL_00af:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                     string)
    IL_00b4:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_00b9:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_00be:  call       void ['VP-Common']VPhantom.Common.Strings::set_ImageName(string)
    IL_00c3:  newobj     instance void VPhantom.LogCollector.App::.ctor()
    IL_00c8:  dup
    IL_00c9:  ldnull
    IL_00ca:  ldftn      void VPhantom.LogCollector.App::Application_Startup(object,
                                                                               class [PresentationFramework]System.Windows.StartupEventArgs)
    IL_00d0:  newobj     instance void [PresentationFramework]System.Windows.StartupEventHandler::.ctor(object,
                                                                                                        native int)
    IL_00d5:  callvirt   instance void [PresentationFramework]System.Windows.Application::add_Startup(class [PresentationFramework]System.Windows.StartupEventHandler)
    IL_00da:  dup
    IL_00db:  ldnull
    IL_00dc:  ldftn      void VPhantom.LogCollector.App::Application_Exit(object,
                                                                            class [PresentationFramework]System.Windows.ExitEventArgs)
    IL_00e2:  newobj     instance void [PresentationFramework]System.Windows.ExitEventHandler::.ctor(object,
                                                                                                     native int)
    IL_00e7:  callvirt   instance void [PresentationFramework]System.Windows.Application::add_Exit(class [PresentationFramework]System.Windows.ExitEventHandler)
    IL_00ec:  callvirt   instance int32 [PresentationFramework]System.Windows.Application::Run()
    IL_00f1:  pop
    IL_00f2:  ret
  } // end of method App::Main

  .method assembly hidebysig static void 
          SendLogCollectorStatAsync(string evt,
                                    [opt] string extraInfo) cil managed
  {
    .param [2] = nullref
    // Code size       124 (0x7c)
    .maxstack  11
    IL_0000:  ldstr      "send log collector stats, event: {0} extra info: {1}"
    IL_0005:  ldc.i4.2
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  dup
    IL_000c:  ldc.i4.0
    IL_000d:  ldarg.0
    IL_000e:  stelem.ref
    IL_000f:  dup
    IL_0010:  ldc.i4.1
    IL_0011:  ldarg.1
    IL_0012:  stelem.ref
    IL_0013:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0018:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_001d:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_0022:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0027:  brtrue.s   IL_0035

    IL_0029:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_002e:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_0033:  br.s       IL_003a

    IL_0035:  ldstr      "Nougat32"
    IL_003a:  ldstr      "LogCollector"
    IL_003f:  call       class [mscorlib]System.Collections.Generic.Dictionary`2<string,class ['VP-Common']VPhantom.Common.RegistryManager> ['VP-Common']VPhantom.Common.RegistryManager::get_RegistryManagers()
    IL_0044:  ldstr      "vph"
    IL_0049:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class ['VP-Common']VPhantom.Common.RegistryManager>::get_Item(!0)
    IL_004e:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
    IL_0053:  ldarg.0
    IL_0054:  ldsfld     string VPhantom.LogCollector.App::sAppArgs
    IL_0059:  call       class [mscorlib]System.Collections.Generic.Dictionary`2<string,class ['VP-Common']VPhantom.Common.RegistryManager> ['VP-Common']VPhantom.Common.RegistryManager::get_RegistryManagers()
    IL_005e:  ldstr      "vph"
    IL_0063:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class ['VP-Common']VPhantom.Common.RegistryManager>::get_Item(!0)
    IL_0068:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_006d:  ldarg.1
    IL_006e:  ldnull
    IL_006f:  ldnull
    IL_0070:  ldstr      "vph"
    IL_0075:  ldc.i4.0
    IL_0076:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsAsync(string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                string,
                                                                                                int32)
    IL_007b:  ret
  } // end of method App::SendLogCollectorStatAsync

  .method private hidebysig static void  PrintAndParseArgs(string[] args) cil managed
  {
    // Code size       98 (0x62)
    .maxstack  5
    .locals init (string V_0)
    IL_0000:  ldstr      "vphlogcollector:"
    IL_0005:  stloc.0
    IL_0006:  ldarg.0
    IL_0007:  ldlen
    IL_0008:  brfalse.s  IL_004c

    IL_000a:  ldarg.0
    IL_000b:  ldc.i4.0
    IL_000c:  ldelem.ref
    IL_000d:  ldloc.0
    IL_000e:  ldc.i4.3
    IL_000f:  call       bool ['VP-Common']VPhantom.Common.UsefulExtensionMethod::Contains(string,
                                                                                             string,
                                                                                             valuetype [mscorlib]System.StringComparison)
    IL_0014:  brfalse.s  IL_004c

    IL_0016:  ldarg.0
    IL_0017:  ldc.i4.0
    IL_0018:  ldarg.0
    IL_0019:  ldc.i4.0
    IL_001a:  ldelem.ref
    IL_001b:  call       string [System.Web]System.Web.HttpUtility::UrlDecode(string)
    IL_0020:  stelem.ref
    IL_0021:  ldarg.0
    IL_0022:  ldc.i4.0
    IL_0023:  ldarg.0
    IL_0024:  ldc.i4.0
    IL_0025:  ldelem.ref
    IL_0026:  ldloc.0
    IL_0027:  callvirt   instance int32 [mscorlib]System.String::get_Length()
    IL_002c:  callvirt   instance string [mscorlib]System.String::Substring(int32)
    IL_0031:  callvirt   instance string [mscorlib]System.String::Trim()
    IL_0036:  stelem.ref
    IL_0037:  ldarg.0
    IL_0038:  ldc.i4.0
    IL_0039:  ldelem.ref
    IL_003a:  ldc.i4.1
    IL_003b:  newarr     [mscorlib]System.Char
    IL_0040:  dup
    IL_0041:  ldc.i4.0
    IL_0042:  ldc.i4.s   32
    IL_0044:  stelem.i2
    IL_0045:  callvirt   instance string[] [mscorlib]System.String::Split(char[])
    IL_004a:  starg.s    args
    IL_004c:  newobj     instance void VPhantom.LogCollector.Opt::.ctor()
    IL_0051:  stsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0056:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_005b:  ldarg.0
    IL_005c:  callvirt   instance void ['VP-Common']VPhantom.Common.GetOpt::Parse(string[])
    IL_0061:  ret
  } // end of method App::PrintAndParseArgs

  .method private hidebysig static void  Application_Exit(object sender,
                                                          class [PresentationFramework]System.Windows.ExitEventArgs e) cil managed
  {
    // Code size       16 (0x10)
    .maxstack  8
    IL_0000:  ldstr      "In application exit"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       void VPhantom.LogCollector.App::KillApplication()
    IL_000f:  ret
  } // end of method App::Application_Exit

  .method private hidebysig static void  LogArgs(string[] args) cil managed
  {
    // Code size       46 (0x2e)
    .maxstack  6
    .locals init (int32 V_0)
    IL_0000:  ldc.i4.0
    IL_0001:  stloc.0
    IL_0002:  br.s       IL_0027

    IL_0004:  ldstr      "args[{0}] = {1}"
    IL_0009:  ldc.i4.2
    IL_000a:  newarr     [mscorlib]System.Object
    IL_000f:  dup
    IL_0010:  ldc.i4.0
    IL_0011:  ldloc.0
    IL_0012:  box        [mscorlib]System.Int32
    IL_0017:  stelem.ref
    IL_0018:  dup
    IL_0019:  ldc.i4.1
    IL_001a:  ldarg.0
    IL_001b:  ldloc.0
    IL_001c:  ldelem.ref
    IL_001d:  stelem.ref
    IL_001e:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0023:  ldloc.0
    IL_0024:  ldc.i4.1
    IL_0025:  add
    IL_0026:  stloc.0
    IL_0027:  ldloc.0
    IL_0028:  ldarg.0
    IL_0029:  ldlen
    IL_002a:  conv.i4
    IL_002b:  blt.s      IL_0004

    IL_002d:  ret
  } // end of method App::LogArgs

  .method private hidebysig static void  Application_Startup(object _1,
                                                             class [PresentationFramework]System.Windows.StartupEventArgs _2) cil managed
  {
    // Code size       63 (0x3f)
    .maxstack  8
    IL_0000:  ldstr      "In Application_Startup"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       class [System]System.Net.Security.RemoteCertificateValidationCallback [System]System.Net.ServicePointManager::get_ServerCertificateValidationCallback()
    IL_000f:  ldnull
    IL_0010:  ldftn      bool VPhantom.LogCollector.App::ValidateRemoteCertificate(object,
                                                                                     class [mscorlib]System.Security.Cryptography.X509Certificates.X509Certificate,
                                                                                     class [System]System.Security.Cryptography.X509Certificates.X509Chain,
                                                                                     valuetype [System]System.Net.Security.SslPolicyErrors)
    IL_0016:  newobj     instance void [System]System.Net.Security.RemoteCertificateValidationCallback::.ctor(object,
                                                                                                              native int)
    IL_001b:  call       class [mscorlib]System.Delegate [mscorlib]System.Delegate::Combine(class [mscorlib]System.Delegate,
                                                                                            class [mscorlib]System.Delegate)
    IL_0020:  castclass  [System]System.Net.Security.RemoteCertificateValidationCallback
    IL_0025:  call       void [System]System.Net.ServicePointManager::set_ServerCertificateValidationCallback(class [System]System.Net.Security.RemoteCertificateValidationCallback)
    IL_002a:  ldc.i4     0x3e8
    IL_002f:  call       void [System]System.Net.ServicePointManager::set_DefaultConnectionLimit(int32)
    IL_0034:  call       void VPhantom.LogCollector.App::CheckIfAlreadyRunning()
    IL_0039:  call       void VPhantom.LogCollector.App::StartLogCollection()
    IL_003e:  ret
  } // end of method App::Application_Startup

  .method private hidebysig static void  StartLogCollection() cil managed
  {
    // Code size       181 (0xb5)
    .maxstack  3
    .locals init (class VPhantom.LogCollector.CollectLogs V_0,
             class VPhantom.LogCollector.CollectLogs V_1)
    IL_0000:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0005:  callvirt   instance bool VPhantom.LogCollector.Opt::get_bootFailure()
    IL_000a:  brfalse.s  IL_0063

    IL_000c:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0011:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_0016:  brfalse.s  IL_005d

    IL_0018:  newobj     instance void VPhantom.LogCollector.CollectLogs::.ctor()
    IL_001d:  dup
    IL_001e:  ldstr      "Boot Failure"
    IL_0023:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Category(string)
    IL_0028:  dup
    IL_0029:  ldstr      "developer@vphantom.local"
    IL_002e:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Email(string)
    IL_0033:  dup
    IL_0034:  ldc.i4.1
    IL_0035:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_BootFailureLogs(bool)
    IL_003a:  dup
    IL_003b:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0040:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_0045:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_SilentCollector(bool)
    IL_004a:  stloc.0
    .try
    {
      IL_004b:  ldloc.0
      IL_004c:  callvirt   instance void VPhantom.LogCollector.CollectLogs::StartLogCollectionAsync()
      IL_0051:  leave.s    IL_00b4

    }  // end .try
    finally
    {
      IL_0053:  ldloc.0
      IL_0054:  brfalse.s  IL_005c

      IL_0056:  ldloc.0
      IL_0057:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_005c:  endfinally
    }  // end handler
    IL_005d:  call       void VPhantom.LogCollector.App::ShowMainWindow()
    IL_0062:  ret

    IL_0063:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0068:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_006d:  brfalse.s  IL_00af

    IL_006f:  newobj     instance void VPhantom.LogCollector.CollectLogs::.ctor()
    IL_0074:  dup
    IL_0075:  ldc.i4.1
    IL_0076:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_SilentCollector(bool)
    IL_007b:  dup
    IL_007c:  ldstr      "developer@vphantom.local"
    IL_0081:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Email(string)
    IL_0086:  dup
    IL_0087:  ldstr      "Silent Log Collection"
    IL_008c:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Category(string)
    IL_0091:  dup
    IL_0092:  ldstr      "silent debug logs"
    IL_0097:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Description(string)
    IL_009c:  stloc.1
    .try
    {
      IL_009d:  ldloc.1
      IL_009e:  callvirt   instance void VPhantom.LogCollector.CollectLogs::StartLogCollectionAsync()
      IL_00a3:  leave.s    IL_00b4

    }  // end .try
    finally
    {
      IL_00a5:  ldloc.1
      IL_00a6:  brfalse.s  IL_00ae

      IL_00a8:  ldloc.1
      IL_00a9:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_00ae:  endfinally
    }  // end handler
    IL_00af:  call       void VPhantom.LogCollector.App::ShowMainWindow()
    IL_00b4:  ret
  } // end of method App::StartLogCollection

  .method private hidebysig static void  ShowMainWindow() cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  newobj     instance void VPhantom.LogCollector.MainWindow::.ctor()
    IL_0005:  callvirt   instance void [PresentationFramework]System.Windows.Window::Show()
    IL_000a:  ret
  } // end of method App::ShowMainWindow

  .method private hidebysig static void  CheckIfAlreadyRunning() cil managed
  {
    // Code size       204 (0xcc)
    .maxstack  9
    .locals init (bool V_0,
             native int V_1)
    IL_0000:  ldstr      "Global\\VPhantom_Log_Collector_Lock"
    IL_0005:  ldsflda    class [mscorlib]System.Threading.Mutex VPhantom.LogCollector.App::sLogCollectorLock
    IL_000a:  call       bool ['VP-Common']VPhantom.Common.ProcessUtils::CheckAlreadyRunningAndTakeLock(string,
                                                                                                          class [mscorlib]System.Threading.Mutex&)
    IL_000f:  brfalse    IL_00cb

    IL_0014:  ldc.i4.0
    IL_0015:  stloc.0
    IL_0016:  ldstr      "LogCollector already running."
    IL_001b:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0020:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0025:  callvirt   instance bool VPhantom.LogCollector.Opt::get_bootFailure()
    IL_002a:  brtrue.s   IL_0038

    IL_002c:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0031:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_0036:  brfalse.s  IL_003a

    IL_0038:  ldc.i4.1
    IL_0039:  stloc.0
    IL_003a:  ldloc.0
    IL_003b:  brtrue     IL_00c6

    IL_0040:  ldnull
    IL_0041:  ldstr      "STRING_VPH_SUPPORT_UTILITY"
    IL_0046:  ldstr      ""
    IL_004b:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0050:  call       native int ['VP-Common']VPhantom.Common.InteropWindow::FindWindow(string,
                                                                                             string)
    IL_0055:  stloc.1
    IL_0056:  ldloc.1
    IL_0057:  ldsfld     native int [mscorlib]System.IntPtr::Zero
    IL_005c:  call       bool [mscorlib]System.IntPtr::op_Inequality(native int,
                                                                     native int)
    IL_0061:  brfalse.s  IL_006c

    IL_0063:  ldloc.1
    IL_0064:  call       bool ['VP-Common']VPhantom.Common.InteropWindow::SetForegroundWindow(native int)
    IL_0069:  pop
    IL_006a:  br.s       IL_00c6

    IL_006c:  newobj     instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::.ctor()
    IL_0071:  dup
    IL_0072:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
    IL_0077:  ldstr      "STRING_VPH_SUPPORT_UTILITY"
    IL_007c:  ldstr      ""
    IL_0081:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0086:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_008b:  dup
    IL_008c:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
    IL_0091:  ldstr      "STRING_LOGCOLLECTOR_RUNNING"
    IL_0096:  ldstr      ""
    IL_009b:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_00a0:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_00a5:  dup
    IL_00a6:  ldc.i4.5
    IL_00a7:  ldstr      "STRING_OK"
    IL_00ac:  ldstr      ""
    IL_00b1:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_00b6:  ldnull
    IL_00b7:  ldnull
    IL_00b8:  ldc.i4.0
    IL_00b9:  ldnull
    IL_00ba:  ldc.i4.1
    IL_00bb:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                     string,
                                                                                                     class [mscorlib]System.EventHandler,
                                                                                                     string,
                                                                                                     bool,
                                                                                                     object,
                                                                                                     bool)
    IL_00c0:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
    IL_00c5:  pop
    IL_00c6:  call       void VPhantom.LogCollector.App::KillApplication()
    IL_00cb:  ret
  } // end of method App::CheckIfAlreadyRunning

  .method private hidebysig static bool  ValidateRemoteCertificate(object sender,
                                                                   class [mscorlib]System.Security.Cryptography.X509Certificates.X509Certificate cert,
                                                                   class [System]System.Security.Cryptography.X509Certificates.X509Chain chain,
                                                                   valuetype [System]System.Net.Security.SslPolicyErrors policyErrors) cil managed
  {
    // Code size       2 (0x2)
    .maxstack  8
    IL_0000:  ldc.i4.1
    IL_0001:  ret
  } // end of method App::ValidateRemoteCertificate

  .method private hidebysig static void  InitExceptionAndLogging() cil managed
  {
    // Code size       119 (0x77)
    .maxstack  5
    IL_0000:  call       void ['VP-Common']VPhantom.Common.Logger::InitUserLog()
    IL_0005:  ldstr      "LogCollector: Starting LogCollector PID {0}"
    IL_000a:  ldc.i4.1
    IL_000b:  newarr     [mscorlib]System.Object
    IL_0010:  dup
    IL_0011:  ldc.i4.0
    IL_0012:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::GetCurrentProcess()
    IL_0017:  callvirt   instance int32 [System]System.Diagnostics.Process::get_Id()
    IL_001c:  box        [mscorlib]System.Int32
    IL_0021:  stelem.ref
    IL_0022:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0027:  ldstr      "LogCollector: IsAdministrator: {0}"
    IL_002c:  ldc.i4.1
    IL_002d:  newarr     [mscorlib]System.Object
    IL_0032:  dup
    IL_0033:  ldc.i4.0
    IL_0034:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsAdministrator()
    IL_0039:  box        [mscorlib]System.Boolean
    IL_003e:  stelem.ref
    IL_003f:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0044:  ldc.i4.2
    IL_0045:  call       void [System.Windows.Forms]System.Windows.Forms.Application::SetUnhandledExceptionMode(valuetype [System.Windows.Forms]System.Windows.Forms.UnhandledExceptionMode)
    IL_004a:  ldnull
    IL_004b:  ldftn      void VPhantom.LogCollector.App::Application_ThreadException(object,
                                                                                       class [System]System.Threading.ThreadExceptionEventArgs)
    IL_0051:  newobj     instance void [System]System.Threading.ThreadExceptionEventHandler::.ctor(object,
                                                                                                   native int)
    IL_0056:  call       void [System.Windows.Forms]System.Windows.Forms.Application::add_ThreadException(class [System]System.Threading.ThreadExceptionEventHandler)
    IL_005b:  call       class [mscorlib]System.AppDomain [mscorlib]System.AppDomain::get_CurrentDomain()
    IL_0060:  ldnull
    IL_0061:  ldftn      void VPhantom.LogCollector.App::CurrentDomain_UnhandledException(object,
                                                                                            class [mscorlib]System.UnhandledExceptionEventArgs)
    IL_0067:  newobj     instance void [mscorlib]System.UnhandledExceptionEventHandler::.ctor(object,
                                                                                              native int)
    IL_006c:  callvirt   instance void [mscorlib]System.AppDomain::add_UnhandledException(class [mscorlib]System.UnhandledExceptionEventHandler)
    IL_0071:  call       void ['VP-Common']VPhantom.Common.ProcessUtils::LogParentProcessDetails()
    IL_0076:  ret
  } // end of method App::InitExceptionAndLogging

  .method private hidebysig static void  Application_ThreadException(object sender,
                                                                     class [System]System.Threading.ThreadExceptionEventArgs e) cil managed
  {
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldstr      "Unhandled Thread Exception:"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_000a:  ldarg.1
    IL_000b:  callvirt   instance class [mscorlib]System.Exception [System]System.Threading.ThreadExceptionEventArgs::get_Exception()
    IL_0010:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0015:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_001a:  call       void VPhantom.LogCollector.App::KillApplication()
    IL_001f:  ret
  } // end of method App::Application_ThreadException

  .method private hidebysig static void  CurrentDomain_UnhandledException(object sender,
                                                                          class [mscorlib]System.UnhandledExceptionEventArgs e) cil managed
  {
    // Code size       43 (0x2b)
    .maxstack  8
    IL_0000:  ldstr      "Unhandled Application Exception:"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_000a:  ldarg.1
    IL_000b:  callvirt   instance object [mscorlib]System.UnhandledExceptionEventArgs::get_ExceptionObject()
    IL_0010:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0015:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_001a:  ldstr      "log_collection_exception"
    IL_001f:  ldnull
    IL_0020:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                     string)
    IL_0025:  call       void VPhantom.LogCollector.App::KillApplication()
    IL_002a:  ret
  } // end of method App::CurrentDomain_UnhandledException

  .method assembly hidebysig static void 
          KillApplication() cil managed
  {
    // Code size       55 (0x37)
    .maxstack  8
    IL_0000:  ldstr      "killing log collector application"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldsfld     class [mscorlib]System.Threading.Mutex VPhantom.LogCollector.App::sLogCollectorLock
    IL_000f:  brfalse.s  IL_0021

    IL_0011:  ldsfld     class [mscorlib]System.Threading.Mutex VPhantom.LogCollector.App::sLogCollectorLock
    IL_0016:  callvirt   instance void [mscorlib]System.Threading.WaitHandle::Close()
    IL_001b:  ldnull
    IL_001c:  stsfld     class [mscorlib]System.Threading.Mutex VPhantom.LogCollector.App::sLogCollectorLock
    IL_0021:  ldstr      "log_collection_completed"
    IL_0026:  ldnull
    IL_0027:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                     string)
    IL_002c:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::GetCurrentProcess()
    IL_0031:  callvirt   instance void [System]System.Diagnostics.Process::Kill()
    IL_0036:  ret
  } // end of method App::KillApplication

  .method public hidebysig newslot virtual final 
          instance void  InitializeComponent() cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    // Code size       36 (0x24)
    .maxstack  2
    .locals init (class [System]System.Uri V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.App::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool VPhantom.LogCollector.App::_contentLoaded
    IL_0010:  ldstr      "/VP-LogCollector;component/app.xaml"
    IL_0015:  ldc.i4.2
    IL_0016:  newobj     instance void [System]System.Uri::.ctor(string,
                                                                 valuetype [System]System.UriKind)
    IL_001b:  stloc.0
    IL_001c:  ldarg.0
    IL_001d:  ldloc.0
    IL_001e:  call       void [PresentationFramework]System.Windows.Application::LoadComponent(object,
                                                                                               class [System]System.Uri)
    IL_0023:  ret
  } // end of method App::InitializeComponent

  .method private hidebysig newslot virtual final 
          instance void  System.Windows.Markup.IComponentConnector.Connect(int32 connectionId,
                                                                           object target) cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    .custom instance void [System]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) 
    .override [WindowsBase]System.Windows.Markup.IComponentConnector::Connect
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.1
    IL_0002:  stfld      bool VPhantom.LogCollector.App::_contentLoaded
    IL_0007:  ret
  } // end of method App::System.Windows.Markup.IComponentConnector.Connect

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Application::.ctor()
    IL_0006:  ret
  } // end of method App::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldsfld     string [mscorlib]System.String::Empty
    IL_0005:  stsfld     string VPhantom.LogCollector.App::sAppArgs
    IL_000a:  ldnull
    IL_000b:  stsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0010:  ret
  } // end of method App::.cctor

} // end of class VPhantom.LogCollector.App

.class public auto ansi beforefieldinit VPhantom.LogCollector.AppInfo
       extends [mscorlib]System.Object
{
  .field assembly string name
  .field assembly string package
  .field assembly string version
  .method assembly hidebysig specialname rtspecialname 
          instance void  .ctor(class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject app) cil managed
  {
    // Code size       111 (0x6f)
    .maxstack  3
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    .try
    {
      IL_0006:  ldarg.0
      IL_0007:  ldarg.1
      IL_0008:  ldstr      "appname"
      IL_000d:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_0012:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0017:  stfld      string VPhantom.LogCollector.AppInfo::name
      IL_001c:  ldarg.0
      IL_001d:  ldarg.1
      IL_001e:  ldstr      "package"
      IL_0023:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_0028:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_002d:  stfld      string VPhantom.LogCollector.AppInfo::package
      IL_0032:  ldarg.0
      IL_0033:  ldarg.1
      IL_0034:  ldstr      "version"
      IL_0039:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_003e:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0043:  stfld      string VPhantom.LogCollector.AppInfo::version
      IL_0048:  leave.s    IL_006e

    }  // end .try
    catch [mscorlib]System.Object 
    {
      IL_004a:  pop
      IL_004b:  ldarg.0
      IL_004c:  ldstr      ""
      IL_0051:  stfld      string VPhantom.LogCollector.AppInfo::name
      IL_0056:  ldarg.0
      IL_0057:  ldstr      ""
      IL_005c:  stfld      string VPhantom.LogCollector.AppInfo::package
      IL_0061:  ldarg.0
      IL_0062:  ldstr      ""
      IL_0067:  stfld      string VPhantom.LogCollector.AppInfo::version
      IL_006c:  leave.s    IL_006e

    }  // end handler
    IL_006e:  ret
  } // end of method AppInfo::.ctor

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(string InName,
                               string InPackage,
                               string InVersion) cil managed
  {
    // Code size       28 (0x1c)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      string VPhantom.LogCollector.AppInfo::name
    IL_000d:  ldarg.0
    IL_000e:  ldarg.2
    IL_000f:  stfld      string VPhantom.LogCollector.AppInfo::package
    IL_0014:  ldarg.0
    IL_0015:  ldarg.3
    IL_0016:  stfld      string VPhantom.LogCollector.AppInfo::version
    IL_001b:  ret
  } // end of method AppInfo::.ctor

} // end of class VPhantom.LogCollector.AppInfo

.class private auto ansi beforefieldinit VPhantom.LogCollector.CollectLogs
       extends [mscorlib]System.Object
       implements [mscorlib]System.IDisposable
{
  .class auto ansi serializable sealed nested private beforefieldinit '<>c'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public static initonly class VPhantom.LogCollector.CollectLogs/'<>c' '<>9'
    .field public static class [System.Core]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> '<>9__62_0'
    .field public static class [System.Core]System.Action '<>9__65_0'
    .method private hidebysig specialname rtspecialname static 
            void  .cctor() cil managed
    {
      // Code size       11 (0xb)
      .maxstack  8
      IL_0000:  newobj     instance void VPhantom.LogCollector.CollectLogs/'<>c'::.ctor()
      IL_0005:  stsfld     class VPhantom.LogCollector.CollectLogs/'<>c' VPhantom.LogCollector.CollectLogs/'<>c'::'<>9'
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

    .method assembly hidebysig instance string 
            '<UploadZipFile>b__62_0'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string> kvp) cil managed
    {
      // Code size       42 (0x2a)
      .maxstack  8
      IL_0000:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
      IL_0005:  ldstr      "{0}={1}"
      IL_000a:  ldc.i4.2
      IL_000b:  newarr     [mscorlib]System.Object
      IL_0010:  dup
      IL_0011:  ldc.i4.0
      IL_0012:  ldarga.s   kvp
      IL_0014:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>::get_Key()
      IL_0019:  stelem.ref
      IL_001a:  dup
      IL_001b:  ldc.i4.1
      IL_001c:  ldarga.s   kvp
      IL_001e:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>::get_Value()
      IL_0023:  stelem.ref
      IL_0024:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                  string,
                                                                  object[])
      IL_0029:  ret
    } // end of method '<>c'::'<UploadZipFile>b__62_0'

    .method assembly hidebysig instance void 
            '<UpdateProgress>b__65_0'() cil managed
    {
      // Code size       179 (0xb3)
      .maxstack  3
      .locals init (int32 V_0,
               int32 V_1)
      IL_0000:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
      IL_0005:  ldfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.LogCollector.ProgressWindow::mProgressBar
      IL_000a:  callvirt   instance float64 [PresentationFramework]System.Windows.Controls.Primitives.RangeBase::get_Maximum()
      IL_000f:  call       int32 [mscorlib]System.Convert::ToInt32(float64)
      IL_0014:  stloc.0
      IL_0015:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
      IL_001a:  ldfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.LogCollector.ProgressWindow::mProgressBar
      IL_001f:  callvirt   instance float64 [PresentationFramework]System.Windows.Controls.Primitives.RangeBase::get_Value()
      IL_0024:  call       int32 [mscorlib]System.Convert::ToInt32(float64)
      IL_0029:  stloc.1
      IL_002a:  ldloc.1
      IL_002b:  ldloc.0
      IL_002c:  blt.s      IL_002f

      IL_002e:  ret

      IL_002f:  ldloc.1
      IL_0030:  ldc.i4.5
      IL_0031:  bge.s      IL_0049

      IL_0033:  ldstr      "STRING_STATUS_COLLECTING_GUEST"
      IL_0038:  ldstr      ""
      IL_003d:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0042:  call       void VPhantom.LogCollector.CollectLogs::UpdateMessage(string)
      IL_0047:  br.s       IL_0084

      IL_0049:  ldloc.1
      IL_004a:  ldc.i4.8
      IL_004b:  bge.s      IL_0067

      IL_004d:  ldloc.1
      IL_004e:  ldc.i4.5
      IL_004f:  ble.s      IL_0067

      IL_0051:  ldstr      "STRING_STATUS_COLLECTING_HOST"
      IL_0056:  ldstr      ""
      IL_005b:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0060:  call       void VPhantom.LogCollector.CollectLogs::UpdateMessage(string)
      IL_0065:  br.s       IL_0084

      IL_0067:  ldloc.1
      IL_0068:  ldc.i4.s   10
      IL_006a:  bge.s      IL_0084

      IL_006c:  ldloc.1
      IL_006d:  ldc.i4.8
      IL_006e:  ble.s      IL_0084

      IL_0070:  ldstr      "STRING_STATUS_COLLECTING_PRODUCT"
      IL_0075:  ldstr      ""
      IL_007a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_007f:  call       void VPhantom.LogCollector.CollectLogs::UpdateMessage(string)
      IL_0084:  nop
      .try
      {
        IL_0085:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
        IL_008a:  ldfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.LogCollector.ProgressWindow::mProgressBar
        IL_008f:  dup
        IL_0090:  callvirt   instance float64 [PresentationFramework]System.Windows.Controls.Primitives.RangeBase::get_Value()
        IL_0095:  ldc.r8     1.
        IL_009e:  add
        IL_009f:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.RangeBase::set_Value(float64)
        IL_00a4:  leave.s    IL_00b2

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_00a6:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_00ab:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
        IL_00b0:  leave.s    IL_00b2

      }  // end handler
      IL_00b2:  ret
    } // end of method '<>c'::'<UpdateProgress>b__65_0'

  } // end of class '<>c'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass64_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public string msg
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass64_0'::.ctor

    .method assembly hidebysig instance void 
            '<UpdateMessage>b__0'() cil managed
    {
      // Code size       36 (0x24)
      .maxstack  2
      .try
      {
        IL_0000:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
        IL_0005:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.ProgressWindow::mProgressText
        IL_000a:  ldarg.0
        IL_000b:  ldfld      string VPhantom.LogCollector.CollectLogs/'<>c__DisplayClass64_0'::msg
        IL_0010:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
        IL_0015:  leave.s    IL_0023

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_0017:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_001c:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
        IL_0021:  leave.s    IL_0023

      }  // end handler
      IL_0023:  ret
    } // end of method '<>c__DisplayClass64_0'::'<UpdateMessage>b__0'

  } // end of class '<>c__DisplayClass64_0'

  .field private string mTempLogsDir
  .field private string '<Email>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<Category>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private class [mscorlib]System.Collections.Generic.ICollection`1<string> '<Attachment>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<AppName>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<AppPkgName>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<Description>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<Subcategory>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<SilentCollector>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<BootFailureLogs>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<Source>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool mUploadSuccessful
  .field public static class VPhantom.LogCollector.ProgressWindow sProgressWindow
  .field private static class [mscorlib]System.Threading.ManualResetEvent sGuestWaitEvent
  .field private static class ['VP-Common']VPhantom.Common.Countdown sCountdown
  .field private bool disposedValue
  .method public hidebysig specialname instance string 
          get_Email() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<Email>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_Email

  .method public hidebysig specialname instance void 
          set_Email(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<Email>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_Email

  .method public hidebysig specialname instance string 
          get_Category() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<Category>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_Category

  .method public hidebysig specialname instance void 
          set_Category(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<Category>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_Category

  .method public hidebysig specialname instance class [mscorlib]System.Collections.Generic.ICollection`1<string> 
          get_Attachment() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [mscorlib]System.Collections.Generic.ICollection`1<string> VPhantom.LogCollector.CollectLogs::'<Attachment>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_Attachment

  .method public hidebysig specialname instance void 
          set_Attachment(class [mscorlib]System.Collections.Generic.ICollection`1<string> 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      class [mscorlib]System.Collections.Generic.ICollection`1<string> VPhantom.LogCollector.CollectLogs::'<Attachment>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_Attachment

  .method public hidebysig specialname instance string 
          get_AppName() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<AppName>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_AppName

  .method public hidebysig specialname instance void 
          set_AppName(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<AppName>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_AppName

  .method public hidebysig specialname instance string 
          get_AppPkgName() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<AppPkgName>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_AppPkgName

  .method public hidebysig specialname instance void 
          set_AppPkgName(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<AppPkgName>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_AppPkgName

  .method public hidebysig specialname instance string 
          get_Description() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<Description>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_Description

  .method public hidebysig specialname instance void 
          set_Description(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<Description>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_Description

  .method public hidebysig specialname instance string 
          get_Subcategory() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<Subcategory>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_Subcategory

  .method public hidebysig specialname instance void 
          set_Subcategory(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<Subcategory>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_Subcategory

  .method public hidebysig specialname instance bool 
          get_SilentCollector() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.CollectLogs::'<SilentCollector>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_SilentCollector

  .method public hidebysig specialname instance void 
          set_SilentCollector(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.CollectLogs::'<SilentCollector>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_SilentCollector

  .method public hidebysig specialname instance bool 
          get_BootFailureLogs() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.CollectLogs::'<BootFailureLogs>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_BootFailureLogs

  .method public hidebysig specialname instance void 
          set_BootFailureLogs(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.CollectLogs::'<BootFailureLogs>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_BootFailureLogs

  .method public hidebysig specialname instance string 
          get_Source() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::'<Source>k__BackingField'
    IL_0006:  ret
  } // end of method CollectLogs::get_Source

  .method public hidebysig specialname instance void 
          set_Source(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.CollectLogs::'<Source>k__BackingField'
    IL_0007:  ret
  } // end of method CollectLogs::set_Source

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       187 (0xbb)
    .maxstack  5
    IL_0000:  ldarg.0
    IL_0001:  ldstr      ""
    IL_0006:  stfld      string VPhantom.LogCollector.CollectLogs::'<Email>k__BackingField'
    IL_000b:  ldarg.0
    IL_000c:  ldstr      ""
    IL_0011:  stfld      string VPhantom.LogCollector.CollectLogs::'<Category>k__BackingField'
    IL_0016:  ldarg.0
    IL_0017:  ldstr      ""
    IL_001c:  stfld      string VPhantom.LogCollector.CollectLogs::'<AppName>k__BackingField'
    IL_0021:  ldarg.0
    IL_0022:  ldstr      ""
    IL_0027:  stfld      string VPhantom.LogCollector.CollectLogs::'<AppPkgName>k__BackingField'
    IL_002c:  ldarg.0
    IL_002d:  ldstr      ""
    IL_0032:  stfld      string VPhantom.LogCollector.CollectLogs::'<Description>k__BackingField'
    IL_0037:  ldarg.0
    IL_0038:  ldstr      ""
    IL_003d:  stfld      string VPhantom.LogCollector.CollectLogs::'<Subcategory>k__BackingField'
    IL_0042:  ldarg.0
    IL_0043:  ldstr      ""
    IL_0048:  stfld      string VPhantom.LogCollector.CollectLogs::'<Source>k__BackingField'
    IL_004d:  ldarg.0
    IL_004e:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0053:  ldarg.0
    IL_0054:  call       instance void VPhantom.LogCollector.CollectLogs::CreateStagingDir()
    IL_0059:  ldarg.0
    IL_005a:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_005f:  call       void VPhantom.LogCollector.LogWriter::SetDir(string)
    IL_0064:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0069:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_006e:  brtrue.s   IL_007a

    IL_0070:  newobj     instance void VPhantom.LogCollector.ProgressWindow::.ctor()
    IL_0075:  stsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_007a:  ldarg.0
    IL_007b:  call       instance void VPhantom.LogCollector.CollectLogs::EnableDebugPrivilege()
    IL_0080:  ldstr      "InstallDir: {0}"
    IL_0085:  ldc.i4.1
    IL_0086:  newarr     [mscorlib]System.Object
    IL_008b:  dup
    IL_008c:  ldc.i4.0
    IL_008d:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0092:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
    IL_0097:  stelem.ref
    IL_0098:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_009d:  ldstr      "DataDir: {0}"
    IL_00a2:  ldc.i4.1
    IL_00a3:  newarr     [mscorlib]System.Object
    IL_00a8:  dup
    IL_00a9:  ldc.i4.0
    IL_00aa:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_00af:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
    IL_00b4:  stelem.ref
    IL_00b5:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_00ba:  ret
  } // end of method CollectLogs::.ctor

  .method public hidebysig instance void 
          StartLogCollectionAsync() cil managed
  {
    // Code size       30 (0x1e)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldftn      instance void VPhantom.LogCollector.CollectLogs::'<StartLogCollectionAsync>b__46_0'()
    IL_0007:  newobj     instance void [mscorlib]System.Threading.ThreadStart::.ctor(object,
                                                                                     native int)
    IL_000c:  newobj     instance void [mscorlib]System.Threading.Thread::.ctor(class [mscorlib]System.Threading.ThreadStart)
    IL_0011:  dup
    IL_0012:  ldc.i4.1
    IL_0013:  callvirt   instance void [mscorlib]System.Threading.Thread::set_IsBackground(bool)
    IL_0018:  callvirt   instance void [mscorlib]System.Threading.Thread::Start()
    IL_001d:  ret
  } // end of method CollectLogs::StartLogCollectionAsync

  .method private hidebysig instance void 
          CopyHostLogs() cil managed
  {
    // Code size       100 (0x64)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0)
    .try
    {
      IL_0000:  ldstr      "Copying Product Logs"
      IL_0005:  ldc.i4.0
      IL_0006:  newarr     [mscorlib]System.Object
      IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_0010:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0015:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_LogDir()
      IL_001a:  ldarg.0
      IL_001b:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
      IL_0020:  ldstr      "Logs"
      IL_0025:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_002a:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                     string)
      IL_002f:  ldstr      "Engine logs copied successfully"
      IL_0034:  ldc.i4.0
      IL_0035:  newarr     [mscorlib]System.Object
      IL_003a:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_003f:  ldarg.0
      IL_0040:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
      IL_0045:  call       void VPhantom.LogCollector.NativeMethods::CollectVmLogs(string)
      IL_004a:  leave.s    IL_0063

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_004c:  stloc.0
      IL_004d:  ldstr      "Failed to copy VPhantom logs. Ex: {0}"
      IL_0052:  ldc.i4.1
      IL_0053:  newarr     [mscorlib]System.Object
      IL_0058:  dup
      IL_0059:  ldc.i4.0
      IL_005a:  ldloc.0
      IL_005b:  stelem.ref
      IL_005c:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0061:  leave.s    IL_0063

    }  // end handler
    IL_0063:  ret
  } // end of method CollectLogs::CopyHostLogs

  .method private hidebysig instance void 
          CopyLogWriterFileToLogs() cil managed
  {
    // Code size       152 (0x98)
    .maxstack  8
    .locals init (string V_0,
             string V_1,
             class [mscorlib]System.Exception V_2)
    IL_0000:  ldstr      "CopyLogWriterFileToLogs"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
    IL_000f:  pop
    IL_0010:  ldarg.0
    IL_0011:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0016:  ldstr      "LogCollector.log"
    IL_001b:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0020:  stloc.0
    IL_0021:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0026:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_LogDir()
    IL_002b:  ldstr      "LogCollector_"
    IL_0030:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_0035:  ldstr      "{0:MM_dd_HH-mm-ss}"
    IL_003a:  ldc.i4.1
    IL_003b:  newarr     [mscorlib]System.Object
    IL_0040:  dup
    IL_0041:  ldc.i4.0
    IL_0042:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
    IL_0047:  box        [mscorlib]System.DateTime
    IL_004c:  stelem.ref
    IL_004d:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0052:  ldstr      ".log"
    IL_0057:  call       string [mscorlib]System.String::Concat(string,
                                                                string,
                                                                string)
    IL_005c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0061:  stloc.1
    .try
    {
      IL_0062:  ldloc.0
      IL_0063:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_0068:  brfalse.s  IL_0071

      IL_006a:  ldloc.0
      IL_006b:  ldloc.1
      IL_006c:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string)
      IL_0071:  leave.s    IL_0097

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0073:  stloc.2
      IL_0074:  ldstr      "Failed to copy LogCollector.log file from Src: {0} to Dest: {1}, Ex: {2}"
      IL_0079:  ldc.i4.3
      IL_007a:  newarr     [mscorlib]System.Object
      IL_007f:  dup
      IL_0080:  ldc.i4.0
      IL_0081:  ldloc.0
      IL_0082:  stelem.ref
      IL_0083:  dup
      IL_0084:  ldc.i4.1
      IL_0085:  ldloc.1
      IL_0086:  stelem.ref
      IL_0087:  dup
      IL_0088:  ldc.i4.2
      IL_0089:  ldloc.2
      IL_008a:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_008f:  stelem.ref
      IL_0090:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_0095:  leave.s    IL_0097

    }  // end handler
    IL_0097:  ret
  } // end of method CollectLogs::CopyLogWriterFileToLogs

  .method private hidebysig instance void 
          CopyMimMetadata() cil managed
  {
    // Code size       44 (0x2c)
    .maxstack  8
    IL_0000:  ldstr      "Copying MIM Metadata file"
    IL_0005:  ldc.i4.0
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0010:  ldarg.0
    IL_0011:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0016:  call       void VPhantom.LogCollector.NativeMethods::CopyMimMetadataFile(string)
    IL_001b:  ldstr      "MIM Metadata file copied successfully"
    IL_0020:  ldc.i4.0
    IL_0021:  newarr     [mscorlib]System.Object
    IL_0026:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_002b:  ret
  } // end of method CollectLogs::CopyMimMetadata

  .method private hidebysig instance void 
          CopyMacrodata() cil managed
  {
    // Code size       119 (0x77)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0)
    .try
    {
      IL_0000:  ldstr      "Copying Macro data"
      IL_0005:  ldc.i4.0
      IL_0006:  newarr     [mscorlib]System.Object
      IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_0010:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0015:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
      IL_001a:  ldstr      "UserData"
      IL_001f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0024:  ldstr      "InputMapper"
      IL_0029:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_002e:  ldstr      "UserScripts"
      IL_0033:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0038:  ldarg.0
      IL_0039:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
      IL_003e:  ldstr      "MacroData"
      IL_0043:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0048:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                     string)
      IL_004d:  ldstr      "Macro data copied successfully"
      IL_0052:  ldc.i4.0
      IL_0053:  newarr     [mscorlib]System.Object
      IL_0058:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_005d:  leave.s    IL_0076

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_005f:  stloc.0
      IL_0060:  ldstr      "Failed to copy Macro data. Ex: {0}"
      IL_0065:  ldc.i4.1
      IL_0066:  newarr     [mscorlib]System.Object
      IL_006b:  dup
      IL_006c:  ldc.i4.0
      IL_006d:  ldloc.0
      IL_006e:  stelem.ref
      IL_006f:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0074:  leave.s    IL_0076

    }  // end handler
    IL_0076:  ret
  } // end of method CollectLogs::CopyMacrodata

  .method private hidebysig instance void 
          CopyBsxData() cil managed
  {
    // Code size       216 (0xd8)
    .maxstack  5
    .locals init (string V_0,
             string V_1,
             string V_2,
             string V_3,
             class [mscorlib]System.Exception V_4,
             class [mscorlib]System.Exception V_5)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0006:  ldstr      "BsxData"
    IL_000b:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0010:  stloc.0
    IL_0011:  ldstr      "VPhantom X"
    IL_0016:  stloc.1
    .try
    {
      IL_0017:  ldstr      "Copying bsx data"
      IL_001c:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0021:  ldc.i4.s   28
      IL_0023:  call       string [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
      IL_0028:  ldloc.1
      IL_0029:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_002e:  ldstr      "Log"
      IL_0033:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0038:  ldloc.0
      IL_0039:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                     string)
      IL_003e:  ldstr      "Bsx logs copied successfully"
      IL_0043:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0048:  leave.s    IL_0063

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_004a:  stloc.s    V_4
      IL_004c:  ldstr      "Failed to copy bsx logs. Ex: {0}"
      IL_0051:  ldc.i4.1
      IL_0052:  newarr     [mscorlib]System.Object
      IL_0057:  dup
      IL_0058:  ldc.i4.0
      IL_0059:  ldloc.s    V_4
      IL_005b:  stelem.ref
      IL_005c:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_0061:  leave.s    IL_0063

    }  // end handler
    IL_0063:  ldstr      "SOFTWARE\\"
    IL_0068:  ldloc.1
    IL_0069:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_006e:  ldstr      "path"
    IL_0073:  ldstr      ""
    IL_0078:  ldc.i4.1
    IL_0079:  call       object ['VP-Common']VPhantom.Common.RegistryUtils::GetRegistryValue(string,
                                                                                               string,
                                                                                               object,
                                                                                               valuetype ['VP-Common']VPhantom.Common.RegistryKeyKind)
    IL_007e:  castclass  [mscorlib]System.String
    IL_0083:  ldloc.1
    IL_0084:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0089:  ldstr      "config.json"
    IL_008e:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0093:  stloc.2
    IL_0094:  ldloc.0
    IL_0095:  ldstr      "config.json"
    IL_009a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_009f:  stloc.3
    .try
    {
      IL_00a0:  ldloc.2
      IL_00a1:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_00a6:  brfalse.s  IL_00af

      IL_00a8:  ldloc.2
      IL_00a9:  ldloc.3
      IL_00aa:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string)
      IL_00af:  leave.s    IL_00d7

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00b1:  stloc.s    V_5
      IL_00b3:  ldstr      "Failed to copy config.json file from Src: {0} to Dest: {1}, Ex: {2}"
      IL_00b8:  ldc.i4.3
      IL_00b9:  newarr     [mscorlib]System.Object
      IL_00be:  dup
      IL_00bf:  ldc.i4.0
      IL_00c0:  ldloc.2
      IL_00c1:  stelem.ref
      IL_00c2:  dup
      IL_00c3:  ldc.i4.1
      IL_00c4:  ldloc.3
      IL_00c5:  stelem.ref
      IL_00c6:  dup
      IL_00c7:  ldc.i4.2
      IL_00c8:  ldloc.s    V_5
      IL_00ca:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_00cf:  stelem.ref
      IL_00d0:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_00d5:  leave.s    IL_00d7

    }  // end handler
    IL_00d7:  ret
  } // end of method CollectLogs::CopyBsxData

  .method private hidebysig instance void 
          CollectArtifacts_DoWork(object sender,
                                  class [System]System.ComponentModel.DoWorkEventArgs e) cil managed
  {
    // Code size       60 (0x3c)
    .maxstack  8
    IL_0000:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0005:  callvirt   instance bool VPhantom.LogCollector.Opt::get_dontBoot()
    IL_000a:  brfalse.s  IL_0029

    IL_000c:  ldstr      "DontBoot opt passed, will not boot guest"
    IL_0011:  ldc.i4.0
    IL_0012:  newarr     [mscorlib]System.Object
    IL_0017:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_001c:  ldsfld     class [mscorlib]System.Threading.ManualResetEvent VPhantom.LogCollector.CollectLogs::sGuestWaitEvent
    IL_0021:  callvirt   instance bool [mscorlib]System.Threading.EventWaitHandle::Set()
    IL_0026:  pop
    IL_0027:  br.s       IL_002f

    IL_0029:  ldarg.0
    IL_002a:  call       instance void VPhantom.LogCollector.CollectLogs::CollectGuestArtifactsAsync()
    IL_002f:  ldarg.0
    IL_0030:  call       instance void VPhantom.LogCollector.CollectLogs::CollectHostArtifactsAsync()
    IL_0035:  ldarg.0
    IL_0036:  call       instance void VPhantom.LogCollector.CollectLogs::DumpExtraInfoAsync()
    IL_003b:  ret
  } // end of method CollectLogs::CollectArtifacts_DoWork

  .method private hidebysig instance void 
          CollectArtifacts_RunWorkerCompleted(object sender,
                                              class [System]System.ComponentModel.RunWorkerCompletedEventArgs e) cil managed
  {
    // Code size       235 (0xeb)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0,
             string V_1)
    IL_0000:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
    IL_0005:  ldsfld     class [mscorlib]System.Threading.ManualResetEvent VPhantom.LogCollector.CollectLogs::sGuestWaitEvent
    IL_000a:  callvirt   instance bool [mscorlib]System.Threading.WaitHandle::WaitOne()
    IL_000f:  pop
    IL_0010:  ldarg.0
    IL_0011:  call       instance void VPhantom.LogCollector.CollectLogs::CopyBsxData()
    IL_0016:  ldarg.0
    IL_0017:  call       instance void VPhantom.LogCollector.CollectLogs::CopyHostLogs()
    IL_001c:  ldarg.0
    IL_001d:  call       instance void VPhantom.LogCollector.CollectLogs::CopyMimMetadata()
    IL_0022:  ldarg.0
    IL_0023:  call       instance void VPhantom.LogCollector.CollectLogs::CopyMacrodata()
    IL_0028:  ldsfld     class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.CollectLogs::sCountdown
    IL_002d:  callvirt   instance void ['VP-Common']VPhantom.Common.Countdown::Wait()
    IL_0032:  ldarg.0
    IL_0033:  call       instance void VPhantom.LogCollector.CollectLogs::CopyLogWriterFileToLogs()
    .try
    {
      IL_0038:  ldstr      "STRING_STATUS_ARCHIVING"
      IL_003d:  ldstr      ""
      IL_0042:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0047:  call       void VPhantom.LogCollector.CollectLogs::UpdateMessage(string)
      IL_004c:  ldarg.0
      IL_004d:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
      IL_0052:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_InstallDir()
      IL_0057:  call       void VPhantom.LogCollector.NativeMethods::CreateZipFile(string,
                                                                                     string)
      IL_005c:  leave.s    IL_0075

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_005e:  stloc.0
      IL_005f:  ldstr      "Exception in createzipfile. Ex: {0}"
      IL_0064:  ldc.i4.1
      IL_0065:  newarr     [mscorlib]System.Object
      IL_006a:  dup
      IL_006b:  ldc.i4.0
      IL_006c:  ldloc.0
      IL_006d:  stelem.ref
      IL_006e:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_0073:  leave.s    IL_0075

    }  // end handler
    IL_0075:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
    IL_007a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_007f:  callvirt   instance bool VPhantom.LogCollector.Opt::get_debug()
    IL_0084:  brtrue.s   IL_008e

    IL_0086:  ldarg.0
    IL_0087:  call       instance void VPhantom.LogCollector.CollectLogs::UploadZipFile()
    IL_008c:  br.s       IL_00c2

    IL_008e:  ldc.i4.0
    IL_008f:  call       string [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
    IL_0094:  ldstr      "VPhantom-Support.7z"
    IL_0099:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_009e:  stloc.1
    IL_009f:  ldloc.1
    IL_00a0:  call       bool [mscorlib]System.IO.File::Exists(string)
    IL_00a5:  brfalse.s  IL_00ad

    IL_00a7:  ldloc.1
    IL_00a8:  call       void [mscorlib]System.IO.File::Delete(string)
    IL_00ad:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_00b2:  ldstr      "VPhantom-Support.7z"
    IL_00b7:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_00bc:  ldloc.1
    IL_00bd:  call       void [mscorlib]System.IO.File::Move(string,
                                                             string)
    IL_00c2:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_00c7:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_00cc:  brfalse.s  IL_00d4

    IL_00ce:  call       void VPhantom.LogCollector.App::KillApplication()
    IL_00d3:  ret

    IL_00d4:  ldstr      "log_collection_completed"
    IL_00d9:  ldnull
    IL_00da:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                     string)
    IL_00df:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
    IL_00e4:  ldarg.0
    IL_00e5:  call       instance void VPhantom.LogCollector.CollectLogs::ShowFinish()
    IL_00ea:  ret
  } // end of method CollectLogs::CollectArtifacts_RunWorkerCompleted

  .method private hidebysig instance void 
          CollectGuestArtifactsAsync() cil managed
  {
    // Code size       30 (0x1e)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldftn      instance void VPhantom.LogCollector.CollectLogs::'<CollectGuestArtifactsAsync>b__54_0'()
    IL_0007:  newobj     instance void [mscorlib]System.Threading.ThreadStart::.ctor(object,
                                                                                     native int)
    IL_000c:  newobj     instance void [mscorlib]System.Threading.Thread::.ctor(class [mscorlib]System.Threading.ThreadStart)
    IL_0011:  dup
    IL_0012:  ldc.i4.1
    IL_0013:  callvirt   instance void [mscorlib]System.Threading.Thread::set_IsBackground(bool)
    IL_0018:  callvirt   instance void [mscorlib]System.Threading.Thread::Start()
    IL_001d:  ret
  } // end of method CollectLogs::CollectGuestArtifactsAsync

  .method public hidebysig static void  WaitForBootComplete() cil managed
  {
    // Code size       132 (0x84)
    .maxstack  6
    .locals init (int32 V_0,
             class [mscorlib]System.Exception V_1)
    IL_0000:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
    IL_0005:  brfalse.s  IL_0008

    IL_0007:  ret

    IL_0008:  ldc.i4     0x2710
    IL_000d:  stloc.0
    .try
    {
      IL_000e:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
      IL_0013:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
      IL_0018:  call       class ['VP-Common']VPhantom.Common.ConfInstanceReader ['VP-Common']VPhantom.Common.ConfReader::Guest(string)
      IL_001d:  callvirt   instance int32 ['VP-Common']VPhantom.Common.ConfInstanceReader::get_BootDuration()
      IL_0022:  stloc.0
      IL_0023:  leave.s    IL_0041

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0025:  stloc.1
      IL_0026:  ldstr      "Couldnt get boot duration. Ex: {0}"
      IL_002b:  ldc.i4.1
      IL_002c:  newarr     [mscorlib]System.Object
      IL_0031:  dup
      IL_0032:  ldc.i4.0
      IL_0033:  ldloc.1
      IL_0034:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0039:  stelem.ref
      IL_003a:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_003f:  leave.s    IL_0041

    }  // end handler
    IL_0041:  ldloc.0
    IL_0042:  ldc.i4.0
    IL_0043:  ble.s      IL_0083

    IL_0045:  ldloc.0
    IL_0046:  ldc.i4     0xbb8
    IL_004b:  add
    IL_004c:  stloc.0
    IL_004d:  ldloc.0
    IL_004e:  ldc.i4     0x2bf20
    IL_0053:  bgt.s      IL_0058

    IL_0055:  ldloc.0
    IL_0056:  br.s       IL_005d

    IL_0058:  ldc.i4     0x2bf20
    IL_005d:  stloc.0
    IL_005e:  ldstr      "Waiting for boot complete for {0}s"
    IL_0063:  ldc.i4.1
    IL_0064:  newarr     [mscorlib]System.Object
    IL_0069:  dup
    IL_006a:  ldc.i4.0
    IL_006b:  ldloc.0
    IL_006c:  ldc.i4     0x3e8
    IL_0071:  div
    IL_0072:  box        [mscorlib]System.Int32
    IL_0077:  stelem.ref
    IL_0078:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_007d:  ldloc.0
    IL_007e:  call       void [mscorlib]System.Threading.Thread::Sleep(int32)
    IL_0083:  ret
  } // end of method CollectLogs::WaitForBootComplete

  .method private hidebysig instance void 
          CollectGuestLogs(string vmName) cil managed
  {
    // Code size       1130 (0x46a)
    .maxstack  11
    .locals init (int32 V_0,
             string V_1,
             string V_2,
             string V_3,
             int32 V_4,
             string V_5,
             class [mscorlib]System.Exception V_6,
             string V_7,
             string V_8,
             int32 V_9,
             class [mscorlib]System.Exception V_10)
    IL_0000:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
    IL_0005:  ldc.i4.0
    IL_0006:  stloc.0
    .try
    {
      IL_0007:  ldarg.1
      IL_0008:  call       class ['VP-Common']VPhantom.Common.ConfInstanceReader ['VP-Common']VPhantom.Common.ConfReader::Guest(string)
      IL_000d:  callvirt   instance int32 ['VP-Common']VPhantom.Common.ConfInstanceReader::get_AdbPort()
      IL_0012:  stloc.0
      IL_0013:  leave.s    IL_0033

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0015:  stloc.s    V_6
      IL_0017:  ldstr      "Error in CollectGuestLogs while reading AdbPort. Ex: {0}"
      IL_001c:  ldc.i4.1
      IL_001d:  newarr     [mscorlib]System.Object
      IL_0022:  dup
      IL_0023:  ldc.i4.0
      IL_0024:  ldloc.s    V_6
      IL_0026:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_002b:  stelem.ref
      IL_002c:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0031:  leave.s    IL_0033

    }  // end handler
    IL_0033:  ldloc.0
    IL_0034:  brtrue.s   IL_0037

    IL_0036:  ret

    IL_0037:  call       void VPhantom.LogCollector.CollectLogs::WaitForBootComplete()
    IL_003c:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0041:  ldstr      "127.0.0.1:{0}"
    IL_0046:  ldc.i4.1
    IL_0047:  newarr     [mscorlib]System.Object
    IL_004c:  dup
    IL_004d:  ldc.i4.0
    IL_004e:  ldloc.0
    IL_004f:  box        [mscorlib]System.Int32
    IL_0054:  stelem.ref
    IL_0055:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_005a:  stloc.1
    IL_005b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0060:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
    IL_0065:  ldstr      "VP-Adb.exe"
    IL_006a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_006f:  stloc.2
    IL_0070:  ldstr      "Fetching Guest Information"
    IL_0075:  ldc.i4.0
    IL_0076:  newarr     [mscorlib]System.Object
    IL_007b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0080:  ldarg.0
    IL_0081:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0086:  ldarg.1
    IL_0087:  ldstr      "-DumpState.log"
    IL_008c:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0091:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0096:  stloc.3
    IL_0097:  ldloc.2
    IL_0098:  ldc.i4.2
    IL_0099:  newarr     [mscorlib]System.String
    IL_009e:  dup
    IL_009f:  ldc.i4.0
    IL_00a0:  ldstr      "connect"
    IL_00a5:  stelem.ref
    IL_00a6:  dup
    IL_00a7:  ldc.i4.1
    IL_00a8:  ldloc.1
    IL_00a9:  stelem.ref
    IL_00aa:  ldnull
    IL_00ab:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_00b0:  ldarg.1
    IL_00b1:  ldstr      "Tiramisu64"
    IL_00b6:  ldc.i4.5
    IL_00b7:  callvirt   instance bool [mscorlib]System.String::StartsWith(string,
                                                                           valuetype [mscorlib]System.StringComparison)
    IL_00bc:  brfalse.s  IL_00fe

    IL_00be:  ldarg.0
    IL_00bf:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_00c4:  ldarg.1
    IL_00c5:  ldstr      "-DumpState.log.zip"
    IL_00ca:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_00cf:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_00d4:  stloc.s    V_7
    IL_00d6:  ldloc.2
    IL_00d7:  ldc.i4.4
    IL_00d8:  newarr     [mscorlib]System.String
    IL_00dd:  dup
    IL_00de:  ldc.i4.0
    IL_00df:  ldstr      "-s"
    IL_00e4:  stelem.ref
    IL_00e5:  dup
    IL_00e6:  ldc.i4.1
    IL_00e7:  ldloc.1
    IL_00e8:  stelem.ref
    IL_00e9:  dup
    IL_00ea:  ldc.i4.2
    IL_00eb:  ldstr      "bugreport"
    IL_00f0:  stelem.ref
    IL_00f1:  dup
    IL_00f2:  ldc.i4.3
    IL_00f3:  ldloc.s    V_7
    IL_00f5:  stelem.ref
    IL_00f6:  ldnull
    IL_00f7:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_00fc:  br.s       IL_0127

    IL_00fe:  ldloc.2
    IL_00ff:  ldc.i4.4
    IL_0100:  newarr     [mscorlib]System.String
    IL_0105:  dup
    IL_0106:  ldc.i4.0
    IL_0107:  ldstr      "-s"
    IL_010c:  stelem.ref
    IL_010d:  dup
    IL_010e:  ldc.i4.1
    IL_010f:  ldloc.1
    IL_0110:  stelem.ref
    IL_0111:  dup
    IL_0112:  ldc.i4.2
    IL_0113:  ldstr      "shell"
    IL_0118:  stelem.ref
    IL_0119:  dup
    IL_011a:  ldc.i4.3
    IL_011b:  ldstr      "bugreport"
    IL_0120:  stelem.ref
    IL_0121:  ldloc.3
    IL_0122:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_0127:  ldloc.3
    IL_0128:  call       bool [mscorlib]System.IO.File::Exists(string)
    IL_012d:  brfalse    IL_01d2

    IL_0132:  ldloc.3
    IL_0133:  newobj     instance void [mscorlib]System.IO.FileInfo::.ctor(string)
    IL_0138:  callvirt   instance int64 [mscorlib]System.IO.FileInfo::get_Length()
    IL_013d:  ldc.i4     0x2800
    IL_0142:  conv.i8
    IL_0143:  bge        IL_01d2

    IL_0148:  ldstr      "Dumpstate file size less than 10KB, kill server and start server and collect dumpstate"
    IL_014d:  ldc.i4.0
    IL_014e:  newarr     [mscorlib]System.Object
    IL_0153:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0158:  ldloc.2
    IL_0159:  ldstr      "kill-server"
    IL_015e:  ldnull
    IL_015f:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                            string,
                                                                            string)
    IL_0164:  ldstr      "kill-server done"
    IL_0169:  ldc.i4.0
    IL_016a:  newarr     [mscorlib]System.Object
    IL_016f:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0174:  ldloc.2
    IL_0175:  ldstr      "start-server"
    IL_017a:  ldnull
    IL_017b:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                            string,
                                                                            string)
    IL_0180:  ldstr      "start-server done"
    IL_0185:  ldc.i4.0
    IL_0186:  newarr     [mscorlib]System.Object
    IL_018b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0190:  ldloc.2
    IL_0191:  ldc.i4.2
    IL_0192:  newarr     [mscorlib]System.String
    IL_0197:  dup
    IL_0198:  ldc.i4.0
    IL_0199:  ldstr      "connect"
    IL_019e:  stelem.ref
    IL_019f:  dup
    IL_01a0:  ldc.i4.1
    IL_01a1:  ldloc.1
    IL_01a2:  stelem.ref
    IL_01a3:  ldnull
    IL_01a4:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_01a9:  ldloc.2
    IL_01aa:  ldc.i4.4
    IL_01ab:  newarr     [mscorlib]System.String
    IL_01b0:  dup
    IL_01b1:  ldc.i4.0
    IL_01b2:  ldstr      "-s"
    IL_01b7:  stelem.ref
    IL_01b8:  dup
    IL_01b9:  ldc.i4.1
    IL_01ba:  ldloc.1
    IL_01bb:  stelem.ref
    IL_01bc:  dup
    IL_01bd:  ldc.i4.2
    IL_01be:  ldstr      "shell"
    IL_01c3:  stelem.ref
    IL_01c4:  dup
    IL_01c5:  ldc.i4.3
    IL_01c6:  ldstr      "dumpstate"
    IL_01cb:  stelem.ref
    IL_01cc:  ldloc.3
    IL_01cd:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_01d2:  ldarg.0
    IL_01d3:  call       instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
    IL_01d8:  brtrue     IL_032c

    IL_01dd:  ldloc.2
    IL_01de:  ldc.i4.7
    IL_01df:  newarr     [mscorlib]System.String
    IL_01e4:  dup
    IL_01e5:  ldc.i4.0
    IL_01e6:  ldstr      "-s"
    IL_01eb:  stelem.ref
    IL_01ec:  dup
    IL_01ed:  ldc.i4.1
    IL_01ee:  ldloc.1
    IL_01ef:  stelem.ref
    IL_01f0:  dup
    IL_01f1:  ldc.i4.2
    IL_01f2:  ldstr      "shell"
    IL_01f7:  stelem.ref
    IL_01f8:  dup
    IL_01f9:  ldc.i4.3
    IL_01fa:  ldstr      "wget"
    IL_01ff:  stelem.ref
    IL_0200:  dup
    IL_0201:  ldc.i4.4
    IL_0202:  ldstr      "-O"
    IL_0207:  stelem.ref
    IL_0208:  dup
    IL_0209:  ldc.i4.5
    IL_020a:  ldstr      "/dev/null"
    IL_020f:  stelem.ref
    IL_0210:  dup
    IL_0211:  ldc.i4.6
    IL_0212:  ldstr      "https://www.google.com"
    IL_0217:  stelem.ref
    IL_0218:  ldarg.0
    IL_0219:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_021e:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0223:  ldstr      "{0}_wget.txt"
    IL_0228:  ldc.i4.1
    IL_0229:  newarr     [mscorlib]System.Object
    IL_022e:  dup
    IL_022f:  ldc.i4.0
    IL_0230:  ldarg.1
    IL_0231:  stelem.ref
    IL_0232:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0237:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_023c:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_0241:  ldloc.2
    IL_0242:  ldc.i4.5
    IL_0243:  newarr     [mscorlib]System.String
    IL_0248:  dup
    IL_0249:  ldc.i4.0
    IL_024a:  ldstr      "-s"
    IL_024f:  stelem.ref
    IL_0250:  dup
    IL_0251:  ldc.i4.1
    IL_0252:  ldloc.1
    IL_0253:  stelem.ref
    IL_0254:  dup
    IL_0255:  ldc.i4.2
    IL_0256:  ldstr      "pull"
    IL_025b:  stelem.ref
    IL_025c:  dup
    IL_025d:  ldc.i4.3
    IL_025e:  ldstr      "/data/anr/traces.txt.bugreport"
    IL_0263:  stelem.ref
    IL_0264:  dup
    IL_0265:  ldc.i4.4
    IL_0266:  ldarg.0
    IL_0267:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_026c:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0271:  ldstr      "{0}_anr-traces.txt.bugreport"
    IL_0276:  ldc.i4.1
    IL_0277:  newarr     [mscorlib]System.Object
    IL_027c:  dup
    IL_027d:  ldc.i4.0
    IL_027e:  ldarg.1
    IL_027f:  stelem.ref
    IL_0280:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0285:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_028a:  stelem.ref
    IL_028b:  ldarg.0
    IL_028c:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0291:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0296:  ldstr      "{0}_anr-out.txt"
    IL_029b:  ldc.i4.1
    IL_029c:  newarr     [mscorlib]System.Object
    IL_02a1:  dup
    IL_02a2:  ldc.i4.0
    IL_02a3:  ldarg.1
    IL_02a4:  stelem.ref
    IL_02a5:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_02aa:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_02af:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_02b4:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_02b9:  ldstr      "Global\\vph_plr_{0}_{1}"
    IL_02be:  ldc.i4.2
    IL_02bf:  newarr     [mscorlib]System.Object
    IL_02c4:  dup
    IL_02c5:  ldc.i4.0
    IL_02c6:  ldarg.1
    IL_02c7:  stelem.ref
    IL_02c8:  dup
    IL_02c9:  ldc.i4.1
    IL_02ca:  ldstr      "vph"
    IL_02cf:  stelem.ref
    IL_02d0:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_02d5:  call       bool ['VP-Common']VPhantom.Common.ProcessUtils::IsAlreadyRunning(string)
    IL_02da:  brfalse.s  IL_032c

    IL_02dc:  ldloc.2
    IL_02dd:  ldc.i4.5
    IL_02de:  newarr     [mscorlib]System.String
    IL_02e3:  dup
    IL_02e4:  ldc.i4.0
    IL_02e5:  ldstr      "-s"
    IL_02ea:  stelem.ref
    IL_02eb:  dup
    IL_02ec:  ldc.i4.1
    IL_02ed:  ldloc.1
    IL_02ee:  stelem.ref
    IL_02ef:  dup
    IL_02f0:  ldc.i4.2
    IL_02f1:  ldstr      "pull"
    IL_02f6:  stelem.ref
    IL_02f7:  dup
    IL_02f8:  ldc.i4.3
    IL_02f9:  ldstr      "/data/anr/problemreport.png"
    IL_02fe:  stelem.ref
    IL_02ff:  dup
    IL_0300:  ldc.i4.4
    IL_0301:  ldarg.0
    IL_0302:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0307:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_030c:  ldstr      "{0}_screenshot.png"
    IL_0311:  ldc.i4.1
    IL_0312:  newarr     [mscorlib]System.Object
    IL_0317:  dup
    IL_0318:  ldc.i4.0
    IL_0319:  ldarg.1
    IL_031a:  stelem.ref
    IL_031b:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0320:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0325:  stelem.ref
    IL_0326:  ldnull
    IL_0327:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_032c:  ldc.i4.3
    IL_032d:  stloc.s    V_4
    IL_032f:  ldstr      "dummy.db"
    IL_0334:  stloc.s    V_5
    IL_0336:  br         IL_0402

    IL_033b:  ldstr      "/data/downloads/"
    IL_0340:  stloc.s    V_8
    IL_0342:  ldloc.s    V_4
    IL_0344:  ldc.i4.1
    IL_0345:  sub
    IL_0346:  switch     ( 
                          IL_03a3,
                          IL_037e,
                          IL_0359)
    IL_0357:  br.s       IL_03c6

    IL_0359:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_035e:  ldstr      "{0}.config_user.db"
    IL_0363:  ldc.i4.1
    IL_0364:  newarr     [mscorlib]System.Object
    IL_0369:  dup
    IL_036a:  ldc.i4.0
    IL_036b:  ldloc.s    V_8
    IL_036d:  stelem.ref
    IL_036e:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0373:  stloc.s    V_8
    IL_0375:  ldstr      ".config_user.db"
    IL_037a:  stloc.s    V_5
    IL_037c:  br.s       IL_03c6

    IL_037e:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0383:  ldstr      "{0}.config.db"
    IL_0388:  ldc.i4.1
    IL_0389:  newarr     [mscorlib]System.Object
    IL_038e:  dup
    IL_038f:  ldc.i4.0
    IL_0390:  ldloc.s    V_8
    IL_0392:  stelem.ref
    IL_0393:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0398:  stloc.s    V_8
    IL_039a:  ldstr      ".config.db"
    IL_039f:  stloc.s    V_5
    IL_03a1:  br.s       IL_03c6

    IL_03a3:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_03a8:  ldstr      "{0}config.db"
    IL_03ad:  ldc.i4.1
    IL_03ae:  newarr     [mscorlib]System.Object
    IL_03b3:  dup
    IL_03b4:  ldc.i4.0
    IL_03b5:  ldloc.s    V_8
    IL_03b7:  stelem.ref
    IL_03b8:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_03bd:  stloc.s    V_8
    IL_03bf:  ldstr      "config.db"
    IL_03c4:  stloc.s    V_5
    IL_03c6:  ldloc.2
    IL_03c7:  ldc.i4.5
    IL_03c8:  newarr     [mscorlib]System.String
    IL_03cd:  dup
    IL_03ce:  ldc.i4.0
    IL_03cf:  ldstr      "-s"
    IL_03d4:  stelem.ref
    IL_03d5:  dup
    IL_03d6:  ldc.i4.1
    IL_03d7:  ldloc.1
    IL_03d8:  stelem.ref
    IL_03d9:  dup
    IL_03da:  ldc.i4.2
    IL_03db:  ldstr      "pull"
    IL_03e0:  stelem.ref
    IL_03e1:  dup
    IL_03e2:  ldc.i4.3
    IL_03e3:  ldloc.s    V_8
    IL_03e5:  stelem.ref
    IL_03e6:  dup
    IL_03e7:  ldc.i4.4
    IL_03e8:  ldarg.0
    IL_03e9:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_03ee:  ldloc.s    V_5
    IL_03f0:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_03f5:  stelem.ref
    IL_03f6:  ldnull
    IL_03f7:  call       void VPhantom.LogCollector.NativeMethods::RunAdbCmd(string,
                                                                               string[],
                                                                               string)
    IL_03fc:  ldloc.s    V_4
    IL_03fe:  ldc.i4.1
    IL_03ff:  sub
    IL_0400:  stloc.s    V_4
    IL_0402:  ldloc.s    V_4
    IL_0404:  ldc.i4.0
    IL_0405:  bgt        IL_033b

    IL_040a:  nop
    .try
    {
      IL_040b:  ldstr      "Bridge shutdown"
      IL_0410:  ldc.i4.0
      IL_0411:  newarr     [mscorlib]System.Object
      IL_0416:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_041b:  ldarg.1
      IL_041c:  ldc.i4.1
      IL_041d:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::RequestPlrShutdown(string,
                                                                                               bool)
      IL_0422:  stloc.s    V_9
      IL_0424:  ldstr      "BridgePlrShutdown returned: {0}"
      IL_0429:  ldc.i4.1
      IL_042a:  newarr     [mscorlib]System.Object
      IL_042f:  dup
      IL_0430:  ldc.i4.0
      IL_0431:  ldloc.s    V_9
      IL_0433:  box        [mscorlib]System.Int32
      IL_0438:  stelem.ref
      IL_0439:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_043e:  leave.s    IL_0459

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0440:  stloc.s    V_10
      IL_0442:  ldstr      "Could not shutdown player. e: {0}"
      IL_0447:  ldc.i4.1
      IL_0448:  newarr     [mscorlib]System.Object
      IL_044d:  dup
      IL_044e:  ldc.i4.0
      IL_044f:  ldloc.s    V_10
      IL_0451:  stelem.ref
      IL_0452:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0457:  leave.s    IL_0459

    }  // end handler
    IL_0459:  ldstr      "Done CollectGuestArtifacts"
    IL_045e:  ldc.i4.0
    IL_045f:  newarr     [mscorlib]System.Object
    IL_0464:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0469:  ret
  } // end of method CollectLogs::CollectGuestLogs

  .method private hidebysig instance void 
          CollectHostArtifactsAsync() cil managed
  {
    // Code size       961 (0x3c1)
    .maxstack  8
    .locals init (string V_0,
             class [mscorlib]System.Exception V_1,
             string V_2,
             class [mscorlib]System.Exception V_3,
             string V_4,
             class [mscorlib]System.Exception V_5,
             string[] V_6,
             int32 V_7,
             string V_8,
             string V_9,
             string V_10,
             string V_11,
             int32 V_12,
             class [mscorlib]System.Exception V_13,
             class [mscorlib]System.Exception V_14)
    .try
    {
      .try
      {
        IL_0000:  ldstr      "Starting CollectHostArtifacts"
        IL_0005:  ldc.i4.0
        IL_0006:  newarr     [mscorlib]System.Object
        IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                          object[])
        IL_0010:  ldarg.0
        IL_0011:  call       instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
        IL_0016:  brtrue.s   IL_0023

        IL_0018:  ldarg.0
        IL_0019:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
        IL_001e:  call       void VPhantom.LogCollector.NativeMethods::CopyInstanceInfoFiles(string)
        IL_0023:  nop
        .try
        {
          IL_0024:  ldstr      "Exporting Reg HKLM"
          IL_0029:  ldc.i4.0
          IL_002a:  newarr     [mscorlib]System.Object
          IL_002f:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0034:  ldstr      "reg.exe"
          IL_0039:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
          IL_003e:  ldstr      "EXPORT HKLM\\{0} \"{1}\""
          IL_0043:  ldc.i4.2
          IL_0044:  newarr     [mscorlib]System.Object
          IL_0049:  dup
          IL_004a:  ldc.i4.0
          IL_004b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_0050:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_BaseKeyPath()
          IL_0055:  stelem.ref
          IL_0056:  dup
          IL_0057:  ldc.i4.1
          IL_0058:  ldarg.0
          IL_0059:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_005e:  ldstr      "RegHKLM.txt"
          IL_0063:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0068:  stelem.ref
          IL_0069:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                      string,
                                                                      object[])
          IL_006e:  ldnull
          IL_006f:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                                  string,
                                                                                  string)
          IL_0074:  leave.s    IL_0088

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0076:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_007b:  ldc.i4.0
          IL_007c:  newarr     [mscorlib]System.Object
          IL_0081:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0086:  leave.s    IL_0088

        }  // end handler
        IL_0088:  nop
        .try
        {
          IL_0089:  ldstr      "Dumping File listing"
          IL_008e:  ldc.i4.0
          IL_008f:  newarr     [mscorlib]System.Object
          IL_0094:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0099:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_009e:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
          IL_00a3:  ldstr      "InstallDirListing.txt"
          IL_00a8:  ldarg.0
          IL_00a9:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_00ae:  call       void VPhantom.LogCollector.NativeMethods::DumpDirectoryListing(string,
                                                                                                string,
                                                                                                string)
          IL_00b3:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_00b8:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserDefinedDir()
          IL_00bd:  ldstr      "DataDirListing.txt"
          IL_00c2:  ldarg.0
          IL_00c3:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_00c8:  call       void VPhantom.LogCollector.NativeMethods::DumpDirectoryListing(string,
                                                                                                string,
                                                                                                string)
          IL_00cd:  leave.s    IL_00e1

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_00cf:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_00d4:  ldc.i4.0
          IL_00d5:  newarr     [mscorlib]System.Object
          IL_00da:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_00df:  leave.s    IL_00e1

        }  // end handler
        IL_00e1:  nop
        .try
        {
          IL_00e2:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_00e7:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserDefinedDir()
          IL_00ec:  ldstr      "vphantom.conf"
          IL_00f1:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_00f6:  stloc.0
          IL_00f7:  ldloc.0
          IL_00f8:  call       bool [mscorlib]System.IO.File::Exists(string)
          IL_00fd:  brfalse.s  IL_012b

          IL_00ff:  ldloc.0
          IL_0100:  ldarg.0
          IL_0101:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0106:  ldstr      "vphantom.conf"
          IL_010b:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0110:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                   string)
          IL_0115:  ldstr      "Conf file file successfully copied from {0}"
          IL_011a:  ldc.i4.1
          IL_011b:  newarr     [mscorlib]System.Object
          IL_0120:  dup
          IL_0121:  ldc.i4.0
          IL_0122:  ldloc.0
          IL_0123:  stelem.ref
          IL_0124:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0129:  br.s       IL_013f

          IL_012b:  ldstr      "Conf file does not exist at {0}"
          IL_0130:  ldc.i4.1
          IL_0131:  newarr     [mscorlib]System.Object
          IL_0136:  dup
          IL_0137:  ldc.i4.0
          IL_0138:  ldloc.0
          IL_0139:  stelem.ref
          IL_013a:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_013f:  leave.s    IL_015d

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0141:  stloc.1
          IL_0142:  ldstr      "Failed to copy conf file. Ex: {0}"
          IL_0147:  ldc.i4.1
          IL_0148:  newarr     [mscorlib]System.Object
          IL_014d:  dup
          IL_014e:  ldc.i4.0
          IL_014f:  ldloc.1
          IL_0150:  callvirt   instance string [mscorlib]System.Exception::get_Message()
          IL_0155:  stelem.ref
          IL_0156:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_015b:  leave.s    IL_015d

        }  // end handler
        IL_015d:  nop
        .try
        {
          IL_015e:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_0163:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
          IL_0168:  ldstr      "AppImagePreference.json"
          IL_016d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0172:  stloc.2
          IL_0173:  ldloc.2
          IL_0174:  call       bool [mscorlib]System.IO.File::Exists(string)
          IL_0179:  brfalse.s  IL_01a7

          IL_017b:  ldloc.2
          IL_017c:  ldarg.0
          IL_017d:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0182:  ldstr      "AppImagePreference.json"
          IL_0187:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_018c:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                   string)
          IL_0191:  ldstr      "AppImagePreference file successfully copied from {0}"
          IL_0196:  ldc.i4.1
          IL_0197:  newarr     [mscorlib]System.Object
          IL_019c:  dup
          IL_019d:  ldc.i4.0
          IL_019e:  ldloc.2
          IL_019f:  stelem.ref
          IL_01a0:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_01a5:  br.s       IL_01bb

          IL_01a7:  ldstr      "AppImagePreference file does not exist at {0}"
          IL_01ac:  ldc.i4.1
          IL_01ad:  newarr     [mscorlib]System.Object
          IL_01b2:  dup
          IL_01b3:  ldc.i4.0
          IL_01b4:  ldloc.2
          IL_01b5:  stelem.ref
          IL_01b6:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_01bb:  leave.s    IL_01d9

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_01bd:  stloc.3
          IL_01be:  ldstr      "Failed to copy appImagePreference file. Ex: {0}"
          IL_01c3:  ldc.i4.1
          IL_01c4:  newarr     [mscorlib]System.Object
          IL_01c9:  dup
          IL_01ca:  ldc.i4.0
          IL_01cb:  ldloc.3
          IL_01cc:  callvirt   instance string [mscorlib]System.Exception::get_Message()
          IL_01d1:  stelem.ref
          IL_01d2:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_01d7:  leave.s    IL_01d9

        }  // end handler
        IL_01d9:  nop
        .try
        {
          IL_01da:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_01df:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserDefinedDir()
          IL_01e4:  ldstr      "Dumps"
          IL_01e9:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_01ee:  stloc.s    V_4
          IL_01f0:  ldloc.s    V_4
          IL_01f2:  call       bool [mscorlib]System.IO.Directory::Exists(string)
          IL_01f7:  brfalse.s  IL_0210

          IL_01f9:  ldloc.s    V_4
          IL_01fb:  ldarg.0
          IL_01fc:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0201:  ldstr      "Dumps"
          IL_0206:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_020b:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                         string)
          IL_0210:  leave.s    IL_022b

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0212:  stloc.s    V_5
          IL_0214:  ldstr      "Failed to copy VPhantom dumps. Ex: {0}"
          IL_0219:  ldc.i4.1
          IL_021a:  newarr     [mscorlib]System.Object
          IL_021f:  dup
          IL_0220:  ldc.i4.0
          IL_0221:  ldloc.s    V_5
          IL_0223:  stelem.ref
          IL_0224:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0229:  leave.s    IL_022b

        }  // end handler
        IL_022b:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_0230:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_0235:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
          IL_023a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
          IL_023f:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
          IL_0244:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0249:  call       string[] [mscorlib]System.IO.Directory::GetFiles(string)
          IL_024e:  stloc.s    V_6
          IL_0250:  ldc.i4.0
          IL_0251:  stloc.s    V_7
          IL_0253:  br.s       IL_0293

          IL_0255:  ldloc.s    V_6
          IL_0257:  ldloc.s    V_7
          IL_0259:  ldelem.ref
          IL_025a:  stloc.s    V_8
          IL_025c:  ldloc.s    V_8
          IL_025e:  ldstr      ".signature"
          IL_0263:  ldc.i4.4
          IL_0264:  callvirt   instance bool [mscorlib]System.String::EndsWith(string,
                                                                               valuetype [mscorlib]System.StringComparison)
          IL_0269:  brfalse.s  IL_028d

          IL_026b:  ldloc.s    V_8
          IL_026d:  call       string [mscorlib]System.IO.Path::GetFileName(string)
          IL_0272:  stloc.s    V_9
          IL_0274:  ldarg.0
          IL_0275:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_027a:  ldloc.s    V_9
          IL_027c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0281:  stloc.s    V_10
          IL_0283:  ldloc.s    V_8
          IL_0285:  ldloc.s    V_10
          IL_0287:  ldc.i4.1
          IL_0288:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                   string,
                                                                   bool)
          IL_028d:  ldloc.s    V_7
          IL_028f:  ldc.i4.1
          IL_0290:  add
          IL_0291:  stloc.s    V_7
          IL_0293:  ldloc.s    V_7
          IL_0295:  ldloc.s    V_6
          IL_0297:  ldlen
          IL_0298:  conv.i4
          IL_0299:  blt.s      IL_0255

          IL_029b:  leave.s    IL_02af

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_029d:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_02a2:  ldc.i4.0
          IL_02a3:  newarr     [mscorlib]System.Object
          IL_02a8:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_02ad:  leave.s    IL_02af

        }  // end handler
        IL_02af:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_02b4:  ldstr      "2"
          IL_02b9:  stloc.s    V_11
          IL_02bb:  ldc.i4.m1
          IL_02bc:  stloc.s    V_12
          .try
          {
            IL_02be:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
            IL_02c3:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
            IL_02c8:  call       class ['VP-Common']VPhantom.Common.ConfInstanceReader ['VP-Common']VPhantom.Common.ConfReader::Guest(string)
            IL_02cd:  callvirt   instance valuetype ['VP-Common']VPhantom.Common.GLRenderer ['VP-Common']VPhantom.Common.ConfInstanceReader::get_GraphicsRendererMode()
            IL_02d2:  stloc.s    V_12
            IL_02d4:  leave.s    IL_02f4

          }  // end .try
          catch [mscorlib]System.Exception 
          {
            IL_02d6:  stloc.s    V_13
            IL_02d8:  ldstr      "Error while reading GraphicsRendererMode. Ex: {0}"
            IL_02dd:  ldc.i4.1
            IL_02de:  newarr     [mscorlib]System.Object
            IL_02e3:  dup
            IL_02e4:  ldc.i4.0
            IL_02e5:  ldloc.s    V_13
            IL_02e7:  callvirt   instance string [mscorlib]System.Exception::get_Message()
            IL_02ec:  stelem.ref
            IL_02ed:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                               object[])
            IL_02f2:  leave.s    IL_02f4

          }  // end handler
          IL_02f4:  ldloc.s    V_12
          IL_02f6:  ldc.i4.3
          IL_02f7:  bne.un.s   IL_0302

          IL_02f9:  ldstr      "3"
          IL_02fe:  stloc.s    V_11
          IL_0300:  br.s       IL_030a

          IL_0302:  ldloc.s    V_12
          IL_0304:  ldc.i4.1
          IL_0305:  bne.un.s   IL_030a

          IL_0307:  ldnull
          IL_0308:  stloc.s    V_11
          IL_030a:  ldstr      "Dumping GLCheck output"
          IL_030f:  ldc.i4.0
          IL_0310:  newarr     [mscorlib]System.Object
          IL_0315:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_031a:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_031f:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
          IL_0324:  ldstr      "VP-GLCheck.exe"
          IL_0329:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_032e:  ldloc.s    V_11
          IL_0330:  ldarg.0
          IL_0331:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0336:  ldstr      "CurrentGLCheck.txt"
          IL_033b:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0340:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                                  string,
                                                                                  string)
          IL_0345:  leave.s    IL_0359

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0347:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_034c:  ldc.i4.0
          IL_034d:  newarr     [mscorlib]System.Object
          IL_0352:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0357:  leave.s    IL_0359

        }  // end handler
        IL_0359:  ldarg.0
        IL_035a:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
        IL_035f:  call       void VPhantom.LogCollector.NativeMethods::CollectUserCfgFilesIfPresent(string)
        IL_0364:  ldarg.0
        IL_0365:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
        IL_036a:  ldarg.0
        IL_036b:  call       instance string VPhantom.LogCollector.CollectLogs::get_Source()
        IL_0370:  call       void VPhantom.LogCollector.NativeMethods::CollectVPhantomGPArtifactsIfPresent(string,
                                                                                                               string)
        IL_0375:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        IL_037a:  ldstr      "Done CollectHostArtifacts"
        IL_037f:  ldc.i4.0
        IL_0380:  newarr     [mscorlib]System.Object
        IL_0385:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                          object[])
        IL_038a:  leave.s    IL_03c0

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_038c:  stloc.s    V_14
        IL_038e:  ldstr      "Unknown error while collecting host artifacts. Ex: {0}"
        IL_0393:  ldc.i4.1
        IL_0394:  newarr     [mscorlib]System.Object
        IL_0399:  dup
        IL_039a:  ldc.i4.0
        IL_039b:  ldloc.s    V_14
        IL_039d:  stelem.ref
        IL_039e:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                           object[])
        IL_03a3:  leave.s    IL_03c0

      }  // end handler
    }  // end .try
    finally
    {
      IL_03a5:  ldstr      "CollectHostArtifacts async completed"
      IL_03aa:  ldc.i4.0
      IL_03ab:  newarr     [mscorlib]System.Object
      IL_03b0:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_03b5:  ldsfld     class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.CollectLogs::sCountdown
      IL_03ba:  callvirt   instance void ['VP-Common']VPhantom.Common.Countdown::Signal()
      IL_03bf:  endfinally
    }  // end handler
    IL_03c0:  ret
  } // end of method CollectLogs::CollectHostArtifactsAsync

  .method private hidebysig instance void 
          DumpExtraInfoAsync() cil managed
  {
    // Code size       30 (0x1e)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldftn      instance void VPhantom.LogCollector.CollectLogs::'<DumpExtraInfoAsync>b__58_0'()
    IL_0007:  newobj     instance void [mscorlib]System.Threading.ThreadStart::.ctor(object,
                                                                                     native int)
    IL_000c:  newobj     instance void [mscorlib]System.Threading.Thread::.ctor(class [mscorlib]System.Threading.ThreadStart)
    IL_0011:  dup
    IL_0012:  ldc.i4.1
    IL_0013:  callvirt   instance void [mscorlib]System.Threading.Thread::set_IsBackground(bool)
    IL_0018:  callvirt   instance void [mscorlib]System.Threading.Thread::Start()
    IL_001d:  ret
  } // end of method CollectLogs::DumpExtraInfoAsync

  .method private hidebysig instance void 
          DeleteTempDir() cil managed
  {
    // Code size       28 (0x1c)
    .maxstack  8
    IL_0000:  ldstr      "Deleting temporary directory"
    IL_0005:  ldc.i4.0
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0010:  ldarg.0
    IL_0011:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0016:  call       void ['VP-Common']VPhantom.Common.Utils::DeleteDirectory(string)
    IL_001b:  ret
  } // end of method CollectLogs::DeleteTempDir

  .method private hidebysig instance void 
          CreateStagingDir() cil managed
  {
    // Code size       69 (0x45)
    .maxstack  5
    IL_0000:  ldarg.0
    IL_0001:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0006:  ldstr      "VPh_Logs_"
    IL_000b:  call       string [mscorlib]System.IO.Path::GetRandomFileName()
    IL_0010:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0015:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_001a:  stfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_001f:  ldarg.0
    IL_0020:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_0025:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
    IL_002a:  pop
    IL_002b:  ldstr      "Created staging dir at {0}"
    IL_0030:  ldc.i4.1
    IL_0031:  newarr     [mscorlib]System.Object
    IL_0036:  dup
    IL_0037:  ldc.i4.0
    IL_0038:  ldarg.0
    IL_0039:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
    IL_003e:  stelem.ref
    IL_003f:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0044:  ret
  } // end of method CollectLogs::CreateStagingDir

  .method private hidebysig instance void 
          EnableDebugPrivilege() cil managed
  {
    // Code size       44 (0x2c)
    .maxstack  2
    .locals init (class [mscorlib]System.Exception V_0)
    .try
    {
      IL_0000:  call       void [System]System.Diagnostics.Process::EnterDebugMode()
      IL_0005:  leave.s    IL_002b

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0007:  stloc.0
      IL_0008:  ldstr      "Could not enter debug mode"
      IL_000d:  ldc.i4.0
      IL_000e:  newarr     [mscorlib]System.Object
      IL_0013:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0018:  ldloc.0
      IL_0019:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_001e:  ldc.i4.0
      IL_001f:  newarr     [mscorlib]System.Object
      IL_0024:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0029:  leave.s    IL_002b

    }  // end handler
    IL_002b:  ret
  } // end of method CollectLogs::EnableDebugPrivilege

  .method private hidebysig instance void 
          UploadZipFile() cil managed
  {
    // Code size       736 (0x2e0)
    .maxstack  10
    .locals init (string V_0,
             string V_1,
             string V_2,
             string V_3,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_4,
             class [mscorlib]System.Exception V_5,
             class [mscorlib]System.Exception V_6,
             bool V_7,
             string V_8)
    IL_0000:  ldstr      "STRING_STATUS_SENDING"
    IL_0005:  ldstr      ""
    IL_000a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_000f:  call       void VPhantom.LogCollector.CollectLogs::UpdateMessage(string)
    IL_0014:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0019:  ldstr      "VPhantom-Support.7z"
    IL_001e:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0023:  stloc.0
    IL_0024:  ldsfld     string [mscorlib]System.String::Empty
    IL_0029:  stloc.1
    .try
    {
      IL_002a:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_002f:  brtrue.s   IL_0037

      IL_0031:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_VPhantomCloudUrl()
      IL_0036:  stloc.1
      IL_0037:  leave.s    IL_0057

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0039:  stloc.s    V_5
      IL_003b:  ldstr      "Error in UploadZipFile while reading ConfReader.VPhantomCloudUrl: {0}"
      IL_0040:  ldc.i4.1
      IL_0041:  newarr     [mscorlib]System.Object
      IL_0046:  dup
      IL_0047:  ldc.i4.0
      IL_0048:  ldloc.s    V_5
      IL_004a:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_004f:  stelem.ref
      IL_0050:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_0055:  leave.s    IL_0057

    }  // end handler
    IL_0057:  ldloc.1
    IL_0058:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_005d:  brfalse.s  IL_0065

    IL_005f:  ldstr      "https://cloud.vphantom.local"
    IL_0064:  stloc.1
    IL_0065:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_006a:  ldstr      "{0}/{1}"
    IL_006f:  ldc.i4.2
    IL_0070:  newarr     [mscorlib]System.Object
    IL_0075:  dup
    IL_0076:  ldc.i4.0
    IL_0077:  ldloc.1
    IL_0078:  stelem.ref
    IL_0079:  dup
    IL_007a:  ldc.i4.1
    IL_007b:  ldstr      "uploaddebuglogs"
    IL_0080:  stelem.ref
    IL_0081:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0086:  stloc.2
    IL_0087:  ldarg.0
    IL_0088:  call       instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
    IL_008d:  brfalse.s  IL_00b9

    IL_008f:  ldarg.0
    IL_0090:  call       instance bool VPhantom.LogCollector.CollectLogs::get_SilentCollector()
    IL_0095:  brfalse.s  IL_00b9

    IL_0097:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_009c:  ldstr      "{0}/{1}"
    IL_00a1:  ldc.i4.2
    IL_00a2:  newarr     [mscorlib]System.Object
    IL_00a7:  dup
    IL_00a8:  ldc.i4.0
    IL_00a9:  ldloc.1
    IL_00aa:  stelem.ref
    IL_00ab:  dup
    IL_00ac:  ldc.i4.1
    IL_00ad:  ldstr      "logs/bootfailurelog"
    IL_00b2:  stelem.ref
    IL_00b3:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_00b8:  stloc.2
    IL_00b9:  ldsfld     string [mscorlib]System.String::Empty
    IL_00be:  stloc.3
    .try
    {
      IL_00bf:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_00c4:  stloc.3
      IL_00c5:  leave.s    IL_00e5

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00c7:  stloc.s    V_6
      IL_00c9:  ldstr      "Error in UploadZipFile while reading ConfReader.Locale: {0}"
      IL_00ce:  ldc.i4.1
      IL_00cf:  newarr     [mscorlib]System.Object
      IL_00d4:  dup
      IL_00d5:  ldc.i4.0
      IL_00d6:  ldloc.s    V_6
      IL_00d8:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_00dd:  stelem.ref
      IL_00de:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_00e3:  leave.s    IL_00e5

    }  // end handler
    IL_00e5:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_00ea:  dup
    IL_00eb:  ldstr      "email"
    IL_00f0:  ldarg.0
    IL_00f1:  call       instance string VPhantom.LogCollector.CollectLogs::get_Email()
    IL_00f6:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00fb:  dup
    IL_00fc:  ldstr      "desc"
    IL_0101:  ldarg.0
    IL_0102:  call       instance string VPhantom.LogCollector.CollectLogs::get_Description()
    IL_0107:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_010c:  dup
    IL_010d:  ldstr      "culture"
    IL_0112:  ldloc.3
    IL_0113:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0118:  stloc.s    V_4
    IL_011a:  ldarg.0
    IL_011b:  call       instance string VPhantom.LogCollector.CollectLogs::get_Category()
    IL_0120:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0125:  brtrue.s   IL_0139

    IL_0127:  ldloc.s    V_4
    IL_0129:  ldstr      "category"
    IL_012e:  ldarg.0
    IL_012f:  call       instance string VPhantom.LogCollector.CollectLogs::get_Category()
    IL_0134:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0139:  ldarg.0
    IL_013a:  call       instance string VPhantom.LogCollector.CollectLogs::get_Subcategory()
    IL_013f:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0144:  brtrue.s   IL_0158

    IL_0146:  ldloc.s    V_4
    IL_0148:  ldstr      "subcategory"
    IL_014d:  ldarg.0
    IL_014e:  call       instance string VPhantom.LogCollector.CollectLogs::get_Subcategory()
    IL_0153:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0158:  ldarg.0
    IL_0159:  call       instance string VPhantom.LogCollector.CollectLogs::get_AppName()
    IL_015e:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0163:  brtrue.s   IL_0177

    IL_0165:  ldloc.s    V_4
    IL_0167:  ldstr      "app"
    IL_016c:  ldarg.0
    IL_016d:  call       instance string VPhantom.LogCollector.CollectLogs::get_AppName()
    IL_0172:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0177:  ldarg.0
    IL_0178:  call       instance string VPhantom.LogCollector.CollectLogs::get_AppPkgName()
    IL_017d:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0182:  brtrue.s   IL_0196

    IL_0184:  ldloc.s    V_4
    IL_0186:  ldstr      "app_package"
    IL_018b:  ldarg.0
    IL_018c:  call       instance string VPhantom.LogCollector.CollectLogs::get_AppPkgName()
    IL_0191:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0196:  ldarg.0
    IL_0197:  call       instance string VPhantom.LogCollector.CollectLogs::get_Source()
    IL_019c:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_01a1:  brtrue.s   IL_01b5

    IL_01a3:  ldloc.s    V_4
    IL_01a5:  ldstr      "source"
    IL_01aa:  ldarg.0
    IL_01ab:  call       instance string VPhantom.LogCollector.CollectLogs::get_Source()
    IL_01b0:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_01b5:  ldloc.s    V_4
    IL_01b7:  ldstr      "client_ver"
    IL_01bc:  ldstr      "1.0.0"
    IL_01c1:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_01c6:  ldarg.0
    IL_01c7:  call       instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
    IL_01cc:  brfalse.s  IL_020b

    IL_01ce:  ldloc.s    V_4
    IL_01d0:  ldstr      "error"
    IL_01d5:  ldstr      ""
    IL_01da:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_01df:  ldloc.s    V_4
    IL_01e1:  ldstr      "ecode"
    IL_01e6:  ldstr      ""
    IL_01eb:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_01f0:  ldloc.s    V_4
    IL_01f2:  ldstr      "firstboot"
    IL_01f7:  ldc.i4.0
    IL_01f8:  stloc.s    V_7
    IL_01fa:  ldloca.s   V_7
    IL_01fc:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_0201:  call       instance string [mscorlib]System.Boolean::ToString(class [mscorlib]System.IFormatProvider)
    IL_0206:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_020b:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0210:  ldloc.2
    IL_0211:  ldstr      "\?{0}"
    IL_0216:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_021b:  ldc.i4.1
    IL_021c:  newarr     [mscorlib]System.Object
    IL_0221:  dup
    IL_0222:  ldc.i4.0
    IL_0223:  ldstr      "&"
    IL_0228:  ldloc.s    V_4
    IL_022a:  ldsfld     class [System.Core]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> VPhantom.LogCollector.CollectLogs/'<>c'::'<>9__62_0'
    IL_022f:  dup
    IL_0230:  brtrue.s   IL_0249

    IL_0232:  pop
    IL_0233:  ldsfld     class VPhantom.LogCollector.CollectLogs/'<>c' VPhantom.LogCollector.CollectLogs/'<>c'::'<>9'
    IL_0238:  ldftn      instance string VPhantom.LogCollector.CollectLogs/'<>c'::'<UploadZipFile>b__62_0'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>)
    IL_023e:  newobj     instance void class [System.Core]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string>::.ctor(object,
                                                                                                                                                                    native int)
    IL_0243:  dup
    IL_0244:  stsfld     class [System.Core]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string> VPhantom.LogCollector.CollectLogs/'<>c'::'<>9__62_0'
    IL_0249:  call       class [mscorlib]System.Collections.Generic.IEnumerable`1<!!1> [System.Core]System.Linq.Enumerable::Select<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,string>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>,
                                                                                                                                                                                                                        class [System.Core]System.Func`2<!!0,!!1>)
    IL_024e:  call       !!0[] [System.Core]System.Linq.Enumerable::ToArray<string>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
    IL_0253:  call       string [mscorlib]System.String::Join(string,
                                                              string[])
    IL_0258:  stelem.ref
    IL_0259:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_025e:  stloc.2
    .try
    {
      IL_025f:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0264:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
      IL_0269:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_026e:  brfalse.s  IL_027a

      IL_0270:  ldstr      "Version string is empty"
      IL_0275:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_027a:  ldloc.2
      IL_027b:  ldloc.s    V_4
      IL_027d:  ldnull
      IL_027e:  ldloc.0
      IL_027f:  ldstr      "application/x-7z-compressed"
      IL_0284:  ldc.i4.0
      IL_0285:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
      IL_028a:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
      IL_028f:  ldnull
      IL_0290:  ldc.i4.5
      IL_0291:  ldc.i4     0x7d0
      IL_0296:  call       string ['VP-Common']VPhantom.Common.VPhHttpClient::HTTPGaeFileUploader(string,
                                                                                                    class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                                    class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                                    string,
                                                                                                    string,
                                                                                                    bool,
                                                                                                    string,
                                                                                                    string,
                                                                                                    int32,
                                                                                                    int32)
      IL_029b:  pop
      IL_029c:  ldarg.0
      IL_029d:  ldc.i4.1
      IL_029e:  stfld      bool VPhantom.LogCollector.CollectLogs::mUploadSuccessful
      IL_02a3:  ldloc.0
      IL_02a4:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_02a9:  leave.s    IL_02df

    }  // end .try
    catch [mscorlib]System.Object 
    {
      IL_02ab:  pop
      IL_02ac:  ldarg.0
      IL_02ad:  ldc.i4.0
      IL_02ae:  stfld      bool VPhantom.LogCollector.CollectLogs::mUploadSuccessful
      IL_02b3:  ldc.i4.0
      IL_02b4:  call       string [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
      IL_02b9:  ldstr      "VPhantom-Support.7z"
      IL_02be:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_02c3:  stloc.s    V_8
      IL_02c5:  ldloc.s    V_8
      IL_02c7:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_02cc:  brfalse.s  IL_02d5

      IL_02ce:  ldloc.s    V_8
      IL_02d0:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_02d5:  ldloc.0
      IL_02d6:  ldloc.s    V_8
      IL_02d8:  call       void [mscorlib]System.IO.File::Move(string,
                                                               string)
      IL_02dd:  leave.s    IL_02df

    }  // end handler
    IL_02df:  ret
  } // end of method CollectLogs::UploadZipFile

  .method private hidebysig instance void 
          ShowFinish() cil managed
  {
    // Code size       35 (0x23)
    .maxstack  8
    IL_0000:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_0005:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_000a:  ldarg.0
    IL_000b:  ldftn      instance void VPhantom.LogCollector.CollectLogs::'<ShowFinish>b__63_0'()
    IL_0011:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0016:  ldc.i4.0
    IL_0017:  newarr     [mscorlib]System.Object
    IL_001c:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0021:  pop
    IL_0022:  ret
  } // end of method CollectLogs::ShowFinish

  .method private hidebysig static void  UpdateMessage(string msg) cil managed
  {
    // Code size       67 (0x43)
    .maxstack  3
    .locals init (class VPhantom.LogCollector.CollectLogs/'<>c__DisplayClass64_0' V_0)
    IL_0000:  newobj     instance void VPhantom.LogCollector.CollectLogs/'<>c__DisplayClass64_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      string VPhantom.LogCollector.CollectLogs/'<>c__DisplayClass64_0'::msg
    IL_000d:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0012:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_0017:  brtrue.s   IL_0042

    IL_0019:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_001e:  brfalse.s  IL_0042

    IL_0020:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_0025:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_002a:  ldloc.0
    IL_002b:  ldftn      instance void VPhantom.LogCollector.CollectLogs/'<>c__DisplayClass64_0'::'<UpdateMessage>b__0'()
    IL_0031:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0036:  ldc.i4.0
    IL_0037:  newarr     [mscorlib]System.Object
    IL_003c:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0041:  pop
    IL_0042:  ret
  } // end of method CollectLogs::UpdateMessage

  .method private hidebysig static void  UpdateProgress() cil managed
  {
    // Code size       73 (0x49)
    .maxstack  3
    IL_0000:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0005:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
    IL_000a:  brtrue.s   IL_0048

    IL_000c:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_0011:  brfalse.s  IL_0048

    IL_0013:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_0018:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_001d:  ldsfld     class [System.Core]System.Action VPhantom.LogCollector.CollectLogs/'<>c'::'<>9__65_0'
    IL_0022:  dup
    IL_0023:  brtrue.s   IL_003c

    IL_0025:  pop
    IL_0026:  ldsfld     class VPhantom.LogCollector.CollectLogs/'<>c' VPhantom.LogCollector.CollectLogs/'<>c'::'<>9'
    IL_002b:  ldftn      instance void VPhantom.LogCollector.CollectLogs/'<>c'::'<UpdateProgress>b__65_0'()
    IL_0031:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0036:  dup
    IL_0037:  stsfld     class [System.Core]System.Action VPhantom.LogCollector.CollectLogs/'<>c'::'<>9__65_0'
    IL_003c:  ldc.i4.0
    IL_003d:  newarr     [mscorlib]System.Object
    IL_0042:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0047:  pop
    IL_0048:  ret
  } // end of method CollectLogs::UpdateProgress

  .method family hidebysig newslot virtual 
          instance void  Dispose(bool disposing) cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  pop
    IL_0002:  ldarg.0
    IL_0003:  ldfld      bool VPhantom.LogCollector.CollectLogs::disposedValue
    IL_0008:  brtrue.s   IL_0016

    IL_000a:  call       void VPhantom.LogCollector.LogWriter::Close()
    IL_000f:  ldarg.0
    IL_0010:  ldc.i4.1
    IL_0011:  stfld      bool VPhantom.LogCollector.CollectLogs::disposedValue
    IL_0016:  ret
  } // end of method CollectLogs::Dispose

  .method family hidebysig virtual instance void 
          Finalize() cil managed
  {
    .override [mscorlib]System.Object::Finalize
    // Code size       17 (0x11)
    .maxstack  2
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldc.i4.0
      IL_0002:  callvirt   instance void VPhantom.LogCollector.CollectLogs::Dispose(bool)
      IL_0007:  leave.s    IL_0010

    }  // end .try
    finally
    {
      IL_0009:  ldarg.0
      IL_000a:  call       instance void [mscorlib]System.Object::Finalize()
      IL_000f:  endfinally
    }  // end handler
    IL_0010:  ret
  } // end of method CollectLogs::Finalize

  .method public hidebysig newslot virtual final 
          instance void  Dispose() cil managed
  {
    // Code size       14 (0xe)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.1
    IL_0002:  callvirt   instance void VPhantom.LogCollector.CollectLogs::Dispose(bool)
    IL_0007:  ldarg.0
    IL_0008:  call       void [mscorlib]System.GC::SuppressFinalize(object)
    IL_000d:  ret
  } // end of method CollectLogs::Dispose

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  8
    IL_0000:  ldnull
    IL_0001:  stsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_0006:  ldc.i4.0
    IL_0007:  newobj     instance void [mscorlib]System.Threading.ManualResetEvent::.ctor(bool)
    IL_000c:  stsfld     class [mscorlib]System.Threading.ManualResetEvent VPhantom.LogCollector.CollectLogs::sGuestWaitEvent
    IL_0011:  ldc.i4.2
    IL_0012:  newobj     instance void ['VP-Common']VPhantom.Common.Countdown::.ctor(int32)
    IL_0017:  stsfld     class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.CollectLogs::sCountdown
    IL_001c:  ret
  } // end of method CollectLogs::.cctor

  .method private hidebysig instance void 
          '<StartLogCollectionAsync>b__46_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       89 (0x59)
    .maxstack  4
    IL_0000:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
    IL_0005:  newobj     instance void [System]System.ComponentModel.BackgroundWorker::.ctor()
    IL_000a:  dup
    IL_000b:  ldc.i4.1
    IL_000c:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::set_WorkerSupportsCancellation(bool)
    IL_0011:  dup
    IL_0012:  ldarg.0
    IL_0013:  ldftn      instance void VPhantom.LogCollector.CollectLogs::CollectArtifacts_DoWork(object,
                                                                                                    class [System]System.ComponentModel.DoWorkEventArgs)
    IL_0019:  newobj     instance void [System]System.ComponentModel.DoWorkEventHandler::.ctor(object,
                                                                                               native int)
    IL_001e:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_DoWork(class [System]System.ComponentModel.DoWorkEventHandler)
    IL_0023:  dup
    IL_0024:  ldarg.0
    IL_0025:  ldftn      instance void VPhantom.LogCollector.CollectLogs::CollectArtifacts_RunWorkerCompleted(object,
                                                                                                                class [System]System.ComponentModel.RunWorkerCompletedEventArgs)
    IL_002b:  newobj     instance void [System]System.ComponentModel.RunWorkerCompletedEventHandler::.ctor(object,
                                                                                                           native int)
    IL_0030:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted(class [System]System.ComponentModel.RunWorkerCompletedEventHandler)
    IL_0035:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::RunWorkerAsync()
    IL_003a:  ldstr      "UiMode"
    IL_003f:  ldstr      "AllOemsUnchecked"
    IL_0044:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                     string)
    IL_0049:  ldstr      "UiMode"
    IL_004e:  ldstr      "StartAllOemsUnchecked"
    IL_0053:  call       void VPhantom.LogCollector.App::SendLogCollectorStatAsync(string,
                                                                                     string)
    IL_0058:  ret
  } // end of method CollectLogs::'<StartLogCollectionAsync>b__46_0'

  .method private hidebysig instance void 
          '<CollectGuestArtifactsAsync>b__54_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       145 (0x91)
    .maxstack  5
    IL_0000:  ldstr      "Starting CollectGuestArtifacts"
    IL_0005:  ldc.i4.0
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0010:  ldstr      "Attempting to start vm: {0}"
    IL_0015:  ldc.i4.1
    IL_0016:  newarr     [mscorlib]System.Object
    IL_001b:  dup
    IL_001c:  ldc.i4.0
    IL_001d:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0022:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_0027:  stelem.ref
    IL_0028:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_002d:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0032:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_0037:  ldstr      "vph"
    IL_003c:  call       class [System]System.Diagnostics.Process ['VP-Common']VPhantom.Common.Utils::StartHiddenPlayer(string,
                                                                                                                          string)
    IL_0041:  brfalse.s  IL_0065

    IL_0043:  ldstr      "Vm started, starting to collect logs"
    IL_0048:  ldc.i4.0
    IL_0049:  newarr     [mscorlib]System.Object
    IL_004e:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0053:  ldarg.0
    IL_0054:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0059:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
    IL_005e:  call       instance void VPhantom.LogCollector.CollectLogs::CollectGuestLogs(string)
    IL_0063:  br.s       IL_0075

    IL_0065:  ldstr      "Could not start instance"
    IL_006a:  ldc.i4.0
    IL_006b:  newarr     [mscorlib]System.Object
    IL_0070:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                       object[])
    IL_0075:  ldstr      "Guest event set"
    IL_007a:  ldc.i4.0
    IL_007b:  newarr     [mscorlib]System.Object
    IL_0080:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0085:  ldsfld     class [mscorlib]System.Threading.ManualResetEvent VPhantom.LogCollector.CollectLogs::sGuestWaitEvent
    IL_008a:  callvirt   instance bool [mscorlib]System.Threading.EventWaitHandle::Set()
    IL_008f:  pop
    IL_0090:  ret
  } // end of method CollectLogs::'<CollectGuestArtifactsAsync>b__54_0'

  .method private hidebysig instance void 
          '<DumpExtraInfoAsync>b__58_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       1698 (0x6a2)
    .maxstack  8
    .locals init (string V_0,
             class [mscorlib]System.Exception V_1,
             string V_2,
             class [mscorlib]System.IO.StreamWriter V_3,
             string V_4,
             class [mscorlib]System.Exception V_5,
             class [mscorlib]System.Exception V_6,
             class [mscorlib]System.IO.StreamWriter V_7,
             class [mscorlib]System.IO.DriveInfo[] V_8,
             int32 V_9,
             class [mscorlib]System.IO.DriveInfo V_10,
             int32 V_11,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<string> V_12,
             string V_13,
             string V_14,
             class [mscorlib]System.Exception V_15)
    .try
    {
      .try
      {
        .try
        {
          IL_0000:  ldc.i4.s   28
          IL_0002:  call       string [mscorlib]System.Environment::GetFolderPath(valuetype [mscorlib]System.Environment/SpecialFolder)
          IL_0007:  ldstr      "VPhantom"
          IL_000c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0011:  stloc.0
          IL_0012:  ldloc.0
          IL_0013:  call       bool [mscorlib]System.IO.Directory::Exists(string)
          IL_0018:  brfalse.s  IL_0030

          IL_001a:  ldloc.0
          IL_001b:  ldarg.0
          IL_001c:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0021:  ldstr      "Installer Logs"
          IL_0026:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_002b:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                         string)
          IL_0030:  leave.s    IL_0049

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0032:  stloc.1
          IL_0033:  ldstr      "Failed to copy installer logs. Ex: {0}"
          IL_0038:  ldc.i4.1
          IL_0039:  newarr     [mscorlib]System.Object
          IL_003e:  dup
          IL_003f:  ldc.i4.0
          IL_0040:  ldloc.1
          IL_0041:  stelem.ref
          IL_0042:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0047:  leave.s    IL_0049

        }  // end handler
        IL_0049:  ldarg.0
        IL_004a:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
        IL_004f:  ldstr      "SourceVm-"
        IL_0054:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
        IL_0059:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
        IL_005e:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0063:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0068:  call       class [mscorlib]System.IO.FileStream [mscorlib]System.IO.File::Create(string)
        IL_006d:  callvirt   instance void [mscorlib]System.IO.Stream::Dispose()
        IL_0072:  ldarg.0
        IL_0073:  call       instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
        IL_0078:  brtrue.s   IL_00e7

        IL_007a:  ldstr      "Dumping Product Configuration"
        IL_007f:  ldc.i4.0
        IL_0080:  newarr     [mscorlib]System.Object
        IL_0085:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                          object[])
        .try
        {
          IL_008a:  ldstr      "Application"
          IL_008f:  ldarg.0
          IL_0090:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0095:  ldstr      "ApplicationEvents.txt"
          IL_009a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_009f:  call       void VPhantom.LogCollector.NativeMethods::DumpEventLogs(string,
                                                                                         string)
          IL_00a4:  leave.s    IL_00b8

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_00a6:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_00ab:  ldc.i4.0
          IL_00ac:  newarr     [mscorlib]System.Object
          IL_00b1:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_00b6:  leave.s    IL_00b8

        }  // end handler
        IL_00b8:  nop
        .try
        {
          IL_00b9:  ldstr      "System"
          IL_00be:  ldarg.0
          IL_00bf:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_00c4:  ldstr      "SystemEvents.txt"
          IL_00c9:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_00ce:  call       void VPhantom.LogCollector.NativeMethods::DumpEventLogs(string,
                                                                                         string)
          IL_00d3:  leave.s    IL_00e7

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_00d5:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_00da:  ldc.i4.0
          IL_00db:  newarr     [mscorlib]System.Object
          IL_00e0:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_00e5:  leave.s    IL_00e7

        }  // end handler
        IL_00e7:  nop
        .try
        {
          IL_00e8:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
          IL_00ed:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
          IL_00f2:  ldstr      "VP-Hvutl.exe"
          IL_00f7:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_00fc:  ldstr      "--cmd checkHypervEnabled"
          IL_0101:  stloc.2
          IL_0102:  ldloc.2
          IL_0103:  ldc.i4.1
          IL_0104:  ldc.i4.0
          IL_0105:  ldc.i4.0
          IL_0106:  call       class ['VP-Common']VPhantom.Common.CmdRes ['VP-Common']VPhantom.Common.RunCommand::RunCmd(string,
                                                                                                                             string,
                                                                                                                             bool,
                                                                                                                             bool,
                                                                                                                             int32)
          IL_010b:  callvirt   instance int32 ['VP-Common']VPhantom.Common.CmdRes::get_ExitCode()
          IL_0110:  brtrue.s   IL_0137

          IL_0112:  ldarg.0
          IL_0113:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0118:  ldstr      "HyperVEvents.txt"
          IL_011d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0122:  ldarg.0
          IL_0123:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0128:  ldstr      "hyperv-log.txt"
          IL_012d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0132:  call       void VPhantom.LogCollector.NativeMethods::DumpHyperVLogs(string,
                                                                                          string)
          IL_0137:  leave.s    IL_0145

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0139:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_013e:  call       void [mscorlib]System.Console::WriteLine(string)
          IL_0143:  leave.s    IL_0145

        }  // end handler
        IL_0145:  nop
        .try
        {
          IL_0146:  ldstr      "Windows Update Version Information"
          IL_014b:  ldc.i4.0
          IL_014c:  newarr     [mscorlib]System.Object
          IL_0151:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0156:  ldarg.0
          IL_0157:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_015c:  ldstr      "SystemVersion.txt"
          IL_0161:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0166:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
          IL_016b:  stloc.3
          .try
          {
            IL_016c:  ldstr      "SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion"
            IL_0171:  ldstr      "ReleaseId"
            IL_0176:  ldstr      ""
            IL_017b:  ldc.i4.0
            IL_017c:  call       object ['VP-Common']VPhantom.Common.RegistryUtils::GetRegistryValue(string,
                                                                                                       string,
                                                                                                       object,
                                                                                                       valuetype ['VP-Common']VPhantom.Common.RegistryKeyKind)
            IL_0181:  callvirt   instance string [mscorlib]System.Object::ToString()
            IL_0186:  stloc.s    V_4
            IL_0188:  ldloc.3
            IL_0189:  ldstr      "Windows Update Version: {0}"
            IL_018e:  ldloc.s    V_4
            IL_0190:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_0195:  leave.s    IL_01a1

          }  // end .try
          finally
          {
            IL_0197:  ldloc.3
            IL_0198:  brfalse.s  IL_01a0

            IL_019a:  ldloc.3
            IL_019b:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
            IL_01a0:  endfinally
          }  // end handler
          IL_01a1:  leave.s    IL_01b5

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_01a3:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_01a8:  ldc.i4.0
          IL_01a9:  newarr     [mscorlib]System.Object
          IL_01ae:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_01b3:  leave.s    IL_01b5

        }  // end handler
        IL_01b5:  nop
        .try
        {
          IL_01b6:  ldstr      "Dumping System Information"
          IL_01bb:  ldc.i4.0
          IL_01bc:  newarr     [mscorlib]System.Object
          IL_01c1:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_01c6:  ldstr      "SystemInfo"
          IL_01cb:  ldnull
          IL_01cc:  ldarg.0
          IL_01cd:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_01d2:  ldstr      "SystemInfo.txt"
          IL_01d7:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_01dc:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                                  string,
                                                                                  string)
          IL_01e1:  leave.s    IL_01f5

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_01e3:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_01e8:  ldc.i4.0
          IL_01e9:  newarr     [mscorlib]System.Object
          IL_01ee:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_01f3:  leave.s    IL_01f5

        }  // end handler
        IL_01f5:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_01fa:  ldstr      "Dumping Process Information"
          IL_01ff:  ldc.i4.0
          IL_0200:  newarr     [mscorlib]System.Object
          IL_0205:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_020a:  ldarg.0
          IL_020b:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0210:  ldstr      "TaskList.txt"
          IL_0215:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_021a:  call       void VPhantom.LogCollector.NativeMethods::DumpProcessList(string)
          IL_021f:  leave.s    IL_0241

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0221:  stloc.s    V_5
          IL_0223:  ldstr      "Error dumping process list"
          IL_0228:  ldloc.s    V_5
          IL_022a:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_022f:  call       string [mscorlib]System.String::Concat(string,
                                                                      string)
          IL_0234:  ldc.i4.0
          IL_0235:  newarr     [mscorlib]System.Object
          IL_023a:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_023f:  leave.s    IL_0241

        }  // end handler
        IL_0241:  nop
        .try
        {
          IL_0242:  ldstr      "Dumping Startup Programs"
          IL_0247:  ldc.i4.0
          IL_0248:  newarr     [mscorlib]System.Object
          IL_024d:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0252:  ldarg.0
          IL_0253:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0258:  ldstr      "Startup.txt"
          IL_025d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0262:  call       void VPhantom.LogCollector.NativeMethods::DumpStartupPrograms(string)
          IL_0267:  leave.s    IL_027b

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0269:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_026e:  ldc.i4.0
          IL_026f:  newarr     [mscorlib]System.Object
          IL_0274:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0279:  leave.s    IL_027b

        }  // end handler
        IL_027b:  nop
        .try
        {
          IL_027c:  ldstr      "Dumping Installed Programs"
          IL_0281:  ldc.i4.0
          IL_0282:  newarr     [mscorlib]System.Object
          IL_0287:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_028c:  ldarg.0
          IL_028d:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0292:  ldstr      "InstalledPrograms.txt"
          IL_0297:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_029c:  call       void VPhantom.LogCollector.NativeMethods::DumpInstalledPrograms(string)
          IL_02a1:  leave.s    IL_02b5

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_02a3:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_02a8:  ldc.i4.0
          IL_02a9:  newarr     [mscorlib]System.Object
          IL_02ae:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_02b3:  leave.s    IL_02b5

        }  // end handler
        IL_02b5:  nop
        .try
        {
          IL_02b6:  ldstr      "Getting reg info of {0}"
          IL_02bb:  ldc.i4.1
          IL_02bc:  newarr     [mscorlib]System.Object
          IL_02c1:  dup
          IL_02c2:  ldc.i4.0
          IL_02c3:  ldsfld     string ['VP-Common']VPhantom.Common.Strings::VPhantomDriverName
          IL_02c8:  stelem.ref
          IL_02c9:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_02ce:  ldstr      "reg.exe"
          IL_02d3:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
          IL_02d8:  ldstr      "EXPORT HKLM\\System\\CurrentControlSet\\services\\{0} \"{1}\""
          IL_02dd:  ldc.i4.2
          IL_02de:  newarr     [mscorlib]System.Object
          IL_02e3:  dup
          IL_02e4:  ldc.i4.0
          IL_02e5:  ldsfld     string ['VP-Common']VPhantom.Common.Strings::VPhantomDriverName
          IL_02ea:  stelem.ref
          IL_02eb:  dup
          IL_02ec:  ldc.i4.1
          IL_02ed:  ldarg.0
          IL_02ee:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_02f3:  ldstr      "RegVphnDrv.txt"
          IL_02f8:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_02fd:  stelem.ref
          IL_02fe:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                      string,
                                                                      object[])
          IL_0303:  ldnull
          IL_0304:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                                  string,
                                                                                  string)
          IL_0309:  leave.s    IL_031d

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_030b:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0310:  ldc.i4.0
          IL_0311:  newarr     [mscorlib]System.Object
          IL_0316:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_031b:  leave.s    IL_031d

        }  // end handler
        IL_031d:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_0322:  ldstr      "trying to get host nslookup"
          IL_0327:  ldc.i4.0
          IL_0328:  newarr     [mscorlib]System.Object
          IL_032d:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0332:  ldstr      "nslookup"
          IL_0337:  ldstr      "www.google.com"
          IL_033c:  ldarg.0
          IL_033d:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0342:  ldstr      "Host-nslookup.txt"
          IL_0347:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_034c:  call       void VPhantom.LogCollector.NativeMethods::RunCmdInternal(string,
                                                                                          string,
                                                                                          string)
          IL_0351:  leave.s    IL_0379

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0353:  stloc.s    V_6
          IL_0355:  ldstr      "Failed to get host nslookup"
          IL_035a:  ldc.i4.0
          IL_035b:  newarr     [mscorlib]System.Object
          IL_0360:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0365:  ldloc.s    V_6
          IL_0367:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_036c:  ldc.i4.0
          IL_036d:  newarr     [mscorlib]System.Object
          IL_0372:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_0377:  leave.s    IL_0379

        }  // end handler
        IL_0379:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_037e:  ldstr      "trying to get host netstat"
          IL_0383:  ldc.i4.0
          IL_0384:  newarr     [mscorlib]System.Object
          IL_0389:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_038e:  ldstr      "netstat"
          IL_0393:  ldstr      "-aon"
          IL_0398:  ldarg.0
          IL_0399:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_039e:  ldstr      "Host-netstat.txt"
          IL_03a3:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_03a8:  call       void VPhantom.LogCollector.NativeMethods::RunCmdInternal(string,
                                                                                          string,
                                                                                          string)
          IL_03ad:  leave.s    IL_03c1

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_03af:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_03b4:  ldc.i4.0
          IL_03b5:  newarr     [mscorlib]System.Object
          IL_03ba:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_03bf:  leave.s    IL_03c1

        }  // end handler
        IL_03c1:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_03c6:  ldstr      "trying to get host net statistics workstation"
          IL_03cb:  ldc.i4.0
          IL_03cc:  newarr     [mscorlib]System.Object
          IL_03d1:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_03d6:  ldstr      "net"
          IL_03db:  ldstr      "statistics workstation"
          IL_03e0:  ldarg.0
          IL_03e1:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_03e6:  ldstr      "Host-netstatistics.txt"
          IL_03eb:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_03f0:  call       void VPhantom.LogCollector.NativeMethods::RunCmdInternal(string,
                                                                                          string,
                                                                                          string)
          IL_03f5:  leave.s    IL_0409

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_03f7:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_03fc:  ldc.i4.0
          IL_03fd:  newarr     [mscorlib]System.Object
          IL_0402:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0407:  leave.s    IL_0409

        }  // end handler
        IL_0409:  call       void VPhantom.LogCollector.CollectLogs::UpdateProgress()
        .try
        {
          IL_040e:  ldstr      "trying to get host ipconfig"
          IL_0413:  ldc.i4.0
          IL_0414:  newarr     [mscorlib]System.Object
          IL_0419:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_041e:  ldstr      "ipconfig"
          IL_0423:  ldstr      "/all"
          IL_0428:  ldarg.0
          IL_0429:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_042e:  ldstr      "Host-ipconfig.txt"
          IL_0433:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0438:  call       void VPhantom.LogCollector.NativeMethods::RunCmdInternal(string,
                                                                                          string,
                                                                                          string)
          IL_043d:  leave.s    IL_0451

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_043f:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0444:  ldc.i4.0
          IL_0445:  newarr     [mscorlib]System.Object
          IL_044a:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_044f:  leave.s    IL_0451

        }  // end handler
        IL_0451:  nop
        .try
        {
          IL_0452:  ldarg.0
          IL_0453:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_0458:  ldstr      "FreeDiskSpace.txt"
          IL_045d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0462:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
          IL_0467:  stloc.s    V_7
          .try
          {
            IL_0469:  call       class [mscorlib]System.IO.DriveInfo[] [mscorlib]System.IO.DriveInfo::GetDrives()
            IL_046e:  stloc.s    V_8
            IL_0470:  ldc.i4.0
            IL_0471:  stloc.s    V_9
            IL_0473:  br         IL_0535

            IL_0478:  ldloc.s    V_8
            IL_047a:  ldloc.s    V_9
            IL_047c:  ldelem.ref
            IL_047d:  stloc.s    V_10
            IL_047f:  ldloc.s    V_7
            IL_0481:  ldstr      "Drive {0}"
            IL_0486:  ldloc.s    V_10
            IL_0488:  callvirt   instance string [mscorlib]System.IO.DriveInfo::get_Name()
            IL_048d:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_0492:  ldloc.s    V_7
            IL_0494:  ldstr      "  Drive type: {0}"
            IL_0499:  ldloc.s    V_10
            IL_049b:  callvirt   instance valuetype [mscorlib]System.IO.DriveType [mscorlib]System.IO.DriveInfo::get_DriveType()
            IL_04a0:  box        [mscorlib]System.IO.DriveType
            IL_04a5:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_04aa:  ldloc.s    V_10
            IL_04ac:  callvirt   instance bool [mscorlib]System.IO.DriveInfo::get_IsReady()
            IL_04b1:  brfalse.s  IL_0523

            IL_04b3:  ldloc.s    V_7
            IL_04b5:  ldstr      "  Volume label: {0}"
            IL_04ba:  ldloc.s    V_10
            IL_04bc:  callvirt   instance string [mscorlib]System.IO.DriveInfo::get_VolumeLabel()
            IL_04c1:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_04c6:  ldloc.s    V_7
            IL_04c8:  ldstr      "  File system: {0}"
            IL_04cd:  ldloc.s    V_10
            IL_04cf:  callvirt   instance string [mscorlib]System.IO.DriveInfo::get_DriveFormat()
            IL_04d4:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_04d9:  ldloc.s    V_7
            IL_04db:  ldstr      "  Available space to current user:{0, 15} bytes"
            IL_04e0:  ldloc.s    V_10
            IL_04e2:  callvirt   instance int64 [mscorlib]System.IO.DriveInfo::get_AvailableFreeSpace()
            IL_04e7:  box        [mscorlib]System.Int64
            IL_04ec:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_04f1:  ldloc.s    V_7
            IL_04f3:  ldstr      "  Total available space:          {0, 15} bytes"
            IL_04f8:  ldloc.s    V_10
            IL_04fa:  callvirt   instance int64 [mscorlib]System.IO.DriveInfo::get_TotalFreeSpace()
            IL_04ff:  box        [mscorlib]System.Int64
            IL_0504:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_0509:  ldloc.s    V_7
            IL_050b:  ldstr      "  Total size of drive:            {0, 15} bytes "
            IL_0510:  ldloc.s    V_10
            IL_0512:  callvirt   instance int64 [mscorlib]System.IO.DriveInfo::get_TotalSize()
            IL_0517:  box        [mscorlib]System.Int64
            IL_051c:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                         object)
            IL_0521:  br.s       IL_052f

            IL_0523:  ldloc.s    V_7
            IL_0525:  ldstr      "  Drive not ready!!! "
            IL_052a:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
            IL_052f:  ldloc.s    V_9
            IL_0531:  ldc.i4.1
            IL_0532:  add
            IL_0533:  stloc.s    V_9
            IL_0535:  ldloc.s    V_9
            IL_0537:  ldloc.s    V_8
            IL_0539:  ldlen
            IL_053a:  conv.i4
            IL_053b:  blt        IL_0478

            IL_0540:  leave.s    IL_054e

          }  // end .try
          finally
          {
            IL_0542:  ldloc.s    V_7
            IL_0544:  brfalse.s  IL_054d

            IL_0546:  ldloc.s    V_7
            IL_0548:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
            IL_054d:  endfinally
          }  // end handler
          IL_054e:  leave.s    IL_0562

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0550:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0555:  ldc.i4.0
          IL_0556:  newarr     [mscorlib]System.Object
          IL_055b:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0560:  leave.s    IL_0562

        }  // end handler
        IL_0562:  ldarg.0
        IL_0563:  call       instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
        IL_0568:  brtrue.s   IL_05ad

        .try
        {
          IL_056a:  ldstr      "Dumping Driver Query"
          IL_056f:  ldc.i4.0
          IL_0570:  newarr     [mscorlib]System.Object
          IL_0575:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_057a:  ldstr      "driverquery.exe"
          IL_057f:  ldstr      "/V"
          IL_0584:  ldarg.0
          IL_0585:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
          IL_058a:  ldstr      "DriverQuery.txt"
          IL_058f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                        string)
          IL_0594:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                                  string,
                                                                                  string)
          IL_0599:  leave.s    IL_05ad

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_059b:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_05a0:  ldc.i4.0
          IL_05a1:  newarr     [mscorlib]System.Object
          IL_05a6:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_05ab:  leave.s    IL_05ad

        }  // end handler
        IL_05ad:  nop
        .try
        {
          IL_05ae:  ldarg.0
          IL_05af:  call       instance class [mscorlib]System.Collections.Generic.ICollection`1<string> VPhantom.LogCollector.CollectLogs::get_Attachment()
          IL_05b4:  brfalse    IL_0657

          IL_05b9:  ldstr      "Copying Attached File"
          IL_05be:  ldc.i4.0
          IL_05bf:  newarr     [mscorlib]System.Object
          IL_05c4:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                            object[])
          IL_05c9:  ldc.i4.0
          IL_05ca:  stloc.s    V_11
          IL_05cc:  ldarg.0
          IL_05cd:  call       instance class [mscorlib]System.Collections.Generic.ICollection`1<string> VPhantom.LogCollector.CollectLogs::get_Attachment()
          IL_05d2:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<string>::GetEnumerator()
          IL_05d7:  stloc.s    V_12
          .try
          {
            IL_05d9:  br.s       IL_0640

            IL_05db:  ldloc.s    V_12
            IL_05dd:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<string>::get_Current()
            IL_05e2:  stloc.s    V_13
            IL_05e4:  ldloc.s    V_11
            IL_05e6:  brtrue.s   IL_0606

            IL_05e8:  ldarg.0
            IL_05e9:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
            IL_05ee:  ldstr      "UserAttachedFile"
            IL_05f3:  ldloc.s    V_13
            IL_05f5:  call       string [mscorlib]System.IO.Path::GetExtension(string)
            IL_05fa:  call       string [mscorlib]System.String::Concat(string,
                                                                        string)
            IL_05ff:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                          string)
            IL_0604:  br.s       IL_062e

            IL_0606:  ldarg.0
            IL_0607:  ldfld      string VPhantom.LogCollector.CollectLogs::mTempLogsDir
            IL_060c:  ldstr      "UserAttachedFile ("
            IL_0611:  ldloca.s   V_11
            IL_0613:  call       instance string [mscorlib]System.Int32::ToString()
            IL_0618:  ldstr      ") "
            IL_061d:  ldloc.s    V_13
            IL_061f:  call       string [mscorlib]System.IO.Path::GetExtension(string)
            IL_0624:  call       string [mscorlib]System.String::Concat(string,
                                                                        string,
                                                                        string,
                                                                        string)
            IL_0629:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                          string)
            IL_062e:  stloc.s    V_14
            IL_0630:  ldloc.s    V_13
            IL_0632:  ldloc.s    V_14
            IL_0634:  ldc.i4.1
            IL_0635:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                     string,
                                                                     bool)
            IL_063a:  ldloc.s    V_11
            IL_063c:  ldc.i4.1
            IL_063d:  add
            IL_063e:  stloc.s    V_11
            IL_0640:  ldloc.s    V_12
            IL_0642:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
            IL_0647:  brtrue.s   IL_05db

            IL_0649:  leave.s    IL_0657

          }  // end .try
          finally
          {
            IL_064b:  ldloc.s    V_12
            IL_064d:  brfalse.s  IL_0656

            IL_064f:  ldloc.s    V_12
            IL_0651:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
            IL_0656:  endfinally
          }  // end handler
          IL_0657:  leave.s    IL_066b

        }  // end .try
        catch [mscorlib]System.Exception 
        {
          IL_0659:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_065e:  ldc.i4.0
          IL_065f:  newarr     [mscorlib]System.Object
          IL_0664:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                             object[])
          IL_0669:  leave.s    IL_066b

        }  // end handler
        IL_066b:  leave.s    IL_06a1

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_066d:  stloc.s    V_15
        IL_066f:  ldstr      "Unknown exception while collecting extra info. Ex: {0}"
        IL_0674:  ldc.i4.1
        IL_0675:  newarr     [mscorlib]System.Object
        IL_067a:  dup
        IL_067b:  ldc.i4.0
        IL_067c:  ldloc.s    V_15
        IL_067e:  stelem.ref
        IL_067f:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                           object[])
        IL_0684:  leave.s    IL_06a1

      }  // end handler
    }  // end .try
    finally
    {
      IL_0686:  ldstr      "dump extra info async completed"
      IL_068b:  ldc.i4.0
      IL_068c:  newarr     [mscorlib]System.Object
      IL_0691:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_0696:  ldsfld     class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.CollectLogs::sCountdown
      IL_069b:  callvirt   instance void ['VP-Common']VPhantom.Common.Countdown::Signal()
      IL_06a0:  endfinally
    }  // end handler
    IL_06a1:  ret
  } // end of method CollectLogs::'<DumpExtraInfoAsync>b__58_0'

  .method private hidebysig instance void 
          '<ShowFinish>b__63_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       197 (0xc5)
    .maxstack  8
    .locals init (class ['VP-Common']VPhantom.Common.CustomMessageWindow V_0)
    IL_0000:  newobj     instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldstr      "STRING_VPH_SUPPORT_UTILITY"
    IL_000c:  ldstr      ""
    IL_0011:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0016:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
    IL_001b:  ldloc.0
    IL_001c:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_0021:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
    IL_0026:  ldarg.0
    IL_0027:  ldfld      bool VPhantom.LogCollector.CollectLogs::mUploadSuccessful
    IL_002c:  brfalse.s  IL_0064

    IL_002e:  ldloc.0
    IL_002f:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
    IL_0034:  ldstr      "STRING_REPORT_SENT_SUCCESS"
    IL_0039:  ldstr      ""
    IL_003e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0043:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0048:  ldloc.0
    IL_0049:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
    IL_004e:  ldstr      "STRING_FINISH_REPORT_SEND"
    IL_0053:  ldstr      ""
    IL_0058:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_005d:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0062:  br.s       IL_0098

    IL_0064:  ldloc.0
    IL_0065:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
    IL_006a:  ldstr      "STRING_ERROR_SENDING_REPORT"
    IL_006f:  ldstr      ""
    IL_0074:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0079:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_007e:  ldloc.0
    IL_007f:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
    IL_0084:  ldstr      "STRING_PROMPT"
    IL_0089:  ldstr      ""
    IL_008e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0093:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0098:  ldloc.0
    IL_0099:  ldc.i4.5
    IL_009a:  ldstr      "STRING_CLOSE"
    IL_009f:  ldstr      ""
    IL_00a4:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_00a9:  ldnull
    IL_00aa:  ldnull
    IL_00ab:  ldc.i4.0
    IL_00ac:  ldnull
    IL_00ad:  ldc.i4.1
    IL_00ae:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                     string,
                                                                                                     class [mscorlib]System.EventHandler,
                                                                                                     string,
                                                                                                     bool,
                                                                                                     object,
                                                                                                     bool)
    IL_00b3:  ldloc.0
    IL_00b4:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
    IL_00b9:  pop
    IL_00ba:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
    IL_00bf:  callvirt   instance void [PresentationFramework]System.Windows.Window::Close()
    IL_00c4:  ret
  } // end of method CollectLogs::'<ShowFinish>b__63_0'

  .property instance string Email()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_Email()
    .set instance void VPhantom.LogCollector.CollectLogs::set_Email(string)
  } // end of property CollectLogs::Email
  .property instance string Category()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_Category()
    .set instance void VPhantom.LogCollector.CollectLogs::set_Category(string)
  } // end of property CollectLogs::Category
  .property instance class [mscorlib]System.Collections.Generic.ICollection`1<string>
          Attachment()
  {
    .get instance class [mscorlib]System.Collections.Generic.ICollection`1<string> VPhantom.LogCollector.CollectLogs::get_Attachment()
    .set instance void VPhantom.LogCollector.CollectLogs::set_Attachment(class [mscorlib]System.Collections.Generic.ICollection`1<string>)
  } // end of property CollectLogs::Attachment
  .property instance string AppName()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_AppName()
    .set instance void VPhantom.LogCollector.CollectLogs::set_AppName(string)
  } // end of property CollectLogs::AppName
  .property instance string AppPkgName()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_AppPkgName()
    .set instance void VPhantom.LogCollector.CollectLogs::set_AppPkgName(string)
  } // end of property CollectLogs::AppPkgName
  .property instance string Description()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_Description()
    .set instance void VPhantom.LogCollector.CollectLogs::set_Description(string)
  } // end of property CollectLogs::Description
  .property instance string Subcategory()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_Subcategory()
    .set instance void VPhantom.LogCollector.CollectLogs::set_Subcategory(string)
  } // end of property CollectLogs::Subcategory
  .property instance bool SilentCollector()
  {
    .get instance bool VPhantom.LogCollector.CollectLogs::get_SilentCollector()
    .set instance void VPhantom.LogCollector.CollectLogs::set_SilentCollector(bool)
  } // end of property CollectLogs::SilentCollector
  .property instance bool BootFailureLogs()
  {
    .get instance bool VPhantom.LogCollector.CollectLogs::get_BootFailureLogs()
    .set instance void VPhantom.LogCollector.CollectLogs::set_BootFailureLogs(bool)
  } // end of property CollectLogs::BootFailureLogs
  .property instance string Source()
  {
    .get instance string VPhantom.LogCollector.CollectLogs::get_Source()
    .set instance void VPhantom.LogCollector.CollectLogs::set_Source(string)
  } // end of property CollectLogs::Source
} // end of class VPhantom.LogCollector.CollectLogs

.class public auto ansi beforefieldinit VPhantom.LogCollector.CustCombo_box
       extends [PresentationFramework]System.Windows.Controls.ComboBox
       implements [WindowsBase]System.Windows.Markup.IComponentConnector,
                  [PresentationFramework]System.Windows.Markup.IStyleConnector
{
  .field public static initonly class [WindowsBase]System.Windows.DependencyProperty BorderBrushPropertyName
  .field assembly class VPhantom.LogCollector.CustCombo_box _this
  .field private bool _contentLoaded
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       13 (0xd)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Controls.ComboBox::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  call       instance void VPhantom.LogCollector.CustCombo_box::InitializeComponent()
    IL_000c:  ret
  } // end of method CustCombo_box::.ctor

  .method private hidebysig instance void 
          OnRequestBringIntoView(object sender,
                                 class [PresentationFramework]System.Windows.RequestBringIntoViewEventArgs e) cil managed
  {
    // Code size       27 (0x1b)
    .maxstack  8
    IL_0000:  ldc.i4.s   26
    IL_0002:  call       bool [PresentationCore]System.Windows.Input.Keyboard::IsKeyDown(valuetype [WindowsBase]System.Windows.Input.Key)
    IL_0007:  brtrue.s   IL_0012

    IL_0009:  ldc.i4.s   24
    IL_000b:  call       bool [PresentationCore]System.Windows.Input.Keyboard::IsKeyDown(valuetype [WindowsBase]System.Windows.Input.Key)
    IL_0010:  brfalse.s  IL_0013

    IL_0012:  ret

    IL_0013:  ldarg.2
    IL_0014:  ldc.i4.1
    IL_0015:  callvirt   instance void [PresentationCore]System.Windows.RoutedEventArgs::set_Handled(bool)
    IL_001a:  ret
  } // end of method CustCombo_box::OnRequestBringIntoView

  .method public hidebysig specialname instance class [PresentationCore]System.Windows.Media.SolidColorBrush 
          get_BorderBrushName() cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldsfld     class [WindowsBase]System.Windows.DependencyProperty VPhantom.LogCollector.CustCombo_box::BorderBrushPropertyName
    IL_0006:  call       instance object [WindowsBase]System.Windows.DependencyObject::GetValue(class [WindowsBase]System.Windows.DependencyProperty)
    IL_000b:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_0010:  ret
  } // end of method CustCombo_box::get_BorderBrushName

  .method public hidebysig specialname instance void 
          set_BorderBrushName(class [PresentationCore]System.Windows.Media.SolidColorBrush 'value') cil managed
  {
    // Code size       13 (0xd)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldsfld     class [WindowsBase]System.Windows.DependencyProperty VPhantom.LogCollector.CustCombo_box::BorderBrushPropertyName
    IL_0006:  ldarg.1
    IL_0007:  call       instance void [WindowsBase]System.Windows.DependencyObject::SetValue(class [WindowsBase]System.Windows.DependencyProperty,
                                                                                              object)
    IL_000c:  ret
  } // end of method CustCombo_box::set_BorderBrushName

  .method assembly hidebysig instance void 
          ChangeBorderBrushColor(string hex) cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void [PresentationCore]System.Windows.Media.BrushConverter::.ctor()
    IL_0006:  ldarg.1
    IL_0007:  call       instance object [System]System.ComponentModel.TypeConverter::ConvertFrom(object)
    IL_000c:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_0011:  call       instance void VPhantom.LogCollector.CustCombo_box::set_BorderBrushName(class [PresentationCore]System.Windows.Media.SolidColorBrush)
    IL_0016:  ret
  } // end of method CustCombo_box::ChangeBorderBrushColor

  .method public hidebysig newslot virtual final 
          instance void  InitializeComponent() cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    // Code size       36 (0x24)
    .maxstack  2
    .locals init (class [System]System.Uri V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.CustCombo_box::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool VPhantom.LogCollector.CustCombo_box::_contentLoaded
    IL_0010:  ldstr      "/VP-LogCollector;component/custcombo_box.xaml"
    IL_0015:  ldc.i4.2
    IL_0016:  newobj     instance void [System]System.Uri::.ctor(string,
                                                                 valuetype [System]System.UriKind)
    IL_001b:  stloc.0
    IL_001c:  ldarg.0
    IL_001d:  ldloc.0
    IL_001e:  call       void [PresentationFramework]System.Windows.Application::LoadComponent(object,
                                                                                               class [System]System.Uri)
    IL_0023:  ret
  } // end of method CustCombo_box::InitializeComponent

  .method private hidebysig newslot virtual final 
          instance void  System.Windows.Markup.IComponentConnector.Connect(int32 connectionId,
                                                                           object target) cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    .custom instance void [System]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) 
    .override [WindowsBase]System.Windows.Markup.IComponentConnector::Connect
    // Code size       25 (0x19)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.1
    IL_0002:  bne.un.s   IL_0011

    IL_0004:  ldarg.0
    IL_0005:  ldarg.2
    IL_0006:  castclass  VPhantom.LogCollector.CustCombo_box
    IL_000b:  stfld      class VPhantom.LogCollector.CustCombo_box VPhantom.LogCollector.CustCombo_box::_this
    IL_0010:  ret

    IL_0011:  ldarg.0
    IL_0012:  ldc.i4.1
    IL_0013:  stfld      bool VPhantom.LogCollector.CustCombo_box::_contentLoaded
    IL_0018:  ret
  } // end of method CustCombo_box::System.Windows.Markup.IComponentConnector.Connect

  .method private hidebysig newslot virtual final 
          instance void  System.Windows.Markup.IStyleConnector.Connect(int32 connectionId,
                                                                       object target) cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    .custom instance void [System]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) 
    .override [PresentationFramework]System.Windows.Markup.IStyleConnector::Connect
    // Code size       57 (0x39)
    .maxstack  3
    .locals init (class [PresentationFramework]System.Windows.EventSetter V_0)
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.2
    IL_0002:  bne.un.s   IL_0038

    IL_0004:  newobj     instance void [PresentationFramework]System.Windows.EventSetter::.ctor()
    IL_0009:  stloc.0
    IL_000a:  ldloc.0
    IL_000b:  ldsfld     class [PresentationCore]System.Windows.RoutedEvent [PresentationFramework]System.Windows.FrameworkElement::RequestBringIntoViewEvent
    IL_0010:  callvirt   instance void [PresentationFramework]System.Windows.EventSetter::set_Event(class [PresentationCore]System.Windows.RoutedEvent)
    IL_0015:  ldloc.0
    IL_0016:  ldarg.0
    IL_0017:  ldftn      instance void VPhantom.LogCollector.CustCombo_box::OnRequestBringIntoView(object,
                                                                                                     class [PresentationFramework]System.Windows.RequestBringIntoViewEventArgs)
    IL_001d:  newobj     instance void [PresentationFramework]System.Windows.RequestBringIntoViewEventHandler::.ctor(object,
                                                                                                                     native int)
    IL_0022:  callvirt   instance void [PresentationFramework]System.Windows.EventSetter::set_Handler(class [mscorlib]System.Delegate)
    IL_0027:  ldarg.2
    IL_0028:  castclass  [PresentationFramework]System.Windows.Style
    IL_002d:  callvirt   instance class [PresentationFramework]System.Windows.SetterBaseCollection [PresentationFramework]System.Windows.Style::get_Setters()
    IL_0032:  ldloc.0
    IL_0033:  callvirt   instance void class [mscorlib]System.Collections.ObjectModel.Collection`1<class [PresentationFramework]System.Windows.SetterBase>::Add(!0)
    IL_0038:  ret
  } // end of method CustCombo_box::System.Windows.Markup.IStyleConnector.Connect

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       61 (0x3d)
    .maxstack  8
    IL_0000:  ldstr      "BorderBrushName"
    IL_0005:  ldtoken    [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_000a:  call       class [mscorlib]System.Type [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
    IL_000f:  ldtoken    VPhantom.LogCollector.CustCombo_box
    IL_0014:  call       class [mscorlib]System.Type [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
    IL_0019:  newobj     instance void [PresentationCore]System.Windows.Media.BrushConverter::.ctor()
    IL_001e:  ldsfld     string VPhantom.LogCollector.LogCollectorUtils::sDefaultBorderColorHex
    IL_0023:  call       instance object [System]System.ComponentModel.TypeConverter::ConvertFrom(object)
    IL_0028:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_002d:  newobj     instance void [PresentationCore]System.Windows.UIPropertyMetadata::.ctor(object)
    IL_0032:  call       class [WindowsBase]System.Windows.DependencyProperty [WindowsBase]System.Windows.DependencyProperty::Register(string,
                                                                                                                                       class [mscorlib]System.Type,
                                                                                                                                       class [mscorlib]System.Type,
                                                                                                                                       class [WindowsBase]System.Windows.PropertyMetadata)
    IL_0037:  stsfld     class [WindowsBase]System.Windows.DependencyProperty VPhantom.LogCollector.CustCombo_box::BorderBrushPropertyName
    IL_003c:  ret
  } // end of method CustCombo_box::.cctor

  .property instance class [PresentationCore]System.Windows.Media.SolidColorBrush
          BorderBrushName()
  {
    .get instance class [PresentationCore]System.Windows.Media.SolidColorBrush VPhantom.LogCollector.CustCombo_box::get_BorderBrushName()
    .set instance void VPhantom.LogCollector.CustCombo_box::set_BorderBrushName(class [PresentationCore]System.Windows.Media.SolidColorBrush)
  } // end of property CustCombo_box::BorderBrushName
} // end of class VPhantom.LogCollector.CustCombo_box

.class private abstract auto ansi sealed beforefieldinit VPhantom.LogCollector.NativeMethods
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass5_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class [mscorlib]System.IO.TextWriter writer
    .field public class ['VP-Common']VPhantom.Common.Countdown countDown
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass5_0'::.ctor

    .method assembly hidebysig instance void 
            '<RunCmdInternal>b__0'(object obj,
                                   class [System]System.Diagnostics.DataReceivedEventArgs line) cil managed
    {
      // Code size       38 (0x26)
      .maxstack  8
      IL_0000:  ldarg.2
      IL_0001:  callvirt   instance string [System]System.Diagnostics.DataReceivedEventArgs::get_Data()
      IL_0006:  brfalse.s  IL_001a

      IL_0008:  ldarg.0
      IL_0009:  ldfld      class [mscorlib]System.IO.TextWriter VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::writer
      IL_000e:  ldarg.2
      IL_000f:  callvirt   instance string [System]System.Diagnostics.DataReceivedEventArgs::get_Data()
      IL_0014:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
      IL_0019:  ret

      IL_001a:  ldarg.0
      IL_001b:  ldfld      class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::countDown
      IL_0020:  callvirt   instance void ['VP-Common']VPhantom.Common.Countdown::Signal()
      IL_0025:  ret
    } // end of method '<>c__DisplayClass5_0'::'<RunCmdInternal>b__0'

    .method assembly hidebysig instance void 
            '<RunCmdInternal>b__1'(object obj,
                                   class [System]System.Diagnostics.DataReceivedEventArgs line) cil managed
    {
      // Code size       38 (0x26)
      .maxstack  8
      IL_0000:  ldarg.2
      IL_0001:  callvirt   instance string [System]System.Diagnostics.DataReceivedEventArgs::get_Data()
      IL_0006:  brfalse.s  IL_001a

      IL_0008:  ldarg.0
      IL_0009:  ldfld      class [mscorlib]System.IO.TextWriter VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::writer
      IL_000e:  ldarg.2
      IL_000f:  callvirt   instance string [System]System.Diagnostics.DataReceivedEventArgs::get_Data()
      IL_0014:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
      IL_0019:  ret

      IL_001a:  ldarg.0
      IL_001b:  ldfld      class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::countDown
      IL_0020:  callvirt   instance void ['VP-Common']VPhantom.Common.Countdown::Signal()
      IL_0025:  ret
    } // end of method '<>c__DisplayClass5_0'::'<RunCmdInternal>b__1'

  } // end of class '<>c__DisplayClass5_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass6_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public string prog
    .field public class [System.Core]System.Func`2<class [System]System.Diagnostics.Process,bool> '<>9__0'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass6_0'::.ctor

    .method assembly hidebysig instance bool 
            '<KillAdbProcs>b__0'(class [System]System.Diagnostics.Process process) cil managed
    {
      // Code size       24 (0x18)
      .maxstack  8
      IL_0000:  ldarg.1
      IL_0001:  callvirt   instance class [System]System.Diagnostics.ProcessModule [System]System.Diagnostics.Process::get_MainModule()
      IL_0006:  callvirt   instance string [System]System.Diagnostics.ProcessModule::get_FileName()
      IL_000b:  ldarg.0
      IL_000c:  ldfld      string VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0'::prog
      IL_0011:  ldc.i4.3
      IL_0012:  callvirt   instance bool [mscorlib]System.String::Equals(string,
                                                                         valuetype [mscorlib]System.StringComparison)
      IL_0017:  ret
    } // end of method '<>c__DisplayClass6_0'::'<KillAdbProcs>b__0'

  } // end of class '<>c__DisplayClass6_0'

  .field private static uint32 PROCESS_QUERY_LIMITED_INFORMATION
  .field private static uint32 STILL_ACTIVE
  .method private hidebysig static pinvokeimpl("kernel32.dll" lasterr winapi) 
          native uint  OpenProcess(uint32 dwDesiredAccess,
                                   bool bInheritHandle,
                                   uint32 dwProcessId) cil managed preservesig
  {
  }
  .method private hidebysig static pinvokeimpl("kernel32.dll" lasterr winapi) 
          bool  GetExitCodeProcess(native uint hProcess,
                                   [out] uint32& lpExitCode) cil managed preservesig
  {
  }
  .method assembly hidebysig static void 
          RunCmd(string prog,
                 string args,
                 string outPath) cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  3
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldarg.1
      IL_0002:  ldarg.2
      IL_0003:  call       void VPhantom.LogCollector.NativeMethods::RunCmdInternal(string,
                                                                                      string,
                                                                                      string)
      IL_0008:  leave.s    IL_001c

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_000a:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_000f:  ldc.i4.0
      IL_0010:  newarr     [mscorlib]System.Object
      IL_0015:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_001a:  leave.s    IL_001c

    }  // end handler
    IL_001c:  ret
  } // end of method NativeMethods::RunCmd

  .method assembly hidebysig static void 
          RunCmdInternal(string prog,
                         string args,
                         string outPath) cil managed
  {
    // Code size       303 (0x12f)
    .maxstack  5
    .locals init (class VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0' V_0,
             class [System]System.Diagnostics.Process V_1,
             class [mscorlib]System.IO.StreamWriter V_2)
    IL_0000:  newobj     instance void VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldstr      "Running Command {0} {1} out: {2}"
    IL_000b:  ldc.i4.3
    IL_000c:  newarr     [mscorlib]System.Object
    IL_0011:  dup
    IL_0012:  ldc.i4.0
    IL_0013:  ldarg.0
    IL_0014:  stelem.ref
    IL_0015:  dup
    IL_0016:  ldc.i4.1
    IL_0017:  ldarg.1
    IL_0018:  stelem.ref
    IL_0019:  dup
    IL_001a:  ldc.i4.2
    IL_001b:  ldarg.2
    IL_001c:  stelem.ref
    IL_001d:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0022:  newobj     instance void [System]System.Diagnostics.Process::.ctor()
    IL_0027:  stloc.1
    .try
    {
      IL_0028:  ldloc.1
      IL_0029:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_002e:  ldarg.0
      IL_002f:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_FileName(string)
      IL_0034:  ldloc.1
      IL_0035:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_003a:  ldarg.1
      IL_003b:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_Arguments(string)
      IL_0040:  ldloc.1
      IL_0041:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_0046:  ldc.i4.0
      IL_0047:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_UseShellExecute(bool)
      IL_004c:  ldloc.1
      IL_004d:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_0052:  ldc.i4.1
      IL_0053:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_CreateNoWindow(bool)
      IL_0058:  ldloc.0
      IL_0059:  ldnull
      IL_005a:  stfld      class [mscorlib]System.IO.TextWriter VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::writer
      IL_005f:  ldnull
      IL_0060:  stloc.2
      IL_0061:  ldarg.2
      IL_0062:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0067:  brtrue.s   IL_00d0

      IL_0069:  ldarg.2
      IL_006a:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
      IL_006f:  stloc.2
      IL_0070:  ldloc.0
      IL_0071:  ldloc.2
      IL_0072:  call       class [mscorlib]System.IO.TextWriter [mscorlib]System.IO.TextWriter::Synchronized(class [mscorlib]System.IO.TextWriter)
      IL_0077:  stfld      class [mscorlib]System.IO.TextWriter VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::writer
      IL_007c:  ldloc.0
      IL_007d:  ldc.i4.2
      IL_007e:  newobj     instance void ['VP-Common']VPhantom.Common.Countdown::.ctor(int32)
      IL_0083:  stfld      class ['VP-Common']VPhantom.Common.Countdown VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::countDown
      IL_0088:  ldloc.1
      IL_0089:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_008e:  ldc.i4.1
      IL_008f:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_RedirectStandardInput(bool)
      IL_0094:  ldloc.1
      IL_0095:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_009a:  ldc.i4.1
      IL_009b:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_RedirectStandardOutput(bool)
      IL_00a0:  ldloc.1
      IL_00a1:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_00a6:  ldc.i4.1
      IL_00a7:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_RedirectStandardError(bool)
      IL_00ac:  ldloc.1
      IL_00ad:  ldloc.0
      IL_00ae:  ldftn      instance void VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::'<RunCmdInternal>b__0'(object,
                                                                                                                              class [System]System.Diagnostics.DataReceivedEventArgs)
      IL_00b4:  newobj     instance void [System]System.Diagnostics.DataReceivedEventHandler::.ctor(object,
                                                                                                    native int)
      IL_00b9:  callvirt   instance void [System]System.Diagnostics.Process::add_OutputDataReceived(class [System]System.Diagnostics.DataReceivedEventHandler)
      IL_00be:  ldloc.1
      IL_00bf:  ldloc.0
      IL_00c0:  ldftn      instance void VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::'<RunCmdInternal>b__1'(object,
                                                                                                                              class [System]System.Diagnostics.DataReceivedEventArgs)
      IL_00c6:  newobj     instance void [System]System.Diagnostics.DataReceivedEventHandler::.ctor(object,
                                                                                                    native int)
      IL_00cb:  callvirt   instance void [System]System.Diagnostics.Process::add_ErrorDataReceived(class [System]System.Diagnostics.DataReceivedEventHandler)
      IL_00d0:  ldloc.1
      IL_00d1:  callvirt   instance bool [System]System.Diagnostics.Process::Start()
      IL_00d6:  pop
      IL_00d7:  ldarg.2
      IL_00d8:  brfalse.s  IL_00e6

      IL_00da:  ldloc.1
      IL_00db:  callvirt   instance void [System]System.Diagnostics.Process::BeginOutputReadLine()
      IL_00e0:  ldloc.1
      IL_00e1:  callvirt   instance void [System]System.Diagnostics.Process::BeginErrorReadLine()
      IL_00e6:  ldloc.1
      IL_00e7:  callvirt   instance void [System]System.Diagnostics.Process::WaitForExit()
      IL_00ec:  ldarg.2
      IL_00ed:  brfalse.s  IL_0100

      IL_00ef:  ldloc.2
      IL_00f0:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_00f5:  ldloc.0
      IL_00f6:  ldfld      class [mscorlib]System.IO.TextWriter VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass5_0'::writer
      IL_00fb:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_0100:  ldstr      "{0} exited with ExitCode: {1}"
      IL_0105:  ldc.i4.2
      IL_0106:  newarr     [mscorlib]System.Object
      IL_010b:  dup
      IL_010c:  ldc.i4.0
      IL_010d:  ldarg.0
      IL_010e:  stelem.ref
      IL_010f:  dup
      IL_0110:  ldc.i4.1
      IL_0111:  ldloc.1
      IL_0112:  callvirt   instance int32 [System]System.Diagnostics.Process::get_ExitCode()
      IL_0117:  box        [mscorlib]System.Int32
      IL_011c:  stelem.ref
      IL_011d:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_0122:  leave.s    IL_012e

    }  // end .try
    finally
    {
      IL_0124:  ldloc.1
      IL_0125:  brfalse.s  IL_012d

      IL_0127:  ldloc.1
      IL_0128:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_012d:  endfinally
    }  // end handler
    IL_012e:  ret
  } // end of method NativeMethods::RunCmdInternal

  .method private hidebysig static void  KillAdbProcs(string prog) cil managed
  {
    // Code size       142 (0x8e)
    .maxstack  5
    .locals init (class VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0' V_0,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [System]System.Diagnostics.Process> V_1,
             class [System.Core]System.Func`2<class [System]System.Diagnostics.Process,bool> V_2,
             class [System]System.Diagnostics.Process V_3,
             class [mscorlib]System.Exception V_4)
    IL_0000:  newobj     instance void VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      string VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0'::prog
    IL_000d:  ldstr      "VP-Adb.exe"
    IL_0012:  call       class [System]System.Diagnostics.Process[] [System]System.Diagnostics.Process::GetProcessesByName(string)
    IL_0017:  ldloc.0
    IL_0018:  ldfld      class [System.Core]System.Func`2<class [System]System.Diagnostics.Process,bool> VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0'::'<>9__0'
    IL_001d:  dup
    IL_001e:  brtrue.s   IL_0036

    IL_0020:  pop
    IL_0021:  ldloc.0
    IL_0022:  ldloc.0
    IL_0023:  ldftn      instance bool VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0'::'<KillAdbProcs>b__0'(class [System]System.Diagnostics.Process)
    IL_0029:  newobj     instance void class [System.Core]System.Func`2<class [System]System.Diagnostics.Process,bool>::.ctor(object,
                                                                                                                              native int)
    IL_002e:  dup
    IL_002f:  stloc.2
    IL_0030:  stfld      class [System.Core]System.Func`2<class [System]System.Diagnostics.Process,bool> VPhantom.LogCollector.NativeMethods/'<>c__DisplayClass6_0'::'<>9__0'
    IL_0035:  ldloc.2
    IL_0036:  call       class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> [System.Core]System.Linq.Enumerable::Where<class [System]System.Diagnostics.Process>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>,
                                                                                                                                                                            class [System.Core]System.Func`2<!!0,bool>)
    IL_003b:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.Generic.IEnumerable`1<class [System]System.Diagnostics.Process>::GetEnumerator()
    IL_0040:  stloc.1
    .try
    {
      IL_0041:  br.s       IL_0079

      IL_0043:  ldloc.1
      IL_0044:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [System]System.Diagnostics.Process>::get_Current()
      IL_0049:  stloc.3
      .try
      {
        IL_004a:  ldloc.3
        IL_004b:  callvirt   instance void [System]System.Diagnostics.Process::Kill()
        IL_0050:  leave.s    IL_0079

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_0052:  stloc.s    V_4
        IL_0054:  ldstr      "Could not kill process {0}, Ex: {1}"
        IL_0059:  ldc.i4.2
        IL_005a:  newarr     [mscorlib]System.Object
        IL_005f:  dup
        IL_0060:  ldc.i4.0
        IL_0061:  ldloc.3
        IL_0062:  callvirt   instance class [System]System.Diagnostics.ProcessModule [System]System.Diagnostics.Process::get_MainModule()
        IL_0067:  callvirt   instance string [System]System.Diagnostics.ProcessModule::get_FileName()
        IL_006c:  stelem.ref
        IL_006d:  dup
        IL_006e:  ldc.i4.1
        IL_006f:  ldloc.s    V_4
        IL_0071:  stelem.ref
        IL_0072:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                           object[])
        IL_0077:  leave.s    IL_0079

      }  // end handler
      IL_0079:  ldloc.1
      IL_007a:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
      IL_007f:  brtrue.s   IL_0043

      IL_0081:  leave.s    IL_008d

    }  // end .try
    finally
    {
      IL_0083:  ldloc.1
      IL_0084:  brfalse.s  IL_008c

      IL_0086:  ldloc.1
      IL_0087:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_008c:  endfinally
    }  // end handler
    IL_008d:  ret
  } // end of method NativeMethods::KillAdbProcs

  .method assembly hidebysig static void 
          RunAdbCmd(string prog,
                    string[] argList,
                    [opt] string outPath) cil managed
  {
    .param [3] = nullref
    // Code size       107 (0x6b)
    .maxstack  7
    .locals init (class [mscorlib]System.Collections.Generic.List`1<string> V_0,
             string[] V_1,
             int32 V_2,
             string V_3)
    .try
    {
      IL_0000:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
      IL_0005:  stloc.0
      IL_0006:  ldarg.1
      IL_0007:  stloc.1
      IL_0008:  ldc.i4.0
      IL_0009:  stloc.2
      IL_000a:  br.s       IL_0033

      IL_000c:  ldloc.1
      IL_000d:  ldloc.2
      IL_000e:  ldelem.ref
      IL_000f:  stloc.3
      IL_0010:  ldloc.0
      IL_0011:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
      IL_0016:  ldstr      "\"{0}\""
      IL_001b:  ldc.i4.1
      IL_001c:  newarr     [mscorlib]System.Object
      IL_0021:  dup
      IL_0022:  ldc.i4.0
      IL_0023:  ldloc.3
      IL_0024:  stelem.ref
      IL_0025:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                  string,
                                                                  object[])
      IL_002a:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
      IL_002f:  ldloc.2
      IL_0030:  ldc.i4.1
      IL_0031:  add
      IL_0032:  stloc.2
      IL_0033:  ldloc.2
      IL_0034:  ldloc.1
      IL_0035:  ldlen
      IL_0036:  conv.i4
      IL_0037:  blt.s      IL_000c

      IL_0039:  ldarg.0
      IL_003a:  call       void VPhantom.LogCollector.NativeMethods::KillAdbProcs(string)
      IL_003f:  ldarg.0
      IL_0040:  ldstr      " "
      IL_0045:  ldloc.0
      IL_0046:  callvirt   instance !0[] class [mscorlib]System.Collections.Generic.List`1<string>::ToArray()
      IL_004b:  call       string [mscorlib]System.String::Join(string,
                                                                string[])
      IL_0050:  ldarg.2
      IL_0051:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                              string,
                                                                              string)
      IL_0056:  leave.s    IL_006a

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0058:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_005d:  ldc.i4.0
      IL_005e:  newarr     [mscorlib]System.Object
      IL_0063:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0068:  leave.s    IL_006a

    }  // end handler
    IL_006a:  ret
  } // end of method NativeMethods::RunAdbCmd

  .method assembly hidebysig static void 
          DumpDirectoryListing(string dir,
                               string outPath,
                               string outputDirectory) cil managed
  {
    // Code size       55 (0x37)
    .maxstack  6
    .locals init (string V_0,
             string V_1)
    IL_0000:  ldarg.0
    IL_0001:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0006:  brtrue.s   IL_0036

    IL_0008:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_000d:  ldstr      "/c dir \"{0}\" /s"
    IL_0012:  ldc.i4.1
    IL_0013:  newarr     [mscorlib]System.Object
    IL_0018:  dup
    IL_0019:  ldc.i4.0
    IL_001a:  ldarg.0
    IL_001b:  stelem.ref
    IL_001c:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0021:  stloc.0
    IL_0022:  ldarg.2
    IL_0023:  ldarg.1
    IL_0024:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0029:  stloc.1
    IL_002a:  ldstr      "cmd"
    IL_002f:  ldloc.0
    IL_0030:  ldloc.1
    IL_0031:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                            string,
                                                                            string)
    IL_0036:  ret
  } // end of method NativeMethods::DumpDirectoryListing

  .method assembly hidebysig static void 
          DumpInstalledPrograms(string outPath) cil managed
  {
    // Code size       54 (0x36)
    .maxstack  3
    .locals init (string V_0)
    IL_0000:  ldstr      "SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Uninstall"
    IL_0005:  stloc.0
    IL_0006:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::CurrentUser
    IL_000b:  ldloc.0
    IL_000c:  ldarg.0
    IL_000d:  call       void VPhantom.LogCollector.NativeMethods::WriteInstalledPrograms(class [mscorlib]Microsoft.Win32.RegistryKey,
                                                                                            string,
                                                                                            string)
    IL_0012:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::LocalMachine
    IL_0017:  ldloc.0
    IL_0018:  ldarg.0
    IL_0019:  call       void VPhantom.LogCollector.NativeMethods::WriteInstalledPrograms(class [mscorlib]Microsoft.Win32.RegistryKey,
                                                                                            string,
                                                                                            string)
    IL_001e:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsOs64Bit()
    IL_0023:  brfalse.s  IL_0035

    IL_0025:  ldsfld     class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.Registry::LocalMachine
    IL_002a:  ldstr      "SOFTWARE\\Wow6432Node\\Microsoft\\Windows\\CurrentVersion\\Uninstall"
    IL_002f:  ldarg.0
    IL_0030:  call       void VPhantom.LogCollector.NativeMethods::WriteInstalledPrograms(class [mscorlib]Microsoft.Win32.RegistryKey,
                                                                                            string,
                                                                                            string)
    IL_0035:  ret
  } // end of method NativeMethods::DumpInstalledPrograms

  .method private hidebysig static void  WriteInstalledPrograms(class [mscorlib]Microsoft.Win32.RegistryKey regKey,
                                                                string regPath,
                                                                string outPath) cil managed
  {
    // Code size       224 (0xe0)
    .maxstack  5
    .locals init (class [mscorlib]Microsoft.Win32.RegistryKey V_0,
             class [mscorlib]System.IO.StreamWriter V_1,
             string[] V_2,
             int32 V_3,
             string V_4,
             object V_5,
             object V_6,
             class [mscorlib]System.Exception V_7)
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldarg.1
      IL_0002:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
      IL_0007:  stloc.0
      .try
      {
        IL_0008:  ldloc.0
        IL_0009:  brtrue.s   IL_0010

        IL_000b:  leave      IL_00df

        IL_0010:  ldarg.2
        IL_0011:  ldc.i4.1
        IL_0012:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string,
                                                                                   bool)
        IL_0017:  stloc.1
        .try
        {
          IL_0018:  ldloc.0
          IL_0019:  callvirt   instance string[] [mscorlib]Microsoft.Win32.RegistryKey::GetSubKeyNames()
          IL_001e:  stloc.2
          IL_001f:  ldc.i4.0
          IL_0020:  stloc.3
          IL_0021:  br.s       IL_009c

          IL_0023:  ldloc.2
          IL_0024:  ldloc.3
          IL_0025:  ldelem.ref
          IL_0026:  stloc.s    V_4
          IL_0028:  ldloc.1
          IL_0029:  ldstr      "Key: "
          IL_002e:  ldloc.s    V_4
          IL_0030:  call       string [mscorlib]System.String::Concat(string,
                                                                      string)
          IL_0035:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
          IL_003a:  ldloc.0
          IL_003b:  ldloc.s    V_4
          IL_003d:  callvirt   instance class [mscorlib]Microsoft.Win32.RegistryKey [mscorlib]Microsoft.Win32.RegistryKey::OpenSubKey(string)
          IL_0042:  dup
          IL_0043:  ldstr      "DisplayName"
          IL_0048:  callvirt   instance object [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
          IL_004d:  stloc.s    V_5
          IL_004f:  ldstr      "DisplayVersion"
          IL_0054:  callvirt   instance object [mscorlib]Microsoft.Win32.RegistryKey::GetValue(string)
          IL_0059:  stloc.s    V_6
          IL_005b:  ldloc.s    V_5
          IL_005d:  brfalse.s  IL_008d

          IL_005f:  ldloc.1
          IL_0060:  ldstr      "Application Name: "
          IL_0065:  ldloc.s    V_5
          IL_0067:  castclass  [mscorlib]System.String
          IL_006c:  call       string [mscorlib]System.String::Concat(string,
                                                                      string)
          IL_0071:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
          IL_0076:  ldloc.1
          IL_0077:  ldstr      "Application Version: "
          IL_007c:  ldloc.s    V_6
          IL_007e:  castclass  [mscorlib]System.String
          IL_0083:  call       string [mscorlib]System.String::Concat(string,
                                                                      string)
          IL_0088:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
          IL_008d:  ldloc.1
          IL_008e:  ldstr      ""
          IL_0093:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
          IL_0098:  ldloc.3
          IL_0099:  ldc.i4.1
          IL_009a:  add
          IL_009b:  stloc.3
          IL_009c:  ldloc.3
          IL_009d:  ldloc.2
          IL_009e:  ldlen
          IL_009f:  conv.i4
          IL_00a0:  blt.s      IL_0023

          IL_00a2:  ldloc.1
          IL_00a3:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
          IL_00a8:  leave.s    IL_00b4

        }  // end .try
        finally
        {
          IL_00aa:  ldloc.1
          IL_00ab:  brfalse.s  IL_00b3

          IL_00ad:  ldloc.1
          IL_00ae:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
          IL_00b3:  endfinally
        }  // end handler
        IL_00b4:  leave.s    IL_00c0

      }  // end .try
      finally
      {
        IL_00b6:  ldloc.0
        IL_00b7:  brfalse.s  IL_00bf

        IL_00b9:  ldloc.0
        IL_00ba:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00bf:  endfinally
      }  // end handler
      IL_00c0:  leave.s    IL_00df

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00c2:  stloc.s    V_7
      IL_00c4:  ldstr      "Error while reading installed programs from path: {0}, Ex: {1}"
      IL_00c9:  ldc.i4.2
      IL_00ca:  newarr     [mscorlib]System.Object
      IL_00cf:  dup
      IL_00d0:  ldc.i4.0
      IL_00d1:  ldarg.1
      IL_00d2:  stelem.ref
      IL_00d3:  dup
      IL_00d4:  ldc.i4.1
      IL_00d5:  ldloc.s    V_7
      IL_00d7:  stelem.ref
      IL_00d8:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_00dd:  leave.s    IL_00df

    }  // end handler
    IL_00df:  ret
  } // end of method NativeMethods::WriteInstalledPrograms

  .method assembly hidebysig static void 
          DumpSourceVmName(string outFilePath) cil managed
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
    IL_0006:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
    IL_000b:  ret
  } // end of method NativeMethods::DumpSourceVmName

  .method assembly hidebysig static void 
          DumpEventLogs(string name,
                        string outPath) cil managed
  {
    // Code size       314 (0x13a)
    .maxstack  4
    .locals init (class [mscorlib]System.IO.StreamWriter V_0,
             class [System]System.Diagnostics.EventLog V_1,
             int32 V_2,
             int32 V_3,
             int32 V_4)
    IL_0000:  ldstr      "In DumpEventsLogs name = "
    IL_0005:  ldarg.0
    IL_0006:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_000b:  ldc.i4.0
    IL_000c:  newarr     [mscorlib]System.Object
    IL_0011:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0016:  ldarg.1
    IL_0017:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
    IL_001c:  stloc.0
    IL_001d:  ldarg.0
    IL_001e:  newobj     instance void [System]System.Diagnostics.EventLog::.ctor(string)
    IL_0023:  stloc.1
    .try
    {
      IL_0024:  ldloc.1
      IL_0025:  callvirt   instance class [System]System.Diagnostics.EventLogEntryCollection [System]System.Diagnostics.EventLog::get_Entries()
      IL_002a:  callvirt   instance int32 [System]System.Diagnostics.EventLogEntryCollection::get_Count()
      IL_002f:  stloc.2
      IL_0030:  ldc.i4.0
      IL_0031:  stloc.3
      IL_0032:  ldloc.2
      IL_0033:  ldc.i4     0x7d0
      IL_0038:  ble.s      IL_0042

      IL_003a:  ldloc.2
      IL_003b:  ldc.i4     0x7d0
      IL_0040:  sub
      IL_0041:  stloc.3
      IL_0042:  ldloc.3
      IL_0043:  stloc.s    V_4
      IL_0045:  br         IL_011f

      IL_004a:  ldloc.0
      IL_004b:  ldstr      "Event[{0}]:"
      IL_0050:  ldloc.s    V_4
      IL_0052:  box        [mscorlib]System.Int32
      IL_0057:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_005c:  ldloc.0
      IL_005d:  ldstr      " Log Name: {0}"
      IL_0062:  ldarg.0
      IL_0063:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_0068:  ldloc.0
      IL_0069:  ldstr      " Source: {0}"
      IL_006e:  ldloc.1
      IL_006f:  callvirt   instance class [System]System.Diagnostics.EventLogEntryCollection [System]System.Diagnostics.EventLog::get_Entries()
      IL_0074:  ldloc.s    V_4
      IL_0076:  callvirt   instance class [System]System.Diagnostics.EventLogEntry [System]System.Diagnostics.EventLogEntryCollection::get_Item(int32)
      IL_007b:  callvirt   instance string [System]System.Diagnostics.EventLogEntry::get_Source()
      IL_0080:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_0085:  ldloc.0
      IL_0086:  ldstr      " Date: {0}"
      IL_008b:  ldloc.1
      IL_008c:  callvirt   instance class [System]System.Diagnostics.EventLogEntryCollection [System]System.Diagnostics.EventLog::get_Entries()
      IL_0091:  ldloc.s    V_4
      IL_0093:  callvirt   instance class [System]System.Diagnostics.EventLogEntry [System]System.Diagnostics.EventLogEntryCollection::get_Item(int32)
      IL_0098:  callvirt   instance valuetype [mscorlib]System.DateTime [System]System.Diagnostics.EventLogEntry::get_TimeGenerated()
      IL_009d:  box        [mscorlib]System.DateTime
      IL_00a2:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_00a7:  ldloc.0
      IL_00a8:  ldstr      " Event ID: {0}"
      IL_00ad:  ldloc.1
      IL_00ae:  callvirt   instance class [System]System.Diagnostics.EventLogEntryCollection [System]System.Diagnostics.EventLog::get_Entries()
      IL_00b3:  ldloc.s    V_4
      IL_00b5:  callvirt   instance class [System]System.Diagnostics.EventLogEntry [System]System.Diagnostics.EventLogEntryCollection::get_Item(int32)
      IL_00ba:  callvirt   instance int64 [System]System.Diagnostics.EventLogEntry::get_InstanceId()
      IL_00bf:  box        [mscorlib]System.Int64
      IL_00c4:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_00c9:  ldloc.0
      IL_00ca:  ldstr      " User: {0}"
      IL_00cf:  ldloc.1
      IL_00d0:  callvirt   instance class [System]System.Diagnostics.EventLogEntryCollection [System]System.Diagnostics.EventLog::get_Entries()
      IL_00d5:  ldloc.s    V_4
      IL_00d7:  callvirt   instance class [System]System.Diagnostics.EventLogEntry [System]System.Diagnostics.EventLogEntryCollection::get_Item(int32)
      IL_00dc:  callvirt   instance string [System]System.Diagnostics.EventLogEntry::get_UserName()
      IL_00e1:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_00e6:  ldloc.0
      IL_00e7:  ldstr      " Description:"
      IL_00ec:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
      IL_00f1:  ldloc.0
      IL_00f2:  ldstr      "{0}"
      IL_00f7:  ldloc.1
      IL_00f8:  callvirt   instance class [System]System.Diagnostics.EventLogEntryCollection [System]System.Diagnostics.EventLog::get_Entries()
      IL_00fd:  ldloc.s    V_4
      IL_00ff:  callvirt   instance class [System]System.Diagnostics.EventLogEntry [System]System.Diagnostics.EventLogEntryCollection::get_Item(int32)
      IL_0104:  callvirt   instance string [System]System.Diagnostics.EventLogEntry::get_Message()
      IL_0109:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_010e:  ldloc.0
      IL_010f:  ldstr      ""
      IL_0114:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
      IL_0119:  ldloc.s    V_4
      IL_011b:  ldc.i4.1
      IL_011c:  add
      IL_011d:  stloc.s    V_4
      IL_011f:  ldloc.s    V_4
      IL_0121:  ldloc.2
      IL_0122:  blt        IL_004a

      IL_0127:  ldloc.0
      IL_0128:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_012d:  leave.s    IL_0139

    }  // end .try
    finally
    {
      IL_012f:  ldloc.1
      IL_0130:  brfalse.s  IL_0138

      IL_0132:  ldloc.1
      IL_0133:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_0138:  endfinally
    }  // end handler
    IL_0139:  ret
  } // end of method NativeMethods::DumpEventLogs

  .method assembly hidebysig static void 
          DumpHyperVLogs(string outPath,
                         string tempPath) cil managed
  {
    // Code size       151 (0x97)
    .maxstack  4
    .locals init (string V_0,
             string V_1)
    IL_0000:  ldstr      "In DumpHyperVLogs"
    IL_0005:  ldc.i4.0
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0010:  ldarg.0
    IL_0011:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
    IL_0016:  ldstr      "wevtutil.exe"
    IL_001b:  stloc.0
    IL_001c:  ldstr      "qe \"Microsoft-Windows-Hyper-V-Compute-Admin\" /f:text"
    IL_0021:  stloc.1
    IL_0022:  ldloc.0
    IL_0023:  ldloc.1
    IL_0024:  ldarg.1
    IL_0025:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                            string,
                                                                            string)
    IL_002a:  dup
    IL_002b:  ldstr      "Dumping Microsoft-Windows-Hyper-V-Compute-Admin logs\n"
    IL_0030:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_0035:  dup
    IL_0036:  ldarg.1
    IL_0037:  call       string [mscorlib]System.IO.File::ReadAllText(string)
    IL_003c:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
    IL_0041:  ldstr      "qe \"Microsoft-Windows-Hyper-V-Worker-Admin\" /f:text"
    IL_0046:  stloc.1
    IL_0047:  ldloc.0
    IL_0048:  ldloc.1
    IL_0049:  ldarg.1
    IL_004a:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                            string,
                                                                            string)
    IL_004f:  dup
    IL_0050:  ldstr      "Dumping Microsoft-Windows-Hyper-V-Worker-Admin logs \n"
    IL_0055:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_005a:  dup
    IL_005b:  ldarg.1
    IL_005c:  call       string [mscorlib]System.IO.File::ReadAllText(string)
    IL_0061:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
    IL_0066:  ldstr      "qe \"Microsoft-Windows-Host-Network-Service-Admin\" /f:text"
    IL_006b:  stloc.1
    IL_006c:  ldloc.0
    IL_006d:  ldloc.1
    IL_006e:  ldarg.1
    IL_006f:  call       void VPhantom.LogCollector.NativeMethods::RunCmd(string,
                                                                            string,
                                                                            string)
    IL_0074:  dup
    IL_0075:  ldstr      "Dumping Microsoft-Windows-Host-Network-Service-Admin \n"
    IL_007a:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_007f:  dup
    IL_0080:  ldarg.1
    IL_0081:  call       string [mscorlib]System.IO.File::ReadAllText(string)
    IL_0086:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
    IL_008b:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
    IL_0090:  ldarg.1
    IL_0091:  call       void [mscorlib]System.IO.File::Delete(string)
    IL_0096:  ret
  } // end of method NativeMethods::DumpHyperVLogs

  .method assembly hidebysig static void 
          DumpHotfixInfo(string outPath) cil managed
  {
    // Code size       112 (0x70)
    .maxstack  3
    .locals init (class [System.Management]System.Management.ManagementObjectCollection V_0,
             class [mscorlib]System.IO.StreamWriter V_1,
             class [System.Management]System.Management.ManagementObjectSearcher V_2,
             class [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator V_3)
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
    IL_0006:  stloc.1
    IL_0007:  ldstr      "SELECT * FROM Win32_QuickFixEngineering"
    IL_000c:  newobj     instance void [System.Management]System.Management.ManagementObjectSearcher::.ctor(string)
    IL_0011:  stloc.2
    .try
    {
      IL_0012:  ldloc.2
      IL_0013:  callvirt   instance class [System.Management]System.Management.ManagementObjectCollection [System.Management]System.Management.ManagementObjectSearcher::Get()
      IL_0018:  stloc.0
      IL_0019:  ldloc.1
      IL_001a:  ldstr      "{0} Hotfixes Applied"
      IL_001f:  ldloc.0
      IL_0020:  callvirt   instance int32 [System.Management]System.Management.ManagementObjectCollection::get_Count()
      IL_0025:  box        [mscorlib]System.Int32
      IL_002a:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_002f:  ldloc.0
      IL_0030:  callvirt   instance class [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator [System.Management]System.Management.ManagementObjectCollection::GetEnumerator()
      IL_0035:  stloc.3
      .try
      {
        IL_0036:  br.s       IL_0049

        IL_0038:  ldloc.3
        IL_0039:  callvirt   instance class [System.Management]System.Management.ManagementBaseObject [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator::get_Current()
        IL_003e:  castclass  [System.Management]System.Management.ManagementObject
        IL_0043:  ldloc.1
        IL_0044:  call       void VPhantom.LogCollector.NativeMethods::DumpHotfixDetails(class [System.Management]System.Management.ManagementObject,
                                                                                           class [mscorlib]System.IO.StreamWriter)
        IL_0049:  ldloc.3
        IL_004a:  callvirt   instance bool [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator::MoveNext()
        IL_004f:  brtrue.s   IL_0038

        IL_0051:  leave.s    IL_005d

      }  // end .try
      finally
      {
        IL_0053:  ldloc.3
        IL_0054:  brfalse.s  IL_005c

        IL_0056:  ldloc.3
        IL_0057:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_005c:  endfinally
      }  // end handler
      IL_005d:  ldloc.1
      IL_005e:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_0063:  leave.s    IL_006f

    }  // end .try
    finally
    {
      IL_0065:  ldloc.2
      IL_0066:  brfalse.s  IL_006e

      IL_0068:  ldloc.2
      IL_0069:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_006e:  endfinally
    }  // end handler
    IL_006f:  ret
  } // end of method NativeMethods::DumpHotfixInfo

  .method private hidebysig static void  DumpHotfixDetails(class [System.Management]System.Management.ManagementObject obj,
                                                           class [mscorlib]System.IO.StreamWriter writer) cil managed
  {
    // Code size       34 (0x22)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldstr      "{0} - {1}"
    IL_0006:  ldarg.0
    IL_0007:  ldstr      "HotFixID"
    IL_000c:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_0011:  ldarg.0
    IL_0012:  ldstr      "Description"
    IL_0017:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_001c:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                 object,
                                                                                 object)
    IL_0021:  ret
  } // end of method NativeMethods::DumpHotfixDetails

  .method assembly hidebysig static void 
          DumpProcessList(string outPath) cil managed
  {
    // Code size       566 (0x236)
    .maxstack  5
    .locals init (class [mscorlib]System.IO.StreamWriter V_0,
             class [System.Management]System.Management.ManagementObjectSearcher V_1,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,float64> V_2,
             float64 V_3,
             valuetype [mscorlib]System.DateTime V_4,
             valuetype [mscorlib]System.DateTime V_5,
             valuetype [mscorlib]System.TimeSpan V_6,
             class [System]System.Diagnostics.Process[] V_7,
             int32 V_8,
             class [System]System.Diagnostics.Process V_9,
             int32 V_10,
             native uint V_11,
             uint32 V_12,
             float64 V_13,
             valuetype [mscorlib]System.TimeSpan V_14,
             valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,float64> V_15,
             valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,float64> V_16,
             class [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator V_17)
    IL_0000:  ldstr      "In DumpProcessList"
    IL_0005:  ldc.i4.0
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0010:  ldarg.0
    IL_0011:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
    IL_0016:  stloc.0
    .try
    {
      IL_0017:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,float64>::.ctor()
      IL_001c:  stloc.2
      IL_001d:  ldc.r8     0.0
      IL_0026:  stloc.3
      IL_0027:  ldloca.s   V_4
      IL_0029:  initobj    [mscorlib]System.DateTime
      IL_002f:  ldloca.s   V_6
      IL_0031:  initobj    [mscorlib]System.TimeSpan
      IL_0037:  call       class [System]System.Diagnostics.Process[] [System]System.Diagnostics.Process::GetProcesses()
      IL_003c:  stloc.s    V_7
      IL_003e:  ldc.i4.0
      IL_003f:  stloc.s    V_8
      IL_0041:  br         IL_0149

      IL_0046:  ldloc.s    V_7
      IL_0048:  ldloc.s    V_8
      IL_004a:  ldelem.ref
      IL_004b:  stloc.s    V_9
      IL_004d:  ldloc.s    V_9
      IL_004f:  callvirt   instance int32 [System]System.Diagnostics.Process::get_Id()
      IL_0054:  ldc.i4.0
      IL_0055:  ble        IL_0143

      IL_005a:  ldc.i4.2
      IL_005b:  stloc.s    V_10
      IL_005d:  br         IL_013b

      IL_0062:  ldsfld     uint32 VPhantom.LogCollector.NativeMethods::PROCESS_QUERY_LIMITED_INFORMATION
      IL_0067:  ldc.i4.0
      IL_0068:  ldloc.s    V_9
      IL_006a:  callvirt   instance int32 [System]System.Diagnostics.Process::get_Id()
      IL_006f:  call       native uint VPhantom.LogCollector.NativeMethods::OpenProcess(uint32,
                                                                                          bool,
                                                                                          uint32)
      IL_0074:  stloc.s    V_11
      IL_0076:  ldloc.s    V_11
      IL_0078:  ldsfld     native uint [mscorlib]System.UIntPtr::Zero
      IL_007d:  call       bool [mscorlib]System.UIntPtr::op_Inequality(native uint,
                                                                        native uint)
      IL_0082:  brfalse    IL_0143

      IL_0087:  ldloc.s    V_11
      IL_0089:  ldloca.s   V_12
      IL_008b:  call       bool VPhantom.LogCollector.NativeMethods::GetExitCodeProcess(native uint,
                                                                                          uint32&)
      IL_0090:  brfalse.s  IL_010f

      IL_0092:  ldloc.s    V_12
      IL_0094:  ldsfld     uint32 VPhantom.LogCollector.NativeMethods::STILL_ACTIVE
      IL_0099:  bne.un.s   IL_010f

      .try
      {
        IL_009b:  ldloc.s    V_10
        IL_009d:  ldc.i4.2
        IL_009e:  bne.un.s   IL_00b2

        IL_00a0:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
        IL_00a5:  stloc.s    V_4
        IL_00a7:  ldloc.s    V_9
        IL_00a9:  callvirt   instance valuetype [mscorlib]System.TimeSpan [System]System.Diagnostics.Process::get_TotalProcessorTime()
        IL_00ae:  stloc.s    V_6
        IL_00b0:  br.s       IL_010a

        IL_00b2:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
        IL_00b7:  stloc.s    V_5
        IL_00b9:  ldloc.s    V_9
        IL_00bb:  callvirt   instance valuetype [mscorlib]System.TimeSpan [System]System.Diagnostics.Process::get_TotalProcessorTime()
        IL_00c0:  ldloc.s    V_6
        IL_00c2:  call       valuetype [mscorlib]System.TimeSpan [mscorlib]System.TimeSpan::op_Subtraction(valuetype [mscorlib]System.TimeSpan,
                                                                                                           valuetype [mscorlib]System.TimeSpan)
        IL_00c7:  stloc.s    V_14
        IL_00c9:  ldloca.s   V_14
        IL_00cb:  call       instance float64 [mscorlib]System.TimeSpan::get_TotalMilliseconds()
        IL_00d0:  ldc.r8     100.
        IL_00d9:  mul
        IL_00da:  ldloc.s    V_5
        IL_00dc:  ldloc.s    V_4
        IL_00de:  call       valuetype [mscorlib]System.TimeSpan [mscorlib]System.DateTime::op_Subtraction(valuetype [mscorlib]System.DateTime,
                                                                                                           valuetype [mscorlib]System.DateTime)
        IL_00e3:  stloc.s    V_14
        IL_00e5:  ldloca.s   V_14
        IL_00e7:  call       instance float64 [mscorlib]System.TimeSpan::get_TotalMilliseconds()
        IL_00ec:  call       int32 [mscorlib]System.Environment::get_ProcessorCount()
        IL_00f1:  conv.r8
        IL_00f2:  mul
        IL_00f3:  div
        IL_00f4:  stloc.s    V_13
        IL_00f6:  ldloc.3
        IL_00f7:  ldloc.s    V_13
        IL_00f9:  add
        IL_00fa:  stloc.3
        IL_00fb:  ldloc.2
        IL_00fc:  ldloc.s    V_9
        IL_00fe:  callvirt   instance string [System]System.Diagnostics.Process::get_ProcessName()
        IL_0103:  ldloc.s    V_13
        IL_0105:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,float64>::Add(!0,
                                                                                                                        !1)
        IL_010a:  leave.s    IL_012b

      }  // end .try
      catch [mscorlib]System.Object 
      {
        IL_010c:  pop
        IL_010d:  leave.s    IL_0143

      }  // end handler
      IL_010f:  ldstr      "Error dumping process info: {0}"
      IL_0114:  ldc.i4.1
      IL_0115:  newarr     [mscorlib]System.Object
      IL_011a:  dup
      IL_011b:  ldc.i4.0
      IL_011c:  ldloc.s    V_9
      IL_011e:  callvirt   instance string [System]System.Diagnostics.Process::get_ProcessName()
      IL_0123:  stelem.ref
      IL_0124:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0129:  br.s       IL_0143

      IL_012b:  ldloc.s    V_10
      IL_012d:  ldc.i4.1
      IL_012e:  sub
      IL_012f:  stloc.s    V_10
      IL_0131:  ldc.i4     0xc8
      IL_0136:  call       void [mscorlib]System.Threading.Thread::Sleep(int32)
      IL_013b:  ldloc.s    V_10
      IL_013d:  ldc.i4.0
      IL_013e:  bgt        IL_0062

      IL_0143:  ldloc.s    V_8
      IL_0145:  ldc.i4.1
      IL_0146:  add
      IL_0147:  stloc.s    V_8
      IL_0149:  ldloc.s    V_8
      IL_014b:  ldloc.s    V_7
      IL_014d:  ldlen
      IL_014e:  conv.i4
      IL_014f:  blt        IL_0046

      IL_0154:  ldloc.0
      IL_0155:  ldstr      "Total CPU Usage: {0:0.00000}%"
      IL_015a:  ldloc.3
      IL_015b:  box        [mscorlib]System.Double
      IL_0160:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object)
      IL_0165:  ldloc.0
      IL_0166:  ldstr      ""
      IL_016b:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
      IL_0170:  ldloc.2
      IL_0171:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string,float64>::GetEnumerator()
      IL_0176:  stloc.s    V_15
      .try
      {
        IL_0178:  br.s       IL_01b7

        IL_017a:  ldloca.s   V_15
        IL_017c:  call       instance valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<!0,!1> valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,float64>::get_Current()
        IL_0181:  stloc.s    V_16
        IL_0183:  ldloc.0
        IL_0184:  ldstr      "Process:    {0}"
        IL_0189:  ldloca.s   V_16
        IL_018b:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,float64>::get_Key()
        IL_0190:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                     object)
        IL_0195:  ldloc.0
        IL_0196:  ldstr      "CPU Usage:    {0:0.00000}%"
        IL_019b:  ldloca.s   V_16
        IL_019d:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,float64>::get_Value()
        IL_01a2:  box        [mscorlib]System.Double
        IL_01a7:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                     object)
        IL_01ac:  ldloc.0
        IL_01ad:  ldstr      ""
        IL_01b2:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_01b7:  ldloca.s   V_15
        IL_01b9:  call       instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,float64>::MoveNext()
        IL_01be:  brtrue.s   IL_017a

        IL_01c0:  leave.s    IL_01d0

      }  // end .try
      finally
      {
        IL_01c2:  ldloca.s   V_15
        IL_01c4:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,float64>
        IL_01ca:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_01cf:  endfinally
      }  // end handler
      IL_01d0:  leave.s    IL_01d5

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_01d2:  pop
      IL_01d3:  leave.s    IL_01d5

    }  // end handler
    IL_01d5:  ldstr      "SELECT * FROM Win32_Process"
    IL_01da:  newobj     instance void [System.Management]System.Management.ManagementObjectSearcher::.ctor(string)
    IL_01df:  stloc.1
    .try
    {
      IL_01e0:  ldloc.1
      IL_01e1:  callvirt   instance class [System.Management]System.Management.ManagementObjectCollection [System.Management]System.Management.ManagementObjectSearcher::Get()
      IL_01e6:  callvirt   instance class [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator [System.Management]System.Management.ManagementObjectCollection::GetEnumerator()
      IL_01eb:  stloc.s    V_17
      .try
      {
        IL_01ed:  br.s       IL_020c

        IL_01ef:  ldloc.s    V_17
        IL_01f1:  callvirt   instance class [System.Management]System.Management.ManagementBaseObject [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator::get_Current()
        IL_01f6:  castclass  [System.Management]System.Management.ManagementObject
        IL_01fb:  ldloc.0
        IL_01fc:  ldstr      ""
        IL_0201:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_0206:  ldloc.0
        IL_0207:  call       void VPhantom.LogCollector.NativeMethods::DumpProcess(class [System.Management]System.Management.ManagementObject,
                                                                                     class [mscorlib]System.IO.StreamWriter)
        IL_020c:  ldloc.s    V_17
        IL_020e:  callvirt   instance bool [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator::MoveNext()
        IL_0213:  brtrue.s   IL_01ef

        IL_0215:  leave.s    IL_0223

      }  // end .try
      finally
      {
        IL_0217:  ldloc.s    V_17
        IL_0219:  brfalse.s  IL_0222

        IL_021b:  ldloc.s    V_17
        IL_021d:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_0222:  endfinally
      }  // end handler
      IL_0223:  ldloc.0
      IL_0224:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_0229:  leave.s    IL_0235

    }  // end .try
    finally
    {
      IL_022b:  ldloc.1
      IL_022c:  brfalse.s  IL_0234

      IL_022e:  ldloc.1
      IL_022f:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_0234:  endfinally
    }  // end handler
    IL_0235:  ret
  } // end of method NativeMethods::DumpProcessList

  .method assembly hidebysig static void 
          DumpProcess(class [System.Management]System.Management.ManagementObject o,
                      class [mscorlib]System.IO.StreamWriter w) cil managed
  {
    // Code size       398 (0x18e)
    .maxstack  4
    .locals init (string V_0,
             int64 V_1)
    IL_0000:  ldarg.0
    IL_0001:  ldstr      "Name"
    IL_0006:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_000b:  stloc.0
    IL_000c:  ldarg.1
    IL_000d:  ldstr      "Name:        "
    IL_0012:  ldloc.0
    IL_0013:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0018:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_001d:  ldarg.1
    IL_001e:  ldstr      "Path:        "
    IL_0023:  ldarg.0
    IL_0024:  ldstr      "ExecutablePath"
    IL_0029:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_002e:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0033:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_0038:  ldarg.1
    IL_0039:  ldstr      "Command:     "
    IL_003e:  ldarg.0
    IL_003f:  ldstr      "CommandLine"
    IL_0044:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_0049:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_004e:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_0053:  ldarg.1
    IL_0054:  ldstr      "PID:         "
    IL_0059:  ldarg.0
    IL_005a:  ldstr      "ProcessId"
    IL_005f:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_0064:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0069:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_006e:  ldarg.1
    IL_006f:  ldstr      "User:        "
    IL_0074:  ldarg.0
    IL_0075:  ldloc.0
    IL_0076:  call       string VPhantom.LogCollector.NativeMethods::GetProcessOwner(class [System.Management]System.Management.ManagementObject,
                                                                                       string)
    IL_007b:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0080:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_0085:  ldarg.1
    IL_0086:  ldstr      "Session:     "
    IL_008b:  ldarg.0
    IL_008c:  ldstr      "SessionId"
    IL_0091:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_0096:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_009b:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_00a0:  ldarg.1
    IL_00a1:  ldstr      "Threads:     "
    IL_00a6:  ldarg.0
    IL_00a7:  ldstr      "ThreadCount"
    IL_00ac:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_00b1:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_00b6:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_00bb:  ldarg.1
    IL_00bc:  ldstr      "Handles:     "
    IL_00c1:  ldarg.0
    IL_00c2:  ldstr      "HandleCount"
    IL_00c7:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_00cc:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_00d1:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_00d6:  ldarg.1
    IL_00d7:  ldstr      "Memory (KB): "
    IL_00dc:  ldarg.0
    IL_00dd:  ldstr      "WorkingSetSize"
    IL_00e2:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_00e7:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_00ec:  call       int64 [mscorlib]System.Int64::Parse(string,
                                                             class [mscorlib]System.IFormatProvider)
    IL_00f1:  ldc.i4     0x400
    IL_00f6:  conv.i8
    IL_00f7:  div
    IL_00f8:  stloc.1
    IL_00f9:  ldloca.s   V_1
    IL_00fb:  call       instance string [mscorlib]System.Int64::ToString()
    IL_0100:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0105:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_010a:  ldarg.1
    IL_010b:  ldstr      "Peak (KB):   "
    IL_0110:  ldarg.0
    IL_0111:  ldstr      "PeakWorkingSetSize"
    IL_0116:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_011b:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0120:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_0125:  ldarg.1
    IL_0126:  ldstr      "User (ms):   "
    IL_012b:  ldarg.0
    IL_012c:  ldstr      "UserModeTime"
    IL_0131:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_0136:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_013b:  call       int64 [mscorlib]System.Int64::Parse(string,
                                                             class [mscorlib]System.IFormatProvider)
    IL_0140:  ldc.i4     0x2710
    IL_0145:  conv.i8
    IL_0146:  div
    IL_0147:  stloc.1
    IL_0148:  ldloca.s   V_1
    IL_014a:  call       instance string [mscorlib]System.Int64::ToString()
    IL_014f:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0154:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_0159:  ldarg.1
    IL_015a:  ldstr      "Kernel (ms): "
    IL_015f:  ldarg.0
    IL_0160:  ldstr      "KernelModeTime"
    IL_0165:  call       string VPhantom.LogCollector.NativeMethods::GetProperty(class [System.Management]System.Management.ManagementObject,
                                                                                   string)
    IL_016a:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_016f:  call       int64 [mscorlib]System.Int64::Parse(string,
                                                             class [mscorlib]System.IFormatProvider)
    IL_0174:  ldc.i4     0x2710
    IL_0179:  conv.i8
    IL_017a:  div
    IL_017b:  stloc.1
    IL_017c:  ldloca.s   V_1
    IL_017e:  call       instance string [mscorlib]System.Int64::ToString()
    IL_0183:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0188:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
    IL_018d:  ret
  } // end of method NativeMethods::DumpProcess

  .method assembly hidebysig static void 
          DumpStartupPrograms(string outPath) cil managed
  {
    // Code size       228 (0xe4)
    .maxstack  4
    .locals init (class [System.Management]System.Management.ManagementClass V_0,
             class [mscorlib]System.IO.StreamWriter V_1,
             class [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator V_2,
             class [System.Management]System.Management.ManagementObject V_3)
    IL_0000:  ldstr      "Win32_StartupCommand"
    IL_0005:  newobj     instance void [System.Management]System.Management.ManagementClass::.ctor(string)
    IL_000a:  stloc.0
    .try
    {
      IL_000b:  ldloc.0
      IL_000c:  callvirt   instance class [System.Management]System.Management.ManagementObjectCollection [System.Management]System.Management.ManagementClass::GetInstances()
      IL_0011:  ldarg.0
      IL_0012:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
      IL_0017:  stloc.1
      IL_0018:  callvirt   instance class [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator [System.Management]System.Management.ManagementObjectCollection::GetEnumerator()
      IL_001d:  stloc.2
      .try
      {
        IL_001e:  br         IL_00ba

        IL_0023:  ldloc.2
        IL_0024:  callvirt   instance class [System.Management]System.Management.ManagementBaseObject [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator::get_Current()
        IL_0029:  castclass  [System.Management]System.Management.ManagementObject
        IL_002e:  stloc.3
        IL_002f:  ldloc.1
        IL_0030:  ldstr      "Application Name: "
        IL_0035:  ldloc.3
        IL_0036:  ldstr      "Name"
        IL_003b:  callvirt   instance object [System.Management]System.Management.ManagementBaseObject::get_Item(string)
        IL_0040:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0045:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_004a:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_004f:  ldloc.1
        IL_0050:  ldstr      "Application Location: "
        IL_0055:  ldloc.3
        IL_0056:  ldstr      "Location"
        IL_005b:  callvirt   instance object [System.Management]System.Management.ManagementBaseObject::get_Item(string)
        IL_0060:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0065:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_006a:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_006f:  ldloc.1
        IL_0070:  ldstr      "Application Command: "
        IL_0075:  ldloc.3
        IL_0076:  ldstr      "Command"
        IL_007b:  callvirt   instance object [System.Management]System.Management.ManagementBaseObject::get_Item(string)
        IL_0080:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0085:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_008a:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_008f:  ldloc.1
        IL_0090:  ldstr      "User: "
        IL_0095:  ldloc.3
        IL_0096:  ldstr      "User"
        IL_009b:  callvirt   instance object [System.Management]System.Management.ManagementBaseObject::get_Item(string)
        IL_00a0:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_00a5:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_00aa:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_00af:  ldloc.1
        IL_00b0:  ldstr      ""
        IL_00b5:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string)
        IL_00ba:  ldloc.2
        IL_00bb:  callvirt   instance bool [System.Management]System.Management.ManagementObjectCollection/ManagementObjectEnumerator::MoveNext()
        IL_00c0:  brtrue     IL_0023

        IL_00c5:  leave.s    IL_00d1

      }  // end .try
      finally
      {
        IL_00c7:  ldloc.2
        IL_00c8:  brfalse.s  IL_00d0

        IL_00ca:  ldloc.2
        IL_00cb:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00d0:  endfinally
      }  // end handler
      IL_00d1:  ldloc.1
      IL_00d2:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_00d7:  leave.s    IL_00e3

    }  // end .try
    finally
    {
      IL_00d9:  ldloc.0
      IL_00da:  brfalse.s  IL_00e2

      IL_00dc:  ldloc.0
      IL_00dd:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_00e2:  endfinally
    }  // end handler
    IL_00e3:  ret
  } // end of method NativeMethods::DumpStartupPrograms

  .method private hidebysig static string 
          GetProcessOwner(class [System.Management]System.Management.ManagementObject obj,
                          string name) cil managed
  {
    // Code size       110 (0x6e)
    .maxstack  5
    .locals init (string[] V_0,
             object[] V_1,
             string V_2,
             class [mscorlib]System.Exception V_3)
    .try
    {
      IL_0000:  ldc.i4.2
      IL_0001:  newarr     [mscorlib]System.String
      IL_0006:  dup
      IL_0007:  ldc.i4.0
      IL_0008:  ldstr      ""
      IL_000d:  stelem.ref
      IL_000e:  dup
      IL_000f:  ldc.i4.1
      IL_0010:  ldstr      ""
      IL_0015:  stelem.ref
      IL_0016:  stloc.0
      IL_0017:  ldarg.0
      IL_0018:  ldstr      "GetOwner"
      IL_001d:  ldloc.0
      IL_001e:  stloc.1
      IL_001f:  ldloc.1
      IL_0020:  callvirt   instance object [System.Management]System.Management.ManagementObject::InvokeMethod(string,
                                                                                                               object[])
      IL_0025:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
      IL_002a:  call       int32 [mscorlib]System.Convert::ToInt32(object,
                                                                   class [mscorlib]System.IFormatProvider)
      IL_002f:  brtrue.s   IL_0044

      IL_0031:  ldloc.0
      IL_0032:  ldc.i4.1
      IL_0033:  ldelem.ref
      IL_0034:  ldstr      "\\"
      IL_0039:  ldloc.0
      IL_003a:  ldc.i4.0
      IL_003b:  ldelem.ref
      IL_003c:  call       string [mscorlib]System.String::Concat(string,
                                                                  string,
                                                                  string)
      IL_0041:  stloc.2
      IL_0042:  leave.s    IL_006c

      IL_0044:  leave.s    IL_0066

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0046:  stloc.3
      IL_0047:  ldstr      "Error occured while getting process owner of {0}, Ex: {1}"
      IL_004c:  ldc.i4.2
      IL_004d:  newarr     [mscorlib]System.Object
      IL_0052:  dup
      IL_0053:  ldc.i4.0
      IL_0054:  ldarg.1
      IL_0055:  stelem.ref
      IL_0056:  dup
      IL_0057:  ldc.i4.1
      IL_0058:  ldloc.3
      IL_0059:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_005e:  stelem.ref
      IL_005f:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0064:  leave.s    IL_0066

    }  // end handler
    IL_0066:  ldstr      ""
    IL_006b:  ret

    IL_006c:  ldloc.2
    IL_006d:  ret
  } // end of method NativeMethods::GetProcessOwner

  .method assembly hidebysig static string 
          GetProperty(class [System.Management]System.Management.ManagementObject obj,
                      string name) cil managed
  {
    // Code size       24 (0x18)
    .maxstack  2
    .locals init (object V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  callvirt   instance object [System.Management]System.Management.ManagementBaseObject::GetPropertyValue(string)
    IL_0007:  stloc.0
    IL_0008:  ldloc.0
    IL_0009:  brtrue.s   IL_0011

    IL_000b:  ldstr      ""
    IL_0010:  ret

    IL_0011:  ldloc.0
    IL_0012:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0017:  ret
  } // end of method NativeMethods::GetProperty

  .method assembly hidebysig static void 
          CopyRecursive(string srcPath,
                        string dstPath) cil managed
  {
    // Code size       185 (0xb9)
    .maxstack  5
    .locals init (class [mscorlib]System.IO.DirectoryInfo V_0,
             class [mscorlib]System.IO.DirectoryInfo[] V_1,
             int32 V_2,
             class [mscorlib]System.IO.DirectoryInfo V_3,
             class [mscorlib]System.IO.FileInfo[] V_4,
             class [mscorlib]System.IO.FileInfo V_5,
             class [mscorlib]System.Exception V_6)
    IL_0000:  ldarg.1
    IL_0001:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_0006:  brtrue.s   IL_000f

    IL_0008:  ldarg.1
    IL_0009:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
    IL_000e:  pop
    IL_000f:  ldstr      "Copying files from {0}"
    IL_0014:  ldc.i4.1
    IL_0015:  newarr     [mscorlib]System.Object
    IL_001a:  dup
    IL_001b:  ldc.i4.0
    IL_001c:  ldarg.0
    IL_001d:  stelem.ref
    IL_001e:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_0023:  ldarg.0
    IL_0024:  newobj     instance void [mscorlib]System.IO.DirectoryInfo::.ctor(string)
    IL_0029:  stloc.0
    IL_002a:  ldloc.0
    IL_002b:  callvirt   instance class [mscorlib]System.IO.DirectoryInfo[] [mscorlib]System.IO.DirectoryInfo::GetDirectories()
    IL_0030:  stloc.1
    IL_0031:  ldc.i4.0
    IL_0032:  stloc.2
    IL_0033:  br.s       IL_005a

    IL_0035:  ldloc.1
    IL_0036:  ldloc.2
    IL_0037:  ldelem.ref
    IL_0038:  stloc.3
    IL_0039:  ldarg.0
    IL_003a:  ldloc.3
    IL_003b:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_0040:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0045:  ldarg.1
    IL_0046:  ldloc.3
    IL_0047:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_004c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0051:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                   string)
    IL_0056:  ldloc.2
    IL_0057:  ldc.i4.1
    IL_0058:  add
    IL_0059:  stloc.2
    IL_005a:  ldloc.2
    IL_005b:  ldloc.1
    IL_005c:  ldlen
    IL_005d:  conv.i4
    IL_005e:  blt.s      IL_0035

    IL_0060:  ldloc.0
    IL_0061:  callvirt   instance class [mscorlib]System.IO.FileInfo[] [mscorlib]System.IO.DirectoryInfo::GetFiles()
    IL_0066:  stloc.s    V_4
    IL_0068:  ldc.i4.0
    IL_0069:  stloc.2
    IL_006a:  br.s       IL_00b1

    IL_006c:  ldloc.s    V_4
    IL_006e:  ldloc.2
    IL_006f:  ldelem.ref
    IL_0070:  stloc.s    V_5
    .try
    {
      IL_0072:  ldloc.s    V_5
      IL_0074:  ldarg.1
      IL_0075:  ldloc.s    V_5
      IL_0077:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
      IL_007c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0081:  ldc.i4.1
      IL_0082:  callvirt   instance class [mscorlib]System.IO.FileInfo [mscorlib]System.IO.FileInfo::CopyTo(string,
                                                                                                            bool)
      IL_0087:  pop
      IL_0088:  leave.s    IL_00ad

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_008a:  stloc.s    V_6
      IL_008c:  ldstr      "error in copy file {0} with exception: {1}"
      IL_0091:  ldc.i4.2
      IL_0092:  newarr     [mscorlib]System.Object
      IL_0097:  dup
      IL_0098:  ldc.i4.0
      IL_0099:  ldloc.s    V_5
      IL_009b:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
      IL_00a0:  stelem.ref
      IL_00a1:  dup
      IL_00a2:  ldc.i4.1
      IL_00a3:  ldloc.s    V_6
      IL_00a5:  stelem.ref
      IL_00a6:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_00ab:  leave.s    IL_00ad

    }  // end handler
    IL_00ad:  ldloc.2
    IL_00ae:  ldc.i4.1
    IL_00af:  add
    IL_00b0:  stloc.2
    IL_00b1:  ldloc.2
    IL_00b2:  ldloc.s    V_4
    IL_00b4:  ldlen
    IL_00b5:  conv.i4
    IL_00b6:  blt.s      IL_006c

    IL_00b8:  ret
  } // end of method NativeMethods::CopyRecursive

  .method assembly hidebysig static void 
          CreateZipFile(string dir,
                        string installDir) cil managed
  {
    // Code size       174 (0xae)
    .maxstack  5
    .locals init (string V_0,
             string V_1,
             string V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  ldstr      "Creating zip file"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       string [mscorlib]System.Environment::get_CurrentDirectory()
    IL_000f:  stloc.0
    IL_0010:  ldarg.0
    IL_0011:  call       void [mscorlib]System.Environment::set_CurrentDirectory(string)
    IL_0016:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_001b:  ldstr      "VPhantom-Support.7z"
    IL_0020:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0025:  stloc.1
    .try
    {
      IL_0026:  ldarg.1
      IL_0027:  ldstr      "7zr.exe"
      IL_002c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0031:  ldstr      "a archive.zip -m0=LZMA:a=1 *"
      IL_0036:  stloc.2
      IL_0037:  call       void VPhantom.LogCollector.LogWriter::Close()
      IL_003c:  ldloc.2
      IL_003d:  ldc.i4.0
      IL_003e:  call       class [System]System.Diagnostics.Process ['VP-Common']VPhantom.Common.ProcessUtils::GetProcessObject(string,
                                                                                                                                  string,
                                                                                                                                  bool)
      IL_0043:  dup
      IL_0044:  callvirt   instance bool [System]System.Diagnostics.Process::Start()
      IL_0049:  pop
      IL_004a:  callvirt   instance void [System]System.Diagnostics.Process::WaitForExit()
      IL_004f:  ldloc.1
      IL_0050:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_0055:  brfalse.s  IL_005d

      IL_0057:  ldloc.1
      IL_0058:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_005d:  ldstr      "archive.zip"
      IL_0062:  ldloc.1
      IL_0063:  call       void [mscorlib]System.IO.File::Move(string,
                                                               string)
      IL_0068:  ldstr      "Zip at {0}"
      IL_006d:  ldc.i4.1
      IL_006e:  newarr     [mscorlib]System.Object
      IL_0073:  dup
      IL_0074:  ldc.i4.0
      IL_0075:  ldloc.1
      IL_0076:  stelem.ref
      IL_0077:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_007c:  leave.s    IL_00ad

    }  // end .try
    finally
    {
      IL_007e:  ldloc.0
      IL_007f:  call       void [mscorlib]System.Environment::set_CurrentDirectory(string)
      .try
      {
        IL_0084:  ldarg.0
        IL_0085:  call       bool [mscorlib]System.IO.Directory::Exists(string)
        IL_008a:  brfalse.s  IL_0093

        IL_008c:  ldarg.0
        IL_008d:  ldc.i4.1
        IL_008e:  call       void [mscorlib]System.IO.Directory::Delete(string,
                                                                        bool)
        IL_0093:  leave.s    IL_00ac

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_0095:  stloc.3
        IL_0096:  ldstr      "Exception while deleting dir in creating zip file. Ex: {0}"
        IL_009b:  ldc.i4.1
        IL_009c:  newarr     [mscorlib]System.Object
        IL_00a1:  dup
        IL_00a2:  ldc.i4.0
        IL_00a3:  ldloc.3
        IL_00a4:  stelem.ref
        IL_00a5:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                               object[])
        IL_00aa:  leave.s    IL_00ac

      }  // end handler
      IL_00ac:  endfinally
    }  // end handler
    IL_00ad:  ret
  } // end of method NativeMethods::CreateZipFile

  .method assembly hidebysig static void 
          CopyInstanceInfoFiles(string tmpDir) cil managed
  {
    // Code size       205 (0xcd)
    .maxstack  5
    .locals init (class [mscorlib]System.Collections.Generic.List`1<string> V_0,
             class [mscorlib]System.Exception V_1,
             valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string> V_2,
             string V_3,
             string V_4,
             string V_5,
             class [mscorlib]System.Exception V_6)
    IL_0000:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_0005:  stloc.0
    .try
    {
      IL_0006:  call       class [mscorlib]System.Collections.Generic.List`1<string> ['VP-Common']VPhantom.Common.ConfReader::get_VmList()
      IL_000b:  stloc.0
      IL_000c:  leave.s    IL_002a

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_000e:  stloc.1
      IL_000f:  ldstr      "Error in CollectVmLogs while reading ConfReader.VmList. Ex: {0}"
      IL_0014:  ldc.i4.1
      IL_0015:  newarr     [mscorlib]System.Object
      IL_001a:  dup
      IL_001b:  ldc.i4.0
      IL_001c:  ldloc.1
      IL_001d:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0022:  stelem.ref
      IL_0023:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_0028:  leave.s    IL_002a

    }  // end handler
    IL_002a:  ldloc.0
    IL_002b:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
    IL_0030:  stloc.2
    .try
    {
      IL_0031:  br.s       IL_00b0

      IL_0033:  ldloca.s   V_2
      IL_0035:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
      IL_003a:  stloc.3
      IL_003b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0040:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
      IL_0045:  ldloc.3
      IL_0046:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_004b:  ldstr      "AppCache"
      IL_0050:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0055:  ldstr      "AppCache.json"
      IL_005a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_005f:  stloc.s    V_4
      IL_0061:  ldarg.0
      IL_0062:  ldstr      "AppCache_"
      IL_0067:  ldloc.3
      IL_0068:  ldstr      ".json"
      IL_006d:  call       string [mscorlib]System.String::Concat(string,
                                                                  string,
                                                                  string)
      IL_0072:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0077:  stloc.s    V_5
      .try
      {
        IL_0079:  ldloc.s    V_4
        IL_007b:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_0080:  brfalse.s  IL_008c

        IL_0082:  ldloc.s    V_4
        IL_0084:  ldloc.s    V_5
        IL_0086:  ldc.i4.1
        IL_0087:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                 string,
                                                                 bool)
        IL_008c:  leave.s    IL_00b0

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_008e:  stloc.s    V_6
        IL_0090:  ldstr      "Failed to copy apps json file for VM: {0}, Ex: {1}"
        IL_0095:  ldc.i4.2
        IL_0096:  newarr     [mscorlib]System.Object
        IL_009b:  dup
        IL_009c:  ldc.i4.0
        IL_009d:  ldloc.3
        IL_009e:  stelem.ref
        IL_009f:  dup
        IL_00a0:  ldc.i4.1
        IL_00a1:  ldloc.s    V_6
        IL_00a3:  callvirt   instance string [mscorlib]System.Exception::get_Message()
        IL_00a8:  stelem.ref
        IL_00a9:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                           object[])
        IL_00ae:  leave.s    IL_00b0

      }  // end handler
      IL_00b0:  ldloca.s   V_2
      IL_00b2:  call       instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
      IL_00b7:  brtrue     IL_0033

      IL_00bc:  leave.s    IL_00cc

    }  // end .try
    finally
    {
      IL_00be:  ldloca.s   V_2
      IL_00c0:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
      IL_00c6:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_00cb:  endfinally
    }  // end handler
    IL_00cc:  ret
  } // end of method NativeMethods::CopyInstanceInfoFiles

  .method assembly hidebysig static void 
          CopyMimMetadataFile(string tmpDir) cil managed
  {
    // Code size       97 (0x61)
    .maxstack  5
    .locals init (string V_0,
             string V_1,
             class [mscorlib]System.Exception V_2)
    IL_0000:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0005:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
    IL_000a:  ldstr      "UserData"
    IL_000f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0014:  ldstr      "MimMetaData.json"
    IL_0019:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_001e:  stloc.0
    IL_001f:  ldarg.0
    IL_0020:  ldstr      "MimMetaData.json"
    IL_0025:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_002a:  stloc.1
    .try
    {
      IL_002b:  ldloc.0
      IL_002c:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_0031:  brfalse.s  IL_003a

      IL_0033:  ldloc.0
      IL_0034:  ldloc.1
      IL_0035:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string)
      IL_003a:  leave.s    IL_0060

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_003c:  stloc.2
      IL_003d:  ldstr      "Failed to copy MimMetaData.json file from Src: {0} to Dest: {1}, Ex: {2}"
      IL_0042:  ldc.i4.3
      IL_0043:  newarr     [mscorlib]System.Object
      IL_0048:  dup
      IL_0049:  ldc.i4.0
      IL_004a:  ldloc.0
      IL_004b:  stelem.ref
      IL_004c:  dup
      IL_004d:  ldc.i4.1
      IL_004e:  ldloc.1
      IL_004f:  stelem.ref
      IL_0050:  dup
      IL_0051:  ldc.i4.2
      IL_0052:  ldloc.2
      IL_0053:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0058:  stelem.ref
      IL_0059:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_005e:  leave.s    IL_0060

    }  // end handler
    IL_0060:  ret
  } // end of method NativeMethods::CopyMimMetadataFile

  .method assembly hidebysig static void 
          CollectVmLogs(string tmpDir) cil managed
  {
    // Code size       714 (0x2ca)
    .maxstack  6
    .locals init (class [mscorlib]System.Collections.Generic.List`1<string> V_0,
             class [mscorlib]System.Exception V_1,
             valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string> V_2,
             string V_3,
             string V_4,
             string V_5,
             string V_6,
             string V_7,
             string V_8,
             string V_9)
    IL_0000:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_0005:  dup
    IL_0006:  call       string ['VP-Common']VPhantom.Common.Strings::get_ImageName()
    IL_000b:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0010:  stloc.0
    .try
    {
      IL_0011:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_0016:  brtrue.s   IL_001e

      IL_0018:  call       class [mscorlib]System.Collections.Generic.List`1<string> ['VP-Common']VPhantom.Common.ConfReader::get_VmList()
      IL_001d:  stloc.0
      IL_001e:  leave.s    IL_003c

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0020:  stloc.1
      IL_0021:  ldstr      "Error in CollectVmLogs while reading ConfReader.VmList. Ex: {0}"
      IL_0026:  ldc.i4.1
      IL_0027:  newarr     [mscorlib]System.Object
      IL_002c:  dup
      IL_002d:  ldc.i4.0
      IL_002e:  ldloc.1
      IL_002f:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0034:  stelem.ref
      IL_0035:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_003a:  leave.s    IL_003c

    }  // end handler
    IL_003c:  nop
    .try
    {
      IL_003d:  ldloc.0
      IL_003e:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
      IL_0043:  stloc.2
      .try
      {
        IL_0044:  br.s       IL_009f

        IL_0046:  ldloca.s   V_2
        IL_0048:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
        IL_004d:  stloc.3
        IL_004e:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_0053:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_0058:  ldloc.3
        IL_0059:  ldstr      "\\Logs"
        IL_005e:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0063:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0068:  call       bool [mscorlib]System.IO.Directory::Exists(string)
        IL_006d:  brfalse.s  IL_009f

        IL_006f:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_0074:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_0079:  ldloc.3
        IL_007a:  ldstr      "\\Logs"
        IL_007f:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0084:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0089:  ldarg.0
        IL_008a:  ldloc.3
        IL_008b:  ldstr      "\\Logs"
        IL_0090:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0095:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_009a:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                       string)
        IL_009f:  ldloca.s   V_2
        IL_00a1:  call       instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
        IL_00a6:  brtrue.s   IL_0046

        IL_00a8:  leave.s    IL_00b8

      }  // end .try
      finally
      {
        IL_00aa:  ldloca.s   V_2
        IL_00ac:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
        IL_00b2:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00b7:  endfinally
      }  // end handler
      IL_00b8:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_00bd:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
      IL_00c2:  ldstr      "Manager"
      IL_00c7:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00cc:  call       bool [mscorlib]System.IO.Directory::Exists(string)
      IL_00d1:  brfalse.s  IL_00f7

      IL_00d3:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_00d8:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
      IL_00dd:  ldstr      "Manager"
      IL_00e2:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00e7:  ldarg.0
      IL_00e8:  ldstr      "Manager"
      IL_00ed:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00f2:  call       void VPhantom.LogCollector.NativeMethods::CopyRecursive(string,
                                                                                     string)
      IL_00f7:  leave.s    IL_0105

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00f9:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00fe:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0103:  leave.s    IL_0105

    }  // end handler
    IL_0105:  nop
    .try
    {
      IL_0106:  ldloc.0
      IL_0107:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
      IL_010c:  stloc.2
      .try
      {
        IL_010d:  br         IL_028f

        IL_0112:  ldloca.s   V_2
        IL_0114:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
        IL_0119:  stloc.s    V_4
        IL_011b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_0120:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_0125:  ldloc.s    V_4
        IL_0127:  ldstr      "\\"
        IL_012c:  ldloc.s    V_4
        IL_012e:  ldstr      ".vphn"
        IL_0133:  call       string [mscorlib]System.String::Concat(string,
                                                                    string,
                                                                    string,
                                                                    string)
        IL_0138:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_013d:  stloc.s    V_5
        IL_013f:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_0144:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_0149:  ldloc.s    V_4
        IL_014b:  ldstr      "\\"
        IL_0150:  ldloc.s    V_4
        IL_0152:  ldstr      ".vphn-prev"
        IL_0157:  call       string [mscorlib]System.String::Concat(string,
                                                                    string,
                                                                    string,
                                                                    string)
        IL_015c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0161:  stloc.s    V_6
        IL_0163:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_0168:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_016d:  ldloc.s    V_4
        IL_016f:  ldstr      "\\HypervVm.json"
        IL_0174:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0179:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_017e:  stloc.s    V_7
        IL_0180:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_0185:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_018a:  ldloc.s    V_4
        IL_018c:  ldstr      "\\Android.Endpoint.json"
        IL_0191:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0196:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_019b:  stloc.s    V_8
        IL_019d:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
        IL_01a2:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
        IL_01a7:  ldloc.s    V_4
        IL_01a9:  ldstr      "\\Android.Network.json"
        IL_01ae:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_01b3:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_01b8:  stloc.s    V_9
        IL_01ba:  ldarg.0
        IL_01bb:  ldloc.s    V_4
        IL_01bd:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_01c2:  call       bool [mscorlib]System.IO.Directory::Exists(string)
        IL_01c7:  brtrue.s   IL_01d7

        IL_01c9:  ldarg.0
        IL_01ca:  ldloc.s    V_4
        IL_01cc:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_01d1:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
        IL_01d6:  pop
        IL_01d7:  ldloc.s    V_5
        IL_01d9:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_01de:  brfalse.s  IL_0200

        IL_01e0:  ldloc.s    V_5
        IL_01e2:  ldarg.0
        IL_01e3:  ldloc.s    V_4
        IL_01e5:  ldstr      "\\"
        IL_01ea:  ldloc.s    V_4
        IL_01ec:  ldstr      ".vphn"
        IL_01f1:  call       string [mscorlib]System.String::Concat(string,
                                                                    string,
                                                                    string,
                                                                    string)
        IL_01f6:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_01fb:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                 string)
        IL_0200:  ldloc.s    V_6
        IL_0202:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_0207:  brfalse.s  IL_0229

        IL_0209:  ldloc.s    V_6
        IL_020b:  ldarg.0
        IL_020c:  ldloc.s    V_4
        IL_020e:  ldstr      "\\"
        IL_0213:  ldloc.s    V_4
        IL_0215:  ldstr      ".vphn-prev"
        IL_021a:  call       string [mscorlib]System.String::Concat(string,
                                                                    string,
                                                                    string,
                                                                    string)
        IL_021f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0224:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                 string)
        IL_0229:  ldloc.s    V_7
        IL_022b:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_0230:  brfalse.s  IL_024b

        IL_0232:  ldloc.s    V_7
        IL_0234:  ldarg.0
        IL_0235:  ldloc.s    V_4
        IL_0237:  ldstr      "\\HypervVm.json"
        IL_023c:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0241:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0246:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                 string)
        IL_024b:  ldloc.s    V_8
        IL_024d:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_0252:  brfalse.s  IL_026d

        IL_0254:  ldloc.s    V_8
        IL_0256:  ldarg.0
        IL_0257:  ldloc.s    V_4
        IL_0259:  ldstr      "\\Android.Endpoint.json"
        IL_025e:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0263:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0268:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                 string)
        IL_026d:  ldloc.s    V_9
        IL_026f:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_0274:  brfalse.s  IL_028f

        IL_0276:  ldloc.s    V_9
        IL_0278:  ldarg.0
        IL_0279:  ldloc.s    V_4
        IL_027b:  ldstr      "\\Android.Network.json"
        IL_0280:  call       string [mscorlib]System.String::Concat(string,
                                                                    string)
        IL_0285:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_028a:  call       void [mscorlib]System.IO.File::Copy(string,
                                                                 string)
        IL_028f:  ldloca.s   V_2
        IL_0291:  call       instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
        IL_0296:  brtrue     IL_0112

        IL_029b:  leave.s    IL_02ab

      }  // end .try
      finally
      {
        IL_029d:  ldloca.s   V_2
        IL_029f:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
        IL_02a5:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_02aa:  endfinally
      }  // end handler
      IL_02ab:  leave.s    IL_02b9

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_02ad:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_02b2:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_02b7:  leave.s    IL_02b9

    }  // end handler
    IL_02b9:  ldstr      "CollectVmLogs end"
    IL_02be:  ldc.i4.0
    IL_02bf:  newarr     [mscorlib]System.Object
    IL_02c4:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                      object[])
    IL_02c9:  ret
  } // end of method NativeMethods::CollectVmLogs

  .method assembly hidebysig static void 
          CollectUserCfgFilesIfPresent(string tmpDir) cil managed
  {
    // Code size       179 (0xb3)
    .maxstack  3
    .locals init (string V_0,
             string V_1,
             string[] V_2,
             int32 V_3,
             string V_4)
    .try
    {
      IL_0000:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0005:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_DataDir()
      IL_000a:  ldstr      "UserData"
      IL_000f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0014:  ldstr      "InputMapper"
      IL_0019:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_001e:  ldstr      "UserFiles"
      IL_0023:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0028:  stloc.0
      IL_0029:  ldloc.0
      IL_002a:  call       string[] [mscorlib]System.IO.Directory::GetFiles(string)
      IL_002f:  ldlen
      IL_0030:  brfalse.s  IL_008e

      IL_0032:  ldstr      "Copying user cfg files"
      IL_0037:  ldc.i4.0
      IL_0038:  newarr     [mscorlib]System.Object
      IL_003d:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_0042:  ldarg.0
      IL_0043:  ldstr      "UserCfg"
      IL_0048:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_004d:  stloc.1
      IL_004e:  ldloc.1
      IL_004f:  call       bool [mscorlib]System.IO.Directory::Exists(string)
      IL_0054:  brtrue.s   IL_005d

      IL_0056:  ldloc.1
      IL_0057:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
      IL_005c:  pop
      IL_005d:  ldloc.0
      IL_005e:  call       string[] [mscorlib]System.IO.Directory::GetFiles(string)
      IL_0063:  stloc.2
      IL_0064:  ldc.i4.0
      IL_0065:  stloc.3
      IL_0066:  br.s       IL_0086

      IL_0068:  ldloc.2
      IL_0069:  ldloc.3
      IL_006a:  ldelem.ref
      IL_006b:  stloc.s    V_4
      IL_006d:  ldloc.s    V_4
      IL_006f:  ldloc.1
      IL_0070:  ldloc.s    V_4
      IL_0072:  call       string [mscorlib]System.IO.Path::GetFileName(string)
      IL_0077:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_007c:  ldc.i4.1
      IL_007d:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string,
                                                               bool)
      IL_0082:  ldloc.3
      IL_0083:  ldc.i4.1
      IL_0084:  add
      IL_0085:  stloc.3
      IL_0086:  ldloc.3
      IL_0087:  ldloc.2
      IL_0088:  ldlen
      IL_0089:  conv.i4
      IL_008a:  blt.s      IL_0068

      IL_008c:  br.s       IL_009e

      IL_008e:  ldstr      "No user cfg files is present"
      IL_0093:  ldc.i4.0
      IL_0094:  newarr     [mscorlib]System.Object
      IL_0099:  call       void VPhantom.LogCollector.LogWriter::Info(string,
                                                                        object[])
      IL_009e:  leave.s    IL_00b2

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00a0:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00a5:  ldc.i4.0
      IL_00a6:  newarr     [mscorlib]System.Object
      IL_00ab:  call       void VPhantom.LogCollector.LogWriter::Error(string,
                                                                         object[])
      IL_00b0:  leave.s    IL_00b2

    }  // end handler
    IL_00b2:  ret
  } // end of method NativeMethods::CollectUserCfgFilesIfPresent

  .method assembly hidebysig static void 
          CollectVPhantomGPArtifactsIfPresent(string tmpDir,
                                                string source) cil managed
  {
    // Code size       26 (0x1a)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0006:  brtrue.s   IL_0019

    IL_0008:  ldarg.0
    IL_0009:  ldstr      "logCollectorSourceData.txt"
    IL_000e:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0013:  ldarg.1
    IL_0014:  call       void [mscorlib]System.IO.File::WriteAllText(string,
                                                                     string)
    IL_0019:  ret
  } // end of method NativeMethods::CollectVPhantomGPArtifactsIfPresent

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       21 (0x15)
    .maxstack  8
    IL_0000:  ldc.i4     0x1000
    IL_0005:  stsfld     uint32 VPhantom.LogCollector.NativeMethods::PROCESS_QUERY_LIMITED_INFORMATION
    IL_000a:  ldc.i4     0x103
    IL_000f:  stsfld     uint32 VPhantom.LogCollector.NativeMethods::STILL_ACTIVE
    IL_0014:  ret
  } // end of method NativeMethods::.cctor

} // end of class VPhantom.LogCollector.NativeMethods

.class public auto ansi beforefieldinit VPhantom.LogCollector.Opt
       extends ['VP-Common']VPhantom.Common.GetOpt
{
  .field private string '<instance>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<bootFailure>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<silent>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<source>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<dontBoot>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<debug>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private bool '<googleLoginIssue>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname instance string 
          get_instance() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Opt::'<instance>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_instance

  .method public hidebysig specialname instance void 
          set_instance(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Opt::'<instance>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_instance

  .method public hidebysig specialname instance bool 
          get_bootFailure() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.Opt::'<bootFailure>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_bootFailure

  .method public hidebysig specialname instance void 
          set_bootFailure(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.Opt::'<bootFailure>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_bootFailure

  .method public hidebysig specialname instance bool 
          get_silent() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.Opt::'<silent>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_silent

  .method public hidebysig specialname instance void 
          set_silent(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.Opt::'<silent>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_silent

  .method public hidebysig specialname instance string 
          get_source() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Opt::'<source>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_source

  .method public hidebysig specialname instance void 
          set_source(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Opt::'<source>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_source

  .method public hidebysig specialname instance bool 
          get_dontBoot() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.Opt::'<dontBoot>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_dontBoot

  .method public hidebysig specialname instance void 
          set_dontBoot(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.Opt::'<dontBoot>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_dontBoot

  .method public hidebysig specialname instance bool 
          get_debug() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.Opt::'<debug>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_debug

  .method public hidebysig specialname instance void 
          set_debug(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.Opt::'<debug>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_debug

  .method public hidebysig specialname instance bool 
          get_googleLoginIssue() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.Opt::'<googleLoginIssue>k__BackingField'
    IL_0006:  ret
  } // end of method Opt::get_googleLoginIssue

  .method public hidebysig specialname instance void 
          set_googleLoginIssue(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.LogCollector.Opt::'<googleLoginIssue>k__BackingField'
    IL_0007:  ret
  } // end of method Opt::set_googleLoginIssue

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldstr      "Nougat32"
    IL_0006:  stfld      string VPhantom.LogCollector.Opt::'<instance>k__BackingField'
    IL_000b:  ldarg.0
    IL_000c:  ldsfld     string [mscorlib]System.String::Empty
    IL_0011:  stfld      string VPhantom.LogCollector.Opt::'<source>k__BackingField'
    IL_0016:  ldarg.0
    IL_0017:  call       instance void ['VP-Common']VPhantom.Common.GetOpt::.ctor()
    IL_001c:  ret
  } // end of method Opt::.ctor

  .property instance string 'instance'()
  {
    .get instance string VPhantom.LogCollector.Opt::get_instance()
    .set instance void VPhantom.LogCollector.Opt::set_instance(string)
  } // end of property Opt::'instance'
  .property instance bool bootFailure()
  {
    .get instance bool VPhantom.LogCollector.Opt::get_bootFailure()
    .set instance void VPhantom.LogCollector.Opt::set_bootFailure(bool)
  } // end of property Opt::bootFailure
  .property instance bool silent()
  {
    .get instance bool VPhantom.LogCollector.Opt::get_silent()
    .set instance void VPhantom.LogCollector.Opt::set_silent(bool)
  } // end of property Opt::silent
  .property instance string source()
  {
    .get instance string VPhantom.LogCollector.Opt::get_source()
    .set instance void VPhantom.LogCollector.Opt::set_source(string)
  } // end of property Opt::source
  .property instance bool dontBoot()
  {
    .get instance bool VPhantom.LogCollector.Opt::get_dontBoot()
    .set instance void VPhantom.LogCollector.Opt::set_dontBoot(bool)
  } // end of property Opt::dontBoot
  .property instance bool debug()
  {
    .get instance bool VPhantom.LogCollector.Opt::get_debug()
    .set instance void VPhantom.LogCollector.Opt::set_debug(bool)
  } // end of property Opt::debug
  .property instance bool googleLoginIssue()
  {
    .get instance bool VPhantom.LogCollector.Opt::get_googleLoginIssue()
    .set instance void VPhantom.LogCollector.Opt::set_googleLoginIssue(bool)
  } // end of property Opt::googleLoginIssue
} // end of class VPhantom.LogCollector.Opt

.class private auto ansi beforefieldinit VPhantom.LogCollector.LogCollectorUtils
       extends [mscorlib]System.Object
{
  .field static assembly string[] sProblemCategories
  .field static assembly class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> sCategorySubcategoryMapping
  .field static assembly class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> sCategorySubcategoryMappingWithDropdown
  .field static assembly class [mscorlib]System.Collections.Hashtable sStringConversions
  .field static assembly class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> sCategoryShowDropdownMapping
  .field static assembly string sDefaultBorderColorHex
  .method assembly hidebysig static void 
          GetCategoriesInBackground() cil managed
  {
    // Code size       72 (0x48)
    .maxstack  3
    .locals init (class [System]System.ComponentModel.BackgroundWorker V_0)
    IL_0000:  newobj     instance void [System]System.ComponentModel.BackgroundWorker::.ctor()
    IL_0005:  dup
    IL_0006:  ldc.i4.1
    IL_0007:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::set_WorkerSupportsCancellation(bool)
    IL_000c:  stloc.0
    .try
    {
      IL_000d:  ldloc.0
      IL_000e:  ldnull
      IL_000f:  ldftn      void VPhantom.LogCollector.LogCollectorUtils::GetCategoryJSON(object,
                                                                                           class [System]System.ComponentModel.DoWorkEventArgs)
      IL_0015:  newobj     instance void [System]System.ComponentModel.DoWorkEventHandler::.ctor(object,
                                                                                                 native int)
      IL_001a:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_DoWork(class [System]System.ComponentModel.DoWorkEventHandler)
      IL_001f:  ldloc.0
      IL_0020:  call       class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::get_Instance()
      IL_0025:  ldftn      instance void VPhantom.LogCollector.MainWindow::ShowCategories(object,
                                                                                            class [System]System.ComponentModel.RunWorkerCompletedEventArgs)
      IL_002b:  newobj     instance void [System]System.ComponentModel.RunWorkerCompletedEventHandler::.ctor(object,
                                                                                                             native int)
      IL_0030:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted(class [System]System.ComponentModel.RunWorkerCompletedEventHandler)
      IL_0035:  ldloc.0
      IL_0036:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::RunWorkerAsync()
      IL_003b:  leave.s    IL_0047

    }  // end .try
    finally
    {
      IL_003d:  ldloc.0
      IL_003e:  brfalse.s  IL_0046

      IL_0040:  ldloc.0
      IL_0041:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_0046:  endfinally
    }  // end handler
    IL_0047:  ret
  } // end of method LogCollectorUtils::GetCategoriesInBackground

  .method assembly hidebysig static void 
          GetCategoryJSON(object sender,
                          class [System]System.ComponentModel.DoWorkEventArgs doWorkEventArgs) cil managed
  {
    // Code size       248 (0xf8)
    .maxstack  9
    .locals init (string V_0,
             string V_1,
             class [mscorlib]System.Exception V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  ldstr      "Fetching categories"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_000f:  ldstr      "{0}\?oem={1}&version={2}&locale={3}"
    IL_0014:  ldc.i4.4
    IL_0015:  newarr     [mscorlib]System.Object
    IL_001a:  dup
    IL_001b:  ldc.i4.0
    IL_001c:  ldstr      "/app_settings/problem_categories"
    IL_0021:  stelem.ref
    IL_0022:  dup
    IL_0023:  ldc.i4.1
    IL_0024:  ldstr      "vph"
    IL_0029:  stelem.ref
    IL_002a:  dup
    IL_002b:  ldc.i4.2
    IL_002c:  ldstr      "1.0.0"
    IL_0031:  stelem.ref
    IL_0032:  dup
    IL_0033:  ldc.i4.3
    IL_0034:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::get_Locale()
    IL_0039:  stelem.ref
    IL_003a:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_003f:  stloc.0
    IL_0040:  ldstr      ""
    IL_0045:  stloc.1
    .try
    {
      IL_0046:  ldloc.0
      IL_0047:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
      IL_004c:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
      IL_0051:  ldnull
      IL_0052:  ldc.i4.0
      IL_0053:  ldnull
      IL_0054:  ldc.i4.0
      IL_0055:  ldc.i4.1
      IL_0056:  ldc.i4.0
      IL_0057:  ldc.i4.0
      IL_0058:  call       string ['VP-Common']VPhantom.Common.HTTPUtils::SendRequestToCloud(string,
                                                                                               string,
                                                                                               class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                               int32,
                                                                                               class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                               bool,
                                                                                               int32,
                                                                                               int32,
                                                                                               bool)
      IL_005d:  stloc.1
      IL_005e:  leave.s    IL_007c

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0060:  stloc.2
      IL_0061:  ldstr      "Failed in fetching problem categories. Ex: {0}"
      IL_0066:  ldc.i4.1
      IL_0067:  newarr     [mscorlib]System.Object
      IL_006c:  dup
      IL_006d:  ldc.i4.0
      IL_006e:  ldloc.2
      IL_006f:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0074:  stelem.ref
      IL_0075:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_007a:  leave.s    IL_007c

    }  // end handler
    IL_007c:  newobj     instance void [mscorlib]System.Collections.Hashtable::.ctor()
    IL_0081:  stsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
    IL_0086:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_008b:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.LogCollector.LogCollectorUtils::sCategoryShowDropdownMapping
    IL_0090:  ldloc.1
    IL_0091:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0096:  brfalse.s  IL_009f

    IL_0098:  call       void VPhantom.LogCollector.LogCollectorUtils::SetDefaultCategoriesFromJson()
    IL_009d:  br.s       IL_00c4

    IL_009f:  nop
    .try
    {
      IL_00a0:  ldloc.1
      IL_00a1:  call       void VPhantom.LogCollector.LogCollectorUtils::SetConversions(string)
      IL_00a6:  leave.s    IL_00c4

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00a8:  stloc.3
      IL_00a9:  ldstr      "Failed in parsing json string received from cloud. Ex: {0}"
      IL_00ae:  ldc.i4.1
      IL_00af:  newarr     [mscorlib]System.Object
      IL_00b4:  dup
      IL_00b5:  ldc.i4.0
      IL_00b6:  ldloc.3
      IL_00b7:  stelem.ref
      IL_00b8:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_00bd:  call       void VPhantom.LogCollector.LogCollectorUtils::SetDefaultCategoriesFromJson()
      IL_00c2:  leave.s    IL_00c4

    }  // end handler
    IL_00c4:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_00c9:  brfalse.s  IL_00f7

    IL_00cb:  ldstr      "Categories: {0}"
    IL_00d0:  ldc.i4.1
    IL_00d1:  newarr     [mscorlib]System.Object
    IL_00d6:  dup
    IL_00d7:  ldc.i4.0
    IL_00d8:  ldstr      ", "
    IL_00dd:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_00e2:  call       string [mscorlib]System.String::Join(string,
                                                              string[])
    IL_00e7:  stelem.ref
    IL_00e8:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_00ed:  call       class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::get_Instance()
    IL_00f2:  callvirt   instance void VPhantom.LogCollector.MainWindow::AddCategories()
    IL_00f7:  ret
  } // end of method LogCollectorUtils::GetCategoryJSON

  .method assembly hidebysig static void 
          SetDefaultCategoriesFromJson() cil managed
  {
    // Code size       370 (0x172)
    .maxstack  4
    .locals init (class VPhantom.LogCollector.ProblemCategory V_0,
             class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> V_1,
             int32 V_2,
             class VPhantom.LogCollector.Category V_3,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_4,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_5,
             class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> V_6,
             int32 V_7)
    IL_0000:  ldstr      "Setting default categories"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       class VPhantom.LogCollector.ProblemCategory VPhantom.LogCollector.LogCollectorUtils::GetLocalizationForProblemCategory()
    IL_000f:  stloc.0
    IL_0010:  ldloc.0
    IL_0011:  brfalse    IL_0171

    IL_0016:  ldloc.0
    IL_0017:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::get_Category()
    IL_001c:  brfalse    IL_0171

    IL_0021:  ldloc.0
    IL_0022:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::get_Category()
    IL_0027:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::get_Count()
    IL_002c:  ldc.i4.0
    IL_002d:  ble        IL_0171

    IL_0032:  ldloc.0
    IL_0033:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::get_Category()
    IL_0038:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::.ctor(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>)
    IL_003d:  stloc.1
    IL_003e:  ldloc.1
    IL_003f:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::get_Count()
    IL_0044:  newarr     [mscorlib]System.String
    IL_0049:  stsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_004e:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::.ctor()
    IL_0053:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
    IL_0058:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::.ctor()
    IL_005d:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
    IL_0062:  ldc.i4.0
    IL_0063:  stloc.2
    IL_0064:  br         IL_0165

    IL_0069:  ldloc.1
    IL_006a:  ldloc.2
    IL_006b:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::get_Item(int32)
    IL_0070:  stloc.3
    IL_0071:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_0076:  ldloc.2
    IL_0077:  ldloc.3
    IL_0078:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryValue()
    IL_007d:  stelem.ref
    IL_007e:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
    IL_0083:  ldloc.3
    IL_0084:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryValue()
    IL_0089:  ldloc.3
    IL_008a:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryId()
    IL_008f:  callvirt   instance void [mscorlib]System.Collections.Hashtable::Add(object,
                                                                                   object)
    IL_0094:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.LogCollector.LogCollectorUtils::sCategoryShowDropdownMapping
    IL_0099:  ldloc.3
    IL_009a:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryId()
    IL_009f:  ldloc.3
    IL_00a0:  callvirt   instance string VPhantom.LogCollector.Category::get_showdropdown()
    IL_00a5:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00aa:  ldloc.3
    IL_00ab:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::get_Subcategory()
    IL_00b0:  brfalse    IL_0161

    IL_00b5:  ldloc.3
    IL_00b6:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::get_Subcategory()
    IL_00bb:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::get_Count()
    IL_00c0:  ldc.i4.0
    IL_00c1:  ble        IL_0161

    IL_00c6:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_00cb:  stloc.s    V_4
    IL_00cd:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_00d2:  stloc.s    V_5
    IL_00d4:  ldloc.3
    IL_00d5:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::get_Subcategory()
    IL_00da:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::.ctor(class [mscorlib]System.Collections.Generic.IEnumerable`1<!0>)
    IL_00df:  stloc.s    V_6
    IL_00e1:  ldc.i4.0
    IL_00e2:  stloc.s    V_7
    IL_00e4:  br.s       IL_0132

    IL_00e6:  ldloc.s    V_4
    IL_00e8:  ldloc.s    V_6
    IL_00ea:  ldloc.s    V_7
    IL_00ec:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::get_Item(int32)
    IL_00f1:  callvirt   instance string VPhantom.LogCollector.Subcategory::get_subcategoryId()
    IL_00f6:  ldloc.s    V_6
    IL_00f8:  ldloc.s    V_7
    IL_00fa:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::get_Item(int32)
    IL_00ff:  callvirt   instance string VPhantom.LogCollector.Subcategory::get_subcategoryValue()
    IL_0104:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0109:  ldloc.s    V_5
    IL_010b:  ldloc.s    V_6
    IL_010d:  ldloc.s    V_7
    IL_010f:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::get_Item(int32)
    IL_0114:  callvirt   instance string VPhantom.LogCollector.Subcategory::get_subcategoryId()
    IL_0119:  ldloc.s    V_6
    IL_011b:  ldloc.s    V_7
    IL_011d:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::get_Item(int32)
    IL_0122:  callvirt   instance string VPhantom.LogCollector.Subcategory::get_showdropdown()
    IL_0127:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_012c:  ldloc.s    V_7
    IL_012e:  ldc.i4.1
    IL_012f:  add
    IL_0130:  stloc.s    V_7
    IL_0132:  ldloc.s    V_7
    IL_0134:  ldloc.s    V_6
    IL_0136:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::get_Count()
    IL_013b:  blt.s      IL_00e6

    IL_013d:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
    IL_0142:  ldloc.3
    IL_0143:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryId()
    IL_0148:  ldloc.s    V_4
    IL_014a:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::Add(!0,
                                                                                                                                                                                   !1)
    IL_014f:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
    IL_0154:  ldloc.3
    IL_0155:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryId()
    IL_015a:  ldloc.s    V_5
    IL_015c:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::Add(!0,
                                                                                                                                                                                   !1)
    IL_0161:  ldloc.2
    IL_0162:  ldc.i4.1
    IL_0163:  add
    IL_0164:  stloc.2
    IL_0165:  ldloc.2
    IL_0166:  ldloc.1
    IL_0167:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::get_Count()
    IL_016c:  blt        IL_0069

    IL_0171:  ret
  } // end of method LogCollectorUtils::SetDefaultCategoriesFromJson

  .method private hidebysig static void  SetConversions(string jsonString) cil managed
  {
    // Code size       558 (0x22e)
    .maxstack  4
    .locals init (int32 V_0,
             valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray> V_1,
             valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray> V_2,
             int32 V_3,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> V_4,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject V_5,
             string V_6,
             string V_7,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_8,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_9,
             string V_10,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> V_11,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject V_12,
             string V_13,
             string V_14,
             string V_15)
    IL_0000:  ldstr      "Downloaded Problem Category Json"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::Parse(string)
    IL_0010:  ldc.i4.0
    IL_0011:  stloc.0
    IL_0012:  ldstr      "content"
    IL_0017:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
    IL_001c:  call       class ['VP-Common']VPhantom.Common.SerializableDictionary`2<string,!!0> ['VP-Common']VPhantom.Common.JsonExtensions::ToSerializableDictionary<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>(class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken)
    IL_0021:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::GetEnumerator()
    IL_0026:  stloc.1
    .try
    {
      IL_0027:  br         IL_01ff

      IL_002c:  ldloca.s   V_1
      IL_002e:  call       instance valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<!0,!1> valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Current()
      IL_0033:  stloc.2
      IL_0034:  ldc.i4.0
      IL_0035:  stloc.3
      IL_0036:  ldloca.s   V_2
      IL_0038:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Key()
      IL_003d:  pop
      IL_003e:  ldloca.s   V_2
      IL_0040:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Value()
      IL_0045:  callvirt   instance int32 [Newtonsoft.Json]Newtonsoft.Json.Linq.JContainer::get_Count()
      IL_004a:  stloc.0
      IL_004b:  ldloc.0
      IL_004c:  brtrue.s   IL_0059

      IL_004e:  ldnull
      IL_004f:  stsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
      IL_0054:  leave      IL_022d

      IL_0059:  ldloc.0
      IL_005a:  newarr     [mscorlib]System.String
      IL_005f:  stsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
      IL_0064:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::.ctor()
      IL_0069:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_006e:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::.ctor()
      IL_0073:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
      IL_0078:  ldloca.s   V_2
      IL_007a:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Value()
      IL_007f:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::GetEnumerator()
      IL_0084:  stloc.s    V_4
      .try
      {
        IL_0086:  br         IL_01e5

        IL_008b:  ldloc.s    V_4
        IL_008d:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken>::get_Current()
        IL_0092:  castclass  [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject
        IL_0097:  stloc.s    V_5
        IL_0099:  ldloc.s    V_5
        IL_009b:  ldstr      "id"
        IL_00a0:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
        IL_00a5:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_00aa:  stloc.s    V_6
        IL_00ac:  ldloc.s    V_5
        IL_00ae:  ldstr      "value"
        IL_00b3:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
        IL_00b8:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_00bd:  stloc.s    V_7
        IL_00bf:  ldloc.s    V_5
        IL_00c1:  ldstr      "showdropdown"
        IL_00c6:  callvirt   instance bool [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::ContainsKey(string)
        IL_00cb:  brfalse.s  IL_00ee

        IL_00cd:  ldloc.s    V_5
        IL_00cf:  ldstr      "showdropdown"
        IL_00d4:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
        IL_00d9:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_00de:  stloc.s    V_10
        IL_00e0:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.LogCollector.LogCollectorUtils::sCategoryShowDropdownMapping
        IL_00e5:  ldloc.s    V_6
        IL_00e7:  ldloc.s    V_10
        IL_00e9:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                       !1)
        IL_00ee:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
        IL_00f3:  ldloc.s    V_7
        IL_00f5:  ldloc.s    V_6
        IL_00f7:  callvirt   instance void [mscorlib]System.Collections.Hashtable::Add(object,
                                                                                       object)
        IL_00fc:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
        IL_0101:  ldloc.3
        IL_0102:  dup
        IL_0103:  ldc.i4.1
        IL_0104:  add
        IL_0105:  stloc.3
        IL_0106:  ldloc.s    V_7
        IL_0108:  stelem.ref
        IL_0109:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
        IL_010e:  stloc.s    V_8
        IL_0110:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
        IL_0115:  stloc.s    V_9
        IL_0117:  ldloc.s    V_5
        IL_0119:  ldstr      "subcategory"
        IL_011e:  callvirt   instance bool [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::ContainsKey(string)
        IL_0123:  brfalse    IL_01c9

        IL_0128:  ldloc.s    V_5
        IL_012a:  ldstr      "subcategory"
        IL_012f:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
        IL_0134:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0139:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::Parse(string)
        IL_013e:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::GetEnumerator()
        IL_0143:  stloc.s    V_11
        .try
        {
          IL_0145:  br.s       IL_01b2

          IL_0147:  ldloc.s    V_11
          IL_0149:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken>::get_Current()
          IL_014e:  castclass  [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject
          IL_0153:  stloc.s    V_12
          IL_0155:  ldloc.s    V_12
          IL_0157:  ldstr      "id"
          IL_015c:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_0161:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0166:  stloc.s    V_13
          IL_0168:  ldloc.s    V_12
          IL_016a:  ldstr      "value"
          IL_016f:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_0174:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0179:  stloc.s    V_14
          IL_017b:  ldloc.s    V_12
          IL_017d:  ldstr      "showdropdown"
          IL_0182:  callvirt   instance bool [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::ContainsKey(string)
          IL_0187:  brfalse.s  IL_01a7

          IL_0189:  ldloc.s    V_12
          IL_018b:  ldstr      "showdropdown"
          IL_0190:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_0195:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_019a:  stloc.s    V_15
          IL_019c:  ldloc.s    V_9
          IL_019e:  ldloc.s    V_13
          IL_01a0:  ldloc.s    V_15
          IL_01a2:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                         !1)
          IL_01a7:  ldloc.s    V_8
          IL_01a9:  ldloc.s    V_13
          IL_01ab:  ldloc.s    V_14
          IL_01ad:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                         !1)
          IL_01b2:  ldloc.s    V_11
          IL_01b4:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
          IL_01b9:  brtrue.s   IL_0147

          IL_01bb:  leave.s    IL_01c9

        }  // end .try
        finally
        {
          IL_01bd:  ldloc.s    V_11
          IL_01bf:  brfalse.s  IL_01c8

          IL_01c1:  ldloc.s    V_11
          IL_01c3:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
          IL_01c8:  endfinally
        }  // end handler
        IL_01c9:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
        IL_01ce:  ldloc.s    V_6
        IL_01d0:  ldloc.s    V_8
        IL_01d2:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::Add(!0,
                                                                                                                                                                                       !1)
        IL_01d7:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
        IL_01dc:  ldloc.s    V_6
        IL_01de:  ldloc.s    V_9
        IL_01e0:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::Add(!0,
                                                                                                                                                                                       !1)
        IL_01e5:  ldloc.s    V_4
        IL_01e7:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
        IL_01ec:  brtrue     IL_008b

        IL_01f1:  leave.s    IL_01ff

      }  // end .try
      finally
      {
        IL_01f3:  ldloc.s    V_4
        IL_01f5:  brfalse.s  IL_01fe

        IL_01f7:  ldloc.s    V_4
        IL_01f9:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_01fe:  endfinally
      }  // end handler
      IL_01ff:  ldloca.s   V_1
      IL_0201:  call       instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::MoveNext()
      IL_0206:  brtrue     IL_002c

      IL_020b:  leave.s    IL_021b

    }  // end .try
    finally
    {
      IL_020d:  ldloca.s   V_1
      IL_020f:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>
      IL_0215:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_021a:  endfinally
    }  // end handler
    IL_021b:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
    IL_0220:  callvirt   instance int32 [mscorlib]System.Collections.Hashtable::get_Count()
    IL_0225:  brtrue.s   IL_022d

    IL_0227:  ldnull
    IL_0228:  stsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_022d:  ret
  } // end of method LogCollectorUtils::SetConversions

  .method public hidebysig static class VPhantom.LogCollector.ProblemCategory 
          GetLocalizationForProblemCategory() cil managed
  {
    // Code size       140 (0x8c)
    .maxstack  5
    .locals init (class VPhantom.LogCollector.ProblemCategory V_0,
             string V_1,
             string V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  newobj     instance void VPhantom.LogCollector.ProblemCategory::.ctor()
    IL_0005:  stloc.0
    IL_0006:  call       class [mscorlib]System.Threading.Thread [mscorlib]System.Threading.Thread::get_CurrentThread()
    IL_000b:  callvirt   instance class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Threading.Thread::get_CurrentCulture()
    IL_0010:  callvirt   instance string [mscorlib]System.Globalization.CultureInfo::get_Name()
    IL_0015:  stloc.1
    IL_0016:  ldsfld     string [mscorlib]System.String::Empty
    IL_001b:  stloc.2
    .try
    {
      IL_001c:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_0021:  stloc.2
      IL_0022:  leave.s    IL_0040

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0024:  stloc.3
      IL_0025:  ldstr      "Error in GetLocalizationForProblemCategory while reading ConfReader.Locale: {0}"
      IL_002a:  ldc.i4.1
      IL_002b:  newarr     [mscorlib]System.Object
      IL_0030:  dup
      IL_0031:  ldc.i4.0
      IL_0032:  ldloc.3
      IL_0033:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0038:  stelem.ref
      IL_0039:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_003e:  leave.s    IL_0040

    }  // end handler
    IL_0040:  ldloc.2
    IL_0041:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0046:  brtrue.s   IL_004a

    IL_0048:  ldloc.2
    IL_0049:  stloc.1
    IL_004a:  ldloc.1
    IL_004b:  ldstr      "en-US"
    IL_0050:  ldc.i4.4
    IL_0051:  call       int32 [mscorlib]System.String::Compare(string,
                                                                string,
                                                                valuetype [mscorlib]System.StringComparison)
    IL_0056:  brfalse.s  IL_0073

    IL_0058:  ldloc.1
    IL_0059:  ldloc.0
    IL_005a:  call       bool VPhantom.LogCollector.LogCollectorUtils::PopulateLocaleProblemCategories(string,
                                                                                                         class VPhantom.LogCollector.ProblemCategory)
    IL_005f:  brfalse.s  IL_0073

    IL_0061:  ldstr      "Successfully populated localized strings for Problem Categories for locale: "
    IL_0066:  ldloc.1
    IL_0067:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_006c:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0071:  br.s       IL_008a

    IL_0073:  ldstr      "en-US"
    IL_0078:  ldloc.0
    IL_0079:  call       bool VPhantom.LogCollector.LogCollectorUtils::PopulateLocaleProblemCategories(string,
                                                                                                         class VPhantom.LogCollector.ProblemCategory)
    IL_007e:  brfalse.s  IL_008a

    IL_0080:  ldstr      "Successfully populated English strings for Problem Categories"
    IL_0085:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_008a:  ldloc.0
    IL_008b:  ret
  } // end of method LogCollectorUtils::GetLocalizationForProblemCategory

  .method private hidebysig static bool  PopulateLocaleProblemCategories(string locale,
                                                                         class VPhantom.LogCollector.ProblemCategory problemCategory) cil managed
  {
    // Code size       627 (0x273)
    .maxstack  6
    .locals init (string V_0,
             string V_1,
             string V_2,
             string V_3,
             bool V_4,
             valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray> V_5,
             valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray> V_6,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> V_7,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject V_8,
             class VPhantom.LogCollector.Category V_9,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> V_10,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject V_11,
             class VPhantom.LogCollector.Subcategory V_12,
             class [mscorlib]System.Exception V_13)
    .try
    {
      IL_0000:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_UserDefinedDir()
      IL_0005:  ldstr      "Locales\\ProblemCategories"
      IL_000a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_000f:  stloc.0
      IL_0010:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
      IL_0015:  ldstr      "ReportProblemCategories.{0}.Json"
      IL_001a:  ldc.i4.1
      IL_001b:  newarr     [mscorlib]System.Object
      IL_0020:  dup
      IL_0021:  ldc.i4.0
      IL_0022:  ldarg.0
      IL_0023:  stelem.ref
      IL_0024:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                  string,
                                                                  object[])
      IL_0029:  stloc.1
      IL_002a:  ldloc.0
      IL_002b:  ldloc.1
      IL_002c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0031:  stloc.2
      IL_0032:  ldloc.2
      IL_0033:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_0038:  brtrue.s   IL_0056

      IL_003a:  ldstr      "File does not exist for Problem Categories: {0}"
      IL_003f:  ldc.i4.1
      IL_0040:  newarr     [mscorlib]System.Object
      IL_0045:  dup
      IL_0046:  ldc.i4.0
      IL_0047:  ldloc.2
      IL_0048:  stelem.ref
      IL_0049:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_004e:  ldc.i4.0
      IL_004f:  stloc.s    V_4
      IL_0051:  leave      IL_0270

      IL_0056:  ldloc.2
      IL_0057:  call       string [mscorlib]System.IO.File::ReadAllText(string)
      IL_005c:  stloc.3
      IL_005d:  ldloc.3
      IL_005e:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0063:  brfalse.s  IL_0077

      IL_0065:  ldstr      "Empty json!"
      IL_006a:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_006f:  ldc.i4.0
      IL_0070:  stloc.s    V_4
      IL_0072:  leave      IL_0270

      IL_0077:  ldstr      "Found Json: "
      IL_007c:  ldloc.3
      IL_007d:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0082:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0087:  ldloc.3
      IL_0088:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::Parse(string)
      IL_008d:  call       class ['VP-Common']VPhantom.Common.SerializableDictionary`2<string,!!0> ['VP-Common']VPhantom.Common.JsonExtensions::ToSerializableDictionary<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>(class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken)
      IL_0092:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::GetEnumerator()
      IL_0097:  stloc.s    V_5
      .try
      {
        IL_0099:  br         IL_0233

        IL_009e:  ldloca.s   V_5
        IL_00a0:  call       instance valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<!0,!1> valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Current()
        IL_00a5:  stloc.s    V_6
        IL_00a7:  ldloca.s   V_6
        IL_00a9:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Key()
        IL_00ae:  pop
        IL_00af:  ldloca.s   V_6
        IL_00b1:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Value()
        IL_00b6:  callvirt   instance int32 [Newtonsoft.Json]Newtonsoft.Json.Linq.JContainer::get_Count()
        IL_00bb:  brtrue.s   IL_00cf

        IL_00bd:  ldstr      "No Categories found in Json"
        IL_00c2:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
        IL_00c7:  ldc.i4.0
        IL_00c8:  stloc.s    V_4
        IL_00ca:  leave      IL_0270

        IL_00cf:  ldarg.1
        IL_00d0:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::get_Category()
        IL_00d5:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::Clear()
        IL_00da:  ldloca.s   V_6
        IL_00dc:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::get_Value()
        IL_00e1:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::GetEnumerator()
        IL_00e6:  stloc.s    V_7
        .try
        {
          IL_00e8:  br         IL_0219

          IL_00ed:  ldloc.s    V_7
          IL_00ef:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken>::get_Current()
          IL_00f4:  castclass  [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject
          IL_00f9:  stloc.s    V_8
          IL_00fb:  newobj     instance void VPhantom.LogCollector.Category::.ctor()
          IL_0100:  dup
          IL_0101:  ldloc.s    V_8
          IL_0103:  ldstr      "id"
          IL_0108:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_010d:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0112:  callvirt   instance void VPhantom.LogCollector.Category::set_categoryId(string)
          IL_0117:  dup
          IL_0118:  ldloc.s    V_8
          IL_011a:  ldstr      "value"
          IL_011f:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_0124:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0129:  callvirt   instance void VPhantom.LogCollector.Category::set_categoryValue(string)
          IL_012e:  dup
          IL_012f:  ldloc.s    V_8
          IL_0131:  ldstr      "showdropdown"
          IL_0136:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_013b:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0140:  callvirt   instance void VPhantom.LogCollector.Category::set_showdropdown(string)
          IL_0145:  stloc.s    V_9
          IL_0147:  ldloc.s    V_8
          IL_0149:  ldstr      "subcategory"
          IL_014e:  callvirt   instance bool [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::ContainsKey(string)
          IL_0153:  brfalse    IL_01f6

          IL_0158:  ldloc.s    V_8
          IL_015a:  ldstr      "subcategory"
          IL_015f:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
          IL_0164:  callvirt   instance string [mscorlib]System.Object::ToString()
          IL_0169:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::Parse(string)
          IL_016e:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::GetEnumerator()
          IL_0173:  stloc.s    V_10
          .try
          {
            IL_0175:  br.s       IL_01df

            IL_0177:  ldloc.s    V_10
            IL_0179:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken>::get_Current()
            IL_017e:  castclass  [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject
            IL_0183:  stloc.s    V_11
            IL_0185:  newobj     instance void VPhantom.LogCollector.Subcategory::.ctor()
            IL_018a:  dup
            IL_018b:  ldloc.s    V_11
            IL_018d:  ldstr      "id"
            IL_0192:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
            IL_0197:  callvirt   instance string [mscorlib]System.Object::ToString()
            IL_019c:  callvirt   instance void VPhantom.LogCollector.Subcategory::set_subcategoryId(string)
            IL_01a1:  dup
            IL_01a2:  ldloc.s    V_11
            IL_01a4:  ldstr      "value"
            IL_01a9:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
            IL_01ae:  callvirt   instance string [mscorlib]System.Object::ToString()
            IL_01b3:  callvirt   instance void VPhantom.LogCollector.Subcategory::set_subcategoryValue(string)
            IL_01b8:  dup
            IL_01b9:  ldloc.s    V_11
            IL_01bb:  ldstr      "showdropdown"
            IL_01c0:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
            IL_01c5:  callvirt   instance string [mscorlib]System.Object::ToString()
            IL_01ca:  callvirt   instance void VPhantom.LogCollector.Subcategory::set_showdropdown(string)
            IL_01cf:  stloc.s    V_12
            IL_01d1:  ldloc.s    V_9
            IL_01d3:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::get_Subcategory()
            IL_01d8:  ldloc.s    V_12
            IL_01da:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::Add(!0)
            IL_01df:  ldloc.s    V_10
            IL_01e1:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
            IL_01e6:  brtrue.s   IL_0177

            IL_01e8:  leave.s    IL_020c

          }  // end .try
          finally
          {
            IL_01ea:  ldloc.s    V_10
            IL_01ec:  brfalse.s  IL_01f5

            IL_01ee:  ldloc.s    V_10
            IL_01f0:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
            IL_01f5:  endfinally
          }  // end handler
          IL_01f6:  ldstr      "No Subcategories found in category: "
          IL_01fb:  ldloc.s    V_9
          IL_01fd:  callvirt   instance string VPhantom.LogCollector.Category::get_categoryId()
          IL_0202:  call       string [mscorlib]System.String::Concat(string,
                                                                      string)
          IL_0207:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
          IL_020c:  ldarg.1
          IL_020d:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::get_Category()
          IL_0212:  ldloc.s    V_9
          IL_0214:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::Add(!0)
          IL_0219:  ldloc.s    V_7
          IL_021b:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
          IL_0220:  brtrue     IL_00ed

          IL_0225:  leave.s    IL_0233

        }  // end .try
        finally
        {
          IL_0227:  ldloc.s    V_7
          IL_0229:  brfalse.s  IL_0232

          IL_022b:  ldloc.s    V_7
          IL_022d:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
          IL_0232:  endfinally
        }  // end handler
        IL_0233:  ldloca.s   V_5
        IL_0235:  call       instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>::MoveNext()
        IL_023a:  brtrue     IL_009e

        IL_023f:  leave.s    IL_024f

      }  // end .try
      finally
      {
        IL_0241:  ldloca.s   V_5
        IL_0243:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/Enumerator<string,class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray>
        IL_0249:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_024e:  endfinally
      }  // end handler
      IL_024f:  ldc.i4.1
      IL_0250:  stloc.s    V_4
      IL_0252:  leave.s    IL_0270

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0254:  stloc.s    V_13
      IL_0256:  ldstr      "Could not populate localizes strings for Problem Categories. Error: {0}"
      IL_025b:  ldc.i4.1
      IL_025c:  newarr     [mscorlib]System.Object
      IL_0261:  dup
      IL_0262:  ldc.i4.0
      IL_0263:  ldloc.s    V_13
      IL_0265:  stelem.ref
      IL_0266:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_026b:  ldc.i4.0
      IL_026c:  stloc.s    V_4
      IL_026e:  leave.s    IL_0270

    }  // end handler
    IL_0270:  ldloc.s    V_4
    IL_0272:  ret
  } // end of method LogCollectorUtils::PopulateLocaleProblemCategories

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method LogCollectorUtils::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       41 (0x29)
    .maxstack  8
    IL_0000:  ldnull
    IL_0001:  stsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_0006:  ldnull
    IL_0007:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
    IL_000c:  ldnull
    IL_000d:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
    IL_0012:  ldnull
    IL_0013:  stsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
    IL_0018:  ldnull
    IL_0019:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.LogCollector.LogCollectorUtils::sCategoryShowDropdownMapping
    IL_001e:  ldstr      "#99A9CF"
    IL_0023:  stsfld     string VPhantom.LogCollector.LogCollectorUtils::sDefaultBorderColorHex
    IL_0028:  ret
  } // end of method LogCollectorUtils::.cctor

} // end of class VPhantom.LogCollector.LogCollectorUtils

.class public auto ansi beforefieldinit VPhantom.LogCollector.Subcategory
       extends [mscorlib]System.Object
{
  .field private string '<subcategoryId>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<subcategoryValue>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<showdropdown>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname instance string 
          get_subcategoryId() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Subcategory::'<subcategoryId>k__BackingField'
    IL_0006:  ret
  } // end of method Subcategory::get_subcategoryId

  .method public hidebysig specialname instance void 
          set_subcategoryId(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Subcategory::'<subcategoryId>k__BackingField'
    IL_0007:  ret
  } // end of method Subcategory::set_subcategoryId

  .method public hidebysig specialname instance string 
          get_subcategoryValue() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Subcategory::'<subcategoryValue>k__BackingField'
    IL_0006:  ret
  } // end of method Subcategory::get_subcategoryValue

  .method public hidebysig specialname instance void 
          set_subcategoryValue(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Subcategory::'<subcategoryValue>k__BackingField'
    IL_0007:  ret
  } // end of method Subcategory::set_subcategoryValue

  .method public hidebysig specialname instance string 
          get_showdropdown() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Subcategory::'<showdropdown>k__BackingField'
    IL_0006:  ret
  } // end of method Subcategory::get_showdropdown

  .method public hidebysig specialname instance void 
          set_showdropdown(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Subcategory::'<showdropdown>k__BackingField'
    IL_0007:  ret
  } // end of method Subcategory::set_showdropdown

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method Subcategory::.ctor

  .property instance string subcategoryId()
  {
    .get instance string VPhantom.LogCollector.Subcategory::get_subcategoryId()
    .set instance void VPhantom.LogCollector.Subcategory::set_subcategoryId(string)
  } // end of property Subcategory::subcategoryId
  .property instance string subcategoryValue()
  {
    .get instance string VPhantom.LogCollector.Subcategory::get_subcategoryValue()
    .set instance void VPhantom.LogCollector.Subcategory::set_subcategoryValue(string)
  } // end of property Subcategory::subcategoryValue
  .property instance string showdropdown()
  {
    .get instance string VPhantom.LogCollector.Subcategory::get_showdropdown()
    .set instance void VPhantom.LogCollector.Subcategory::set_showdropdown(string)
  } // end of property Subcategory::showdropdown
} // end of class VPhantom.LogCollector.Subcategory

.class public auto ansi beforefieldinit VPhantom.LogCollector.Category
       extends [mscorlib]System.Object
{
  .field private initonly class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> '<Subcategory>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<categoryId>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<categoryValue>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private string '<showdropdown>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> 
          get_Subcategory() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::'<Subcategory>k__BackingField'
    IL_0006:  ret
  } // end of method Category::get_Subcategory

  .method public hidebysig specialname instance string 
          get_categoryId() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Category::'<categoryId>k__BackingField'
    IL_0006:  ret
  } // end of method Category::get_categoryId

  .method public hidebysig specialname instance void 
          set_categoryId(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Category::'<categoryId>k__BackingField'
    IL_0007:  ret
  } // end of method Category::set_categoryId

  .method public hidebysig specialname instance string 
          get_categoryValue() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Category::'<categoryValue>k__BackingField'
    IL_0006:  ret
  } // end of method Category::get_categoryValue

  .method public hidebysig specialname instance void 
          set_categoryValue(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Category::'<categoryValue>k__BackingField'
    IL_0007:  ret
  } // end of method Category::set_categoryValue

  .method public hidebysig specialname instance string 
          get_showdropdown() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.LogCollector.Category::'<showdropdown>k__BackingField'
    IL_0006:  ret
  } // end of method Category::get_showdropdown

  .method public hidebysig specialname instance void 
          set_showdropdown(string 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string VPhantom.LogCollector.Category::'<showdropdown>k__BackingField'
    IL_0007:  ret
  } // end of method Category::set_showdropdown

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       18 (0x12)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>::.ctor()
    IL_0006:  stfld      class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::'<Subcategory>k__BackingField'
    IL_000b:  ldarg.0
    IL_000c:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0011:  ret
  } // end of method Category::.ctor

  .property instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory>
          Subcategory()
  {
    .get instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Subcategory> VPhantom.LogCollector.Category::get_Subcategory()
  } // end of property Category::Subcategory
  .property instance string categoryId()
  {
    .get instance string VPhantom.LogCollector.Category::get_categoryId()
    .set instance void VPhantom.LogCollector.Category::set_categoryId(string)
  } // end of property Category::categoryId
  .property instance string categoryValue()
  {
    .get instance string VPhantom.LogCollector.Category::get_categoryValue()
    .set instance void VPhantom.LogCollector.Category::set_categoryValue(string)
  } // end of property Category::categoryValue
  .property instance string showdropdown()
  {
    .get instance string VPhantom.LogCollector.Category::get_showdropdown()
    .set instance void VPhantom.LogCollector.Category::set_showdropdown(string)
  } // end of property Category::showdropdown
} // end of class VPhantom.LogCollector.Category

.class public auto ansi beforefieldinit VPhantom.LogCollector.ProblemCategory
       extends [mscorlib]System.Object
{
  .field private initonly class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> '<Category>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> 
          get_Category() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::'<Category>k__BackingField'
    IL_0006:  ret
  } // end of method ProblemCategory::get_Category

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       18 (0x12)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>::.ctor()
    IL_0006:  stfld      class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::'<Category>k__BackingField'
    IL_000b:  ldarg.0
    IL_000c:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0011:  ret
  } // end of method ProblemCategory::.ctor

  .property instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category>
          Category()
  {
    .get instance class [mscorlib]System.Collections.Generic.List`1<class VPhantom.LogCollector.Category> VPhantom.LogCollector.ProblemCategory::get_Category()
  } // end of property ProblemCategory::Category
} // end of class VPhantom.LogCollector.ProblemCategory

.class public abstract auto ansi sealed beforefieldinit VPhantom.LogCollector.LogWriter
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested private LogLevel
         extends [mscorlib]System.Enum
  {
    .field public specialname rtspecialname int32 value__
    .field public static literal valuetype VPhantom.LogCollector.LogWriter/LogLevel Info = int32(0x00000000)
    .field public static literal valuetype VPhantom.LogCollector.LogWriter/LogLevel Error = int32(0x00000001)
  } // end of class LogLevel

  .field private static class [mscorlib]System.IO.StreamWriter sWriter
  .field private static string sFilePath
  .field private static literal int32 CLOSE_AFTER_LINES = int32(0x00000032)
  .field private static int32 sWrittenLines
  .field private static object syncRoot
  .method public hidebysig static void  SetDir(string dir) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldstr      "LogCollector.log"
    IL_0006:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_000b:  stsfld     string VPhantom.LogCollector.LogWriter::sFilePath
    IL_0010:  ret
  } // end of method LogWriter::SetDir

  .method private hidebysig static string 
          GetPrefix(valuetype VPhantom.LogCollector.LogWriter/LogLevel level) cil managed
  {
    // Code size       170 (0xaa)
    .maxstack  6
    .locals init (valuetype [mscorlib]System.DateTime V_0,
             int32 V_1)
    IL_0000:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
    IL_0005:  stloc.0
    IL_0006:  call       class [mscorlib]System.Threading.Thread [mscorlib]System.Threading.Thread::get_CurrentThread()
    IL_000b:  callvirt   instance int32 [mscorlib]System.Threading.Thread::get_ManagedThreadId()
    IL_0010:  stloc.1
    IL_0011:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_0016:  ldstr      "{0:D4}-{1:D2}-{2:D2} {3:D2}:{4:D2}:{5:D2}.{6:D3} {7:X5}: {8}"
    IL_001b:  ldc.i4.s   9
    IL_001d:  newarr     [mscorlib]System.Object
    IL_0022:  dup
    IL_0023:  ldc.i4.0
    IL_0024:  ldloca.s   V_0
    IL_0026:  call       instance int32 [mscorlib]System.DateTime::get_Year()
    IL_002b:  box        [mscorlib]System.Int32
    IL_0030:  stelem.ref
    IL_0031:  dup
    IL_0032:  ldc.i4.1
    IL_0033:  ldloca.s   V_0
    IL_0035:  call       instance int32 [mscorlib]System.DateTime::get_Month()
    IL_003a:  box        [mscorlib]System.Int32
    IL_003f:  stelem.ref
    IL_0040:  dup
    IL_0041:  ldc.i4.2
    IL_0042:  ldloca.s   V_0
    IL_0044:  call       instance int32 [mscorlib]System.DateTime::get_Day()
    IL_0049:  box        [mscorlib]System.Int32
    IL_004e:  stelem.ref
    IL_004f:  dup
    IL_0050:  ldc.i4.3
    IL_0051:  ldloca.s   V_0
    IL_0053:  call       instance int32 [mscorlib]System.DateTime::get_Hour()
    IL_0058:  box        [mscorlib]System.Int32
    IL_005d:  stelem.ref
    IL_005e:  dup
    IL_005f:  ldc.i4.4
    IL_0060:  ldloca.s   V_0
    IL_0062:  call       instance int32 [mscorlib]System.DateTime::get_Minute()
    IL_0067:  box        [mscorlib]System.Int32
    IL_006c:  stelem.ref
    IL_006d:  dup
    IL_006e:  ldc.i4.5
    IL_006f:  ldloca.s   V_0
    IL_0071:  call       instance int32 [mscorlib]System.DateTime::get_Second()
    IL_0076:  box        [mscorlib]System.Int32
    IL_007b:  stelem.ref
    IL_007c:  dup
    IL_007d:  ldc.i4.6
    IL_007e:  ldloca.s   V_0
    IL_0080:  call       instance int32 [mscorlib]System.DateTime::get_Millisecond()
    IL_0085:  box        [mscorlib]System.Int32
    IL_008a:  stelem.ref
    IL_008b:  dup
    IL_008c:  ldc.i4.7
    IL_008d:  ldloc.1
    IL_008e:  box        [mscorlib]System.Int32
    IL_0093:  stelem.ref
    IL_0094:  dup
    IL_0095:  ldc.i4.8
    IL_0096:  ldarga.s   level
    IL_0098:  constrained. VPhantom.LogCollector.LogWriter/LogLevel
    IL_009e:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_00a3:  stelem.ref
    IL_00a4:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_00a9:  ret
  } // end of method LogWriter::GetPrefix

  .method public hidebysig static void  Info(string fmt,
                                             object[] args) cil managed
  {
    .param [2]
    .custom instance void [mscorlib]System.ParamArrayAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       26 (0x1a)
    .maxstack  8
    IL_0000:  ldc.i4.0
    IL_0001:  ldarg.0
    IL_0002:  ldarg.1
    IL_0003:  call       void VPhantom.LogCollector.LogWriter::WriteLog(valuetype VPhantom.LogCollector.LogWriter/LogLevel,
                                                                          string,
                                                                          object[])
    IL_0008:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_000d:  ldarg.0
    IL_000e:  ldarg.1
    IL_000f:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0014:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0019:  ret
  } // end of method LogWriter::Info

  .method public hidebysig static void  Error(string fmt,
                                              object[] args) cil managed
  {
    .param [2]
    .custom instance void [mscorlib]System.ParamArrayAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       26 (0x1a)
    .maxstack  8
    IL_0000:  ldc.i4.1
    IL_0001:  ldarg.0
    IL_0002:  ldarg.1
    IL_0003:  call       void VPhantom.LogCollector.LogWriter::WriteLog(valuetype VPhantom.LogCollector.LogWriter/LogLevel,
                                                                          string,
                                                                          object[])
    IL_0008:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
    IL_000d:  ldarg.0
    IL_000e:  ldarg.1
    IL_000f:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0014:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0019:  ret
  } // end of method LogWriter::Error

  .method public hidebysig static void  Close() cil managed
  {
    // Code size       61 (0x3d)
    .maxstack  1
    .locals init (object V_0)
    IL_0000:  ldsfld     object VPhantom.LogCollector.LogWriter::syncRoot
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  call       void [mscorlib]System.Threading.Monitor::Enter(object)
    .try
    {
      IL_000c:  ldsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_0011:  brfalse.s  IL_0033

      IL_0013:  ldsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_0018:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_001d:  ldc.i4.0
      IL_001e:  stsfld     int32 VPhantom.LogCollector.LogWriter::sWrittenLines
      IL_0023:  ldsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_0028:  callvirt   instance void [mscorlib]System.IO.TextWriter::Dispose()
      IL_002d:  ldnull
      IL_002e:  stsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_0033:  leave.s    IL_003c

    }  // end .try
    finally
    {
      IL_0035:  ldloc.0
      IL_0036:  call       void [mscorlib]System.Threading.Monitor::Exit(object)
      IL_003b:  endfinally
    }  // end handler
    IL_003c:  ret
  } // end of method LogWriter::Close

  .method private hidebysig static void  WriteLog(valuetype VPhantom.LogCollector.LogWriter/LogLevel lvl,
                                                  string fmt,
                                                  object[] args) cil managed
  {
    .param [3]
    .custom instance void [mscorlib]System.ParamArrayAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       123 (0x7b)
    .maxstack  7
    .locals init (object V_0)
    IL_0000:  ldsfld     object VPhantom.LogCollector.LogWriter::syncRoot
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  call       void [mscorlib]System.Threading.Monitor::Enter(object)
    .try
    {
      IL_000c:  ldsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_0011:  brtrue.s   IL_002a

      IL_0013:  ldsfld     string VPhantom.LogCollector.LogWriter::sFilePath
      IL_0018:  ldc.i4.1
      IL_0019:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string,
                                                                                 bool)
      IL_001e:  dup
      IL_001f:  ldc.i4.1
      IL_0020:  callvirt   instance void [mscorlib]System.IO.StreamWriter::set_AutoFlush(bool)
      IL_0025:  stsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_002a:  ldsfld     class [mscorlib]System.IO.StreamWriter VPhantom.LogCollector.LogWriter::sWriter
      IL_002f:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
      IL_0034:  ldstr      "{0}: {1}"
      IL_0039:  ldc.i4.2
      IL_003a:  newarr     [mscorlib]System.Object
      IL_003f:  dup
      IL_0040:  ldc.i4.0
      IL_0041:  ldarg.0
      IL_0042:  call       string VPhantom.LogCollector.LogWriter::GetPrefix(valuetype VPhantom.LogCollector.LogWriter/LogLevel)
      IL_0047:  stelem.ref
      IL_0048:  dup
      IL_0049:  ldc.i4.1
      IL_004a:  ldarg.1
      IL_004b:  stelem.ref
      IL_004c:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                  string,
                                                                  object[])
      IL_0051:  ldarg.2
      IL_0052:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine(string,
                                                                                   object[])
      IL_0057:  ldsfld     int32 VPhantom.LogCollector.LogWriter::sWrittenLines
      IL_005c:  ldc.i4.1
      IL_005d:  add
      IL_005e:  stsfld     int32 VPhantom.LogCollector.LogWriter::sWrittenLines
      IL_0063:  leave.s    IL_006c

    }  // end .try
    finally
    {
      IL_0065:  ldloc.0
      IL_0066:  call       void [mscorlib]System.Threading.Monitor::Exit(object)
      IL_006b:  endfinally
    }  // end handler
    IL_006c:  ldsfld     int32 VPhantom.LogCollector.LogWriter::sWrittenLines
    IL_0071:  ldc.i4.s   50
    IL_0073:  blt.s      IL_007a

    IL_0075:  call       void VPhantom.LogCollector.LogWriter::Close()
    IL_007a:  ret
  } // end of method LogWriter::WriteLog

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       27 (0x1b)
    .maxstack  8
    IL_0000:  ldstr      ""
    IL_0005:  stsfld     string VPhantom.LogCollector.LogWriter::sFilePath
    IL_000a:  ldc.i4.0
    IL_000b:  stsfld     int32 VPhantom.LogCollector.LogWriter::sWrittenLines
    IL_0010:  newobj     instance void [mscorlib]System.Object::.ctor()
    IL_0015:  stsfld     object VPhantom.LogCollector.LogWriter::syncRoot
    IL_001a:  ret
  } // end of method LogWriter::.cctor

} // end of class VPhantom.LogCollector.LogWriter

.class public auto ansi beforefieldinit VPhantom.LogCollector.MainWindow
       extends [PresentationFramework]System.Windows.Window
       implements [WindowsBase]System.Windows.Markup.IComponentConnector,
                  [PresentationFramework]System.Windows.Markup.IStyleConnector
{
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass19_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public string 'value'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass19_0'::.ctor

    .method assembly hidebysig instance bool 
            '<FindKey>b__0'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string> item) cil managed
    {
      // Code size       20 (0x14)
      .maxstack  8
      IL_0000:  ldarga.s   item
      IL_0002:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>::get_Value()
      IL_0007:  ldarg.0
      IL_0008:  ldfld      string VPhantom.LogCollector.MainWindow/'<>c__DisplayClass19_0'::'value'
      IL_000d:  ldc.i4.4
      IL_000e:  call       bool [mscorlib]System.String::Equals(string,
                                                                string,
                                                                valuetype [mscorlib]System.StringComparison)
      IL_0013:  ret
    } // end of method '<>c__DisplayClass19_0'::'<FindKey>b__0'

  } // end of class '<>c__DisplayClass19_0'

  .class auto ansi serializable sealed nested private beforefieldinit '<>c'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public static initonly class VPhantom.LogCollector.MainWindow/'<>c' '<>9'
    .field public static class [mscorlib]System.Predicate`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> '<>9__22_0'
    .field public static class [mscorlib]System.Comparison`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> '<>9__22_1'
    .method private hidebysig specialname rtspecialname static 
            void  .cctor() cil managed
    {
      // Code size       11 (0xb)
      .maxstack  8
      IL_0000:  newobj     instance void VPhantom.LogCollector.MainWindow/'<>c'::.ctor()
      IL_0005:  stsfld     class VPhantom.LogCollector.MainWindow/'<>c' VPhantom.LogCollector.MainWindow/'<>c'::'<>9'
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

    .method assembly hidebysig instance bool 
            '<AddAppNames>b__22_0'(class ['VP-Common']VPhantom.Common.Tuple`2<string,string> _) cil managed
    {
      // Code size       27 (0x1b)
      .maxstack  8
      IL_0000:  ldarg.1
      IL_0001:  callvirt   instance !0 class ['VP-Common']VPhantom.Common.Tuple`1<string>::get_Item1()
      IL_0006:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_000b:  brtrue.s   IL_0019

      IL_000d:  ldarg.1
      IL_000e:  callvirt   instance !1 class ['VP-Common']VPhantom.Common.Tuple`2<string,string>::get_Item2()
      IL_0013:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0018:  ret

      IL_0019:  ldc.i4.1
      IL_001a:  ret
    } // end of method '<>c'::'<AddAppNames>b__22_0'

    .method assembly hidebysig instance int32 
            '<AddAppNames>b__22_1'(class ['VP-Common']VPhantom.Common.Tuple`2<string,string> x,
                                   class ['VP-Common']VPhantom.Common.Tuple`2<string,string> y) cil managed
    {
      // Code size       19 (0x13)
      .maxstack  8
      IL_0000:  ldarg.1
      IL_0001:  callvirt   instance !0 class ['VP-Common']VPhantom.Common.Tuple`1<string>::get_Item1()
      IL_0006:  ldarg.2
      IL_0007:  callvirt   instance !0 class ['VP-Common']VPhantom.Common.Tuple`1<string>::get_Item1()
      IL_000c:  ldc.i4.4
      IL_000d:  call       int32 [mscorlib]System.String::Compare(string,
                                                                  string,
                                                                  valuetype [mscorlib]System.StringComparison)
      IL_0012:  ret
    } // end of method '<>c'::'<AddAppNames>b__22_1'

  } // end of class '<>c'

  .field private static literal int64 TOTAL_ATTACHMENT_MAX_SIZE = int64(0x1900000)
  .field private static string[] sNotAllowedAttachmentExtensions
  .field private class ['VP-Common']VPhantom.Common.CustomToastPopupControl mToastPopup
  .field private class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> mAttachedFiles
  .field private class [mscorlib]System.Collections.Generic.List`1<string> mInvalidExtensionFiles
  .field private static class VPhantom.LogCollector.MainWindow '<Instance>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field assembly class [PresentationFramework]System.Windows.Controls.Border mBorder
  .field assembly class ['VP-Common']VPhantom.Common.CustomPictureBox mCloseBtn
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mTitle
  .field assembly class [PresentationFramework]System.Windows.Controls.StackPanel mGifGrid
  .field assembly class [PresentationFramework]System.Windows.Controls.Image mLoadingImage
  .field assembly class [PresentationFramework]System.Windows.Controls.StackPanel mCategoryStackPanel
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mCategoryTextBlock
  .field assembly class ['VP-Common']VPhantom.Common.CustomComboBox mCategoryComboBox
  .field assembly class [PresentationFramework]System.Windows.Controls.StackPanel mSubCategoryStackPanel
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mSubCategoryTextBlock
  .field assembly class ['VP-Common']VPhantom.Common.CustomComboBox mSubCategoryCombobox
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mAppDetailsTextBlock
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mAppNameTitle
  .field assembly class ['VP-Common']VPhantom.Common.CustomComboBox mAppListComboBox
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mAppNameGrid
  .field assembly class ['VP-Common']VPhantom.Common.CustomTextBox mAppNameTextBox
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mDescribeProblemTextBlock
  .field assembly class ['VP-Common']VPhantom.Common.CustomTextBox mDescribeProblemTextBox
  .field assembly class ['VP-Common']VPhantom.Common.CustomButton mChooseButton
  .field assembly class [PresentationFramework]System.Windows.Controls.ListBox mAttachedFilesListBox
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mEmailTextBlock
  .field assembly class ['VP-Common']VPhantom.Common.CustomTextBox mEmailTextBox
  .field assembly class ['VP-Common']VPhantom.Common.CustomButton mBtn
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mChinaSupportLinks
  .field private bool _contentLoaded
  .method public hidebysig specialname static 
          class VPhantom.LogCollector.MainWindow 
          get_Instance() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  ldsfld     class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::'<Instance>k__BackingField'
    IL_0005:  ret
  } // end of method MainWindow::get_Instance

  .method private hidebysig specialname static 
          void  set_Instance(class VPhantom.LogCollector.MainWindow 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  stsfld     class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::'<Instance>k__BackingField'
    IL_0006:  ret
  } // end of method MainWindow::set_Instance

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       329 (0x149)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0,
             class [PresentationCore]System.Windows.Media.ImageSource V_1,
             class [mscorlib]System.Exception V_2)
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string>::.ctor()
    IL_0006:  stfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_000b:  ldarg.0
    IL_000c:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_0011:  stfld      class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.LogCollector.MainWindow::mInvalidExtensionFiles
    IL_0016:  ldarg.0
    IL_0017:  call       instance void [PresentationFramework]System.Windows.Window::.ctor()
    IL_001c:  ldarg.0
    IL_001d:  call       void VPhantom.LogCollector.MainWindow::set_Instance(class VPhantom.LogCollector.MainWindow)
    IL_0022:  ldarg.0
    IL_0023:  call       instance void VPhantom.LogCollector.MainWindow::InitializeComponent()
    IL_0028:  ldarg.0
    IL_0029:  ldstr      "STRING_VPH_SUPPORT_UTILITY"
    IL_002e:  ldstr      ""
    IL_0033:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0038:  call       instance void [PresentationFramework]System.Windows.Window::set_Title(string)
    .try
    {
      IL_003d:  ldarg.0
      IL_003e:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
      IL_0043:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_VPhantomAccountId()
      IL_0048:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBox::set_Text(string)
      IL_004d:  ldarg.0
      IL_004e:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
      IL_0053:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBox::get_Text()
      IL_0058:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_005d:  brfalse.s  IL_009f

      IL_005f:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
      IL_0064:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
      IL_0069:  call       class ['VP-Common']VPhantom.Common.ConfInstanceReader ['VP-Common']VPhantom.Common.ConfReader::Guest(string)
      IL_006e:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<string> ['VP-Common']VPhantom.Common.ConfInstanceReader::get_GoogleAccountLogins()
      IL_0073:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
      IL_0078:  ldc.i4.0
      IL_0079:  ble.s      IL_009f

      IL_007b:  ldarg.0
      IL_007c:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
      IL_0081:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
      IL_0086:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
      IL_008b:  call       class ['VP-Common']VPhantom.Common.ConfInstanceReader ['VP-Common']VPhantom.Common.ConfReader::Guest(string)
      IL_0090:  callvirt   instance class [mscorlib]System.Collections.Generic.List`1<string> ['VP-Common']VPhantom.Common.ConfInstanceReader::get_GoogleAccountLogins()
      IL_0095:  call       !!0 [System.Core]System.Linq.Enumerable::FirstOrDefault<string>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
      IL_009a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBox::set_Text(string)
      IL_009f:  leave.s    IL_00bd

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00a1:  stloc.0
      IL_00a2:  ldstr      "Error while reading VPhantomAccountId. Ex: {0}"
      IL_00a7:  ldc.i4.1
      IL_00a8:  newarr     [mscorlib]System.Object
      IL_00ad:  dup
      IL_00ae:  ldc.i4.0
      IL_00af:  ldloc.0
      IL_00b0:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_00b5:  stelem.ref
      IL_00b6:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_00bb:  leave.s    IL_00bd

    }  // end handler
    IL_00bd:  ldarg.0
    IL_00be:  call       instance void VPhantom.LogCollector.MainWindow::AddAsteriskToMandatoryFields()
    .try
    {
      IL_00c3:  call       string ['VP-Common']VPhantom.Common.CustomPictureBox::get_AssetsDir()
      IL_00c8:  ldstr      "loadingCircles.gif"
      IL_00cd:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00d2:  newobj     instance void [System]System.Uri::.ctor(string)
      IL_00d7:  newobj     instance void [PresentationCore]System.Windows.Media.Imaging.BitmapImage::.ctor(class [System]System.Uri)
      IL_00dc:  stloc.1
      IL_00dd:  ldarg.0
      IL_00de:  ldfld      class [PresentationFramework]System.Windows.Controls.Image VPhantom.LogCollector.MainWindow::mLoadingImage
      IL_00e3:  ldloc.1
      IL_00e4:  call       void ['VP-Common']VPhantom.Common.ImageBehavior::SetAnimatedSource(class [PresentationFramework]System.Windows.Controls.Image,
                                                                                                class [PresentationCore]System.Windows.Media.ImageSource)
      IL_00e9:  leave.s    IL_0107

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00eb:  stloc.2
      IL_00ec:  ldstr      "Couldn't set loading gif, Ex: {0}"
      IL_00f1:  ldc.i4.1
      IL_00f2:  newarr     [mscorlib]System.Object
      IL_00f7:  dup
      IL_00f8:  ldc.i4.0
      IL_00f9:  ldloc.2
      IL_00fa:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_00ff:  stelem.ref
      IL_0100:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_0105:  leave.s    IL_0107

    }  // end handler
    IL_0107:  call       class ['VP-Common']VPhantom.Common.Customizations ['VP-Common']VPhantom.Common.Customizations::get_Instance()
    IL_010c:  callvirt   instance bool ['VP-Common']VPhantom.Common.Customizations::get_ShowChinaSupportLinks()
    IL_0111:  brfalse.s  IL_011f

    IL_0113:  ldarg.0
    IL_0114:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.LogCollector.MainWindow::mChinaSupportLinks
    IL_0119:  ldc.i4.0
    IL_011a:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_011f:  call       void VPhantom.LogCollector.LogCollectorUtils::GetCategoriesInBackground()
    IL_0124:  ldarg.0
    IL_0125:  ldarg.0
    IL_0126:  ldftn      instance void VPhantom.LogCollector.MainWindow::MainWindow_Loaded(object,
                                                                                             class [PresentationCore]System.Windows.RoutedEventArgs)
    IL_012c:  newobj     instance void [PresentationCore]System.Windows.RoutedEventHandler::.ctor(object,
                                                                                                  native int)
    IL_0131:  call       instance void [PresentationFramework]System.Windows.FrameworkElement::add_Loaded(class [PresentationCore]System.Windows.RoutedEventHandler)
    IL_0136:  ldarg.0
    IL_0137:  ldarg.0
    IL_0138:  ldftn      instance void VPhantom.LogCollector.MainWindow::MainWindow_Closing(object,
                                                                                              class [System]System.ComponentModel.CancelEventArgs)
    IL_013e:  newobj     instance void [System]System.ComponentModel.CancelEventHandler::.ctor(object,
                                                                                               native int)
    IL_0143:  call       instance void [PresentationFramework]System.Windows.Window::add_Closing(class [System]System.ComponentModel.CancelEventHandler)
    IL_0148:  ret
  } // end of method MainWindow::.ctor

  .method private hidebysig instance void 
          AddAsteriskToMandatoryFields() cil managed
  {
    // Code size       185 (0xb9)
    .maxstack  7
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mEmailTextBlock
    IL_0006:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_000b:  ldstr      "{0}*"
    IL_0010:  ldc.i4.1
    IL_0011:  newarr     [mscorlib]System.Object
    IL_0016:  dup
    IL_0017:  ldc.i4.0
    IL_0018:  ldarg.0
    IL_0019:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mEmailTextBlock
    IL_001e:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBlock::get_Text()
    IL_0023:  stelem.ref
    IL_0024:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0029:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_002e:  ldarg.0
    IL_002f:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mDescribeProblemTextBlock
    IL_0034:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0039:  ldstr      "{0}*"
    IL_003e:  ldc.i4.1
    IL_003f:  newarr     [mscorlib]System.Object
    IL_0044:  dup
    IL_0045:  ldc.i4.0
    IL_0046:  ldarg.0
    IL_0047:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mDescribeProblemTextBlock
    IL_004c:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBlock::get_Text()
    IL_0051:  stelem.ref
    IL_0052:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0057:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_005c:  ldarg.0
    IL_005d:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mCategoryTextBlock
    IL_0062:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0067:  ldstr      "{0}*"
    IL_006c:  ldc.i4.1
    IL_006d:  newarr     [mscorlib]System.Object
    IL_0072:  dup
    IL_0073:  ldc.i4.0
    IL_0074:  ldarg.0
    IL_0075:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mCategoryTextBlock
    IL_007a:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBlock::get_Text()
    IL_007f:  stelem.ref
    IL_0080:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_0085:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_008a:  ldarg.0
    IL_008b:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mSubCategoryTextBlock
    IL_0090:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_0095:  ldstr      "{0}*"
    IL_009a:  ldc.i4.1
    IL_009b:  newarr     [mscorlib]System.Object
    IL_00a0:  dup
    IL_00a1:  ldc.i4.0
    IL_00a2:  ldarg.0
    IL_00a3:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mSubCategoryTextBlock
    IL_00a8:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBlock::get_Text()
    IL_00ad:  stelem.ref
    IL_00ae:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                string,
                                                                object[])
    IL_00b3:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_00b8:  ret
  } // end of method MainWindow::AddAsteriskToMandatoryFields

  .method private hidebysig instance void 
          MainWindow_Closing(object sender,
                             class [System]System.ComponentModel.CancelEventArgs e) cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  call       class [PresentationFramework]System.Windows.Application [PresentationFramework]System.Windows.Application::get_Current()
    IL_0005:  callvirt   instance void [PresentationFramework]System.Windows.Application::Shutdown()
    IL_000a:  ret
  } // end of method MainWindow::MainWindow_Closing

  .method private hidebysig instance void 
          MainWindow_Loaded(object sender,
                            class [PresentationCore]System.Windows.RoutedEventArgs e) cil managed
  {
    // Code size       63 (0x3f)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mSubCategoryStackPanel
    IL_0006:  ldc.i4.1
    IL_0007:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_000c:  ldarg.0
    IL_000d:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_0012:  ldc.i4.2
    IL_0013:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0018:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_001d:  brfalse.s  IL_0026

    IL_001f:  ldarg.0
    IL_0020:  call       instance void VPhantom.LogCollector.MainWindow::AddCategories()
    IL_0025:  ret

    IL_0026:  ldarg.0
    IL_0027:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mCategoryStackPanel
    IL_002c:  ldc.i4.2
    IL_002d:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0032:  ldarg.0
    IL_0033:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mGifGrid
    IL_0038:  ldc.i4.0
    IL_0039:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_003e:  ret
  } // end of method MainWindow::MainWindow_Loaded

  .method public hidebysig instance void 
          AddCategories() cil managed
  {
    // Code size       35 (0x23)
    .maxstack  8
    IL_0000:  call       class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::get_Instance()
    IL_0005:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_000a:  ldarg.0
    IL_000b:  ldftn      instance void VPhantom.LogCollector.MainWindow::'<AddCategories>b__13_0'()
    IL_0011:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0016:  ldc.i4.0
    IL_0017:  newarr     [mscorlib]System.Object
    IL_001c:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0021:  pop
    IL_0022:  ret
  } // end of method MainWindow::AddCategories

  .method public hidebysig static int32  IndexOfCategoryHavingId(string categoryId) cil managed
  {
    // Code size       59 (0x3b)
    .maxstack  3
    .locals init (int32 V_0,
             string[] V_1,
             int32 V_2,
             string V_3)
    IL_0000:  ldc.i4.1
    IL_0001:  stloc.0
    IL_0002:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_0007:  stloc.1
    IL_0008:  ldc.i4.0
    IL_0009:  stloc.2
    IL_000a:  br.s       IL_0033

    IL_000c:  ldloc.1
    IL_000d:  ldloc.2
    IL_000e:  ldelem.ref
    IL_000f:  stloc.3
    IL_0010:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
    IL_0015:  ldloc.3
    IL_0016:  callvirt   instance object [mscorlib]System.Collections.Hashtable::get_Item(object)
    IL_001b:  castclass  [mscorlib]System.String
    IL_0020:  ldarg.0
    IL_0021:  ldc.i4.4
    IL_0022:  callvirt   instance bool [mscorlib]System.String::Equals(string,
                                                                       valuetype [mscorlib]System.StringComparison)
    IL_0027:  brfalse.s  IL_002b

    IL_0029:  ldloc.0
    IL_002a:  ret

    IL_002b:  ldloc.0
    IL_002c:  ldc.i4.1
    IL_002d:  add
    IL_002e:  stloc.0
    IL_002f:  ldloc.2
    IL_0030:  ldc.i4.1
    IL_0031:  add
    IL_0032:  stloc.2
    IL_0033:  ldloc.2
    IL_0034:  ldloc.1
    IL_0035:  ldlen
    IL_0036:  conv.i4
    IL_0037:  blt.s      IL_000c

    IL_0039:  ldc.i4.0
    IL_003a:  ret
  } // end of method MainWindow::IndexOfCategoryHavingId

  .method public hidebysig instance int32 
          IndexOfSubCategoryHavingId(string subcategoryId) cil managed
  {
    // Code size       216 (0xd8)
    .maxstack  5
    .locals init (int32 V_0,
             string V_1,
             int32 V_2,
             string V_3,
             class [mscorlib]System.Collections.IEnumerator V_4,
             object V_5,
             class [mscorlib]System.IDisposable V_6,
             class [mscorlib]System.Exception V_7)
    .try
    {
      IL_0000:  ldc.i4.0
      IL_0001:  stloc.0
      IL_0002:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
      IL_0007:  ldarg.0
      IL_0008:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
      IL_000d:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
      IL_0012:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
      IL_0017:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
      IL_001c:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0021:  callvirt   instance object [mscorlib]System.Collections.Hashtable::get_Item(object)
      IL_0026:  castclass  [mscorlib]System.String
      IL_002b:  stloc.1
      IL_002c:  ldloc.1
      IL_002d:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0032:  brfalse.s  IL_003b

      IL_0034:  ldc.i4.0
      IL_0035:  stloc.2
      IL_0036:  leave      IL_00d6

      IL_003b:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_0040:  ldloc.1
      IL_0041:  callvirt   instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::ContainsKey(!0)
      IL_0046:  brfalse.s  IL_00b9

      IL_0048:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_004d:  ldloc.1
      IL_004e:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
      IL_0053:  ldarg.1
      IL_0054:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_0059:  stloc.3
      IL_005a:  ldarg.0
      IL_005b:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0060:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
      IL_0065:  callvirt   instance class [mscorlib]System.Collections.IEnumerator [mscorlib]System.Collections.IEnumerable::GetEnumerator()
      IL_006a:  stloc.s    V_4
      .try
      {
        IL_006c:  br.s       IL_0099

        IL_006e:  ldloc.s    V_4
        IL_0070:  callvirt   instance object [mscorlib]System.Collections.IEnumerator::get_Current()
        IL_0075:  stloc.s    V_5
        IL_0077:  ldloc.3
        IL_0078:  ldloc.s    V_5
        IL_007a:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
        IL_007f:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
        IL_0084:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0089:  ldc.i4.4
        IL_008a:  callvirt   instance bool [mscorlib]System.String::Equals(string,
                                                                           valuetype [mscorlib]System.StringComparison)
        IL_008f:  brfalse.s  IL_0095

        IL_0091:  ldloc.0
        IL_0092:  stloc.2
        IL_0093:  leave.s    IL_00d6

        IL_0095:  ldloc.0
        IL_0096:  ldc.i4.1
        IL_0097:  add
        IL_0098:  stloc.0
        IL_0099:  ldloc.s    V_4
        IL_009b:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
        IL_00a0:  brtrue.s   IL_006e

        IL_00a2:  leave.s    IL_00b9

      }  // end .try
      finally
      {
        IL_00a4:  ldloc.s    V_4
        IL_00a6:  isinst     [mscorlib]System.IDisposable
        IL_00ab:  stloc.s    V_6
        IL_00ad:  ldloc.s    V_6
        IL_00af:  brfalse.s  IL_00b8

        IL_00b1:  ldloc.s    V_6
        IL_00b3:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00b8:  endfinally
      }  // end handler
      IL_00b9:  leave.s    IL_00d4

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00bb:  stloc.s    V_7
      IL_00bd:  ldstr      "Error in getting subcategory, Err: {0}"
      IL_00c2:  ldc.i4.1
      IL_00c3:  newarr     [mscorlib]System.Object
      IL_00c8:  dup
      IL_00c9:  ldc.i4.0
      IL_00ca:  ldloc.s    V_7
      IL_00cc:  stelem.ref
      IL_00cd:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_00d2:  leave.s    IL_00d4

    }  // end handler
    IL_00d4:  ldc.i4.0
    IL_00d5:  ret

    IL_00d6:  ldloc.2
    IL_00d7:  ret
  } // end of method MainWindow::IndexOfSubCategoryHavingId

  .method assembly hidebysig instance void 
          ShowCategories(object sender,
                         class [System]System.ComponentModel.RunWorkerCompletedEventArgs e) cil managed
  {
    // Code size       25 (0x19)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mGifGrid
    IL_0006:  ldc.i4.2
    IL_0007:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_000c:  ldarg.0
    IL_000d:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mCategoryStackPanel
    IL_0012:  ldc.i4.0
    IL_0013:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0018:  ret
  } // end of method MainWindow::ShowCategories

  .method private hidebysig instance void 
          CategoryChanged(object sender,
                          class [PresentationFramework]System.Windows.Controls.SelectionChangedEventArgs e) cil managed
  {
    // Code size       359 (0x167)
    .maxstack  5
    .locals init (class [PresentationFramework]System.Windows.Controls.ComboBox V_0,
             string V_1,
             string V_2,
             string[] V_3,
             int32 V_4,
             valuetype [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection/Enumerator<string,string> V_5,
             string V_6,
             class [mscorlib]System.Exception V_7)
    .try
    {
      IL_0000:  ldstr      "Category changed"
      IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_000a:  ldarg.1
      IL_000b:  castclass  [PresentationFramework]System.Windows.Controls.ComboBox
      IL_0010:  stloc.0
      IL_0011:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
      IL_0016:  ldloc.0
      IL_0017:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
      IL_001c:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
      IL_0021:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
      IL_0026:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_002b:  callvirt   instance object [mscorlib]System.Collections.Hashtable::get_Item(object)
      IL_0030:  castclass  [mscorlib]System.String
      IL_0035:  stloc.1
      IL_0036:  ldloc.1
      IL_0037:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_003c:  brfalse.s  IL_005f

      IL_003e:  ldarg.0
      IL_003f:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0044:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
      IL_0049:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ItemCollection::Clear()
      IL_004e:  ldarg.0
      IL_004f:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mSubCategoryStackPanel
      IL_0054:  ldc.i4.1
      IL_0055:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_005a:  leave      IL_0166

      IL_005f:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_0064:  ldloc.1
      IL_0065:  callvirt   instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::ContainsKey(!0)
      IL_006a:  brfalse    IL_0115

      IL_006f:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
      IL_0074:  pop
      IL_0075:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
      IL_007a:  pop
      IL_007b:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_0080:  ldloc.1
      IL_0081:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
      IL_0086:  brfalse    IL_0115

      IL_008b:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_0090:  ldloc.1
      IL_0091:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
      IL_0096:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
      IL_009b:  ldloc.1
      IL_009c:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
      IL_00a1:  pop
      IL_00a2:  dup
      IL_00a3:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Count()
      IL_00a8:  newarr     [mscorlib]System.String
      IL_00ad:  stloc.3
      IL_00ae:  ldc.i4.0
      IL_00af:  stloc.s    V_4
      IL_00b1:  callvirt   instance class [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Values()
      IL_00b6:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection/Enumerator<!0,!1> class [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection<string,string>::GetEnumerator()
      IL_00bb:  stloc.s    V_5
      .try
      {
        IL_00bd:  br.s       IL_00d3

        IL_00bf:  ldloca.s   V_5
        IL_00c1:  call       instance !1 valuetype [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection/Enumerator<string,string>::get_Current()
        IL_00c6:  stloc.s    V_6
        IL_00c8:  ldloc.3
        IL_00c9:  ldloc.s    V_4
        IL_00cb:  dup
        IL_00cc:  ldc.i4.1
        IL_00cd:  add
        IL_00ce:  stloc.s    V_4
        IL_00d0:  ldloc.s    V_6
        IL_00d2:  stelem.ref
        IL_00d3:  ldloca.s   V_5
        IL_00d5:  call       instance bool valuetype [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection/Enumerator<string,string>::MoveNext()
        IL_00da:  brtrue.s   IL_00bf

        IL_00dc:  leave.s    IL_00ec

      }  // end .try
      finally
      {
        IL_00de:  ldloca.s   V_5
        IL_00e0:  constrained. valuetype [mscorlib]System.Collections.Generic.Dictionary`2/ValueCollection/Enumerator<string,string>
        IL_00e6:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00eb:  endfinally
      }  // end handler
      IL_00ec:  ldloc.3
      IL_00ed:  ldlen
      IL_00ee:  brfalse.s  IL_00f9

      IL_00f0:  ldarg.0
      IL_00f1:  ldloc.3
      IL_00f2:  call       instance void VPhantom.LogCollector.MainWindow::AddSubcategories(string[])
      IL_00f7:  br.s       IL_0115

      IL_00f9:  ldarg.0
      IL_00fa:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_00ff:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
      IL_0104:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ItemCollection::Clear()
      IL_0109:  ldarg.0
      IL_010a:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mSubCategoryStackPanel
      IL_010f:  ldc.i4.1
      IL_0110:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_0115:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.LogCollector.LogCollectorUtils::sCategoryShowDropdownMapping
      IL_011a:  ldloc.1
      IL_011b:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_0120:  stloc.2
      IL_0121:  ldloc.2
      IL_0122:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0127:  brtrue.s   IL_013f

      IL_0129:  ldloc.2
      IL_012a:  ldstr      "1"
      IL_012f:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_0134:  brfalse.s  IL_013f

      IL_0136:  ldarg.0
      IL_0137:  ldc.i4.1
      IL_0138:  call       instance void VPhantom.LogCollector.MainWindow::EnableDisableAppName(bool)
      IL_013d:  br.s       IL_0146

      IL_013f:  ldarg.0
      IL_0140:  ldc.i4.0
      IL_0141:  call       instance void VPhantom.LogCollector.MainWindow::EnableDisableAppName(bool)
      IL_0146:  leave.s    IL_0166

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0148:  stloc.s    V_7
      IL_014a:  ldstr      "Error occured, Err: {0}"
      IL_014f:  ldc.i4.1
      IL_0150:  newarr     [mscorlib]System.Object
      IL_0155:  dup
      IL_0156:  ldc.i4.0
      IL_0157:  ldloc.s    V_7
      IL_0159:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_015e:  stelem.ref
      IL_015f:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_0164:  leave.s    IL_0166

    }  // end handler
    IL_0166:  ret
  } // end of method MainWindow::CategoryChanged

  .method private hidebysig instance void 
          SubCategoryChanged(object sender,
                             class [PresentationFramework]System.Windows.Controls.SelectionChangedEventArgs e) cil managed
  {
    // Code size       287 (0x11f)
    .maxstack  5
    .locals init (string V_0,
             string V_1,
             string V_2,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_3,
             string V_4,
             class [mscorlib]System.Exception V_5)
    IL_0000:  ldstr      "Subcategory changed"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    .try
    {
      IL_000a:  ldarg.0
      IL_000b:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
      IL_0010:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
      IL_0015:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
      IL_001a:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
      IL_001f:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0024:  stloc.0
      IL_0025:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
      IL_002a:  ldloc.0
      IL_002b:  callvirt   instance object [mscorlib]System.Collections.Hashtable::get_Item(object)
      IL_0030:  castclass  [mscorlib]System.String
      IL_0035:  stloc.0
      IL_0036:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.LogCollector.LogCollectorUtils::sCategoryShowDropdownMapping
      IL_003b:  ldloc.0
      IL_003c:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_0041:  stloc.1
      IL_0042:  ldarg.0
      IL_0043:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0048:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
      IL_004d:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
      IL_0052:  dup
      IL_0053:  brtrue.s   IL_0059

      IL_0055:  pop
      IL_0056:  ldnull
      IL_0057:  br.s       IL_006a

      IL_0059:  call       instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
      IL_005e:  dup
      IL_005f:  brtrue.s   IL_0065

      IL_0061:  pop
      IL_0062:  ldnull
      IL_0063:  br.s       IL_006a

      IL_0065:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_006a:  stloc.2
      IL_006b:  ldloc.2
      IL_006c:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0071:  brtrue.s   IL_0081

      IL_0073:  ldarg.0
      IL_0074:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0079:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
      IL_007e:  ldc.i4.1
      IL_007f:  bge.s      IL_0086

      IL_0081:  leave      IL_011e

      IL_0086:  ldarg.0
      IL_0087:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
      IL_008c:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
      IL_0091:  ldc.i4.0
      IL_0092:  ble.s      IL_0103

      IL_0094:  ldloc.1
      IL_0095:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_009a:  brtrue.s   IL_00a9

      IL_009c:  ldloc.1
      IL_009d:  ldstr      "0"
      IL_00a2:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_00a7:  brfalse.s  IL_0103

      IL_00a9:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
      IL_00ae:  stloc.3
      IL_00af:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
      IL_00b4:  ldloc.0
      IL_00b5:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
      IL_00ba:  stloc.3
      IL_00bb:  ldloc.2
      IL_00bc:  ldloc.3
      IL_00bd:  call       string VPhantom.LogCollector.MainWindow::FindKey(string,
                                                                              class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>)
      IL_00c2:  stloc.2
      IL_00c3:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
      IL_00c8:  pop
      IL_00c9:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMappingWithDropdown
      IL_00ce:  ldloc.0
      IL_00cf:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
      IL_00d4:  ldloc.2
      IL_00d5:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_00da:  stloc.s    V_4
      IL_00dc:  ldloc.s    V_4
      IL_00de:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_00e3:  brtrue.s   IL_00fc

      IL_00e5:  ldloc.s    V_4
      IL_00e7:  ldstr      "1"
      IL_00ec:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_00f1:  brfalse.s  IL_00fc

      IL_00f3:  ldarg.0
      IL_00f4:  ldc.i4.1
      IL_00f5:  call       instance void VPhantom.LogCollector.MainWindow::EnableDisableAppName(bool)
      IL_00fa:  br.s       IL_0103

      IL_00fc:  ldarg.0
      IL_00fd:  ldc.i4.0
      IL_00fe:  call       instance void VPhantom.LogCollector.MainWindow::EnableDisableAppName(bool)
      IL_0103:  leave.s    IL_011e

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0105:  stloc.s    V_5
      IL_0107:  ldstr      "Error in changing subcategory, Err: {0}"
      IL_010c:  ldc.i4.1
      IL_010d:  newarr     [mscorlib]System.Object
      IL_0112:  dup
      IL_0113:  ldc.i4.0
      IL_0114:  ldloc.s    V_5
      IL_0116:  stelem.ref
      IL_0117:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_011c:  leave.s    IL_011e

    }  // end handler
    IL_011e:  ret
  } // end of method MainWindow::SubCategoryChanged

  .method public hidebysig static string 
          FindKey(string 'value',
                  class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> HT) cil managed
  {
    // Code size       64 (0x40)
    .maxstack  3
    .locals init (class VPhantom.LogCollector.MainWindow/'<>c__DisplayClass19_0' V_0,
             class [mscorlib]System.Collections.Generic.IEnumerable`1<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>> V_1,
             valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string> V_2)
    IL_0000:  newobj     instance void VPhantom.LogCollector.MainWindow/'<>c__DisplayClass19_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      string VPhantom.LogCollector.MainWindow/'<>c__DisplayClass19_0'::'value'
    IL_000d:  ldarg.1
    IL_000e:  brfalse.s  IL_003a

    IL_0010:  ldarg.1
    IL_0011:  ldloc.0
    IL_0012:  ldftn      instance bool VPhantom.LogCollector.MainWindow/'<>c__DisplayClass19_0'::'<FindKey>b__0'(valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>)
    IL_0018:  newobj     instance void class [System.Core]System.Func`2<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>,bool>::.ctor(object,
                                                                                                                                                                  native int)
    IL_001d:  call       class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0> [System.Core]System.Linq.Enumerable::Where<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>,
                                                                                                                                                                                                                class [System.Core]System.Func`2<!!0,bool>)
    IL_0022:  stloc.1
    IL_0023:  ldloc.1
    IL_0024:  call       bool [System.Core]System.Linq.Enumerable::Any<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
    IL_0029:  brfalse.s  IL_003a

    IL_002b:  ldloc.1
    IL_002c:  call       !!0 [System.Core]System.Linq.Enumerable::First<valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>)
    IL_0031:  stloc.2
    IL_0032:  ldloca.s   V_2
    IL_0034:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.KeyValuePair`2<string,string>::get_Key()
    IL_0039:  ret

    IL_003a:  ldsfld     string [mscorlib]System.String::Empty
    IL_003f:  ret
  } // end of method MainWindow::FindKey

  .method private hidebysig instance void 
          AddSubcategories(string[] subCategories) cil managed
  {
    // Code size       196 (0xc4)
    .maxstack  4
    .locals init (class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_0,
             string[] V_1,
             int32 V_2,
             string V_3,
             class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_4)
    IL_0000:  ldstr      "In AddSubcategories"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_0010:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_0015:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ItemCollection::Clear()
    IL_001a:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
    IL_001f:  dup
    IL_0020:  ldstr      "STRING_SUBCATEGORY"
    IL_0025:  ldstr      ""
    IL_002a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_002f:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
    IL_0034:  stloc.0
    IL_0035:  ldarg.0
    IL_0036:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_003b:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_0040:  ldloc.0
    IL_0041:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
    IL_0046:  pop
    IL_0047:  ldarg.1
    IL_0048:  stloc.1
    IL_0049:  ldc.i4.0
    IL_004a:  stloc.2
    IL_004b:  br.s       IL_0076

    IL_004d:  ldloc.1
    IL_004e:  ldloc.2
    IL_004f:  ldelem.ref
    IL_0050:  stloc.3
    IL_0051:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
    IL_0056:  dup
    IL_0057:  ldloc.3
    IL_0058:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
    IL_005d:  stloc.s    V_4
    IL_005f:  ldarg.0
    IL_0060:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_0065:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_006a:  ldloc.s    V_4
    IL_006c:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
    IL_0071:  pop
    IL_0072:  ldloc.2
    IL_0073:  ldc.i4.1
    IL_0074:  add
    IL_0075:  stloc.2
    IL_0076:  ldloc.2
    IL_0077:  ldloc.1
    IL_0078:  ldlen
    IL_0079:  conv.i4
    IL_007a:  blt.s      IL_004d

    IL_007c:  ldarg.0
    IL_007d:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_0082:  ldc.i4.0
    IL_0083:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::set_SelectedIndex(int32)
    IL_0088:  ldarg.0
    IL_0089:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mSubCategoryStackPanel
    IL_008e:  ldc.i4.0
    IL_008f:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0094:  ldarg.0
    IL_0095:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_009a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_009f:  callvirt   instance bool VPhantom.LogCollector.Opt::get_bootFailure()
    IL_00a4:  brtrue.s   IL_00b3

    IL_00a6:  ldarg.0
    IL_00a7:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_00ac:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
    IL_00b1:  br.s       IL_00be

    IL_00b3:  ldarg.0
    IL_00b4:  ldstr      "EngineFailsToStart"
    IL_00b9:  call       instance int32 VPhantom.LogCollector.MainWindow::IndexOfSubCategoryHavingId(string)
    IL_00be:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::set_SelectedIndex(int32)
    IL_00c3:  ret
  } // end of method MainWindow::AddSubcategories

  .method private hidebysig instance void 
          EnableDisableAppName(bool showDropdown) cil managed
  {
    // Code size       214 (0xd6)
    .maxstack  5
    IL_0000:  ldstr      "In EnableDisableAppName with dropdown: {0}"
    IL_0005:  ldc.i4.1
    IL_0006:  newarr     [mscorlib]System.Object
    IL_000b:  dup
    IL_000c:  ldc.i4.0
    IL_000d:  ldarg.1
    IL_000e:  box        [mscorlib]System.Boolean
    IL_0013:  stelem.ref
    IL_0014:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0019:  ldarg.1
    IL_001a:  brfalse    IL_00bd

    IL_001f:  ldarg.0
    IL_0020:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_0025:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_002a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ItemCollection::Clear()
    IL_002f:  ldarg.0
    IL_0030:  call       instance bool VPhantom.LogCollector.MainWindow::AddAppNames()
    IL_0035:  brtrue.s   IL_0074

    IL_0037:  ldstr      "App names could not be added"
    IL_003c:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0041:  ldarg.0
    IL_0042:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.LogCollector.MainWindow::mAppNameGrid
    IL_0047:  ldc.i4.0
    IL_0048:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_004d:  ldarg.0
    IL_004e:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_0053:  ldc.i4.2
    IL_0054:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0059:  ldarg.0
    IL_005a:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mAppNameTitle
    IL_005f:  ldstr      "STRING_APP_NAME"
    IL_0064:  ldstr      ""
    IL_0069:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_006e:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0073:  ret

    IL_0074:  ldstr      "App names added"
    IL_0079:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_007e:  ldarg.0
    IL_007f:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.LogCollector.MainWindow::mAppNameGrid
    IL_0084:  ldc.i4.2
    IL_0085:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_008a:  ldarg.0
    IL_008b:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_0090:  ldc.i4.0
    IL_0091:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0096:  ldarg.0
    IL_0097:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mAppNameTitle
    IL_009c:  ldstr      "STRING_SELECT_APP_NAME"
    IL_00a1:  ldstr      ""
    IL_00a6:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_00ab:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_00b0:  ldarg.0
    IL_00b1:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_00b6:  ldc.i4.0
    IL_00b7:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::set_SelectedIndex(int32)
    IL_00bc:  ret

    IL_00bd:  ldarg.0
    IL_00be:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_00c3:  ldc.i4.2
    IL_00c4:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_00c9:  ldarg.0
    IL_00ca:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.LogCollector.MainWindow::mAppNameGrid
    IL_00cf:  ldc.i4.0
    IL_00d0:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_00d5:  ret
  } // end of method MainWindow::EnableDisableAppName

  .method private hidebysig instance bool 
          AddAppNames() cil managed
  {
    // Code size       551 (0x227)
    .maxstack  5
    .locals init (class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray V_0,
             class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> V_1,
             class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_2,
             class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_3,
             bool V_4,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> V_5,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken V_6,
             valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> V_7,
             class ['VP-Common']VPhantom.Common.Tuple`2<string,string> V_8,
             class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_9,
             class [mscorlib]System.Exception V_10)
    IL_0000:  ldstr      "In Method AddAppNames"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    .try
    {
      IL_000a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
      IL_000f:  callvirt   instance string VPhantom.LogCollector.Opt::get_instance()
      IL_0014:  call       string ['VP-Common']VPhantom.Common.BridgeApis::GetInstalledApps(string)
      IL_0019:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::Parse(string)
      IL_001e:  stloc.0
      IL_001f:  ldloc.0
      IL_0020:  callvirt   instance int32 [Newtonsoft.Json]Newtonsoft.Json.Linq.JContainer::get_Count()
      IL_0025:  brtrue.s   IL_0039

      IL_0027:  ldstr      "No app installed"
      IL_002c:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0031:  ldc.i4.0
      IL_0032:  stloc.s    V_4
      IL_0034:  leave      IL_0224

      IL_0039:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::.ctor()
      IL_003e:  stloc.1
      IL_003f:  ldloc.0
      IL_0040:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::GetEnumerator()
      IL_0045:  stloc.s    V_5
      .try
      {
        IL_0047:  br.s       IL_009d

        IL_0049:  ldloc.s    V_5
        IL_004b:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken>::get_Current()
        IL_0050:  stloc.s    V_6
        IL_0052:  ldloc.1
        IL_0053:  ldloc.s    V_6
        IL_0055:  ldstr      "appLabel"
        IL_005a:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken::get_Item(object)
        IL_005f:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0064:  ldstr      "\\t|\\n|\\r"
        IL_0069:  ldsfld     string [mscorlib]System.String::Empty
        IL_006e:  call       string [System]System.Text.RegularExpressions.Regex::Replace(string,
                                                                                          string,
                                                                                          string)
        IL_0073:  ldloc.s    V_6
        IL_0075:  ldstr      "package"
        IL_007a:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken::get_Item(object)
        IL_007f:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0084:  ldstr      "\\t|\\n|\\r"
        IL_0089:  ldsfld     string [mscorlib]System.String::Empty
        IL_008e:  call       string [System]System.Text.RegularExpressions.Regex::Replace(string,
                                                                                          string,
                                                                                          string)
        IL_0093:  newobj     instance void class ['VP-Common']VPhantom.Common.Tuple`2<string,string>::.ctor(!0,
                                                                                                              !1)
        IL_0098:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::Add(!0)
        IL_009d:  ldloc.s    V_5
        IL_009f:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
        IL_00a4:  brtrue.s   IL_0049

        IL_00a6:  leave.s    IL_00b4

      }  // end .try
      finally
      {
        IL_00a8:  ldloc.s    V_5
        IL_00aa:  brfalse.s  IL_00b3

        IL_00ac:  ldloc.s    V_5
        IL_00ae:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00b3:  endfinally
      }  // end handler
      IL_00b4:  ldloc.1
      IL_00b5:  ldsfld     class [mscorlib]System.Predicate`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> VPhantom.LogCollector.MainWindow/'<>c'::'<>9__22_0'
      IL_00ba:  dup
      IL_00bb:  brtrue.s   IL_00d4

      IL_00bd:  pop
      IL_00be:  ldsfld     class VPhantom.LogCollector.MainWindow/'<>c' VPhantom.LogCollector.MainWindow/'<>c'::'<>9'
      IL_00c3:  ldftn      instance bool VPhantom.LogCollector.MainWindow/'<>c'::'<AddAppNames>b__22_0'(class ['VP-Common']VPhantom.Common.Tuple`2<string,string>)
      IL_00c9:  newobj     instance void class [mscorlib]System.Predicate`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::.ctor(object,
                                                                                                                                                native int)
      IL_00ce:  dup
      IL_00cf:  stsfld     class [mscorlib]System.Predicate`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> VPhantom.LogCollector.MainWindow/'<>c'::'<>9__22_0'
      IL_00d4:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::RemoveAll(class [mscorlib]System.Predicate`1<!0>)
      IL_00d9:  pop
      IL_00da:  ldloc.1
      IL_00db:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::get_Count()
      IL_00e0:  brtrue.s   IL_00f4

      IL_00e2:  ldstr      "Empty app name or package"
      IL_00e7:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_00ec:  ldc.i4.0
      IL_00ed:  stloc.s    V_4
      IL_00ef:  leave      IL_0224

      IL_00f4:  ldloc.1
      IL_00f5:  ldsfld     class [mscorlib]System.Comparison`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> VPhantom.LogCollector.MainWindow/'<>c'::'<>9__22_1'
      IL_00fa:  dup
      IL_00fb:  brtrue.s   IL_0114

      IL_00fd:  pop
      IL_00fe:  ldsfld     class VPhantom.LogCollector.MainWindow/'<>c' VPhantom.LogCollector.MainWindow/'<>c'::'<>9'
      IL_0103:  ldftn      instance int32 VPhantom.LogCollector.MainWindow/'<>c'::'<AddAppNames>b__22_1'(class ['VP-Common']VPhantom.Common.Tuple`2<string,string>,
                                                                                                           class ['VP-Common']VPhantom.Common.Tuple`2<string,string>)
      IL_0109:  newobj     instance void class [mscorlib]System.Comparison`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::.ctor(object,
                                                                                                                                                 native int)
      IL_010e:  dup
      IL_010f:  stsfld     class [mscorlib]System.Comparison`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>> VPhantom.LogCollector.MainWindow/'<>c'::'<>9__22_1'
      IL_0114:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::Sort(class [mscorlib]System.Comparison`1<!0>)
      IL_0119:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
      IL_011e:  dup
      IL_011f:  ldstr      "STRING_SELECT"
      IL_0124:  ldstr      ""
      IL_0129:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_012e:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
      IL_0133:  dup
      IL_0134:  ldnull
      IL_0135:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Tag(object)
      IL_013a:  stloc.2
      IL_013b:  ldarg.0
      IL_013c:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_0141:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
      IL_0146:  ldloc.2
      IL_0147:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
      IL_014c:  pop
      IL_014d:  ldloc.1
      IL_014e:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::GetEnumerator()
      IL_0153:  stloc.s    V_7
      .try
      {
        IL_0155:  br.s       IL_01b2

        IL_0157:  ldloca.s   V_7
        IL_0159:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::get_Current()
        IL_015e:  stloc.s    V_8
        IL_0160:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
        IL_0165:  dup
        IL_0166:  ldloc.s    V_8
        IL_0168:  callvirt   instance !0 class ['VP-Common']VPhantom.Common.Tuple`1<string>::get_Item1()
        IL_016d:  ldstr      "\\t|\\n|\\r"
        IL_0172:  ldsfld     string [mscorlib]System.String::Empty
        IL_0177:  call       string [System]System.Text.RegularExpressions.Regex::Replace(string,
                                                                                          string,
                                                                                          string)
        IL_017c:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
        IL_0181:  dup
        IL_0182:  ldloc.s    V_8
        IL_0184:  callvirt   instance !1 class ['VP-Common']VPhantom.Common.Tuple`2<string,string>::get_Item2()
        IL_0189:  ldstr      "\\t|\\n|\\r"
        IL_018e:  ldsfld     string [mscorlib]System.String::Empty
        IL_0193:  call       string [System]System.Text.RegularExpressions.Regex::Replace(string,
                                                                                          string,
                                                                                          string)
        IL_0198:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Tag(object)
        IL_019d:  stloc.s    V_9
        IL_019f:  ldarg.0
        IL_01a0:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
        IL_01a5:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
        IL_01aa:  ldloc.s    V_9
        IL_01ac:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
        IL_01b1:  pop
        IL_01b2:  ldloca.s   V_7
        IL_01b4:  call       instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>::MoveNext()
        IL_01b9:  brtrue.s   IL_0157

        IL_01bb:  leave.s    IL_01cb

      }  // end .try
      finally
      {
        IL_01bd:  ldloca.s   V_7
        IL_01bf:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<class ['VP-Common']VPhantom.Common.Tuple`2<string,string>>
        IL_01c5:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_01ca:  endfinally
      }  // end handler
      IL_01cb:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
      IL_01d0:  dup
      IL_01d1:  ldstr      "STRING_OTHER"
      IL_01d6:  ldstr      ""
      IL_01db:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_01e0:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
      IL_01e5:  dup
      IL_01e6:  ldstr      "Other"
      IL_01eb:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Tag(object)
      IL_01f0:  stloc.3
      IL_01f1:  ldarg.0
      IL_01f2:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_01f7:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
      IL_01fc:  ldloc.3
      IL_01fd:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
      IL_0202:  pop
      IL_0203:  ldc.i4.1
      IL_0204:  stloc.s    V_4
      IL_0206:  leave.s    IL_0224

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0208:  stloc.s    V_10
      IL_020a:  ldstr      "Could not add AppNames. Ex: {0}"
      IL_020f:  ldc.i4.1
      IL_0210:  newarr     [mscorlib]System.Object
      IL_0215:  dup
      IL_0216:  ldc.i4.0
      IL_0217:  ldloc.s    V_10
      IL_0219:  stelem.ref
      IL_021a:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_021f:  ldc.i4.0
      IL_0220:  stloc.s    V_4
      IL_0222:  leave.s    IL_0224

    }  // end handler
    IL_0224:  ldloc.s    V_4
    IL_0226:  ret
  } // end of method MainWindow::AddAppNames

  .method private hidebysig instance void 
          CloseBtn_MouseLeftButtonUp(object sender,
                                     class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Window::Close()
    IL_0006:  ret
  } // end of method MainWindow::CloseBtn_MouseLeftButtonUp

  .method private hidebysig instance void 
          mChooseButton_PreviewMouseLeftButtonUp(object sender,
                                                 class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       187 (0xbb)
    .maxstack  9
    .locals init (class [System.Windows.Forms]System.Windows.Forms.OpenFileDialog V_0)
    IL_0000:  newobj     instance void [System.Windows.Forms]System.Windows.Forms.OpenFileDialog::.ctor()
    IL_0005:  dup
    IL_0006:  ldstr      "All Files (*.*)|*.*"
    IL_000b:  callvirt   instance void [System.Windows.Forms]System.Windows.Forms.FileDialog::set_Filter(string)
    IL_0010:  dup
    IL_0011:  ldc.i4.1
    IL_0012:  callvirt   instance void [System.Windows.Forms]System.Windows.Forms.FileDialog::set_RestoreDirectory(bool)
    IL_0017:  dup
    IL_0018:  ldc.i4.1
    IL_0019:  callvirt   instance void [System.Windows.Forms]System.Windows.Forms.OpenFileDialog::set_Multiselect(bool)
    IL_001e:  stloc.0
    .try
    {
      IL_001f:  ldloc.0
      IL_0020:  callvirt   instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog()
      IL_0025:  ldc.i4.1
      IL_0026:  bne.un.s   IL_0034

      IL_0028:  ldarg.0
      IL_0029:  ldloc.0
      IL_002a:  callvirt   instance string[] [System.Windows.Forms]System.Windows.Forms.FileDialog::get_FileNames()
      IL_002f:  call       instance void VPhantom.LogCollector.MainWindow::BrowseForAttachmentOkEvent(string[])
      IL_0034:  ldarg.0
      IL_0035:  ldfld      class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.LogCollector.MainWindow::mInvalidExtensionFiles
      IL_003a:  callvirt   instance int32 class [mscorlib]System.Collections.Generic.List`1<string>::get_Count()
      IL_003f:  ldc.i4.0
      IL_0040:  ble.s      IL_00ae

      IL_0042:  newobj     instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::.ctor()
      IL_0047:  dup
      IL_0048:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
      IL_004d:  ldstr      "STRING_INVALID_FILE"
      IL_0052:  ldstr      ""
      IL_0057:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_005c:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0061:  dup
      IL_0062:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
      IL_0067:  ldstr      "STRING_ATTACHMENT_UNALLOWED_EXTENSION_BAT_EXE"
      IL_006c:  ldstr      ""
      IL_0071:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0076:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_007b:  dup
      IL_007c:  ldc.i4.5
      IL_007d:  ldstr      "STRING_OK"
      IL_0082:  ldstr      ""
      IL_0087:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_008c:  ldnull
      IL_008d:  ldnull
      IL_008e:  ldc.i4.0
      IL_008f:  ldnull
      IL_0090:  ldc.i4.1
      IL_0091:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                       string,
                                                                                                       class [mscorlib]System.EventHandler,
                                                                                                       string,
                                                                                                       bool,
                                                                                                       object,
                                                                                                       bool)
      IL_0096:  dup
      IL_0097:  ldarg.0
      IL_0098:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
      IL_009d:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
      IL_00a2:  pop
      IL_00a3:  ldarg.0
      IL_00a4:  ldfld      class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.LogCollector.MainWindow::mInvalidExtensionFiles
      IL_00a9:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Clear()
      IL_00ae:  leave.s    IL_00ba

    }  // end .try
    finally
    {
      IL_00b0:  ldloc.0
      IL_00b1:  brfalse.s  IL_00b9

      IL_00b3:  ldloc.0
      IL_00b4:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_00b9:  endfinally
    }  // end handler
    IL_00ba:  ret
  } // end of method MainWindow::mChooseButton_PreviewMouseLeftButtonUp

  .method private hidebysig instance void 
          ShowSizeExceededError(int32 count) cil managed
  {
    // Code size       147 (0x93)
    .maxstack  9
    .locals init (int32 V_0,
             int32 V_1)
    IL_0000:  newobj     instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::.ctor()
    IL_0005:  dup
    IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
    IL_000b:  ldstr      "STRING_ATTACHMENT_SIZE_EXCEEDED"
    IL_0010:  ldstr      ""
    IL_0015:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_001f:  dup
    IL_0020:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
    IL_0025:  ldstr      "STRING_TOTAL_ATTACHMENT_SIZE_EXCEEDED_LIMIT"
    IL_002a:  ldstr      ""
    IL_002f:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0034:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0039:  dup
    IL_003a:  ldc.i4.5
    IL_003b:  ldstr      "STRING_OK"
    IL_0040:  ldstr      ""
    IL_0045:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_004a:  ldnull
    IL_004b:  ldnull
    IL_004c:  ldc.i4.0
    IL_004d:  ldnull
    IL_004e:  ldc.i4.1
    IL_004f:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                     string,
                                                                                                     class [mscorlib]System.EventHandler,
                                                                                                     string,
                                                                                                     bool,
                                                                                                     object,
                                                                                                     bool)
    IL_0054:  dup
    IL_0055:  ldarg.0
    IL_0056:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
    IL_005b:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
    IL_0060:  pop
    IL_0061:  ldc.i4.0
    IL_0062:  stloc.0
    IL_0063:  br.s       IL_0083

    IL_0065:  ldarg.0
    IL_0066:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_006b:  callvirt   instance int32 class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::get_Count()
    IL_0070:  ldc.i4.1
    IL_0071:  sub
    IL_0072:  stloc.1
    IL_0073:  ldarg.0
    IL_0074:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0079:  ldloc.1
    IL_007a:  callvirt   instance void class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::RemoveAt(int32)
    IL_007f:  ldloc.0
    IL_0080:  ldc.i4.1
    IL_0081:  add
    IL_0082:  stloc.0
    IL_0083:  ldloc.0
    IL_0084:  ldarg.1
    IL_0085:  blt.s      IL_0065

    IL_0087:  ldarg.0
    IL_0088:  ldfld      class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.LogCollector.MainWindow::mInvalidExtensionFiles
    IL_008d:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Clear()
    IL_0092:  ret
  } // end of method MainWindow::ShowSizeExceededError

  .method private hidebysig instance void 
          BrowseForAttachmentOkEvent(string[] fileNames) cil managed
  {
    // Code size       376 (0x178)
    .maxstack  9
    .locals init (int64 V_0,
             int32 V_1,
             string[] V_2,
             int32 V_3,
             string V_4,
             string V_5,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<string> V_6,
             class [mscorlib]System.IO.FileInfo V_7)
    IL_0000:  ldc.i4.0
    IL_0001:  conv.i8
    IL_0002:  stloc.0
    IL_0003:  ldc.i4.0
    IL_0004:  stloc.1
    IL_0005:  ldarg.1
    IL_0006:  stloc.2
    IL_0007:  ldc.i4.0
    IL_0008:  stloc.3
    IL_0009:  br.s       IL_007a

    IL_000b:  ldloc.2
    IL_000c:  ldloc.3
    IL_000d:  ldelem.ref
    IL_000e:  stloc.s    V_4
    IL_0010:  ldloc.s    V_4
    IL_0012:  call       string [mscorlib]System.IO.Path::GetExtension(string)
    IL_0017:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
    IL_001c:  callvirt   instance string [mscorlib]System.String::ToLower(class [mscorlib]System.Globalization.CultureInfo)
    IL_0021:  stloc.s    V_5
    IL_0023:  ldarg.0
    IL_0024:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0029:  ldloc.s    V_4
    IL_002b:  callvirt   instance bool class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::Contains(!0)
    IL_0030:  brfalse.s  IL_0040

    IL_0032:  ldarg.0
    IL_0033:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0038:  ldloc.s    V_4
    IL_003a:  callvirt   instance bool class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::Remove(!0)
    IL_003f:  pop
    IL_0040:  ldarg.0
    IL_0041:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0046:  ldloc.s    V_4
    IL_0048:  callvirt   instance void class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::Add(!0)
    IL_004d:  ldsfld     string[] VPhantom.LogCollector.MainWindow::sNotAllowedAttachmentExtensions
    IL_0052:  ldloc.s    V_5
    IL_0054:  call       bool [System.Core]System.Linq.Enumerable::Contains<string>(class [mscorlib]System.Collections.Generic.IEnumerable`1<!!0>,
                                                                                    !!0)
    IL_0059:  brfalse.s  IL_0076

    IL_005b:  ldarg.0
    IL_005c:  ldfld      class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.LogCollector.MainWindow::mInvalidExtensionFiles
    IL_0061:  ldloc.s    V_4
    IL_0063:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0068:  ldarg.0
    IL_0069:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_006e:  ldloc.s    V_4
    IL_0070:  callvirt   instance bool class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::Remove(!0)
    IL_0075:  pop
    IL_0076:  ldloc.3
    IL_0077:  ldc.i4.1
    IL_0078:  add
    IL_0079:  stloc.3
    IL_007a:  ldloc.3
    IL_007b:  ldloc.2
    IL_007c:  ldlen
    IL_007d:  conv.i4
    IL_007e:  blt.s      IL_000b

    IL_0080:  ldarg.0
    IL_0081:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0086:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<!0> class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::GetEnumerator()
    IL_008b:  stloc.s    V_6
    .try
    {
      IL_008d:  br.s       IL_00c9

      IL_008f:  ldloc.s    V_6
      IL_0091:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<string>::get_Current()
      IL_0096:  newobj     instance void [mscorlib]System.IO.FileInfo::.ctor(string)
      IL_009b:  stloc.s    V_7
      IL_009d:  ldloc.0
      IL_009e:  ldloc.s    V_7
      IL_00a0:  callvirt   instance int64 [mscorlib]System.IO.FileInfo::get_Length()
      IL_00a5:  add
      IL_00a6:  stloc.0
      IL_00a7:  ldloc.0
      IL_00a8:  ldc.i4     0x1900000
      IL_00ad:  conv.i8
      IL_00ae:  ble.s      IL_00c5

      IL_00b0:  ldarg.0
      IL_00b1:  ldarg.0
      IL_00b2:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
      IL_00b7:  callvirt   instance int32 class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::get_Count()
      IL_00bc:  ldloc.1
      IL_00bd:  sub
      IL_00be:  call       instance void VPhantom.LogCollector.MainWindow::ShowSizeExceededError(int32)
      IL_00c3:  leave.s    IL_00e0

      IL_00c5:  ldloc.1
      IL_00c6:  ldc.i4.1
      IL_00c7:  add
      IL_00c8:  stloc.1
      IL_00c9:  ldloc.s    V_6
      IL_00cb:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
      IL_00d0:  brtrue.s   IL_008f

      IL_00d2:  leave.s    IL_00e0

    }  // end .try
    finally
    {
      IL_00d4:  ldloc.s    V_6
      IL_00d6:  brfalse.s  IL_00df

      IL_00d8:  ldloc.s    V_6
      IL_00da:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_00df:  endfinally
    }  // end handler
    IL_00e0:  ldarg.0
    IL_00e1:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_00e6:  callvirt   instance int32 class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::get_Count()
    IL_00eb:  ldc.i4.s   10
    IL_00ed:  ble.s      IL_0166

    IL_00ef:  newobj     instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::.ctor()
    IL_00f4:  dup
    IL_00f5:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
    IL_00fa:  ldstr      "STRING_ATTACHMENT_COUNT_EXCEEDED"
    IL_00ff:  ldstr      ""
    IL_0104:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0109:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_010e:  dup
    IL_010f:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
    IL_0114:  ldstr      "STRING_TOTAL_ATTACHMENT_COUNT_EXCEEDED_LIMIT"
    IL_0119:  ldstr      ""
    IL_011e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0123:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0128:  dup
    IL_0129:  ldc.i4.5
    IL_012a:  ldstr      "STRING_OK"
    IL_012f:  ldstr      ""
    IL_0134:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0139:  ldnull
    IL_013a:  ldnull
    IL_013b:  ldc.i4.0
    IL_013c:  ldnull
    IL_013d:  ldc.i4.1
    IL_013e:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                     string,
                                                                                                     class [mscorlib]System.EventHandler,
                                                                                                     string,
                                                                                                     bool,
                                                                                                     object,
                                                                                                     bool)
    IL_0143:  dup
    IL_0144:  ldarg.0
    IL_0145:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
    IL_014a:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
    IL_014f:  pop
    IL_0150:  ldarg.0
    IL_0151:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0156:  callvirt   instance void class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::Clear()
    IL_015b:  ldarg.0
    IL_015c:  ldfld      class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.LogCollector.MainWindow::mInvalidExtensionFiles
    IL_0161:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Clear()
    IL_0166:  ldarg.0
    IL_0167:  ldfld      class [PresentationFramework]System.Windows.Controls.ListBox VPhantom.LogCollector.MainWindow::mAttachedFilesListBox
    IL_016c:  ldarg.0
    IL_016d:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_0172:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ItemsControl::set_ItemsSource(class [mscorlib]System.Collections.IEnumerable)
    IL_0177:  ret
  } // end of method MainWindow::BrowseForAttachmentOkEvent

  .method private hidebysig instance void 
          mSubmitBtn_PreviewMouseLeftButtonUp(object sender,
                                              class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       1038 (0x40e)
    .maxstack  6
    .locals init (string V_0,
             string V_1,
             class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> V_2,
             string V_3,
             string V_4,
             int32 V_5,
             string V_6,
             string V_7,
             int32 V_8,
             bool V_9,
             string V_10,
             string V_11,
             int32 V_12,
             string V_13,
             class VPhantom.LogCollector.CollectLogs V_14,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_15,
             class [mscorlib]System.Exception V_16,
             class [mscorlib]System.Exception V_17)
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
      IL_0006:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBox::get_Text()
      IL_000b:  stloc.0
      IL_000c:  ldarg.0
      IL_000d:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mDescribeProblemTextBox
      IL_0012:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBox::get_Text()
      IL_0017:  stloc.1
      IL_0018:  ldarg.0
      IL_0019:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
      IL_001e:  stloc.2
      IL_001f:  ldstr      ""
      IL_0024:  stloc.3
      IL_0025:  ldnull
      IL_0026:  stloc.s    V_4
      IL_0028:  ldc.i4.0
      IL_0029:  stloc.s    V_5
      IL_002b:  ldnull
      IL_002c:  stloc.s    V_6
      IL_002e:  ldstr      ""
      IL_0033:  stloc.s    V_7
      IL_0035:  ldarg.0
      IL_0036:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_003b:  brtrue.s   IL_0040

      IL_003d:  ldc.i4.0
      IL_003e:  br.s       IL_004b

      IL_0040:  ldarg.0
      IL_0041:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0046:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
      IL_004b:  stloc.s    V_8
      IL_004d:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
      IL_0052:  brfalse.s  IL_007d

      IL_0054:  ldarg.0
      IL_0055:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
      IL_005a:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
      IL_005f:  stloc.s    V_5
      IL_0061:  ldarg.0
      IL_0062:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
      IL_0067:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
      IL_006c:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
      IL_0071:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
      IL_0076:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_007b:  stloc.s    V_6
      IL_007d:  ldc.i4.1
      IL_007e:  stloc.s    V_9
      IL_0080:  ldarg.0
      IL_0081:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_0086:  callvirt   instance valuetype [PresentationCore]System.Windows.Visibility [PresentationCore]System.Windows.UIElement::get_Visibility()
      IL_008b:  brtrue.s   IL_00f3

      IL_008d:  ldarg.0
      IL_008e:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_0093:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
      IL_0098:  brtrue.s   IL_00ab

      IL_009a:  ldc.i4.0
      IL_009b:  stloc.s    V_9
      IL_009d:  ldarg.0
      IL_009e:  ldarg.0
      IL_009f:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_00a4:  call       instance void VPhantom.LogCollector.MainWindow::HighlightComboBoxColor(class ['VP-Common']VPhantom.Common.CustomComboBox)
      IL_00a9:  br.s       IL_00f3

      IL_00ab:  ldarg.0
      IL_00ac:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_00b1:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
      IL_00b6:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
      IL_00bb:  dup
      IL_00bc:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
      IL_00c1:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00c6:  stloc.3
      IL_00c7:  callvirt   instance object [PresentationFramework]System.Windows.FrameworkElement::get_Tag()
      IL_00cc:  dup
      IL_00cd:  brtrue.s   IL_00d3

      IL_00cf:  pop
      IL_00d0:  ldnull
      IL_00d1:  br.s       IL_00d8

      IL_00d3:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00d8:  stloc.s    V_4
      IL_00da:  ldstr      "Selected App Name from combo box: {0} and pkg: {1}"
      IL_00df:  ldc.i4.2
      IL_00e0:  newarr     [mscorlib]System.Object
      IL_00e5:  dup
      IL_00e6:  ldc.i4.0
      IL_00e7:  ldloc.3
      IL_00e8:  stelem.ref
      IL_00e9:  dup
      IL_00ea:  ldc.i4.1
      IL_00eb:  ldloc.s    V_4
      IL_00ed:  stelem.ref
      IL_00ee:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_00f3:  ldarg.0
      IL_00f4:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_00f9:  callvirt   instance valuetype [PresentationCore]System.Windows.Visibility [PresentationCore]System.Windows.UIElement::get_Visibility()
      IL_00fe:  brfalse.s  IL_010d

      IL_0100:  ldarg.0
      IL_0101:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mAppNameTextBox
      IL_0106:  callvirt   instance string [PresentationFramework]System.Windows.Controls.TextBox::get_Text()
      IL_010b:  br.s       IL_010e

      IL_010d:  ldloc.3
      IL_010e:  stloc.s    V_10
      IL_0110:  ldloc.s    V_10
      IL_0112:  ldarg.0
      IL_0113:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mAppNameTextBox
      IL_0118:  callvirt   instance string ['VP-Common']VPhantom.Common.XTextBox::get_WatermarkText()
      IL_011d:  ldc.i4.3
      IL_011e:  callvirt   instance bool [mscorlib]System.String::Equals(string,
                                                                         valuetype [mscorlib]System.StringComparison)
      IL_0123:  brfalse.s  IL_012c

      IL_0125:  ldsfld     string [mscorlib]System.String::Empty
      IL_012a:  stloc.s    V_10
      IL_012c:  ldarg.0
      IL_012d:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
      IL_0132:  callvirt   instance valuetype [PresentationCore]System.Windows.Visibility [PresentationCore]System.Windows.UIElement::get_Visibility()
      IL_0137:  brfalse.s  IL_013c

      IL_0139:  ldnull
      IL_013a:  br.s       IL_013e

      IL_013c:  ldloc.s    V_4
      IL_013e:  stloc.s    V_11
      IL_0140:  ldstr      "Selected App Name from combo box: {0} and pkg: {1}"
      IL_0145:  ldc.i4.2
      IL_0146:  newarr     [mscorlib]System.Object
      IL_014b:  dup
      IL_014c:  ldc.i4.0
      IL_014d:  ldloc.3
      IL_014e:  stelem.ref
      IL_014f:  dup
      IL_0150:  ldc.i4.1
      IL_0151:  ldloc.s    V_4
      IL_0153:  stelem.ref
      IL_0154:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_0159:  ldarg.0
      IL_015a:  ldloc.0
      IL_015b:  call       instance bool VPhantom.LogCollector.MainWindow::ValidateEmail(string)
      IL_0160:  brtrue.s   IL_0171

      IL_0162:  ldc.i4.0
      IL_0163:  stloc.s    V_9
      IL_0165:  ldarg.0
      IL_0166:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
      IL_016b:  ldc.i4.m1
      IL_016c:  callvirt   instance void ['VP-Common']VPhantom.Common.XTextBox::set_InputTextValidity(valuetype ['VP-Common']VPhantom.Common.TextValidityOptions)
      IL_0171:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
      IL_0176:  brfalse.s  IL_018b

      IL_0178:  ldloc.s    V_5
      IL_017a:  brtrue.s   IL_018b

      IL_017c:  ldc.i4.0
      IL_017d:  stloc.s    V_9
      IL_017f:  ldarg.0
      IL_0180:  ldarg.0
      IL_0181:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
      IL_0186:  call       instance void VPhantom.LogCollector.MainWindow::HighlightComboBoxColor(class ['VP-Common']VPhantom.Common.CustomComboBox)
      IL_018b:  ldarg.0
      IL_018c:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0191:  brfalse.s  IL_01b3

      IL_0193:  ldarg.0
      IL_0194:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_0199:  callvirt   instance valuetype [PresentationCore]System.Windows.Visibility [PresentationCore]System.Windows.UIElement::get_Visibility()
      IL_019e:  brtrue.s   IL_01b3

      IL_01a0:  ldloc.s    V_8
      IL_01a2:  brtrue.s   IL_01b3

      IL_01a4:  ldc.i4.0
      IL_01a5:  stloc.s    V_9
      IL_01a7:  ldarg.0
      IL_01a8:  ldarg.0
      IL_01a9:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
      IL_01ae:  call       instance void VPhantom.LogCollector.MainWindow::HighlightComboBoxColor(class ['VP-Common']VPhantom.Common.CustomComboBox)
      IL_01b3:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_01b8:  ldstr      "zh-CN"
      IL_01bd:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_01c2:  brtrue.s   IL_01d9

      IL_01c4:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_01c9:  ldstr      "zh-TW"
      IL_01ce:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_01d3:  brtrue.s   IL_01d9

      IL_01d5:  ldc.i4.s   40
      IL_01d7:  br.s       IL_01db

      IL_01d9:  ldc.i4.s   20
      IL_01db:  stloc.s    V_12
      IL_01dd:  ldloc.1
      IL_01de:  callvirt   instance string [mscorlib]System.String::Trim()
      IL_01e3:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_01e8:  brtrue.s   IL_020d

      IL_01ea:  ldarg.0
      IL_01eb:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mDescribeProblemTextBox
      IL_01f0:  callvirt   instance string ['VP-Common']VPhantom.Common.XTextBox::get_WatermarkText()
      IL_01f5:  ldloc.1
      IL_01f6:  callvirt   instance string [mscorlib]System.String::Trim()
      IL_01fb:  ldc.i4.3
      IL_01fc:  callvirt   instance bool [mscorlib]System.String::Equals(string,
                                                                         valuetype [mscorlib]System.StringComparison)
      IL_0201:  brtrue.s   IL_020d

      IL_0203:  ldloc.1
      IL_0204:  callvirt   instance int32 [mscorlib]System.String::get_Length()
      IL_0209:  ldloc.s    V_12
      IL_020b:  bge.s      IL_0278

      IL_020d:  ldc.i4.0
      IL_020e:  stloc.s    V_9
      IL_0210:  ldarg.0
      IL_0211:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mDescribeProblemTextBox
      IL_0216:  ldc.i4.m1
      IL_0217:  callvirt   instance void ['VP-Common']VPhantom.Common.XTextBox::set_InputTextValidity(valuetype ['VP-Common']VPhantom.Common.TextValidityOptions)
      IL_021c:  ldstr      "STRING_LOGCOLLECTOR_DESCRIPTION_WARNING"
      IL_0221:  ldstr      ""
      IL_0226:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_022b:  stloc.s    V_13
      IL_022d:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_0232:  ldstr      "zh-CN"
      IL_0237:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_023c:  brtrue.s   IL_024f

      IL_023e:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_0243:  ldstr      "zh-TW"
      IL_0248:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_024d:  brfalse.s  IL_0270

      IL_024f:  ldloc.s    V_13
      IL_0251:  ldc.i4.s   40
      IL_0253:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
      IL_0258:  call       string [mscorlib]System.Convert::ToString(int32,
                                                                     class [mscorlib]System.IFormatProvider)
      IL_025d:  ldloc.s    V_12
      IL_025f:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_InvariantCulture()
      IL_0264:  call       string [mscorlib]System.Convert::ToString(int32,
                                                                     class [mscorlib]System.IFormatProvider)
      IL_0269:  callvirt   instance string [mscorlib]System.String::Replace(string,
                                                                            string)
      IL_026e:  stloc.s    V_13
      IL_0270:  ldarg.0
      IL_0271:  ldloc.s    V_13
      IL_0273:  call       instance void VPhantom.LogCollector.MainWindow::AddToastPopup(string)
      IL_0278:  ldloc.s    V_9
      IL_027a:  brfalse    IL_03d9

      .try
      {
        IL_027f:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
        IL_0284:  brfalse.s  IL_0299

        IL_0286:  ldsfld     class [mscorlib]System.Collections.Hashtable VPhantom.LogCollector.LogCollectorUtils::sStringConversions
        IL_028b:  ldloc.s    V_6
        IL_028d:  callvirt   instance object [mscorlib]System.Collections.Hashtable::get_Item(object)
        IL_0292:  castclass  [mscorlib]System.String
        IL_0297:  stloc.s    V_6
        IL_0299:  ldloc.s    V_6
        IL_029b:  brfalse.s  IL_0301

        IL_029d:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
        IL_02a2:  ldloc.s    V_6
        IL_02a4:  callvirt   instance bool class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::ContainsKey(!0)
        IL_02a9:  brfalse.s  IL_0301

        IL_02ab:  ldarg.0
        IL_02ac:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
        IL_02b1:  callvirt   instance valuetype [PresentationCore]System.Windows.Visibility [PresentationCore]System.Windows.UIElement::get_Visibility()
        IL_02b6:  brtrue.s   IL_0301

        IL_02b8:  ldarg.0
        IL_02b9:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
        IL_02be:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
        IL_02c3:  brfalse.s  IL_0301

        IL_02c5:  ldarg.0
        IL_02c6:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
        IL_02cb:  callvirt   instance object [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedItem()
        IL_02d0:  castclass  [PresentationFramework]System.Windows.Controls.ComboBoxItem
        IL_02d5:  callvirt   instance object [PresentationFramework]System.Windows.Controls.ContentControl::get_Content()
        IL_02da:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_02df:  stloc.s    V_7
        IL_02e1:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
        IL_02e6:  stloc.s    V_15
        IL_02e8:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>> VPhantom.LogCollector.LogCollectorUtils::sCategorySubcategoryMapping
        IL_02ed:  ldloc.s    V_6
        IL_02ef:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>>::get_Item(!0)
        IL_02f4:  stloc.s    V_15
        IL_02f6:  ldloc.s    V_7
        IL_02f8:  ldloc.s    V_15
        IL_02fa:  call       string VPhantom.LogCollector.MainWindow::FindKey(string,
                                                                                class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>)
        IL_02ff:  stloc.s    V_7
        IL_0301:  ldarg.0
        IL_0302:  ldc.i4.0
        IL_0303:  call       instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
        IL_0308:  ldarg.0
        IL_0309:  ldc.i4.1
        IL_030a:  call       instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
        IL_030f:  newobj     instance void VPhantom.LogCollector.CollectLogs::.ctor()
        IL_0314:  dup
        IL_0315:  ldloc.0
        IL_0316:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Email(string)
        IL_031b:  dup
        IL_031c:  ldloc.s    V_6
        IL_031e:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Category(string)
        IL_0323:  dup
        IL_0324:  ldloc.s    V_10
        IL_0326:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_AppName(string)
        IL_032b:  dup
        IL_032c:  ldloc.s    V_11
        IL_032e:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_AppPkgName(string)
        IL_0333:  dup
        IL_0334:  ldloc.1
        IL_0335:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Description(string)
        IL_033a:  dup
        IL_033b:  ldloc.s    V_7
        IL_033d:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Subcategory(string)
        IL_0342:  dup
        IL_0343:  ldloc.2
        IL_0344:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Attachment(class [mscorlib]System.Collections.Generic.ICollection`1<string>)
        IL_0349:  dup
        IL_034a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
        IL_034f:  callvirt   instance bool VPhantom.LogCollector.Opt::get_silent()
        IL_0354:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_SilentCollector(bool)
        IL_0359:  dup
        IL_035a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
        IL_035f:  callvirt   instance bool VPhantom.LogCollector.Opt::get_bootFailure()
        IL_0364:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_BootFailureLogs(bool)
        IL_0369:  dup
        IL_036a:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
        IL_036f:  callvirt   instance string VPhantom.LogCollector.Opt::get_source()
        IL_0374:  callvirt   instance void VPhantom.LogCollector.CollectLogs::set_Source(string)
        IL_0379:  stloc.s    V_14
        .try
        {
          IL_037b:  ldloc.s    V_14
          IL_037d:  callvirt   instance void VPhantom.LogCollector.CollectLogs::StartLogCollectionAsync()
          IL_0382:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
          IL_0387:  call       class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::get_Instance()
          IL_038c:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
          IL_0391:  ldsfld     class VPhantom.LogCollector.ProgressWindow VPhantom.LogCollector.CollectLogs::sProgressWindow
          IL_0396:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
          IL_039b:  pop
          IL_039c:  call       class [PresentationFramework]System.Windows.Application [PresentationFramework]System.Windows.Application::get_Current()
          IL_03a1:  callvirt   instance void [PresentationFramework]System.Windows.Application::Shutdown()
          IL_03a6:  leave.s    IL_03b4

        }  // end .try
        finally
        {
          IL_03a8:  ldloc.s    V_14
          IL_03aa:  brfalse.s  IL_03b3

          IL_03ac:  ldloc.s    V_14
          IL_03ae:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
          IL_03b3:  endfinally
        }  // end handler
        IL_03b4:  leave.s    IL_03d9

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_03b6:  stloc.s    V_16
        IL_03b8:  ldstr      "Error Occured after areMandatoryFieldsCorrect, Err: {0}"
        IL_03bd:  ldc.i4.1
        IL_03be:  newarr     [mscorlib]System.Object
        IL_03c3:  dup
        IL_03c4:  ldc.i4.0
        IL_03c5:  ldloc.s    V_16
        IL_03c7:  stelem.ref
        IL_03c8:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                               object[])
        IL_03cd:  call       class [PresentationFramework]System.Windows.Application [PresentationFramework]System.Windows.Application::get_Current()
        IL_03d2:  callvirt   instance void [PresentationFramework]System.Windows.Application::Shutdown()
        IL_03d7:  leave.s    IL_03d9

      }  // end handler
      IL_03d9:  leave.s    IL_040d

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_03db:  stloc.s    V_17
      IL_03dd:  call       class [mscorlib]System.Globalization.CultureInfo [mscorlib]System.Globalization.CultureInfo::get_CurrentCulture()
      IL_03e2:  ldstr      "Error Occured, Err : {0}"
      IL_03e7:  ldc.i4.1
      IL_03e8:  newarr     [mscorlib]System.Object
      IL_03ed:  dup
      IL_03ee:  ldc.i4.0
      IL_03ef:  ldloc.s    V_17
      IL_03f1:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_03f6:  stelem.ref
      IL_03f7:  call       string [mscorlib]System.String::Format(class [mscorlib]System.IFormatProvider,
                                                                  string,
                                                                  object[])
      IL_03fc:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0401:  call       class [PresentationFramework]System.Windows.Application [PresentationFramework]System.Windows.Application::get_Current()
      IL_0406:  callvirt   instance void [PresentationFramework]System.Windows.Application::Shutdown()
      IL_040b:  leave.s    IL_040d

    }  // end handler
    IL_040d:  ret
  } // end of method MainWindow::mSubmitBtn_PreviewMouseLeftButtonUp

  .method private hidebysig instance void 
          mQQOnlineService_PreviewMouseLeftButtonUp(object sender,
                                                    class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  call       string ['VP-Common']VPhantom.Common.Utils::GetQQSupportLink()
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Utils::OpenUrl(string)
    IL_000a:  ret
  } // end of method MainWindow::mQQOnlineService_PreviewMouseLeftButtonUp

  .method private hidebysig instance void 
          mQQGroup_PreviewMouseLeftButtonUp(object sender,
                                            class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  ldstr      "https://jq.qq.com/\?_wv=1027&k=6x617Pxu"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Utils::OpenUrl(string)
    IL_000a:  ret
  } // end of method MainWindow::mQQGroup_PreviewMouseLeftButtonUp

  .method private hidebysig instance void 
          AddToastPopup(string message) cil managed
  {
    // Code size       106 (0x6a)
    .maxstack  13
    .locals init (valuetype [mscorlib]System.Nullable`1<valuetype [PresentationFramework]System.Windows.Thickness> V_0,
             class [mscorlib]System.Exception V_1)
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomToastPopupControl VPhantom.LogCollector.MainWindow::mToastPopup
      IL_0006:  brtrue.s   IL_0014

      IL_0008:  ldarg.0
      IL_0009:  ldarg.0
      IL_000a:  newobj     instance void ['VP-Common']VPhantom.Common.CustomToastPopupControl::.ctor(class [PresentationFramework]System.Windows.Window)
      IL_000f:  stfld      class ['VP-Common']VPhantom.Common.CustomToastPopupControl VPhantom.LogCollector.MainWindow::mToastPopup
      IL_0014:  ldarg.0
      IL_0015:  ldfld      class ['VP-Common']VPhantom.Common.CustomToastPopupControl VPhantom.LogCollector.MainWindow::mToastPopup
      IL_001a:  ldarg.0
      IL_001b:  ldarg.1
      IL_001c:  ldnull
      IL_001d:  ldnull
      IL_001e:  ldc.i4.1
      IL_001f:  ldc.i4.2
      IL_0020:  ldloca.s   V_0
      IL_0022:  initobj    valuetype [mscorlib]System.Nullable`1<valuetype [PresentationFramework]System.Windows.Thickness>
      IL_0028:  ldloc.0
      IL_0029:  ldc.i4.s   12
      IL_002b:  ldloca.s   V_0
      IL_002d:  initobj    valuetype [mscorlib]System.Nullable`1<valuetype [PresentationFramework]System.Windows.Thickness>
      IL_0033:  ldloc.0
      IL_0034:  ldnull
      IL_0035:  ldc.i4.0
      IL_0036:  ldc.i4.0
      IL_0037:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomToastPopupControl::Init(class [PresentationFramework]System.Windows.Window,
                                                                                                      string,
                                                                                                      class [PresentationCore]System.Windows.Media.Brush,
                                                                                                      class [PresentationCore]System.Windows.Media.Brush,
                                                                                                      valuetype [PresentationFramework]System.Windows.HorizontalAlignment,
                                                                                                      valuetype [PresentationFramework]System.Windows.VerticalAlignment,
                                                                                                      valuetype [mscorlib]System.Nullable`1<valuetype [PresentationFramework]System.Windows.Thickness>,
                                                                                                      int32,
                                                                                                      valuetype [mscorlib]System.Nullable`1<valuetype [PresentationFramework]System.Windows.Thickness>,
                                                                                                      class [PresentationCore]System.Windows.Media.Brush,
                                                                                                      bool,
                                                                                                      bool)
      IL_003c:  ldarg.0
      IL_003d:  ldfld      class ['VP-Common']VPhantom.Common.CustomToastPopupControl VPhantom.LogCollector.MainWindow::mToastPopup
      IL_0042:  ldc.r8     1.3
      IL_004b:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomToastPopupControl::ShowPopup(float64)
      IL_0050:  leave.s    IL_0069

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0052:  stloc.1
      IL_0053:  ldstr      "Exception in showing toast popup: {0}"
      IL_0058:  ldc.i4.1
      IL_0059:  newarr     [mscorlib]System.Object
      IL_005e:  dup
      IL_005f:  ldc.i4.0
      IL_0060:  ldloc.1
      IL_0061:  stelem.ref
      IL_0062:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_0067:  leave.s    IL_0069

    }  // end handler
    IL_0069:  ret
  } // end of method MainWindow::AddToastPopup

  .method private hidebysig instance bool 
          ValidateEmail(string email) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldstr      "\\w+([-+.]\\w+)*@\\w+([-.]\\w+)*\\.\\w+([-.]\\w+)*"
    IL_0005:  newobj     instance void [System]System.Text.RegularExpressions.Regex::.ctor(string)
    IL_000a:  ldarg.1
    IL_000b:  callvirt   instance bool [System]System.Text.RegularExpressions.Regex::IsMatch(string)
    IL_0010:  ret
  } // end of method MainWindow::ValidateEmail

  .method private hidebysig instance void 
          mCategoryComboBox_PreviewMouseDown(object sender,
                                             class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_0006:  newobj     instance void [PresentationCore]System.Windows.Media.BrushConverter::.ctor()
    IL_000b:  ldsfld     string VPhantom.LogCollector.LogCollectorUtils::sDefaultBorderColorHex
    IL_0010:  call       instance object [System]System.ComponentModel.TypeConverter::ConvertFrom(object)
    IL_0015:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Control::set_BorderBrush(class [PresentationCore]System.Windows.Media.Brush)
    IL_001f:  ret
  } // end of method MainWindow::mCategoryComboBox_PreviewMouseDown

  .method private hidebysig instance void 
          mSubCategoryCombobox_PreviewMouseDown(object sender,
                                                class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_0006:  newobj     instance void [PresentationCore]System.Windows.Media.BrushConverter::.ctor()
    IL_000b:  ldsfld     string VPhantom.LogCollector.LogCollectorUtils::sDefaultBorderColorHex
    IL_0010:  call       instance object [System]System.ComponentModel.TypeConverter::ConvertFrom(object)
    IL_0015:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Control::set_BorderBrush(class [PresentationCore]System.Windows.Media.Brush)
    IL_001f:  ret
  } // end of method MainWindow::mSubCategoryCombobox_PreviewMouseDown

  .method private hidebysig instance void 
          mAppListComboBox_PreviewMouseDown(object sender,
                                            class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_0006:  newobj     instance void [PresentationCore]System.Windows.Media.BrushConverter::.ctor()
    IL_000b:  ldsfld     string VPhantom.LogCollector.LogCollectorUtils::sDefaultBorderColorHex
    IL_0010:  call       instance object [System]System.ComponentModel.TypeConverter::ConvertFrom(object)
    IL_0015:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Control::set_BorderBrush(class [PresentationCore]System.Windows.Media.Brush)
    IL_001f:  ret
  } // end of method MainWindow::mAppListComboBox_PreviewMouseDown

  .method private hidebysig instance void 
          HighlightComboBoxColor(class ['VP-Common']VPhantom.Common.CustomComboBox cmbBox) cil managed
  {
    // Code size       27 (0x1b)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  newobj     instance void [PresentationCore]System.Windows.Media.BrushConverter::.ctor()
    IL_0006:  ldstr      "Red"
    IL_000b:  call       instance object [System]System.ComponentModel.TypeConverter::ConvertFrom(object)
    IL_0010:  castclass  [PresentationCore]System.Windows.Media.SolidColorBrush
    IL_0015:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Control::set_BorderBrush(class [PresentationCore]System.Windows.Media.Brush)
    IL_001a:  ret
  } // end of method MainWindow::HighlightComboBoxColor

  .method private hidebysig instance void 
          mRemoveSSBtn_PreviewMouseLeftButtonUp(object sender,
                                                class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       38 (0x26)
    .maxstack  2
    .locals init (string V_0)
    IL_0000:  ldarg.1
    IL_0001:  isinst     ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_000d

    IL_0009:  pop
    IL_000a:  ldnull
    IL_000b:  br.s       IL_0012

    IL_000d:  call       instance object [PresentationFramework]System.Windows.FrameworkElement::get_DataContext()
    IL_0012:  isinst     [mscorlib]System.String
    IL_0017:  stloc.0
    IL_0018:  ldarg.0
    IL_0019:  ldfld      class [WindowsBase]System.Collections.ObjectModel.ObservableCollection`1<string> VPhantom.LogCollector.MainWindow::mAttachedFiles
    IL_001e:  ldloc.0
    IL_001f:  callvirt   instance bool class [mscorlib]System.Collections.ObjectModel.Collection`1<string>::Remove(!0)
    IL_0024:  pop
    IL_0025:  ret
  } // end of method MainWindow::mRemoveSSBtn_PreviewMouseLeftButtonUp

  .method private hidebysig instance void 
          DescribeProblemTextBox_GotKeyboardFocus(object sender,
                                                  class [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventArgs e) cil managed
  {
    // Code size       13 (0xd)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mDescribeProblemTextBox
    IL_0006:  ldc.i4.1
    IL_0007:  callvirt   instance void ['VP-Common']VPhantom.Common.XTextBox::set_InputTextValidity(valuetype ['VP-Common']VPhantom.Common.TextValidityOptions)
    IL_000c:  ret
  } // end of method MainWindow::DescribeProblemTextBox_GotKeyboardFocus

  .method private hidebysig instance void 
          EmailTextBox_GotKeyboardFocus(object sender,
                                        class [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventArgs e) cil managed
  {
    // Code size       13 (0xd)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
    IL_0006:  ldc.i4.1
    IL_0007:  callvirt   instance void ['VP-Common']VPhantom.Common.XTextBox::set_InputTextValidity(valuetype ['VP-Common']VPhantom.Common.TextValidityOptions)
    IL_000c:  ret
  } // end of method MainWindow::EmailTextBox_GotKeyboardFocus

  .method private hidebysig instance void 
          TitleMouseButonDown(object sender,
                              class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       35 (0x23)
    .maxstack  2
    IL_0000:  ldarg.2
    IL_0001:  callvirt   instance object [PresentationCore]System.Windows.RoutedEventArgs::get_OriginalSource()
    IL_0006:  callvirt   instance class [mscorlib]System.Type [mscorlib]System.Object::GetType()
    IL_000b:  ldtoken    ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_0010:  call       class [mscorlib]System.Type [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
    IL_0015:  beq.s      IL_0022

    .try
    {
      IL_0017:  ldarg.0
      IL_0018:  call       instance void [PresentationFramework]System.Windows.Window::DragMove()
      IL_001d:  leave.s    IL_0022

    }  // end .try
    catch [mscorlib]System.Object 
    {
      IL_001f:  pop
      IL_0020:  leave.s    IL_0022

    }  // end handler
    IL_0022:  ret
  } // end of method MainWindow::TitleMouseButonDown

  .method public hidebysig newslot virtual final 
          instance void  InitializeComponent() cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    // Code size       36 (0x24)
    .maxstack  2
    .locals init (class [System]System.Uri V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.MainWindow::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool VPhantom.LogCollector.MainWindow::_contentLoaded
    IL_0010:  ldstr      "/VP-LogCollector;component/mainwindow.xaml"
    IL_0015:  ldc.i4.2
    IL_0016:  newobj     instance void [System]System.Uri::.ctor(string,
                                                                 valuetype [System]System.UriKind)
    IL_001b:  stloc.0
    IL_001c:  ldarg.0
    IL_001d:  ldloc.0
    IL_001e:  call       void [PresentationFramework]System.Windows.Application::LoadComponent(object,
                                                                                               class [System]System.Uri)
    IL_0023:  ret
  } // end of method MainWindow::InitializeComponent

  .method private hidebysig newslot virtual final 
          instance void  System.Windows.Markup.IComponentConnector.Connect(int32 connectionId,
                                                                           object target) cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    .custom instance void [System]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) 
    .override [WindowsBase]System.Windows.Markup.IComponentConnector::Connect
    // Code size       743 (0x2e7)
    .maxstack  3
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.2
    IL_0002:  sub
    IL_0003:  switch     ( 
                          IL_0079,
                          IL_0086,
                          IL_009e,
                          IL_00c2,
                          IL_00cf,
                          IL_00dc,
                          IL_00e9,
                          IL_00f6,
                          IL_0103,
                          IL_013e,
                          IL_014b,
                          IL_0158,
                          IL_0193,
                          IL_01a0,
                          IL_01ad,
                          IL_01d1,
                          IL_01de,
                          IL_01eb,
                          IL_01f8,
                          IL_021c,
                          IL_0240,
                          IL_024d,
                          IL_025a,
                          IL_027e,
                          IL_02a2,
                          IL_02af,
                          IL_02c7)
    IL_0074:  br         IL_02df

    IL_0079:  ldarg.0
    IL_007a:  ldarg.2
    IL_007b:  castclass  [PresentationFramework]System.Windows.Controls.Border
    IL_0080:  stfld      class [PresentationFramework]System.Windows.Controls.Border VPhantom.LogCollector.MainWindow::mBorder
    IL_0085:  ret

    IL_0086:  ldarg.2
    IL_0087:  castclass  [PresentationFramework]System.Windows.Controls.DockPanel
    IL_008c:  ldarg.0
    IL_008d:  ldftn      instance void VPhantom.LogCollector.MainWindow::TitleMouseButonDown(object,
                                                                                               class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0093:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0098:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_MouseLeftButtonDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_009d:  ret

    IL_009e:  ldarg.0
    IL_009f:  ldarg.2
    IL_00a0:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_00a5:  stfld      class ['VP-Common']VPhantom.Common.CustomPictureBox VPhantom.LogCollector.MainWindow::mCloseBtn
    IL_00aa:  ldarg.0
    IL_00ab:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox VPhantom.LogCollector.MainWindow::mCloseBtn
    IL_00b0:  ldarg.0
    IL_00b1:  ldftn      instance void VPhantom.LogCollector.MainWindow::CloseBtn_MouseLeftButtonUp(object,
                                                                                                      class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_00b7:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_00bc:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_00c1:  ret

    IL_00c2:  ldarg.0
    IL_00c3:  ldarg.2
    IL_00c4:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_00c9:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mTitle
    IL_00ce:  ret

    IL_00cf:  ldarg.0
    IL_00d0:  ldarg.2
    IL_00d1:  castclass  [PresentationFramework]System.Windows.Controls.StackPanel
    IL_00d6:  stfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mGifGrid
    IL_00db:  ret

    IL_00dc:  ldarg.0
    IL_00dd:  ldarg.2
    IL_00de:  castclass  [PresentationFramework]System.Windows.Controls.Image
    IL_00e3:  stfld      class [PresentationFramework]System.Windows.Controls.Image VPhantom.LogCollector.MainWindow::mLoadingImage
    IL_00e8:  ret

    IL_00e9:  ldarg.0
    IL_00ea:  ldarg.2
    IL_00eb:  castclass  [PresentationFramework]System.Windows.Controls.StackPanel
    IL_00f0:  stfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mCategoryStackPanel
    IL_00f5:  ret

    IL_00f6:  ldarg.0
    IL_00f7:  ldarg.2
    IL_00f8:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_00fd:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mCategoryTextBlock
    IL_0102:  ret

    IL_0103:  ldarg.0
    IL_0104:  ldarg.2
    IL_0105:  castclass  ['VP-Common']VPhantom.Common.CustomComboBox
    IL_010a:  stfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_010f:  ldarg.0
    IL_0110:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_0115:  ldarg.0
    IL_0116:  ldftn      instance void VPhantom.LogCollector.MainWindow::mCategoryComboBox_PreviewMouseDown(object,
                                                                                                              class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_011c:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0121:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_0126:  ldarg.0
    IL_0127:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_012c:  ldarg.0
    IL_012d:  ldftn      instance void VPhantom.LogCollector.MainWindow::CategoryChanged(object,
                                                                                           class [PresentationFramework]System.Windows.Controls.SelectionChangedEventArgs)
    IL_0133:  newobj     instance void [PresentationFramework]System.Windows.Controls.SelectionChangedEventHandler::.ctor(object,
                                                                                                                          native int)
    IL_0138:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::add_SelectionChanged(class [PresentationFramework]System.Windows.Controls.SelectionChangedEventHandler)
    IL_013d:  ret

    IL_013e:  ldarg.0
    IL_013f:  ldarg.2
    IL_0140:  castclass  [PresentationFramework]System.Windows.Controls.StackPanel
    IL_0145:  stfld      class [PresentationFramework]System.Windows.Controls.StackPanel VPhantom.LogCollector.MainWindow::mSubCategoryStackPanel
    IL_014a:  ret

    IL_014b:  ldarg.0
    IL_014c:  ldarg.2
    IL_014d:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0152:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mSubCategoryTextBlock
    IL_0157:  ret

    IL_0158:  ldarg.0
    IL_0159:  ldarg.2
    IL_015a:  castclass  ['VP-Common']VPhantom.Common.CustomComboBox
    IL_015f:  stfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_0164:  ldarg.0
    IL_0165:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_016a:  ldarg.0
    IL_016b:  ldftn      instance void VPhantom.LogCollector.MainWindow::mSubCategoryCombobox_PreviewMouseDown(object,
                                                                                                                 class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0171:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0176:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_017b:  ldarg.0
    IL_017c:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mSubCategoryCombobox
    IL_0181:  ldarg.0
    IL_0182:  ldftn      instance void VPhantom.LogCollector.MainWindow::SubCategoryChanged(object,
                                                                                              class [PresentationFramework]System.Windows.Controls.SelectionChangedEventArgs)
    IL_0188:  newobj     instance void [PresentationFramework]System.Windows.Controls.SelectionChangedEventHandler::.ctor(object,
                                                                                                                          native int)
    IL_018d:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::add_SelectionChanged(class [PresentationFramework]System.Windows.Controls.SelectionChangedEventHandler)
    IL_0192:  ret

    IL_0193:  ldarg.0
    IL_0194:  ldarg.2
    IL_0195:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_019a:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mAppDetailsTextBlock
    IL_019f:  ret

    IL_01a0:  ldarg.0
    IL_01a1:  ldarg.2
    IL_01a2:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_01a7:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mAppNameTitle
    IL_01ac:  ret

    IL_01ad:  ldarg.0
    IL_01ae:  ldarg.2
    IL_01af:  castclass  ['VP-Common']VPhantom.Common.CustomComboBox
    IL_01b4:  stfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_01b9:  ldarg.0
    IL_01ba:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mAppListComboBox
    IL_01bf:  ldarg.0
    IL_01c0:  ldftn      instance void VPhantom.LogCollector.MainWindow::mAppListComboBox_PreviewMouseDown(object,
                                                                                                             class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_01c6:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_01cb:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_01d0:  ret

    IL_01d1:  ldarg.0
    IL_01d2:  ldarg.2
    IL_01d3:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_01d8:  stfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.LogCollector.MainWindow::mAppNameGrid
    IL_01dd:  ret

    IL_01de:  ldarg.0
    IL_01df:  ldarg.2
    IL_01e0:  castclass  ['VP-Common']VPhantom.Common.CustomTextBox
    IL_01e5:  stfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mAppNameTextBox
    IL_01ea:  ret

    IL_01eb:  ldarg.0
    IL_01ec:  ldarg.2
    IL_01ed:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_01f2:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mDescribeProblemTextBlock
    IL_01f7:  ret

    IL_01f8:  ldarg.0
    IL_01f9:  ldarg.2
    IL_01fa:  castclass  ['VP-Common']VPhantom.Common.CustomTextBox
    IL_01ff:  stfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mDescribeProblemTextBox
    IL_0204:  ldarg.0
    IL_0205:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mDescribeProblemTextBox
    IL_020a:  ldarg.0
    IL_020b:  ldftn      instance void VPhantom.LogCollector.MainWindow::DescribeProblemTextBox_GotKeyboardFocus(object,
                                                                                                                   class [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventArgs)
    IL_0211:  newobj     instance void [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventHandler::.ctor(object,
                                                                                                                      native int)
    IL_0216:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_GotKeyboardFocus(class [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventHandler)
    IL_021b:  ret

    IL_021c:  ldarg.0
    IL_021d:  ldarg.2
    IL_021e:  castclass  ['VP-Common']VPhantom.Common.CustomButton
    IL_0223:  stfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.LogCollector.MainWindow::mChooseButton
    IL_0228:  ldarg.0
    IL_0229:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.LogCollector.MainWindow::mChooseButton
    IL_022e:  ldarg.0
    IL_022f:  ldftn      instance void VPhantom.LogCollector.MainWindow::mChooseButton_PreviewMouseLeftButtonUp(object,
                                                                                                                  class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0235:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_023a:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_023f:  ret

    IL_0240:  ldarg.0
    IL_0241:  ldarg.2
    IL_0242:  castclass  [PresentationFramework]System.Windows.Controls.ListBox
    IL_0247:  stfld      class [PresentationFramework]System.Windows.Controls.ListBox VPhantom.LogCollector.MainWindow::mAttachedFilesListBox
    IL_024c:  ret

    IL_024d:  ldarg.0
    IL_024e:  ldarg.2
    IL_024f:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0254:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.MainWindow::mEmailTextBlock
    IL_0259:  ret

    IL_025a:  ldarg.0
    IL_025b:  ldarg.2
    IL_025c:  castclass  ['VP-Common']VPhantom.Common.CustomTextBox
    IL_0261:  stfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
    IL_0266:  ldarg.0
    IL_0267:  ldfld      class ['VP-Common']VPhantom.Common.CustomTextBox VPhantom.LogCollector.MainWindow::mEmailTextBox
    IL_026c:  ldarg.0
    IL_026d:  ldftn      instance void VPhantom.LogCollector.MainWindow::EmailTextBox_GotKeyboardFocus(object,
                                                                                                         class [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventArgs)
    IL_0273:  newobj     instance void [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventHandler::.ctor(object,
                                                                                                                      native int)
    IL_0278:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_GotKeyboardFocus(class [PresentationCore]System.Windows.Input.KeyboardFocusChangedEventHandler)
    IL_027d:  ret

    IL_027e:  ldarg.0
    IL_027f:  ldarg.2
    IL_0280:  castclass  ['VP-Common']VPhantom.Common.CustomButton
    IL_0285:  stfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.LogCollector.MainWindow::mBtn
    IL_028a:  ldarg.0
    IL_028b:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.LogCollector.MainWindow::mBtn
    IL_0290:  ldarg.0
    IL_0291:  ldftn      instance void VPhantom.LogCollector.MainWindow::mSubmitBtn_PreviewMouseLeftButtonUp(object,
                                                                                                               class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0297:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_029c:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_02a1:  ret

    IL_02a2:  ldarg.0
    IL_02a3:  ldarg.2
    IL_02a4:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_02a9:  stfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.LogCollector.MainWindow::mChinaSupportLinks
    IL_02ae:  ret

    IL_02af:  ldarg.2
    IL_02b0:  castclass  ['VP-Common']VPhantom.Common.CustomButton
    IL_02b5:  ldarg.0
    IL_02b6:  ldftn      instance void VPhantom.LogCollector.MainWindow::mQQOnlineService_PreviewMouseLeftButtonUp(object,
                                                                                                                     class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_02bc:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_02c1:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_02c6:  ret

    IL_02c7:  ldarg.2
    IL_02c8:  castclass  ['VP-Common']VPhantom.Common.CustomButton
    IL_02cd:  ldarg.0
    IL_02ce:  ldftn      instance void VPhantom.LogCollector.MainWindow::mQQGroup_PreviewMouseLeftButtonUp(object,
                                                                                                             class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_02d4:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_02d9:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_02de:  ret

    IL_02df:  ldarg.0
    IL_02e0:  ldc.i4.1
    IL_02e1:  stfld      bool VPhantom.LogCollector.MainWindow::_contentLoaded
    IL_02e6:  ret
  } // end of method MainWindow::System.Windows.Markup.IComponentConnector.Connect

  .method private hidebysig newslot virtual final 
          instance void  System.Windows.Markup.IStyleConnector.Connect(int32 connectionId,
                                                                       object target) cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    .custom instance void [System]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) 
    .override [PresentationFramework]System.Windows.Markup.IStyleConnector::Connect
    // Code size       28 (0x1c)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.1
    IL_0002:  bne.un.s   IL_001b

    IL_0004:  ldarg.2
    IL_0005:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_000a:  ldarg.0
    IL_000b:  ldftn      instance void VPhantom.LogCollector.MainWindow::mRemoveSSBtn_PreviewMouseLeftButtonUp(object,
                                                                                                                 class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0011:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0016:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_001b:  ret
  } // end of method MainWindow::System.Windows.Markup.IStyleConnector.Connect

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       34 (0x22)
    .maxstack  8
    IL_0000:  ldc.i4.2
    IL_0001:  newarr     [mscorlib]System.String
    IL_0006:  dup
    IL_0007:  ldc.i4.0
    IL_0008:  ldstr      ".bat"
    IL_000d:  stelem.ref
    IL_000e:  dup
    IL_000f:  ldc.i4.1
    IL_0010:  ldstr      ".exe"
    IL_0015:  stelem.ref
    IL_0016:  stsfld     string[] VPhantom.LogCollector.MainWindow::sNotAllowedAttachmentExtensions
    IL_001b:  ldnull
    IL_001c:  stsfld     class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::'<Instance>k__BackingField'
    IL_0021:  ret
  } // end of method MainWindow::.cctor

  .method private hidebysig instance void 
          '<AddCategories>b__13_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       233 (0xe9)
    .maxstack  4
    .locals init (class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_0,
             string[] V_1,
             int32 V_2,
             string V_3,
             class [PresentationFramework]System.Windows.Controls.ComboBoxItem V_4)
    IL_0000:  ldstr      "Setting categories"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_0010:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_0015:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ItemCollection::Clear()
    IL_001a:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
    IL_001f:  dup
    IL_0020:  ldstr      "STRING_CATEGORY"
    IL_0025:  ldstr      ""
    IL_002a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_002f:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
    IL_0034:  stloc.0
    IL_0035:  ldarg.0
    IL_0036:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_003b:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_0040:  ldloc.0
    IL_0041:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
    IL_0046:  pop
    IL_0047:  ldsfld     string[] VPhantom.LogCollector.LogCollectorUtils::sProblemCategories
    IL_004c:  stloc.1
    IL_004d:  ldc.i4.0
    IL_004e:  stloc.2
    IL_004f:  br.s       IL_007a

    IL_0051:  ldloc.1
    IL_0052:  ldloc.2
    IL_0053:  ldelem.ref
    IL_0054:  stloc.3
    IL_0055:  newobj     instance void [PresentationFramework]System.Windows.Controls.ComboBoxItem::.ctor()
    IL_005a:  dup
    IL_005b:  ldloc.3
    IL_005c:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
    IL_0061:  stloc.s    V_4
    IL_0063:  ldarg.0
    IL_0064:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_0069:  callvirt   instance class [PresentationFramework]System.Windows.Controls.ItemCollection [PresentationFramework]System.Windows.Controls.ItemsControl::get_Items()
    IL_006e:  ldloc.s    V_4
    IL_0070:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.ItemCollection::Add(object)
    IL_0075:  pop
    IL_0076:  ldloc.2
    IL_0077:  ldc.i4.1
    IL_0078:  add
    IL_0079:  stloc.2
    IL_007a:  ldloc.2
    IL_007b:  ldloc.1
    IL_007c:  ldlen
    IL_007d:  conv.i4
    IL_007e:  blt.s      IL_0051

    IL_0080:  ldarg.0
    IL_0081:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_0086:  ldc.i4.0
    IL_0087:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::set_SelectedIndex(int32)
    IL_008c:  ldarg.0
    IL_008d:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_0092:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_0097:  callvirt   instance bool VPhantom.LogCollector.Opt::get_googleLoginIssue()
    IL_009c:  brtrue.s   IL_00ab

    IL_009e:  ldarg.0
    IL_009f:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_00a4:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
    IL_00a9:  br.s       IL_00b5

    IL_00ab:  ldstr      "GoogleLoginIssue"
    IL_00b0:  call       int32 VPhantom.LogCollector.MainWindow::IndexOfCategoryHavingId(string)
    IL_00b5:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::set_SelectedIndex(int32)
    IL_00ba:  ldarg.0
    IL_00bb:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_00c0:  ldsfld     class VPhantom.LogCollector.Opt VPhantom.LogCollector.App::sOpt
    IL_00c5:  callvirt   instance bool VPhantom.LogCollector.Opt::get_bootFailure()
    IL_00ca:  brtrue.s   IL_00d9

    IL_00cc:  ldarg.0
    IL_00cd:  ldfld      class ['VP-Common']VPhantom.Common.CustomComboBox VPhantom.LogCollector.MainWindow::mCategoryComboBox
    IL_00d2:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.Primitives.Selector::get_SelectedIndex()
    IL_00d7:  br.s       IL_00e3

    IL_00d9:  ldstr      "VPhantomFailsToStart"
    IL_00de:  call       int32 VPhantom.LogCollector.MainWindow::IndexOfCategoryHavingId(string)
    IL_00e3:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.Selector::set_SelectedIndex(int32)
    IL_00e8:  ret
  } // end of method MainWindow::'<AddCategories>b__13_0'

  .property class VPhantom.LogCollector.MainWindow
          Instance()
  {
    .get class VPhantom.LogCollector.MainWindow VPhantom.LogCollector.MainWindow::get_Instance()
    .set void VPhantom.LogCollector.MainWindow::set_Instance(class VPhantom.LogCollector.MainWindow)
  } // end of property MainWindow::Instance
} // end of class VPhantom.LogCollector.MainWindow

.class public auto ansi beforefieldinit VPhantom.LogCollector.ProgressWindow
       extends [PresentationFramework]System.Windows.Window
       implements [WindowsBase]System.Windows.Markup.IComponentConnector
{
  .field assembly class [PresentationFramework]System.Windows.Controls.Border mBorder
  .field assembly class ['VP-Common']VPhantom.Common.CustomPictureBox MinimizeBtn
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mProgressText
  .field assembly class ['VP-Common']VPhantom.Common.BlueProgressBar mProgressBar
  .field assembly class ['VP-Common']VPhantom.Common.CustomButton CancelGrid
  .field private bool _contentLoaded
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       34 (0x22)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Window::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  call       instance void VPhantom.LogCollector.ProgressWindow::InitializeComponent()
    IL_000c:  ldarg.0
    IL_000d:  ldstr      "STRING_VPH_SUPPORT_UTILITY"
    IL_0012:  ldstr      ""
    IL_0017:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_001c:  call       instance void [PresentationFramework]System.Windows.Window::set_Title(string)
    IL_0021:  ret
  } // end of method ProgressWindow::.ctor

  .method private hidebysig instance void 
          CancelGrid_MouseLeftButtonUp(object sender,
                                       class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  ldstr      "::::: User clicked cancel button :::::"
    IL_0005:  call       void [mscorlib]System.Console::WriteLine(string)
    IL_000a:  ldarg.0
    IL_000b:  call       instance void [PresentationFramework]System.Windows.Window::Hide()
    IL_0010:  ldarg.0
    IL_0011:  call       instance void [PresentationFramework]System.Windows.Window::Close()
    IL_0016:  ret
  } // end of method ProgressWindow::CancelGrid_MouseLeftButtonUp

  .method private hidebysig instance void 
          MinimizeBtn_PreviewMouseLeftButtonUp(object sender,
                                               class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.1
    IL_0002:  call       instance void [PresentationFramework]System.Windows.Window::set_WindowState(valuetype [PresentationFramework]System.Windows.WindowState)
    IL_0007:  ret
  } // end of method ProgressWindow::MinimizeBtn_PreviewMouseLeftButtonUp

  .method private hidebysig instance void 
          DraggableGrid_MouseDown(object sender,
                                  class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       35 (0x23)
    .maxstack  2
    IL_0000:  ldarg.2
    IL_0001:  callvirt   instance object [PresentationCore]System.Windows.RoutedEventArgs::get_OriginalSource()
    IL_0006:  callvirt   instance class [mscorlib]System.Type [mscorlib]System.Object::GetType()
    IL_000b:  ldtoken    ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_0010:  call       class [mscorlib]System.Type [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
    IL_0015:  beq.s      IL_0022

    .try
    {
      IL_0017:  ldarg.0
      IL_0018:  call       instance void [PresentationFramework]System.Windows.Window::DragMove()
      IL_001d:  leave.s    IL_0022

    }  // end .try
    catch [mscorlib]System.Object 
    {
      IL_001f:  pop
      IL_0020:  leave.s    IL_0022

    }  // end handler
    IL_0022:  ret
  } // end of method ProgressWindow::DraggableGrid_MouseDown

  .method public hidebysig newslot virtual final 
          instance void  InitializeComponent() cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    // Code size       36 (0x24)
    .maxstack  2
    .locals init (class [System]System.Uri V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.LogCollector.ProgressWindow::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool VPhantom.LogCollector.ProgressWindow::_contentLoaded
    IL_0010:  ldstr      "/VP-LogCollector;component/progresswindow.xaml"
    IL_0015:  ldc.i4.2
    IL_0016:  newobj     instance void [System]System.Uri::.ctor(string,
                                                                 valuetype [System]System.UriKind)
    IL_001b:  stloc.0
    IL_001c:  ldarg.0
    IL_001d:  ldloc.0
    IL_001e:  call       void [PresentationFramework]System.Windows.Application::LoadComponent(object,
                                                                                               class [System]System.Uri)
    IL_0023:  ret
  } // end of method ProgressWindow::InitializeComponent

  .method private hidebysig newslot virtual final 
          instance void  System.Windows.Markup.IComponentConnector.Connect(int32 connectionId,
                                                                           object target) cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    .custom instance void [System]System.ComponentModel.EditorBrowsableAttribute::.ctor(valuetype [System]System.ComponentModel.EditorBrowsableState) = ( 01 00 01 00 00 00 00 00 ) 
    .override [WindowsBase]System.Windows.Markup.IComponentConnector::Connect
    // Code size       175 (0xaf)
    .maxstack  3
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.1
    IL_0002:  sub
    IL_0003:  switch     ( 
                          IL_0021,
                          IL_0045,
                          IL_0069,
                          IL_0076,
                          IL_0083)
    IL_001c:  br         IL_00a7

    IL_0021:  ldarg.0
    IL_0022:  ldarg.2
    IL_0023:  castclass  [PresentationFramework]System.Windows.Controls.Border
    IL_0028:  stfld      class [PresentationFramework]System.Windows.Controls.Border VPhantom.LogCollector.ProgressWindow::mBorder
    IL_002d:  ldarg.0
    IL_002e:  ldfld      class [PresentationFramework]System.Windows.Controls.Border VPhantom.LogCollector.ProgressWindow::mBorder
    IL_0033:  ldarg.0
    IL_0034:  ldftn      instance void VPhantom.LogCollector.ProgressWindow::DraggableGrid_MouseDown(object,
                                                                                                       class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_003a:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_003f:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_MouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_0044:  ret

    IL_0045:  ldarg.0
    IL_0046:  ldarg.2
    IL_0047:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_004c:  stfld      class ['VP-Common']VPhantom.Common.CustomPictureBox VPhantom.LogCollector.ProgressWindow::MinimizeBtn
    IL_0051:  ldarg.0
    IL_0052:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox VPhantom.LogCollector.ProgressWindow::MinimizeBtn
    IL_0057:  ldarg.0
    IL_0058:  ldftn      instance void VPhantom.LogCollector.ProgressWindow::MinimizeBtn_PreviewMouseLeftButtonUp(object,
                                                                                                                    class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_005e:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0063:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_0068:  ret

    IL_0069:  ldarg.0
    IL_006a:  ldarg.2
    IL_006b:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0070:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.LogCollector.ProgressWindow::mProgressText
    IL_0075:  ret

    IL_0076:  ldarg.0
    IL_0077:  ldarg.2
    IL_0078:  castclass  ['VP-Common']VPhantom.Common.BlueProgressBar
    IL_007d:  stfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.LogCollector.ProgressWindow::mProgressBar
    IL_0082:  ret

    IL_0083:  ldarg.0
    IL_0084:  ldarg.2
    IL_0085:  castclass  ['VP-Common']VPhantom.Common.CustomButton
    IL_008a:  stfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.LogCollector.ProgressWindow::CancelGrid
    IL_008f:  ldarg.0
    IL_0090:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.LogCollector.ProgressWindow::CancelGrid
    IL_0095:  ldarg.0
    IL_0096:  ldftn      instance void VPhantom.LogCollector.ProgressWindow::CancelGrid_MouseLeftButtonUp(object,
                                                                                                            class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_009c:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_00a1:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_00a6:  ret

    IL_00a7:  ldarg.0
    IL_00a8:  ldc.i4.1
    IL_00a9:  stfld      bool VPhantom.LogCollector.ProgressWindow::_contentLoaded
    IL_00ae:  ret
  } // end of method ProgressWindow::System.Windows.Markup.IComponentConnector.Connect

} // end of class VPhantom.LogCollector.ProgressWindow


// =============================================================

// *********** DISASSEMBLY COMPLETE ***********************
// WARNING: Created Win32 resource file C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\il_dump\VP-LogCollector.exe.res
