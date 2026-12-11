
//  Microsoft (R) .NET Framework IL Disassembler.  Version 4.8.3928.0
//  Copyright (c) Microsoft Corporation.  All rights reserved.



// Metadata version: v2.0.50727
.module extern user32.dll
.assembly extern mscorlib
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern Microsoft.Win32.TaskScheduler
{
  .publickeytoken = (C4 16 BC 1B 32 D9 72 33 )                         // ....2.r3
  .ver 2:8:7:0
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
.assembly extern System
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern PresentationFramework
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 3:0:0:0
}
.assembly extern WindowsBase
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 3:0:0:0
}
.assembly extern System.Windows.Forms
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly 'VP-Helper'
{
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) 
  .custom instance void [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                                                                                                             63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 )       // ceptionThrows.

  // --- The following custom attribute is added automatically, do not uncomment -------
  //  .custom instance void [mscorlib]System.Diagnostics.DebuggableAttribute::.ctor(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) = ( 01 00 07 01 00 00 00 00 ) 

  .custom instance void [mscorlib]System.Reflection.AssemblyTitleAttribute::.ctor(string)  = ( 01 00 0F 56 50 68 61 6E 74 6F 6D 20 48 65 6C 70 65 72 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCompanyAttribute::.ctor(string)  = ( 01 00 10 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyProductAttribute::.ctor(string)  = ( 01 00 08 56 50 68 61 6E 74 6F 6D 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCopyrightAttribute::.ctor(string)  = ( 01 00 24 43 6F 70 79 72 69 67 68 74 20 32 30 32 35 2D 32 30 32 36 20 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyFileVersionAttribute::.ctor(string) = ( 01 00 04 31 2E 38 30 00 00 )                      // ...1.80..
  .hash algorithm 0x00008004
  .ver 1:80:0:0
}
.mresource public 'VP-Helper.g.resources'
{
  // Offset: 0x00000000 Length: 0x00020F8B
  // WARNING: managed resource file VP-Helper.g.resources created
}
.module 'VP-Helper.exe'
// MVID: {1715A16B-7F2B-4601-B6D8-8F0F503B9150}
.imagebase 0x00400000
.file alignment 0x00000200
.stackreserve 0x00100000
.subsystem 0x0002       // WINDOWS_GUI
.corflags 0x00000001    //  ILONLY
// Image base: 0x00000172A6F50000


// =============== CLASS MEMBERS DECLARATION ===================

.class public auto ansi beforefieldinit VPhantom.Common.TaskSchedulerWrapper
       extends [mscorlib]System.Object
{
  .method public hidebysig static int32  CreateTask(string taskName,
                                                    string binaryToRun,
                                                    string args,
                                                    valuetype [mscorlib]System.DateTime timeToStart) cil managed
  {
    // Code size       400 (0x190)
    .maxstack  5
    .locals init (class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskService V_0,
             class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition V_1,
             class [mscorlib]System.Version V_2,
             bool V_3,
             class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TimeTrigger V_4,
             bool V_5,
             bool V_6,
             class [mscorlib]System.Exception V_7,
             int32 V_8)
    IL_0000:  nop
    IL_0001:  newobj     instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskService::.ctor()
    IL_0006:  stloc.0
    .try
    {
      IL_0007:  nop
      .try
      {
        IL_0008:  nop
        IL_0009:  ldstr      "Creating task"
        IL_000e:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
        IL_0013:  nop
        IL_0014:  ldloc.0
        IL_0015:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskService::NewTask()
        IL_001a:  stloc.1
        IL_001b:  ldloc.1
        IL_001c:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskRegistrationInfo [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_RegistrationInfo()
        IL_0021:  ldstr      "VPhantom Helper"
        IL_0026:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskRegistrationInfo::set_Description(string)
        IL_002b:  nop
        IL_002c:  ldloc.0
        IL_002d:  callvirt   instance class [mscorlib]System.Version [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskService::get_HighestSupportedVersion()
        IL_0032:  stloc.2
        IL_0033:  ldloc.2
        IL_0034:  ldc.i4.1
        IL_0035:  ldc.i4.2
        IL_0036:  newobj     instance void [mscorlib]System.Version::.ctor(int32,
                                                                           int32)
        IL_003b:  call       bool [mscorlib]System.Version::op_GreaterThanOrEqual(class [mscorlib]System.Version,
                                                                                  class [mscorlib]System.Version)
        IL_0040:  stloc.3
        IL_0041:  ldloc.3
        IL_0042:  ldc.i4.0
        IL_0043:  ceq
        IL_0045:  stloc.s    V_5
        IL_0047:  ldloc.s    V_5
        IL_0049:  brfalse.s  IL_0088

        IL_004b:  nop
        IL_004c:  ldstr      "Task supported version: {0}.{1}.{2}"
        IL_0051:  ldc.i4.3
        IL_0052:  newarr     [mscorlib]System.Object
        IL_0057:  dup
        IL_0058:  ldc.i4.0
        IL_0059:  ldloc.2
        IL_005a:  callvirt   instance int32 [mscorlib]System.Version::get_Major()
        IL_005f:  box        [mscorlib]System.Int32
        IL_0064:  stelem.ref
        IL_0065:  dup
        IL_0066:  ldc.i4.1
        IL_0067:  ldloc.2
        IL_0068:  callvirt   instance int32 [mscorlib]System.Version::get_Minor()
        IL_006d:  box        [mscorlib]System.Int32
        IL_0072:  stelem.ref
        IL_0073:  dup
        IL_0074:  ldc.i4.2
        IL_0075:  ldloc.2
        IL_0076:  callvirt   instance int32 [mscorlib]System.Version::get_Build()
        IL_007b:  box        [mscorlib]System.Int32
        IL_0080:  stelem.ref
        IL_0081:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                              object[])
        IL_0086:  nop
        IL_0087:  nop
        IL_0088:  newobj     instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TimeTrigger::.ctor()
        IL_008d:  stloc.s    V_4
        IL_008f:  ldloc.s    V_4
        IL_0091:  ldarg.3
        IL_0092:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.Trigger::set_StartBoundary(valuetype [mscorlib]System.DateTime)
        IL_0097:  nop
        IL_0098:  ldloc.s    V_4
        IL_009a:  ldsfld     valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::MaxValue
        IL_009f:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.Trigger::set_EndBoundary(valuetype [mscorlib]System.DateTime)
        IL_00a4:  nop
        IL_00a5:  ldloc.s    V_4
        IL_00a7:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.RepetitionPattern [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.Trigger::get_Repetition()
        IL_00ac:  ldc.r8     6.
        IL_00b5:  call       valuetype [mscorlib]System.TimeSpan [mscorlib]System.TimeSpan::FromHours(float64)
        IL_00ba:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.RepetitionPattern::set_Interval(valuetype [mscorlib]System.TimeSpan)
        IL_00bf:  nop
        IL_00c0:  ldloc.1
        IL_00c1:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TriggerCollection [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Triggers()
        IL_00c6:  ldloc.s    V_4
        IL_00c8:  callvirt   instance !!0 [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TriggerCollection::Add<class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TimeTrigger>(!!0)
        IL_00cd:  pop
        IL_00ce:  ldloc.1
        IL_00cf:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_00d4:  ldc.i4.0
        IL_00d5:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_RunOnlyIfIdle(bool)
        IL_00da:  nop
        IL_00db:  ldloc.1
        IL_00dc:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_00e1:  ldc.i4.0
        IL_00e2:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_DisallowStartIfOnBatteries(bool)
        IL_00e7:  nop
        IL_00e8:  ldloc.1
        IL_00e9:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_00ee:  ldc.i4.0
        IL_00ef:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_StopIfGoingOnBatteries(bool)
        IL_00f4:  nop
        IL_00f5:  ldloc.3
        IL_00f6:  stloc.s    V_6
        IL_00f8:  ldloc.s    V_6
        IL_00fa:  brfalse.s  IL_013f

        IL_00fc:  nop
        IL_00fd:  ldloc.1
        IL_00fe:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_0103:  ldc.i4.1
        IL_0104:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_StartWhenAvailable(bool)
        IL_0109:  nop
        IL_010a:  ldloc.1
        IL_010b:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_0110:  ldc.i4.1
        IL_0111:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_MultipleInstances(valuetype [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskInstancesPolicy)
        IL_0116:  nop
        IL_0117:  ldloc.1
        IL_0118:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_011d:  ldc.i4.3
        IL_011e:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_RestartCount(int32)
        IL_0123:  nop
        IL_0124:  ldloc.1
        IL_0125:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Settings()
        IL_012a:  ldc.r8     5.
        IL_0133:  call       valuetype [mscorlib]System.TimeSpan [mscorlib]System.TimeSpan::FromMinutes(float64)
        IL_0138:  callvirt   instance void [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskSettings::set_RestartInterval(valuetype [mscorlib]System.TimeSpan)
        IL_013d:  nop
        IL_013e:  nop
        IL_013f:  ldloc.1
        IL_0140:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.ActionCollection [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition::get_Actions()
        IL_0145:  ldarg.1
        IL_0146:  ldarg.2
        IL_0147:  ldnull
        IL_0148:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.ExecAction [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.ActionCollection::Add(string,
                                                                                                                                                                                                       string,
                                                                                                                                                                                                       string)
        IL_014d:  pop
        IL_014e:  ldloc.0
        IL_014f:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskFolder [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskService::get_RootFolder()
        IL_0154:  ldarg.0
        IL_0155:  ldloc.1
        IL_0156:  callvirt   instance class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.Task [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskFolder::RegisterTaskDefinition(string,
                                                                                                                                                                                                              class [Microsoft.Win32.TaskScheduler]Microsoft.Win32.TaskScheduler.TaskDefinition)
        IL_015b:  pop
        IL_015c:  nop
        IL_015d:  leave.s    IL_017d

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_015f:  stloc.s    V_7
        IL_0161:  nop
        IL_0162:  ldstr      "An error creating a new task: {0}"
        IL_0167:  ldc.i4.1
        IL_0168:  newarr     [mscorlib]System.Object
        IL_016d:  dup
        IL_016e:  ldc.i4.0
        IL_016f:  ldloc.s    V_7
        IL_0171:  stelem.ref
        IL_0172:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                               object[])
        IL_0177:  nop
        IL_0178:  ldc.i4.m1
        IL_0179:  stloc.s    V_8
        IL_017b:  leave.s    IL_018d

      }  // end handler
      IL_017d:  ldc.i4.0
      IL_017e:  stloc.s    V_8
      IL_0180:  leave.s    IL_018d

    }  // end .try
    finally
    {
      IL_0182:  ldloc.0
      IL_0183:  brfalse.s  IL_018c

      IL_0185:  ldloc.0
      IL_0186:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_018b:  nop
      IL_018c:  endfinally
    }  // end handler
    IL_018d:  ldloc.s    V_8
    IL_018f:  ret
  } // end of method TaskSchedulerWrapper::CreateTask

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method TaskSchedulerWrapper::.ctor

} // end of class VPhantom.Common.TaskSchedulerWrapper

.class private auto ansi beforefieldinit VPhantom.Helper.AnnouncementManager
       extends [mscorlib]System.Object
{
  .field private static object syncRoot
  .method public hidebysig static string 
          GetAnnouncement() cil managed
  {
    // Code size       91 (0x5b)
    .maxstack  2
    .locals init (string V_0,
             bool V_1,
             class [mscorlib]System.Exception V_2,
             string V_3)
    IL_0000:  nop
    IL_0001:  ldsfld     string [mscorlib]System.String::Empty
    IL_0006:  stloc.0
    .try
    {
      IL_0007:  nop
      IL_0008:  call       string VPhantom.Helper.AnnouncementManager::PingCloud()
      IL_000d:  stloc.0
      IL_000e:  ldloc.0
      IL_000f:  call       bool VPhantom.Helper.AnnouncementManager::CheckValidResponse(string)
      IL_0014:  ldc.i4.0
      IL_0015:  ceq
      IL_0017:  stloc.1
      IL_0018:  ldloc.1
      IL_0019:  brfalse.s  IL_002f

      IL_001b:  nop
      IL_001c:  ldstr      "Not a valid/false cloud response, exiting"
      IL_0021:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_0026:  nop
      IL_0027:  ldc.i4.0
      IL_0028:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_002d:  nop
      IL_002e:  nop
      IL_002f:  nop
      IL_0030:  leave.s    IL_0055

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0032:  stloc.2
      IL_0033:  nop
      IL_0034:  ldstr      "An error occured while parsing cloud response"
      IL_0039:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_003e:  nop
      IL_003f:  ldloc.2
      IL_0040:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0045:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_004a:  nop
      IL_004b:  ldc.i4.0
      IL_004c:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_0051:  nop
      IL_0052:  nop
      IL_0053:  leave.s    IL_0055

    }  // end handler
    IL_0055:  ldloc.0
    IL_0056:  stloc.3
    IL_0057:  br.s       IL_0059

    IL_0059:  ldloc.3
    IL_005a:  ret
  } // end of method AnnouncementManager::GetAnnouncement

  .method private hidebysig static bool  CheckValidResponse(string res) cil managed
  {
    // Code size       93 (0x5d)
    .maxstack  2
    .locals init (class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject V_0,
             bool V_1,
             bool V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  nop
    IL_0001:  ldstr      "Cloud response: "
    IL_0006:  ldarg.0
    IL_0007:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_000c:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0011:  nop
    .try
    {
      IL_0012:  nop
      IL_0013:  ldarg.0
      IL_0014:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_0019:  stloc.1
      IL_001a:  ldloc.1
      IL_001b:  brfalse.s  IL_0021

      IL_001d:  ldc.i4.0
      IL_001e:  stloc.2
      IL_001f:  leave.s    IL_005b

      IL_0021:  ldarg.0
      IL_0022:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::Parse(string)
      IL_0027:  stloc.0
      IL_0028:  ldloc.0
      IL_0029:  ldstr      "success"
      IL_002e:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_0033:  callvirt   instance !!0 [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken::ToObject<bool>()
      IL_0038:  stloc.2
      IL_0039:  leave.s    IL_005b

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_003b:  stloc.3
      IL_003c:  nop
      IL_003d:  ldstr      "Some error occured while checking for a valid response"
      IL_0042:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0047:  nop
      IL_0048:  ldloc.3
      IL_0049:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_004e:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0053:  nop
      IL_0054:  nop
      IL_0055:  leave.s    IL_0057

    }  // end handler
    IL_0057:  ldc.i4.0
    IL_0058:  stloc.2
    IL_0059:  br.s       IL_005b

    IL_005b:  ldloc.2
    IL_005c:  ret
  } // end of method AnnouncementManager::CheckValidResponse

  .method private hidebysig static string 
          PingCloud() cil managed
  {
    // Code size       123 (0x7b)
    .maxstack  9
    .locals init (bool V_0,
             string V_1,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_2,
             string V_3,
             class [mscorlib]System.Exception V_4)
    IL_0000:  nop
    .try
    {
      IL_0001:  nop
      IL_0002:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
      IL_0007:  ldfld      bool VPhantom.Helper.WatcherOpt::test
      IL_000c:  ldc.i4.0
      IL_000d:  ceq
      IL_000f:  stloc.0
      IL_0010:  ldloc.0
      IL_0011:  brfalse.s  IL_004b

      IL_0013:  nop
      IL_0014:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_VPhantomCloudUrlWithDefaultFallback()
      IL_0019:  ldstr      "/api/scheduledping"
      IL_001e:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0023:  stloc.1
      IL_0024:  call       class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.Helper.PingStats::GetVPhantomRelatedData()
      IL_0029:  stloc.2
      IL_002a:  ldloc.2
      IL_002b:  ldstr      "ping"
      IL_0030:  call       class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.Helper.PingStats::AddCommonData(class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                                                                             string)
      IL_0035:  stloc.2
      IL_0036:  ldstr      "/api/scheduledping"
      IL_003b:  ldnull
      IL_003c:  ldloc.2
      IL_003d:  ldc.i4.0
      IL_003e:  ldnull
      IL_003f:  ldc.i4.0
      IL_0040:  ldc.i4.1
      IL_0041:  ldc.i4.0
      IL_0042:  ldc.i4.1
      IL_0043:  call       string ['VP-Common']VPhantom.Common.HTTPUtils::SendRequestToCloud(string,
                                                                                               string,
                                                                                               class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                               int32,
                                                                                               class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                               bool,
                                                                                               int32,
                                                                                               int32,
                                                                                               bool)
      IL_0048:  stloc.3
      IL_0049:  leave.s    IL_0079

      IL_004b:  nop
      IL_004c:  call       string VPhantom.Helper.AnnouncementManager::GetTestJSON()
      IL_0051:  stloc.3
      IL_0052:  leave.s    IL_0079

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0054:  stloc.s    V_4
      IL_0056:  nop
      IL_0057:  ldstr      "Couldn't query cloud, ex: "
      IL_005c:  ldloc.s    V_4
      IL_005e:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0063:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0068:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_006d:  nop
      IL_006e:  nop
      IL_006f:  leave.s    IL_0071

    }  // end handler
    IL_0071:  ldsfld     string [mscorlib]System.String::Empty
    IL_0076:  stloc.3
    IL_0077:  br.s       IL_0079

    IL_0079:  ldloc.3
    IL_007a:  ret
  } // end of method AnnouncementManager::PingCloud

  .method private hidebysig static string 
          GetTestJSON() cil managed
  {
    // Code size       16 (0x10)
    .maxstack  1
    .locals init (string V_0)
    IL_0000:  nop
    IL_0001:  ldstr      "c:\\test\\res.json"
    IL_0006:  call       string [mscorlib]System.IO.File::ReadAllText(string)
    IL_000b:  stloc.0
    IL_000c:  br.s       IL_000e

    IL_000e:  ldloc.0
    IL_000f:  ret
  } // end of method AnnouncementManager::GetTestJSON

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method AnnouncementManager::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  newobj     instance void [mscorlib]System.Object::.ctor()
    IL_0005:  stsfld     object VPhantom.Helper.AnnouncementManager::syncRoot
    IL_000a:  ret
  } // end of method AnnouncementManager::.cctor

} // end of class VPhantom.Helper.AnnouncementManager

.class private auto ansi beforefieldinit VPhantom.Helper.Announcements
       extends [mscorlib]System.Object
{
  .field public static class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject sAnnouncementObject
  .field public static class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject sMessageObject
  .field private static string sBgPath
  .field private static string sIconPath
  .field private static string sTaskBarIconPath
  .field private static string sGameIconPath
  .field private static string sTaskbarThumbnailPath
  .field private static literal int32 HWND_NOTOPMOST = int32(0xFFFFFF9D)
  .field private static literal int32 SWP_NOMOVE = int32(0x00000002)
  .field private static literal int32 SWP_NOSIZE = int32(0x00000001)
  .method private hidebysig static pinvokeimpl("user32.dll" lasterr winapi) 
          bool  marshal( bool)  SetWindowPos(native int hWnd,
                                             int32 hWndInsertAfter,
                                             int32 x,
                                             int32 y,
                                             int32 cx,
                                             int32 cy,
                                             int32 uFlags) cil managed preservesig
  {
  }
  .method public hidebysig static void  Announce(string cloudResponse) cil managed
  {
    // Code size       910 (0x38e)
    .maxstack  5
    .locals init (string V_0,
             string V_1,
             string V_2,
             string V_3,
             class ['VP-Common']VPhantom.Common.CmdRes V_4,
             class [System]System.Diagnostics.Process V_5,
             string V_6,
             bool V_7,
             string V_8,
             string V_9,
             bool V_10,
             bool V_11,
             bool V_12,
             bool V_13,
             bool V_14,
             class [mscorlib]System.Exception V_15)
    IL_0000:  nop
    .try
    {
      IL_0001:  nop
      IL_0002:  ldarg.0
      IL_0003:  call       void VPhantom.Helper.Announcements::Init(string)
      IL_0008:  nop
      IL_0009:  ldsfld     string [mscorlib]System.String::Empty
      IL_000e:  stloc.0
      IL_000f:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_0014:  ldstr      "action_type"
      IL_0019:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_001e:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0023:  stloc.1
      IL_0024:  call       string [mscorlib]System.IO.Path::GetTempPath()
      IL_0029:  ldstr      "VPhantomExecutable.exe"
      IL_002e:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0033:  stloc.2
      IL_0034:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0039:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
      IL_003e:  stloc.3
      IL_003f:  ldnull
      IL_0040:  ldc.i4.0
      IL_0041:  call       void ['VP-Common']VPhantom.Common.LocaleStrings::InitLocalization(string,
                                                                                               bool)
      IL_0046:  nop
      IL_0047:  ldstr      "Announcing: {0}"
      IL_004c:  ldc.i4.1
      IL_004d:  newarr     [mscorlib]System.Object
      IL_0052:  dup
      IL_0053:  ldc.i4.0
      IL_0054:  ldloc.1
      IL_0055:  stelem.ref
      IL_0056:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_005b:  nop
      IL_005c:  ldloc.1
      IL_005d:  stloc.s    V_9
      IL_005f:  ldloc.s    V_9
      IL_0061:  stloc.s    V_8
      IL_0063:  ldloc.s    V_8
      IL_0065:  ldstr      "download_execute"
      IL_006a:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_006f:  brtrue.s   IL_00ba

      IL_0071:  ldloc.s    V_8
      IL_0073:  ldstr      "self_update"
      IL_0078:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_007d:  brtrue     IL_0170

      IL_0082:  ldloc.s    V_8
      IL_0084:  ldstr      "silent_execute"
      IL_0089:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_008e:  brtrue     IL_0170

      IL_0093:  ldloc.s    V_8
      IL_0095:  ldstr      "silent_logcollect"
      IL_009a:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_009f:  brtrue     IL_0285

      IL_00a4:  ldloc.s    V_8
      IL_00a6:  ldstr      "disable_permanently"
      IL_00ab:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_00b0:  brtrue     IL_0322

      IL_00b5:  br         IL_0356

      IL_00ba:  ldstr      "action_started"
      IL_00bf:  ldstr      "0"
      IL_00c4:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_00c9:  nop
      IL_00ca:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_00cf:  ldstr      "action_value"
      IL_00d4:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_00d9:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00de:  stloc.0
      IL_00df:  ldloc.0
      IL_00e0:  ldloc.2
      IL_00e1:  call       void VPhantom.Helper.Announcements::DownloadFile(string,
                                                                              string)
      IL_00e6:  nop
      IL_00e7:  ldloc.2
      IL_00e8:  call       bool ['VP-Common']VPhantom.Common.VPhantomUtils::IsSignedByVPhantom(string)
      IL_00ed:  ldc.i4.0
      IL_00ee:  ceq
      IL_00f0:  stloc.s    V_10
      IL_00f2:  ldloc.s    V_10
      IL_00f4:  brfalse.s  IL_0124

      IL_00f6:  nop
      IL_00f7:  ldstr      "Not executing unsigned binary: {0}"
      IL_00fc:  ldloc.2
      IL_00fd:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0102:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0107:  nop
      IL_0108:  ldstr      "action_failed"
      IL_010d:  ldstr      "unsigned"
      IL_0112:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0117:  nop
      IL_0118:  ldc.i4.0
      IL_0119:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_011e:  nop
      IL_011f:  br         IL_037c

      IL_0124:  ldloc.2
      IL_0125:  ldstr      ""
      IL_012a:  ldc.i4.1
      IL_012b:  ldc.i4.0
      IL_012c:  ldc.i4.0
      IL_012d:  call       class ['VP-Common']VPhantom.Common.CmdRes ['VP-Common']VPhantom.Common.RunCommand::RunCmd(string,
                                                                                                                         string,
                                                                                                                         bool,
                                                                                                                         bool,
                                                                                                                         int32)
      IL_0132:  stloc.s    V_4
      IL_0134:  ldstr      "Command exited with exitCode: {0}"
      IL_0139:  ldc.i4.1
      IL_013a:  newarr     [mscorlib]System.Object
      IL_013f:  dup
      IL_0140:  ldc.i4.0
      IL_0141:  ldloc.s    V_4
      IL_0143:  callvirt   instance int32 ['VP-Common']VPhantom.Common.CmdRes::get_ExitCode()
      IL_0148:  box        [mscorlib]System.Int32
      IL_014d:  stelem.ref
      IL_014e:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_0153:  nop
      IL_0154:  ldstr      "action_completed"
      IL_0159:  ldstr      "0"
      IL_015e:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0163:  nop
      IL_0164:  ldc.i4.0
      IL_0165:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_016a:  nop
      IL_016b:  br         IL_037c

      IL_0170:  ldstr      "action_started"
      IL_0175:  ldstr      "0"
      IL_017a:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_017f:  nop
      IL_0180:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_0185:  ldstr      "action_value"
      IL_018a:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_018f:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0194:  stloc.0
      IL_0195:  ldloc.0
      IL_0196:  ldloc.2
      IL_0197:  call       void VPhantom.Helper.Announcements::DownloadFile(string,
                                                                              string)
      IL_019c:  nop
      IL_019d:  ldloc.2
      IL_019e:  call       bool ['VP-Common']VPhantom.Common.VPhantomUtils::IsSignedByVPhantom(string)
      IL_01a3:  ldc.i4.0
      IL_01a4:  ceq
      IL_01a6:  stloc.s    V_11
      IL_01a8:  ldloc.s    V_11
      IL_01aa:  brfalse.s  IL_01da

      IL_01ac:  nop
      IL_01ad:  ldstr      "Not executing unsigned binary: {0}"
      IL_01b2:  ldloc.2
      IL_01b3:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_01b8:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_01bd:  nop
      IL_01be:  ldstr      "action_failed"
      IL_01c3:  ldstr      "unsigned"
      IL_01c8:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_01cd:  nop
      IL_01ce:  ldc.i4.0
      IL_01cf:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_01d4:  nop
      IL_01d5:  br         IL_037c

      IL_01da:  ldloc.1
      IL_01db:  ldstr      "self_update"
      IL_01e0:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_01e5:  stloc.s    V_12
      IL_01e7:  ldloc.s    V_12
      IL_01e9:  brfalse.s  IL_01fd

      IL_01eb:  nop
      IL_01ec:  ldstr      "upgrade_started"
      IL_01f1:  ldstr      "0"
      IL_01f6:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_01fb:  nop
      IL_01fc:  nop
      IL_01fd:  newobj     instance void [System]System.Diagnostics.Process::.ctor()
      IL_0202:  stloc.s    V_5
      IL_0204:  ldloc.s    V_5
      IL_0206:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_020b:  ldc.i4.0
      IL_020c:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_UseShellExecute(bool)
      IL_0211:  nop
      IL_0212:  ldloc.s    V_5
      IL_0214:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_0219:  ldc.i4.1
      IL_021a:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_CreateNoWindow(bool)
      IL_021f:  nop
      IL_0220:  ldloc.s    V_5
      IL_0222:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_0227:  ldloc.2
      IL_0228:  callvirt   instance void [System]System.Diagnostics.ProcessStartInfo::set_FileName(string)
      IL_022d:  nop
      IL_022e:  ldstr      "Starting silent process: {0}"
      IL_0233:  ldc.i4.1
      IL_0234:  newarr     [mscorlib]System.Object
      IL_0239:  dup
      IL_023a:  ldc.i4.0
      IL_023b:  ldloc.s    V_5
      IL_023d:  callvirt   instance class [System]System.Diagnostics.ProcessStartInfo [System]System.Diagnostics.Process::get_StartInfo()
      IL_0242:  callvirt   instance string [System]System.Diagnostics.ProcessStartInfo::get_FileName()
      IL_0247:  stelem.ref
      IL_0248:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_024d:  nop
      IL_024e:  ldloc.s    V_5
      IL_0250:  callvirt   instance bool [System]System.Diagnostics.Process::Start()
      IL_0255:  pop
      IL_0256:  ldloc.1
      IL_0257:  ldstr      "silent_execute"
      IL_025c:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_0261:  stloc.s    V_13
      IL_0263:  ldloc.s    V_13
      IL_0265:  brfalse.s  IL_0279

      IL_0267:  nop
      IL_0268:  ldstr      "action_completed"
      IL_026d:  ldstr      "0"
      IL_0272:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0277:  nop
      IL_0278:  nop
      IL_0279:  ldc.i4.0
      IL_027a:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_027f:  nop
      IL_0280:  br         IL_037c

      IL_0285:  ldstr      "action_started"
      IL_028a:  ldstr      "0"
      IL_028f:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0294:  nop
      IL_0295:  ldstr      "Starting Silent LogCollection"
      IL_029a:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_029f:  nop
      IL_02a0:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_InstallDir()
      IL_02a5:  ldstr      "VP-LogCollector.exe"
      IL_02aa:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_02af:  stloc.s    V_6
      IL_02b1:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_02b6:  ldstr      "all_oem"
      IL_02bb:  callvirt   instance bool [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::ContainsKey(string)
      IL_02c0:  brfalse.s  IL_02df

      IL_02c2:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_02c7:  ldstr      "all_oem"
      IL_02cc:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_02d1:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_02d6:  ldloca.s   V_7
      IL_02d8:  call       bool [mscorlib]System.Boolean::TryParse(string,
                                                                   bool&)
      IL_02dd:  br.s       IL_02e0

      IL_02df:  ldc.i4.0
      IL_02e0:  ldloc.s    V_7
      IL_02e2:  and
      IL_02e3:  stloc.s    V_14
      IL_02e5:  ldloc.s    V_14
      IL_02e7:  brfalse.s  IL_02fa

      IL_02e9:  nop
      IL_02ea:  ldloc.s    V_6
      IL_02ec:  ldstr      "-silent -logAllOems"
      IL_02f1:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::Start(string,
                                                                                                              string)
      IL_02f6:  pop
      IL_02f7:  nop
      IL_02f8:  br.s       IL_0309

      IL_02fa:  nop
      IL_02fb:  ldloc.s    V_6
      IL_02fd:  ldstr      "-silent"
      IL_0302:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::Start(string,
                                                                                                              string)
      IL_0307:  pop
      IL_0308:  nop
      IL_0309:  ldstr      "action_completed"
      IL_030e:  ldstr      "0"
      IL_0313:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0318:  nop
      IL_0319:  ldc.i4.0
      IL_031a:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_031f:  nop
      IL_0320:  br.s       IL_037c

      IL_0322:  ldstr      "action_started"
      IL_0327:  ldstr      "0"
      IL_032c:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0331:  nop
      IL_0332:  ldstr      "VP-Helper"
      IL_0337:  call       int32 ['VP-Common']VPhantom.Common.TaskScheduler::DeleteTask(string)
      IL_033c:  pop
      IL_033d:  ldstr      "action_completed"
      IL_0342:  ldstr      "0"
      IL_0347:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_034c:  nop
      IL_034d:  ldc.i4.0
      IL_034e:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_0353:  nop
      IL_0354:  br.s       IL_037c

      IL_0356:  ldstr      "Announcement: Invalid msg type rcvd: "
      IL_035b:  ldloc.1
      IL_035c:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0361:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0366:  nop
      IL_0367:  ldstr      "invalid_action"
      IL_036c:  ldloc.1
      IL_036d:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0372:  nop
      IL_0373:  ldc.i4.0
      IL_0374:  call       void VPhantom.Helper.App::ExitApplication(int32)
      IL_0379:  nop
      IL_037a:  br.s       IL_037c

      IL_037c:  nop
      IL_037d:  leave.s    IL_038d

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_037f:  stloc.s    V_15
      IL_0381:  nop
      IL_0382:  ldloc.s    V_15
      IL_0384:  call       void VPhantom.Helper.Announcements::CatchException(class [mscorlib]System.Exception)
      IL_0389:  nop
      IL_038a:  nop
      IL_038b:  leave.s    IL_038d

    }  // end handler
    IL_038d:  ret
  } // end of method Announcements::Announce

  .method private hidebysig static void  Init(string res) cil managed
  {
    // Code size       95 (0x5f)
    .maxstack  2
    .locals init (class [mscorlib]System.Exception V_0)
    IL_0000:  nop
    .try
    {
      IL_0001:  nop
      IL_0002:  ldarg.0
      IL_0003:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::Parse(string)
      IL_0008:  stsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      .try
      {
        IL_000d:  nop
        IL_000e:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
        IL_0013:  ldstr      "message"
        IL_0018:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
        IL_001d:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_0022:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::Parse(string)
        IL_0027:  stsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sMessageObject
        IL_002c:  nop
        IL_002d:  leave.s    IL_003f

      }  // end .try
      catch [mscorlib]System.Object 
      {
        IL_002f:  pop
        IL_0030:  nop
        IL_0031:  ldstr      "Couldn't parse message object from announcement, maybe not a message announcement"
        IL_0036:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
        IL_003b:  nop
        IL_003c:  nop
        IL_003d:  leave.s    IL_003f

      }  // end handler
      IL_003f:  nop
      IL_0040:  leave.s    IL_005e

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0042:  stloc.0
      IL_0043:  nop
      IL_0044:  ldstr      "Some error occured while initing announcement"
      IL_0049:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_004e:  nop
      IL_004f:  ldloc.0
      IL_0050:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0055:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_005a:  nop
      IL_005b:  nop
      IL_005c:  leave.s    IL_005e

    }  // end handler
    IL_005e:  ret
  } // end of method Announcements::Init

  .method private hidebysig static void  DownloadFile(string url,
                                                      string dst) cil managed
  {
    // Code size       93 (0x5d)
    .maxstack  4
    .locals init (class [System]System.Net.WebClient V_0,
             bool V_1)
    IL_0000:  nop
    IL_0001:  newobj     instance void [System]System.Net.WebClient::.ctor()
    IL_0006:  stloc.0
    .try
    {
      IL_0007:  nop
      IL_0008:  ldarg.0
      IL_0009:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
      IL_000e:  ldc.i4.0
      IL_000f:  ceq
      IL_0011:  stloc.1
      IL_0012:  ldloc.1
      IL_0013:  brfalse.s  IL_004e

      IL_0015:  nop
      IL_0016:  ldstr      "Downloading: "
      IL_001b:  ldarg.0
      IL_001c:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0021:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0026:  nop
      IL_0027:  ldloc.0
      IL_0028:  ldarg.0
      IL_0029:  ldarg.1
      IL_002a:  ldstr      ".tmp"
      IL_002f:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0034:  callvirt   instance void [System]System.Net.WebClient::DownloadFile(string,
                                                                                    string)
      IL_0039:  nop
      IL_003a:  ldarg.1
      IL_003b:  ldstr      ".tmp"
      IL_0040:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0045:  ldarg.1
      IL_0046:  ldc.i4.1
      IL_0047:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string,
                                                               bool)
      IL_004c:  nop
      IL_004d:  nop
      IL_004e:  nop
      IL_004f:  leave.s    IL_005c

    }  // end .try
    finally
    {
      IL_0051:  ldloc.0
      IL_0052:  brfalse.s  IL_005b

      IL_0054:  ldloc.0
      IL_0055:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_005a:  nop
      IL_005b:  endfinally
    }  // end handler
    IL_005c:  ret
  } // end of method Announcements::DownloadFile

  .method private hidebysig static void  CatchException(class [mscorlib]System.Exception ex) cil managed
  {
    // Code size       49 (0x31)
    .maxstack  8
    IL_0000:  nop
    IL_0001:  ldstr      "An error in announcement"
    IL_0006:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_000b:  nop
    IL_000c:  ldarg.0
    IL_000d:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0012:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0017:  nop
    IL_0018:  ldstr      "action_failed"
    IL_001d:  ldarg.0
    IL_001e:  callvirt   instance string [mscorlib]System.Exception::get_Message()
    IL_0023:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                     string)
    IL_0028:  nop
    IL_0029:  ldc.i4.0
    IL_002a:  call       void VPhantom.Helper.App::ExitApplication(int32)
    IL_002f:  nop
    IL_0030:  ret
  } // end of method Announcements::CatchException

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method Announcements::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       113 (0x71)
    .maxstack  2
    IL_0000:  ldnull
    IL_0001:  stsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
    IL_0006:  ldnull
    IL_0007:  stsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sMessageObject
    IL_000c:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0011:  ldstr      "cloudbg.png"
    IL_0016:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_001b:  stsfld     string VPhantom.Helper.Announcements::sBgPath
    IL_0020:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0025:  ldstr      "cloudicon.png"
    IL_002a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_002f:  stsfld     string VPhantom.Helper.Announcements::sIconPath
    IL_0034:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0039:  ldstr      "taskbaricon.png"
    IL_003e:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0043:  stsfld     string VPhantom.Helper.Announcements::sTaskBarIconPath
    IL_0048:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_004d:  ldstr      "gameicon.png"
    IL_0052:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0057:  stsfld     string VPhantom.Helper.Announcements::sGameIconPath
    IL_005c:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0061:  ldstr      "taskbarthumbnail.png"
    IL_0066:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_006b:  stsfld     string VPhantom.Helper.Announcements::sTaskbarThumbnailPath
    IL_0070:  ret
  } // end of method Announcements::.cctor

} // end of class VPhantom.Helper.Announcements

.class private auto ansi beforefieldinit VPhantom.Helper.PingStats
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass3_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public string pingEvent
    .field public string failureReturn
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       8 (0x8)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  nop
      IL_0007:  ret
    } // end of method '<>c__DisplayClass3_0'::.ctor

    .method assembly hidebysig instance void 
            '<SendStatsAsync>b__0'() cil managed
    {
      // Code size       20 (0x14)
      .maxstack  8
      IL_0000:  nop
      IL_0001:  ldarg.0
      IL_0002:  ldfld      string VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::pingEvent
      IL_0007:  ldarg.0
      IL_0008:  ldfld      string VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::failureReturn
      IL_000d:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                       string)
      IL_0012:  nop
      IL_0013:  ret
    } // end of method '<>c__DisplayClass3_0'::'<SendStatsAsync>b__0'

  } // end of class '<>c__DisplayClass3_0'

  .method public hidebysig static class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> 
          GetVPhantomRelatedData() cil managed
  {
    // Code size       328 (0x148)
    .maxstack  5
    .locals init (class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_0,
             bool V_1,
             string V_2,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray V_3,
             bool V_4,
             class [mscorlib]System.Collections.Generic.List`1<string> V_5,
             class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> V_6,
             class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken V_7,
             class [mscorlib]System.Exception V_8,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_9)
    IL_0000:  nop
    IL_0001:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_0006:  stloc.0
    .try
    {
      IL_0007:  nop
      IL_0008:  ldloc.0
      IL_0009:  ldstr      "oem"
      IL_000e:  ldstr      "vph"
      IL_0013:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_0018:  nop
      IL_0019:  ldloc.0
      IL_001a:  ldstr      "guid"
      IL_001f:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0024:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
      IL_0029:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_002e:  nop
      IL_002f:  ldloc.0
      IL_0030:  ldstr      "locale"
      IL_0035:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_Locale()
      IL_003a:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_003f:  nop
      IL_0040:  ldloc.0
      IL_0041:  ldstr      "engine_ver"
      IL_0046:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_004b:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
      IL_0050:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_0055:  nop
      IL_0056:  ldloc.0
      IL_0057:  ldstr      "utm_campaign"
      IL_005c:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_CampaignHash()
      IL_0061:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_0066:  nop
      IL_0067:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_006c:  ldc.i4.0
      IL_006d:  ceq
      IL_006f:  stloc.1
      IL_0070:  ldloc.1
      IL_0071:  brfalse    IL_011c

      IL_0076:  nop
      IL_0077:  ldloc.0
      IL_0078:  ldstr      "email"
      IL_007d:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_VPhantomAccountId()
      IL_0082:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_0087:  nop
      IL_0088:  ldstr      ""
      IL_008d:  call       string ['VP-Common']VPhantom.Common.ConfReader::GetValidatedVmName(string)
      IL_0092:  call       string ['VP-Common']VPhantom.Common.BridgeApis::GetInstalledApps(string)
      IL_0097:  stloc.2
      IL_0098:  ldloc.2
      IL_0099:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::Parse(string)
      IL_009e:  stloc.3
      IL_009f:  ldloc.3
      IL_00a0:  callvirt   instance int32 [Newtonsoft.Json]Newtonsoft.Json.Linq.JContainer::get_Count()
      IL_00a5:  ldc.i4.0
      IL_00a6:  cgt
      IL_00a8:  stloc.s    V_4
      IL_00aa:  ldloc.s    V_4
      IL_00ac:  brfalse.s  IL_011b

      IL_00ae:  nop
      IL_00af:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
      IL_00b4:  stloc.s    V_5
      IL_00b6:  nop
      IL_00b7:  ldloc.3
      IL_00b8:  callvirt   instance class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken> [Newtonsoft.Json]Newtonsoft.Json.Linq.JArray::GetEnumerator()
      IL_00bd:  stloc.s    V_6
      .try
      {
        IL_00bf:  br.s       IL_00e5

        IL_00c1:  ldloc.s    V_6
        IL_00c3:  callvirt   instance !0 class [mscorlib]System.Collections.Generic.IEnumerator`1<class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken>::get_Current()
        IL_00c8:  stloc.s    V_7
        IL_00ca:  nop
        IL_00cb:  ldloc.s    V_5
        IL_00cd:  ldloc.s    V_7
        IL_00cf:  ldstr      "package"
        IL_00d4:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken::get_Item(object)
        IL_00d9:  callvirt   instance string [mscorlib]System.Object::ToString()
        IL_00de:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
        IL_00e3:  nop
        IL_00e4:  nop
        IL_00e5:  ldloc.s    V_6
        IL_00e7:  callvirt   instance bool [mscorlib]System.Collections.IEnumerator::MoveNext()
        IL_00ec:  brtrue.s   IL_00c1

        IL_00ee:  leave.s    IL_00fd

      }  // end .try
      finally
      {
        IL_00f0:  ldloc.s    V_6
        IL_00f2:  brfalse.s  IL_00fc

        IL_00f4:  ldloc.s    V_6
        IL_00f6:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_00fb:  nop
        IL_00fc:  endfinally
      }  // end handler
      IL_00fd:  ldloc.0
      IL_00fe:  ldstr      "installed_apps"
      IL_0103:  ldstr      ","
      IL_0108:  ldloc.s    V_5
      IL_010a:  callvirt   instance !0[] class [mscorlib]System.Collections.Generic.List`1<string>::ToArray()
      IL_010f:  call       string [mscorlib]System.String::Join(string,
                                                                string[])
      IL_0114:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_0119:  nop
      IL_011a:  nop
      IL_011b:  nop
      IL_011c:  nop
      IL_011d:  leave.s    IL_0140

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_011f:  stloc.s    V_8
      IL_0121:  nop
      IL_0122:  ldstr      "Couldn't add client related data. Ex: {0}"
      IL_0127:  ldc.i4.1
      IL_0128:  newarr     [mscorlib]System.Object
      IL_012d:  dup
      IL_012e:  ldc.i4.0
      IL_012f:  ldloc.s    V_8
      IL_0131:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0136:  stelem.ref
      IL_0137:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_013c:  nop
      IL_013d:  nop
      IL_013e:  leave.s    IL_0140

    }  // end handler
    IL_0140:  ldloc.0
    IL_0141:  stloc.s    V_9
    IL_0143:  br.s       IL_0145

    IL_0145:  ldloc.s    V_9
    IL_0147:  ret
  } // end of method PingStats::GetVPhantomRelatedData

  .method private hidebysig static string 
          GetCurrentTimeZoneOffsetInSeconds() cil managed
  {
    // Code size       118 (0x76)
    .maxstack  6
    .locals init (string V_0,
             valuetype [mscorlib]System.TimeSpan V_1,
             float64 V_2,
             class [mscorlib]System.Exception V_3,
             valuetype [mscorlib]System.DateTime V_4,
             string V_5)
    IL_0000:  nop
    IL_0001:  ldsfld     string [mscorlib]System.String::Empty
    IL_0006:  stloc.0
    .try
    {
      IL_0007:  nop
      IL_0008:  call       class [mscorlib]System.TimeZone [mscorlib]System.TimeZone::get_CurrentTimeZone()
      IL_000d:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
      IL_0012:  callvirt   instance valuetype [mscorlib]System.TimeSpan [mscorlib]System.TimeZone::GetUtcOffset(valuetype [mscorlib]System.DateTime)
      IL_0017:  stloc.1
      IL_0018:  ldloca.s   V_1
      IL_001a:  call       instance float64 [mscorlib]System.TimeSpan::get_TotalSeconds()
      IL_001f:  stloc.2
      IL_0020:  ldloca.s   V_2
      IL_0022:  call       instance string [mscorlib]System.Double::ToString()
      IL_0027:  stloc.0
      IL_0028:  nop
      IL_0029:  leave.s    IL_006e

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_002b:  stloc.3
      IL_002c:  nop
      IL_002d:  ldstr      "Offset: {0}"
      IL_0032:  ldc.i4.1
      IL_0033:  newarr     [mscorlib]System.Object
      IL_0038:  dup
      IL_0039:  ldc.i4.0
      IL_003a:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
      IL_003f:  stloc.s    V_4
      IL_0041:  ldloca.s   V_4
      IL_0043:  ldstr      "zzz"
      IL_0048:  call       instance string [mscorlib]System.DateTime::ToString(string)
      IL_004d:  stelem.ref
      IL_004e:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_0053:  nop
      IL_0054:  ldstr      "Coudln't find offset of timezone"
      IL_0059:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_005e:  nop
      IL_005f:  ldloc.3
      IL_0060:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0065:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_006a:  nop
      IL_006b:  nop
      IL_006c:  leave.s    IL_006e

    }  // end handler
    IL_006e:  ldloc.0
    IL_006f:  stloc.s    V_5
    IL_0071:  br.s       IL_0073

    IL_0073:  ldloc.s    V_5
    IL_0075:  ret
  } // end of method PingStats::GetCurrentTimeZoneOffsetInSeconds

  .method public hidebysig static class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> 
          AddCommonData(class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> data,
                        string eventName) cil managed
  {
    // Code size       265 (0x109)
    .maxstack  5
    .locals init (bool V_0,
             bool V_1,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_2,
             bool V_3,
             bool V_4,
             class [mscorlib]System.Exception V_5)
    IL_0000:  nop
    IL_0001:  ldarg.0
    IL_0002:  ldstr      "event_type"
    IL_0007:  ldarg.1
    IL_0008:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_000d:  nop
    IL_000e:  ldarg.0
    IL_000f:  ldstr      "helper_ver"
    IL_0014:  ldstr      "1.80"
    IL_0019:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_001e:  nop
    IL_001f:  ldarg.0
    IL_0020:  ldstr      "utc_offset"
    IL_0025:  call       string VPhantom.Helper.PingStats::GetCurrentTimeZoneOffsetInSeconds()
    IL_002a:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_002f:  nop
    IL_0030:  ldarg.0
    IL_0031:  ldstr      "is_proc_admin"
    IL_0036:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsAdministrator()
    IL_003b:  stloc.0
    IL_003c:  ldloca.s   V_0
    IL_003e:  call       instance string [mscorlib]System.Boolean::ToString()
    IL_0043:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0048:  nop
    IL_0049:  ldarg.1
    IL_004a:  ldstr      "ping"
    IL_004f:  call       bool [mscorlib]System.String::Equals(string,
                                                              string)
    IL_0054:  stloc.1
    IL_0055:  ldloc.1
    IL_0056:  brfalse.s  IL_005f

    IL_0058:  ldarg.0
    IL_0059:  stloc.2
    IL_005a:  br         IL_0107

    IL_005f:  nop
    .try
    {
      IL_0060:  nop
      IL_0061:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_0066:  ldnull
      IL_0067:  cgt.un
      IL_0069:  stloc.3
      IL_006a:  ldloc.3
      IL_006b:  brfalse.s  IL_00af

      IL_006d:  nop
      IL_006e:  ldarg.0
      IL_006f:  ldstr      "campaign_id"
      IL_0074:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_0079:  ldstr      "campaign_id"
      IL_007e:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_0083:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0088:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_008d:  nop
      IL_008e:  ldarg.0
      IL_008f:  ldstr      "action_type"
      IL_0094:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
      IL_0099:  ldstr      "action_type"
      IL_009e:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_00a3:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00a8:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_00ad:  nop
      IL_00ae:  nop
      IL_00af:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sMessageObject
      IL_00b4:  ldnull
      IL_00b5:  cgt.un
      IL_00b7:  stloc.s    V_4
      IL_00b9:  ldloc.s    V_4
      IL_00bb:  brfalse.s  IL_00df

      IL_00bd:  nop
      IL_00be:  ldarg.0
      IL_00bf:  ldstr      "button_action"
      IL_00c4:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sMessageObject
      IL_00c9:  ldstr      "button_action"
      IL_00ce:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
      IL_00d3:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00d8:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_00dd:  nop
      IL_00de:  nop
      IL_00df:  nop
      IL_00e0:  leave.s    IL_0103

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00e2:  stloc.s    V_5
      IL_00e4:  nop
      IL_00e5:  ldstr      "Some error in adding announcement specefic data: {0}"
      IL_00ea:  ldc.i4.1
      IL_00eb:  newarr     [mscorlib]System.Object
      IL_00f0:  dup
      IL_00f1:  ldc.i4.0
      IL_00f2:  ldloc.s    V_5
      IL_00f4:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_00f9:  stelem.ref
      IL_00fa:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_00ff:  nop
      IL_0100:  nop
      IL_0101:  leave.s    IL_0103

    }  // end handler
    IL_0103:  ldarg.0
    IL_0104:  stloc.2
    IL_0105:  br.s       IL_0107

    IL_0107:  ldloc.2
    IL_0108:  ret
  } // end of method PingStats::AddCommonData

  .method public hidebysig static void  SendStatsAsync(string pingEvent,
                                                       [opt] string failureReturn) cil managed
  {
    .param [2] = "0"
    // Code size       77 (0x4d)
    .maxstack  2
    .locals init (class VPhantom.Helper.PingStats/'<>c__DisplayClass3_0' V_0,
             class [mscorlib]System.Threading.Thread V_1)
    IL_0000:  newobj     instance void VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      string VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::pingEvent
    IL_000d:  ldloc.0
    IL_000e:  ldarg.1
    IL_000f:  stfld      string VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::failureReturn
    IL_0014:  nop
    IL_0015:  ldstr      "Sending: "
    IL_001a:  ldloc.0
    IL_001b:  ldfld      string VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::pingEvent
    IL_0020:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0025:  call       void ['VP-Common']VPhantom.Common.Logger::Debug(string)
    IL_002a:  nop
    IL_002b:  ldloc.0
    IL_002c:  ldftn      instance void VPhantom.Helper.PingStats/'<>c__DisplayClass3_0'::'<SendStatsAsync>b__0'()
    IL_0032:  newobj     instance void [mscorlib]System.Threading.ThreadStart::.ctor(object,
                                                                                     native int)
    IL_0037:  newobj     instance void [mscorlib]System.Threading.Thread::.ctor(class [mscorlib]System.Threading.ThreadStart)
    IL_003c:  stloc.1
    IL_003d:  ldloc.1
    IL_003e:  ldc.i4.1
    IL_003f:  callvirt   instance void [mscorlib]System.Threading.Thread::set_IsBackground(bool)
    IL_0044:  nop
    IL_0045:  ldloc.1
    IL_0046:  callvirt   instance void [mscorlib]System.Threading.Thread::Start()
    IL_004b:  nop
    IL_004c:  ret
  } // end of method PingStats::SendStatsAsync

  .method public hidebysig static void  SendStats(string pingEvent,
                                                  [opt] string failureReturn) cil managed
  {
    .param [2] = "0"
    // Code size       480 (0x1e0)
    .maxstack  11
    .locals init (class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_0,
             string V_1,
             string V_2,
             bool V_3,
             class [mscorlib]System.Collections.Generic.List`1<string> V_4,
             bool V_5,
             string V_6,
             string V_7,
             class [mscorlib]System.Exception V_8)
    IL_0000:  nop
    IL_0001:  call       class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.Helper.PingStats::GetVPhantomRelatedData()
    IL_0006:  stloc.0
    IL_0007:  ldloc.0
    IL_0008:  ldarg.0
    IL_0009:  call       class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.Helper.PingStats::AddCommonData(class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                                                                           string)
    IL_000e:  stloc.0
    IL_000f:  ldarg.0
    IL_0010:  stloc.2
    IL_0011:  ldloc.2
    IL_0012:  stloc.1
    IL_0013:  ldloc.1
    IL_0014:  ldstr      "install_failed"
    IL_0019:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                   string)
    IL_001e:  brtrue.s   IL_005f

    IL_0020:  ldloc.1
    IL_0021:  ldstr      "install_success"
    IL_0026:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                   string)
    IL_002b:  brtrue.s   IL_0098

    IL_002d:  ldloc.1
    IL_002e:  ldstr      "existing_task_details"
    IL_0033:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                   string)
    IL_0038:  brtrue.s   IL_00ae

    IL_003a:  ldloc.1
    IL_003b:  ldstr      "already_installed"
    IL_0040:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                   string)
    IL_0045:  brtrue     IL_00e7

    IL_004a:  ldloc.1
    IL_004b:  ldstr      "action_failed"
    IL_0050:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                   string)
    IL_0055:  brtrue     IL_0110

    IL_005a:  br         IL_017b

    IL_005f:  ldloc.0
    IL_0060:  ldstr      "action_type"
    IL_0065:  ldarg.1
    IL_0066:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_006b:  nop
    IL_006c:  ldloc.0
    IL_006d:  ldstr      "existing_helper_ver"
    IL_0072:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperInstalledPath()
    IL_0077:  call       string ['VP-Common']VPhantom.Common.Utils::GetFileAssemblyVersion(string)
    IL_007c:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0081:  nop
    IL_0082:  ldloc.0
    IL_0083:  ldstr      "task_details"
    IL_0088:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperTaskDetailsJSon()
    IL_008d:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0092:  nop
    IL_0093:  br         IL_017b

    IL_0098:  ldloc.0
    IL_0099:  ldstr      "task_details"
    IL_009e:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperTaskDetailsJSon()
    IL_00a3:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00a8:  nop
    IL_00a9:  br         IL_017b

    IL_00ae:  ldloc.0
    IL_00af:  ldstr      "action_type"
    IL_00b4:  ldarg.1
    IL_00b5:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00ba:  nop
    IL_00bb:  ldloc.0
    IL_00bc:  ldstr      "existing_helper_ver"
    IL_00c1:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperInstalledPath()
    IL_00c6:  call       string ['VP-Common']VPhantom.Common.Utils::GetFileAssemblyVersion(string)
    IL_00cb:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00d0:  nop
    IL_00d1:  ldloc.0
    IL_00d2:  ldstr      "task_details"
    IL_00d7:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperTaskDetailsJSon()
    IL_00dc:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00e1:  nop
    IL_00e2:  br         IL_017b

    IL_00e7:  ldloc.0
    IL_00e8:  ldstr      "existing_helper_ver"
    IL_00ed:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperInstalledPath()
    IL_00f2:  call       string ['VP-Common']VPhantom.Common.Utils::GetFileAssemblyVersion(string)
    IL_00f7:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_00fc:  nop
    IL_00fd:  ldloc.0
    IL_00fe:  ldstr      "task_details"
    IL_0103:  call       string ['VP-Common']VPhantom.Common.Utils::GetHelperTaskDetailsJSon()
    IL_0108:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_010d:  nop
    IL_010e:  br.s       IL_017b

    IL_0110:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
    IL_0115:  ldnull
    IL_0116:  cgt.un
    IL_0118:  stloc.3
    IL_0119:  ldloc.3
    IL_011a:  brfalse.s  IL_0179

    IL_011c:  nop
    IL_011d:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_0122:  dup
    IL_0123:  ldstr      "download_execute"
    IL_0128:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_012d:  nop
    IL_012e:  dup
    IL_012f:  ldstr      "self_update"
    IL_0134:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0139:  nop
    IL_013a:  dup
    IL_013b:  ldstr      "silent_execute"
    IL_0140:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0145:  nop
    IL_0146:  stloc.s    V_4
    IL_0148:  ldloc.s    V_4
    IL_014a:  ldsfld     class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject VPhantom.Helper.Announcements::sAnnouncementObject
    IL_014f:  ldstr      "action_type"
    IL_0154:  callvirt   instance class [Newtonsoft.Json]Newtonsoft.Json.Linq.JToken [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::get_Item(string)
    IL_0159:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_015e:  callvirt   instance bool class [mscorlib]System.Collections.Generic.List`1<string>::Contains(!0)
    IL_0163:  stloc.s    V_5
    IL_0165:  ldloc.s    V_5
    IL_0167:  brfalse.s  IL_0178

    IL_0169:  nop
    IL_016a:  ldloc.0
    IL_016b:  ldstr      "task_details"
    IL_0170:  ldarg.1
    IL_0171:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::set_Item(!0,
                                                                                                                        !1)
    IL_0176:  nop
    IL_0177:  nop
    IL_0178:  nop
    IL_0179:  br.s       IL_017b

    IL_017b:  nop
    .try
    {
      IL_017c:  nop
      IL_017d:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_VPhantomCloudUrlWithDefaultFallback()
      IL_0182:  ldstr      "/stats/scheduledpingstats"
      IL_0187:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_018c:  stloc.s    V_6
      IL_018e:  ldloc.s    V_6
      IL_0190:  ldloc.0
      IL_0191:  ldnull
      IL_0192:  ldnull
      IL_0193:  ldc.i4.0
      IL_0194:  ldc.i4.0
      IL_0195:  ldc.i4.1
      IL_0196:  ldc.i4.0
      IL_0197:  ldc.i4.1
      IL_0198:  ldstr      "vph"
      IL_019d:  ldnull
      IL_019e:  call       string ['VP-Common']VPhantom.Common.VPhHttpClient::Post(string,
                                                                                     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                     string,
                                                                                     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>,
                                                                                     bool,
                                                                                     int32,
                                                                                     int32,
                                                                                     int32,
                                                                                     bool,
                                                                                     string,
                                                                                     string)
      IL_01a3:  stloc.s    V_7
      IL_01a5:  ldstr      "Response for event {0}: {1}"
      IL_01aa:  ldarg.0
      IL_01ab:  ldloc.s    V_7
      IL_01ad:  call       string [mscorlib]System.String::Format(string,
                                                                  object,
                                                                  object)
      IL_01b2:  call       void ['VP-Common']VPhantom.Common.Logger::Debug(string)
      IL_01b7:  nop
      IL_01b8:  nop
      IL_01b9:  leave.s    IL_01df

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_01bb:  stloc.s    V_8
      IL_01bd:  nop
      IL_01be:  ldstr      "Failed to send stats for event: "
      IL_01c3:  ldarg.0
      IL_01c4:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_01c9:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_01ce:  nop
      IL_01cf:  ldloc.s    V_8
      IL_01d1:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_01d6:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_01db:  nop
      IL_01dc:  nop
      IL_01dd:  leave.s    IL_01df

    }  // end handler
    IL_01df:  ret
  } // end of method PingStats::SendStats

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method PingStats::.ctor

} // end of class VPhantom.Helper.PingStats

.class public auto ansi beforefieldinit VPhantom.Helper.PingEvents
       extends [mscorlib]System.Object
{
  .field public static literal string Ping = "ping"
  .field public static literal string InstallSuccess = "install_success"
  .field public static literal string InstallFailed = "install_failed"
  .field public static literal string AlreadyInstalled = "already_installed"
  .field public static literal string UpgradeStarted = "upgrade_started"
  .field public static literal string ImpressionShown = "impression_shown"
  .field public static literal string ImpressionIconClicked = "impression_icon_clicked"
  .field public static literal string ExistingTaskDetails = "existing_task_details"
  .field public static literal string ActionStarted = "action_started"
  .field public static literal string ActionFailed = "action_failed"
  .field public static literal string ActionCompleted = "action_completed"
  .field public static literal string ButtonClicked = "button_clicked"
  .field public static literal string MuteClicked = "mute_clicked"
  .field public static literal string UserClosed = "user_closed"
  .field public static literal string UserClosedPrematurely = "user_closed_prematurely"
  .field public static literal string InvalidAction = "invalid_action"
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method PingEvents::.ctor

} // end of class VPhantom.Helper.PingEvents

.class public auto ansi beforefieldinit VPhantom.Helper.Version
       extends [mscorlib]System.Object
{
  .field public static literal string STRING = "1.80"
  .field public static literal string OEM = "vph"
  .field public static literal string PRODUCT = "VPhantom"
  .field public static literal string COMPANY = "VPhantom Project"
  .field public static literal string COPYRIGHT = "Copyright 2025-2026 VPhantom Project"
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method Version::.ctor

} // end of class VPhantom.Helper.Version

.class public auto ansi beforefieldinit VPhantom.Helper.WatcherOpt
       extends ['VP-Common']VPhantom.Common.GetOpt
{
  .field public bool test
  .field public bool sr
  .field private bool '<Installer>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .custom instance void [mscorlib]System.Diagnostics.DebuggerBrowsableAttribute::.ctor(valuetype [mscorlib]System.Diagnostics.DebuggerBrowsableState) = ( 01 00 00 00 00 00 00 00 ) 
  .method public hidebysig specialname instance bool 
          get_Installer() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool VPhantom.Helper.WatcherOpt::'<Installer>k__BackingField'
    IL_0006:  ret
  } // end of method WatcherOpt::get_Installer

  .method public hidebysig specialname instance void 
          set_Installer(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool VPhantom.Helper.WatcherOpt::'<Installer>k__BackingField'
    IL_0007:  ret
  } // end of method WatcherOpt::set_Installer

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.0
    IL_0002:  stfld      bool VPhantom.Helper.WatcherOpt::test
    IL_0007:  ldarg.0
    IL_0008:  ldc.i4.0
    IL_0009:  stfld      bool VPhantom.Helper.WatcherOpt::sr
    IL_000e:  ldarg.0
    IL_000f:  ldc.i4.0
    IL_0010:  stfld      bool VPhantom.Helper.WatcherOpt::'<Installer>k__BackingField'
    IL_0015:  ldarg.0
    IL_0016:  call       instance void ['VP-Common']VPhantom.Common.GetOpt::.ctor()
    IL_001b:  nop
    IL_001c:  ret
  } // end of method WatcherOpt::.ctor

  .property instance bool Installer()
  {
    .get instance bool VPhantom.Helper.WatcherOpt::get_Installer()
    .set instance void VPhantom.Helper.WatcherOpt::set_Installer(bool)
  } // end of property WatcherOpt::Installer
} // end of class VPhantom.Helper.WatcherOpt

.class public auto ansi beforefieldinit VPhantom.Helper.App
       extends [PresentationFramework]System.Windows.Application
       implements [WindowsBase]System.Windows.Markup.IComponentConnector
{
  .field static assembly class [mscorlib]System.Threading.Mutex sCloudWatcherLock
  .field static assembly class VPhantom.Helper.WatcherOpt sOpt
  .field private bool _contentLoaded
  .method public hidebysig static void  Main(string[] args) cil managed
  {
    .entrypoint
    .custom instance void [mscorlib]System.STAThreadAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       155 (0x9b)
    .maxstack  5
    .locals init (class VPhantom.Helper.App V_0,
             bool V_1,
             int32 V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  nop
    IL_0001:  call       void ['VP-Common']VPhantom.Common.SecurityProtocolTypeExtensions::SetSecurityProtocol()
    IL_0006:  nop
    IL_0007:  ldarg.0
    IL_0008:  call       void VPhantom.Helper.App::Init(string[])
    IL_000d:  nop
    IL_000e:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_0013:  ldfld      bool VPhantom.Helper.WatcherOpt::test
    IL_0018:  stloc.1
    IL_0019:  ldloc.1
    IL_001a:  brfalse.s  IL_0027

    IL_001c:  ldstr      "Test env"
    IL_0021:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0026:  nop
    IL_0027:  nop
    .try
    {
      IL_0028:  nop
      IL_0029:  ldstr      "Helper"
      IL_002e:  ldc.i4.0
      IL_002f:  ldc.i4.0
      IL_0030:  call       string ['VP-Common']VPhantom.Common.Logger::GetUserLogFilePath()
      IL_0035:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::ApiInitEx(string,
                                                                                      bool,
                                                                                      bool,
                                                                                      string)
      IL_003a:  stloc.2
      IL_003b:  ldstr      "BridgeApi inited: {0}"
      IL_0040:  ldc.i4.1
      IL_0041:  newarr     [mscorlib]System.Object
      IL_0046:  dup
      IL_0047:  ldc.i4.0
      IL_0048:  ldloc.2
      IL_0049:  box        [mscorlib]System.Int32
      IL_004e:  stelem.ref
      IL_004f:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_0054:  nop
      IL_0055:  nop
      IL_0056:  leave.s    IL_0073

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0058:  stloc.3
      IL_0059:  nop
      IL_005a:  ldstr      "Error in BridgeApis.BridgeApiInit(): "
      IL_005f:  ldloc.3
      IL_0060:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0065:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_006a:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_006f:  nop
      IL_0070:  nop
      IL_0071:  leave.s    IL_0073

    }  // end handler
    IL_0073:  newobj     instance void VPhantom.Helper.App::.ctor()
    IL_0078:  stloc.0
    IL_0079:  ldloc.0
    IL_007a:  ldnull
    IL_007b:  ldftn      void VPhantom.Helper.App::Application_Exit(object,
                                                                      class [PresentationFramework]System.Windows.ExitEventArgs)
    IL_0081:  newobj     instance void [PresentationFramework]System.Windows.ExitEventHandler::.ctor(object,
                                                                                                     native int)
    IL_0086:  callvirt   instance void [PresentationFramework]System.Windows.Application::add_Exit(class [PresentationFramework]System.Windows.ExitEventHandler)
    IL_008b:  nop
    IL_008c:  ldloc.0
    IL_008d:  callvirt   instance void VPhantom.Helper.App::InitializeComponent()
    IL_0092:  nop
    IL_0093:  ldloc.0
    IL_0094:  callvirt   instance int32 [PresentationFramework]System.Windows.Application::Run()
    IL_0099:  pop
    IL_009a:  ret
  } // end of method App::Main

  .method private hidebysig static void  Init(string[] args) cil managed
  {
    // Code size       155 (0x9b)
    .maxstack  5
    IL_0000:  nop
    IL_0001:  ldnull
    IL_0002:  ldstr      "Helper"
    IL_0007:  ldc.i4.1
    IL_0008:  call       void ['VP-Common']VPhantom.Common.Logger::InitLog(string,
                                                                             string,
                                                                             bool)
    IL_000d:  nop
    IL_000e:  ldnull
    IL_000f:  ldftn      void VPhantom.Helper.App::Application_ThreadException(object,
                                                                                 class [System]System.Threading.ThreadExceptionEventArgs)
    IL_0015:  newobj     instance void [System]System.Threading.ThreadExceptionEventHandler::.ctor(object,
                                                                                                   native int)
    IL_001a:  call       void [System.Windows.Forms]System.Windows.Forms.Application::add_ThreadException(class [System]System.Threading.ThreadExceptionEventHandler)
    IL_001f:  nop
    IL_0020:  ldc.i4.2
    IL_0021:  call       void [System.Windows.Forms]System.Windows.Forms.Application::SetUnhandledExceptionMode(valuetype [System.Windows.Forms]System.Windows.Forms.UnhandledExceptionMode)
    IL_0026:  nop
    IL_0027:  call       class [mscorlib]System.AppDomain [mscorlib]System.AppDomain::get_CurrentDomain()
    IL_002c:  ldnull
    IL_002d:  ldftn      void VPhantom.Helper.App::CurrentDomain_UnhandledException(object,
                                                                                      class [mscorlib]System.UnhandledExceptionEventArgs)
    IL_0033:  newobj     instance void [mscorlib]System.UnhandledExceptionEventHandler::.ctor(object,
                                                                                              native int)
    IL_0038:  callvirt   instance void [mscorlib]System.AppDomain::add_UnhandledException(class [mscorlib]System.UnhandledExceptionEventHandler)
    IL_003d:  nop
    IL_003e:  call       class [System]System.Net.Security.RemoteCertificateValidationCallback [System]System.Net.ServicePointManager::get_ServerCertificateValidationCallback()
    IL_0043:  ldnull
    IL_0044:  ldftn      bool VPhantom.Helper.App::ValidateRemoteCertificate(object,
                                                                               class [mscorlib]System.Security.Cryptography.X509Certificates.X509Certificate,
                                                                               class [System]System.Security.Cryptography.X509Certificates.X509Chain,
                                                                               valuetype [System]System.Net.Security.SslPolicyErrors)
    IL_004a:  newobj     instance void [System]System.Net.Security.RemoteCertificateValidationCallback::.ctor(object,
                                                                                                              native int)
    IL_004f:  call       class [mscorlib]System.Delegate [mscorlib]System.Delegate::Combine(class [mscorlib]System.Delegate,
                                                                                            class [mscorlib]System.Delegate)
    IL_0054:  castclass  [System]System.Net.Security.RemoteCertificateValidationCallback
    IL_0059:  call       void [System]System.Net.ServicePointManager::set_ServerCertificateValidationCallback(class [System]System.Net.Security.RemoteCertificateValidationCallback)
    IL_005e:  nop
    IL_005f:  ldc.i4     0x3e8
    IL_0064:  call       void [System]System.Net.ServicePointManager::set_DefaultConnectionLimit(int32)
    IL_0069:  nop
    IL_006a:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_006f:  ldarg.0
    IL_0070:  callvirt   instance void ['VP-Common']VPhantom.Common.GetOpt::Parse(string[])
    IL_0075:  nop
    IL_0076:  call       void VPhantom.Helper.App::CheckIfAlreadyRunning()
    IL_007b:  nop
    IL_007c:  ldstr      "IsAdministrator: {0}"
    IL_0081:  ldc.i4.1
    IL_0082:  newarr     [mscorlib]System.Object
    IL_0087:  dup
    IL_0088:  ldc.i4.0
    IL_0089:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsAdministrator()
    IL_008e:  box        [mscorlib]System.Boolean
    IL_0093:  stelem.ref
    IL_0094:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0099:  nop
    IL_009a:  ret
  } // end of method App::Init

  .method private hidebysig static bool  ValidateRemoteCertificate(object sender,
                                                                   class [mscorlib]System.Security.Cryptography.X509Certificates.X509Certificate cert,
                                                                   class [System]System.Security.Cryptography.X509Certificates.X509Chain chain,
                                                                   valuetype [System]System.Net.Security.SslPolicyErrors policyErrors) cil managed
  {
    // Code size       7 (0x7)
    .maxstack  1
    .locals init (bool V_0)
    IL_0000:  nop
    IL_0001:  ldc.i4.1
    IL_0002:  stloc.0
    IL_0003:  br.s       IL_0005

    IL_0005:  ldloc.0
    IL_0006:  ret
  } // end of method App::ValidateRemoteCertificate

  .method family hidebysig virtual instance void 
          OnStartup(class [PresentationFramework]System.Windows.StartupEventArgs e) cil managed
  {
    // Code size       171 (0xab)
    .maxstack  2
    .locals init (bool V_0,
             int32 V_1,
             bool V_2,
             bool V_3,
             string V_4)
    IL_0000:  nop
    IL_0001:  ldarg.0
    IL_0002:  ldarg.1
    IL_0003:  call       instance void [PresentationFramework]System.Windows.Application::OnStartup(class [PresentationFramework]System.Windows.StartupEventArgs)
    IL_0008:  nop
    IL_0009:  call       void VPhantom.Helper.App::CleanOldTempFiles()
    IL_000e:  nop
    IL_000f:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_0014:  ldfld      bool VPhantom.Helper.WatcherOpt::sr
    IL_0019:  brtrue.s   IL_002a

    IL_001b:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_0020:  ldfld      bool VPhantom.Helper.WatcherOpt::test
    IL_0025:  ldc.i4.0
    IL_0026:  ceq
    IL_0028:  br.s       IL_002b

    IL_002a:  ldc.i4.0
    IL_002b:  stloc.0
    IL_002c:  ldloc.0
    IL_002d:  brfalse.s  IL_007c

    IL_002f:  nop
    IL_0030:  ldc.i4.0
    IL_0031:  stloc.1
    IL_0032:  ldc.i4.0
    IL_0033:  call       int32 VPhantom.Helper.App::InstallSelf(bool)
    IL_0038:  stloc.1
    IL_0039:  ldloc.1
    IL_003a:  ldc.i4.0
    IL_003b:  ceq
    IL_003d:  stloc.2
    IL_003e:  ldloc.2
    IL_003f:  brfalse.s  IL_0055

    IL_0041:  nop
    IL_0042:  ldstr      "install_success"
    IL_0047:  ldstr      "0"
    IL_004c:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                     string)
    IL_0051:  nop
    IL_0052:  nop
    IL_0053:  br.s       IL_0069

    IL_0055:  nop
    IL_0056:  ldstr      "install_failed"
    IL_005b:  ldloca.s   V_1
    IL_005d:  call       instance string [mscorlib]System.Int32::ToString()
    IL_0062:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                     string)
    IL_0067:  nop
    IL_0068:  nop
    IL_0069:  ldstr      "Exiting"
    IL_006e:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0073:  nop
    IL_0074:  ldc.i4.0
    IL_0075:  call       void VPhantom.Helper.App::ExitApplication(int32)
    IL_007a:  nop
    IL_007b:  nop
    IL_007c:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_0081:  ldfld      bool VPhantom.Helper.WatcherOpt::sr
    IL_0086:  brtrue.s   IL_0094

    IL_0088:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_008d:  ldfld      bool VPhantom.Helper.WatcherOpt::test
    IL_0092:  br.s       IL_0095

    IL_0094:  ldc.i4.1
    IL_0095:  stloc.3
    IL_0096:  ldloc.3
    IL_0097:  brfalse.s  IL_00aa

    IL_0099:  nop
    IL_009a:  call       string VPhantom.Helper.AnnouncementManager::GetAnnouncement()
    IL_009f:  stloc.s    V_4
    IL_00a1:  ldloc.s    V_4
    IL_00a3:  call       void VPhantom.Helper.Announcements::Announce(string)
    IL_00a8:  nop
    IL_00a9:  nop
    IL_00aa:  ret
  } // end of method App::OnStartup

  .method private hidebysig static void  CleanOldTempFiles() cil managed
  {
    // Code size       127 (0x7f)
    .maxstack  4
    .locals init (string V_0,
             string V_1,
             string V_2,
             string V_3,
             string[] V_4,
             string[] V_5,
             int32 V_6,
             string V_7,
             bool V_8)
    IL_0000:  nop
    IL_0001:  call       string [mscorlib]System.IO.Path::GetTempPath()
    IL_0006:  stloc.0
    IL_0007:  ldloc.0
    IL_0008:  ldstr      "cloudbg.png"
    IL_000d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0012:  stloc.1
    IL_0013:  ldloc.0
    IL_0014:  ldstr      "cloudicon.png"
    IL_0019:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_001e:  stloc.2
    IL_001f:  ldloc.0
    IL_0020:  ldstr      "VPhantomExecutable.exe"
    IL_0025:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_002a:  stloc.3
    IL_002b:  ldc.i4.3
    IL_002c:  newarr     [mscorlib]System.String
    IL_0031:  dup
    IL_0032:  ldc.i4.0
    IL_0033:  ldloc.1
    IL_0034:  stelem.ref
    IL_0035:  dup
    IL_0036:  ldc.i4.1
    IL_0037:  ldloc.2
    IL_0038:  stelem.ref
    IL_0039:  dup
    IL_003a:  ldc.i4.2
    IL_003b:  ldloc.3
    IL_003c:  stelem.ref
    IL_003d:  stloc.s    V_4
    IL_003f:  nop
    IL_0040:  ldloc.s    V_4
    IL_0042:  stloc.s    V_5
    IL_0044:  ldc.i4.0
    IL_0045:  stloc.s    V_6
    IL_0047:  br.s       IL_0076

    IL_0049:  ldloc.s    V_5
    IL_004b:  ldloc.s    V_6
    IL_004d:  ldelem.ref
    IL_004e:  stloc.s    V_7
    IL_0050:  nop
    .try
    {
      IL_0051:  nop
      IL_0052:  ldloc.s    V_7
      IL_0054:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_0059:  stloc.s    V_8
      IL_005b:  ldloc.s    V_8
      IL_005d:  brfalse.s  IL_0067

      IL_005f:  ldloc.s    V_7
      IL_0061:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_0066:  nop
      IL_0067:  nop
      IL_0068:  leave.s    IL_006f

    }  // end .try
    catch [mscorlib]System.Object 
    {
      IL_006a:  pop
      IL_006b:  nop
      IL_006c:  nop
      IL_006d:  leave.s    IL_006f

    }  // end handler
    IL_006f:  nop
    IL_0070:  ldloc.s    V_6
    IL_0072:  ldc.i4.1
    IL_0073:  add
    IL_0074:  stloc.s    V_6
    IL_0076:  ldloc.s    V_6
    IL_0078:  ldloc.s    V_5
    IL_007a:  ldlen
    IL_007b:  conv.i4
    IL_007c:  blt.s      IL_0049

    IL_007e:  ret
  } // end of method App::CleanOldTempFiles

  .method private hidebysig static int32 
          InstallSelf(bool taskExists) cil managed
  {
    // Code size       115 (0x73)
    .maxstack  5
    .locals init (int32 V_0,
             bool V_1,
             string V_2,
             valuetype [mscorlib]System.DateTime V_3,
             class [mscorlib]System.Exception V_4,
             int32 V_5)
    IL_0000:  nop
    IL_0001:  ldc.i4.0
    IL_0002:  stloc.0
    .try
    {
      IL_0003:  nop
      IL_0004:  ldarg.0
      IL_0005:  ldc.i4.0
      IL_0006:  ceq
      IL_0008:  stloc.1
      IL_0009:  ldloc.1
      IL_000a:  brfalse.s  IL_004a

      IL_000c:  nop
      IL_000d:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0012:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
      IL_0017:  ldstr      "VP-Helper.exe"
      IL_001c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0021:  stloc.2
      IL_0022:  ldstr      "VP-Helper"
      IL_0027:  ldloc.2
      IL_0028:  ldstr      "-sr"
      IL_002d:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
      IL_0032:  stloc.3
      IL_0033:  ldloca.s   V_3
      IL_0035:  ldc.r8     5.
      IL_003e:  call       instance valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::AddMinutes(float64)
      IL_0043:  call       int32 VPhantom.Common.TaskSchedulerWrapper::CreateTask(string,
                                                                                    string,
                                                                                    string,
                                                                                    valuetype [mscorlib]System.DateTime)
      IL_0048:  stloc.0
      IL_0049:  nop
      IL_004a:  nop
      IL_004b:  leave.s    IL_006b

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_004d:  stloc.s    V_4
      IL_004f:  nop
      IL_0050:  ldstr      "Some error occured while installing, running from temp"
      IL_0055:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_005a:  nop
      IL_005b:  ldloc.s    V_4
      IL_005d:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0062:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0067:  nop
      IL_0068:  nop
      IL_0069:  leave.s    IL_006b

    }  // end handler
    IL_006b:  ldloc.0
    IL_006c:  stloc.s    V_5
    IL_006e:  br.s       IL_0070

    IL_0070:  ldloc.s    V_5
    IL_0072:  ret
  } // end of method App::InstallSelf

  .method private hidebysig static void  Application_Exit(object sender,
                                                          class [PresentationFramework]System.Windows.ExitEventArgs e) cil managed
  {
    // Code size       25 (0x19)
    .maxstack  8
    IL_0000:  nop
    IL_0001:  ldstr      "user_closed_prematurely"
    IL_0006:  ldstr      "0"
    IL_000b:  call       void VPhantom.Helper.PingStats::SendStats(string,
                                                                     string)
    IL_0010:  nop
    IL_0011:  ldc.i4.0
    IL_0012:  call       void VPhantom.Helper.App::ExitApplication(int32)
    IL_0017:  nop
    IL_0018:  ret
  } // end of method App::Application_Exit

  .method public hidebysig static void  ExitApplication([opt] int32 errorLevel) cil managed
  {
    .param [1] = int32(0x00000000)
    // Code size       43 (0x2b)
    .maxstack  2
    .locals init (bool V_0)
    IL_0000:  nop
    IL_0001:  ldsfld     class [mscorlib]System.Threading.Mutex VPhantom.Helper.App::sCloudWatcherLock
    IL_0006:  ldnull
    IL_0007:  cgt.un
    IL_0009:  stloc.0
    IL_000a:  ldloc.0
    IL_000b:  brfalse.s  IL_0018

    IL_000d:  ldsfld     class [mscorlib]System.Threading.Mutex VPhantom.Helper.App::sCloudWatcherLock
    IL_0012:  callvirt   instance void [mscorlib]System.Threading.WaitHandle::Close()
    IL_0017:  nop
    IL_0018:  ldstr      "Exiting"
    IL_001d:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0022:  nop
    IL_0023:  ldarg.0
    IL_0024:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0029:  nop
    IL_002a:  ret
  } // end of method App::ExitApplication

  .method private hidebysig static void  CurrentDomain_UnhandledException(object sender,
                                                                          class [mscorlib]System.UnhandledExceptionEventArgs e) cil managed
  {
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  nop
    IL_0001:  ldarg.1
    IL_0002:  callvirt   instance object [mscorlib]System.UnhandledExceptionEventArgs::get_ExceptionObject()
    IL_0007:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_000c:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0011:  nop
    IL_0012:  ret
  } // end of method App::CurrentDomain_UnhandledException

  .method private hidebysig static void  Application_ThreadException(object sender,
                                                                     class [System]System.Threading.ThreadExceptionEventArgs e) cil managed
  {
    // Code size       19 (0x13)
    .maxstack  8
    IL_0000:  nop
    IL_0001:  ldarg.1
    IL_0002:  callvirt   instance class [mscorlib]System.Exception [System]System.Threading.ThreadExceptionEventArgs::get_Exception()
    IL_0007:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_000c:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0011:  nop
    IL_0012:  ret
  } // end of method App::Application_ThreadException

  .method private hidebysig static void  CheckIfAlreadyRunning() cil managed
  {
    // Code size       108 (0x6c)
    .maxstack  2
    .locals init (string V_0,
             bool V_1,
             bool V_2,
             bool V_3)
    IL_0000:  nop
    IL_0001:  ldsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_0006:  callvirt   instance bool VPhantom.Helper.WatcherOpt::get_Installer()
    IL_000b:  brtrue.s   IL_0016

    IL_000d:  ldloca.s   V_0
    IL_000f:  call       bool ['VP-Common']VPhantom.Common.ProcessUtils::IsAnyInstallerProcesRunning(string&)
    IL_0014:  br.s       IL_0017

    IL_0016:  ldc.i4.0
    IL_0017:  stloc.1
    IL_0018:  ldloc.1
    IL_0019:  brfalse.s  IL_0044

    IL_001b:  nop
    IL_001c:  ldloc.0
    IL_001d:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0022:  ldc.i4.0
    IL_0023:  ceq
    IL_0025:  stloc.2
    IL_0026:  ldloc.2
    IL_0027:  brfalse.s  IL_0043

    IL_0029:  nop
    IL_002a:  ldloc.0
    IL_002b:  ldstr      " process is running. Exiting VPhantom Helper."
    IL_0030:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0035:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_003a:  nop
    IL_003b:  ldc.i4.m1
    IL_003c:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0041:  nop
    IL_0042:  nop
    IL_0043:  nop
    IL_0044:  ldstr      "Global\\VPhantom_CloudWatcher_Lock"
    IL_0049:  ldsflda    class [mscorlib]System.Threading.Mutex VPhantom.Helper.App::sCloudWatcherLock
    IL_004e:  call       bool ['VP-Common']VPhantom.Common.ProcessUtils::CheckAlreadyRunningAndTakeLock(string,
                                                                                                          class [mscorlib]System.Threading.Mutex&)
    IL_0053:  stloc.3
    IL_0054:  ldloc.3
    IL_0055:  brfalse.s  IL_006b

    IL_0057:  nop
    IL_0058:  ldstr      "Instance already running, exiting"
    IL_005d:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
    IL_0062:  nop
    IL_0063:  ldc.i4.0
    IL_0064:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0069:  nop
    IL_006a:  nop
    IL_006b:  ret
  } // end of method App::CheckIfAlreadyRunning

  .method public hidebysig newslot virtual final 
          instance void  InitializeComponent() cil managed
  {
    .custom instance void [mscorlib]System.Diagnostics.DebuggerNonUserCodeAttribute::.ctor() = ( 01 00 00 00 ) 
    .custom instance void [System]System.CodeDom.Compiler.GeneratedCodeAttribute::.ctor(string,
                                                                                        string) = ( 01 00 16 50 72 65 73 65 6E 74 61 74 69 6F 6E 42   // ...PresentationB
                                                                                                    75 69 6C 64 54 61 73 6B 73 07 34 2E 30 2E 30 2E   // uildTasks.4.0.0.
                                                                                                    30 00 00 )                                        // 0..
    // Code size       42 (0x2a)
    .maxstack  2
    .locals init (class [System]System.Uri V_0,
             bool V_1)
    IL_0000:  nop
    IL_0001:  ldarg.0
    IL_0002:  ldfld      bool VPhantom.Helper.App::_contentLoaded
    IL_0007:  stloc.1
    IL_0008:  ldloc.1
    IL_0009:  brfalse.s  IL_000e

    IL_000b:  nop
    IL_000c:  br.s       IL_0029

    IL_000e:  ldarg.0
    IL_000f:  ldc.i4.1
    IL_0010:  stfld      bool VPhantom.Helper.App::_contentLoaded
    IL_0015:  ldstr      "/VP-Helper;component/app.xaml"
    IL_001a:  ldc.i4.2
    IL_001b:  newobj     instance void [System]System.Uri::.ctor(string,
                                                                 valuetype [System]System.UriKind)
    IL_0020:  stloc.0
    IL_0021:  ldarg.0
    IL_0022:  ldloc.0
    IL_0023:  call       void [PresentationFramework]System.Windows.Application::LoadComponent(object,
                                                                                               class [System]System.Uri)
    IL_0028:  nop
    IL_0029:  ret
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
    // Code size       9 (0x9)
    .maxstack  8
    IL_0000:  nop
    IL_0001:  ldarg.0
    IL_0002:  ldc.i4.1
    IL_0003:  stfld      bool VPhantom.Helper.App::_contentLoaded
    IL_0008:  ret
  } // end of method App::System.Windows.Markup.IComponentConnector.Connect

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Application::.ctor()
    IL_0006:  nop
    IL_0007:  ret
  } // end of method App::.ctor

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldnull
    IL_0001:  stsfld     class [mscorlib]System.Threading.Mutex VPhantom.Helper.App::sCloudWatcherLock
    IL_0006:  newobj     instance void VPhantom.Helper.WatcherOpt::.ctor()
    IL_000b:  stsfld     class VPhantom.Helper.WatcherOpt VPhantom.Helper.App::sOpt
    IL_0010:  ret
  } // end of method App::.cctor

} // end of class VPhantom.Helper.App


// =============================================================

// *********** DISASSEMBLY COMPLETE ***********************
// WARNING: Created Win32 resource file C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\il_dump\VP-Helper.exe.res
