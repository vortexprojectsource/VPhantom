
//  Microsoft (R) .NET Framework IL Disassembler.  Version 4.8.3928.0
//  Copyright (c) Microsoft Corporation.  All rights reserved.



// Metadata version: v2.0.50727
.module extern kernel32.dll
.assembly extern mscorlib
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern 'VP-Common'
{
  .ver 1:0:0:0
}
.assembly extern WindowsBase
{
  .publickeytoken = (31 BF 38 56 AD 36 4E 35 )                         // 1.8V.6N5
  .ver 3:0:0:0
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
.assembly extern System
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern System.Windows.Forms
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 2:0:0:0
}
.assembly extern System.Core
{
  .publickeytoken = (B7 7A 5C 56 19 34 E0 89 )                         // .z\V.4..
  .ver 3:5:0:0
}
.assembly extern Newtonsoft.Json
{
  .publickeytoken = (30 AD 4F E6 B2 A6 AE ED )                         // 0.O.....
  .ver 12:0:0:0
}
.assembly extern System.Web
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 2:0:0:0
}
.assembly 'VP-DataManager'
{
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) 
  .custom instance void [mscorlib]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                                                                                                             63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 )       // ceptionThrows.

  // --- The following custom attribute is added automatically, do not uncomment -------
  //  .custom instance void [mscorlib]System.Diagnostics.DebuggableAttribute::.ctor(valuetype [mscorlib]System.Diagnostics.DebuggableAttribute/DebuggingModes) = ( 01 00 02 00 00 00 00 00 ) 

  .custom instance void [mscorlib]System.Reflection.AssemblyTitleAttribute::.ctor(string)  = ( 01 00 15 56 50 68 61 6E 74 6F 6D 20 44 61 74 61 20 4D 61 6E 61 67 65 72 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCompanyAttribute::.ctor(string)  = ( 01 00 10 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyProductAttribute::.ctor(string)  = ( 01 00 08 56 50 68 61 6E 74 6F 6D 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyCopyrightAttribute::.ctor(string)  = ( 01 00 24 43 6F 70 79 72 69 67 68 74 20 32 30 32 35 2D 32 30 32 36 20 56 50 68 61 6E 74 6F 6D 20 50 72 6F 6A 65 63 74 00 00 )
  .custom instance void [mscorlib]System.Reflection.AssemblyFileVersionAttribute::.ctor(string)  = ( 01 00 05 31 2E 30 2E 30 00 00 )
  .hash algorithm 0x00008004
  .ver 1:0:0:0
}
.mresource public 'VP-DataManager.g.resources'
{
  // Offset: 0x00000000 Length: 0x00023165
  // WARNING: managed resource file 'VP-DataManager.g.resources' created
}
.module 'VP-DataManager.exe'
// MVID: {484A4752-1EA1-4456-BA5C-3E326E905A5A}
.imagebase 0x00400000
.file alignment 0x00000200
.stackreserve 0x00100000
.subsystem 0x0002       // WINDOWS_GUI
.corflags 0x00000001    //  ILONLY
// Image base: 0x000002CE784E0000


// =============== CLASS MEMBERS DECLARATION ===================

.class public auto ansi beforefieldinit DataManager.MessageWindow
       extends ['VP-Common']VPhantom.Common.CustomWindow
       implements [WindowsBase]System.Windows.Markup.IComponentConnector
{
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass48_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class [mscorlib]System.EventHandler handle
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass48_0'::.ctor

    .method assembly hidebysig instance bool 
            '<CloseButtonHandle>b__0'(object o) cil managed
    {
      // Code size       27 (0x1b)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class [mscorlib]System.EventHandler DataManager.MessageWindow/'<>c__DisplayClass48_0'::handle
      IL_0006:  brfalse.s  IL_0019

      IL_0008:  ldarg.0
      IL_0009:  ldfld      class [mscorlib]System.EventHandler DataManager.MessageWindow/'<>c__DisplayClass48_0'::handle
      IL_000e:  ldarg.1
      IL_000f:  newobj     instance void [mscorlib]System.EventArgs::.ctor()
      IL_0014:  callvirt   instance void [mscorlib]System.EventHandler::Invoke(object,
                                                                               class [mscorlib]System.EventArgs)
      IL_0019:  ldc.i4.0
      IL_001a:  ret
    } // end of method '<>c__DisplayClass48_0'::'<CloseButtonHandle>b__0'

  } // end of class '<>c__DisplayClass48_0'

  .field private class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> mDictActions
  .field private class [mscorlib]System.Predicate`1<object> mCloseButtonEventHandler
  .field private class [mscorlib]System.EventHandler '<MinimizeEventHandler>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private class ['VP-Common']VPhantom.Common.CustomButton mButton1
  .field private class ['VP-Common']VPhantom.Common.CustomButton mButton2
  .field private object mCloseButtonEventData
  .field private valuetype ['VP-Common']VPhantom.Common.ButtonColors '<ClickedButton>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private float64 mContentMaxWidth
  .field private bool '<IsDraggable>k__BackingField'
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field assembly class [PresentationFramework]System.Windows.Controls.Border mMaskBorder
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mParentGrid
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mTitleGrid
  .field assembly class ['VP-Common']VPhantom.Common.CustomPictureBox mTitleIcon
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mHeaderText
  .field assembly class ['VP-Common']VPhantom.Common.CustomPictureBox mCustomMessageBoxCloseButton
  .field assembly class ['VP-Common']VPhantom.Common.CustomPictureBox mMessageIcon
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mTextBlockGrid
  .field assembly class [PresentationFramework]System.Windows.Controls.StackPanel mBodyTextStackPanel
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mBodyTextBlockTitle
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mBodyTextBlock
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mUrlTextBlock
  .field assembly class [PresentationFramework]System.Windows.Documents.Hyperlink mUrlLink
  .field assembly class [PresentationFramework]System.Windows.Controls.StackPanel mStackPanel
  .field private bool _contentLoaded
  .method public hidebysig specialname instance class [mscorlib]System.EventHandler 
          get_MinimizeEventHandler() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [mscorlib]System.EventHandler DataManager.MessageWindow::'<MinimizeEventHandler>k__BackingField'
    IL_0006:  ret
  } // end of method MessageWindow::get_MinimizeEventHandler

  .method public hidebysig specialname instance void 
          set_MinimizeEventHandler(class [mscorlib]System.EventHandler 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      class [mscorlib]System.EventHandler DataManager.MessageWindow::'<MinimizeEventHandler>k__BackingField'
    IL_0007:  ret
  } // end of method MessageWindow::set_MinimizeEventHandler

  .method public hidebysig specialname instance valuetype ['VP-Common']VPhantom.Common.ButtonColors 
          get_ClickedButton() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype ['VP-Common']VPhantom.Common.ButtonColors DataManager.MessageWindow::'<ClickedButton>k__BackingField'
    IL_0006:  ret
  } // end of method MessageWindow::get_ClickedButton

  .method public hidebysig specialname instance void 
          set_ClickedButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      valuetype ['VP-Common']VPhantom.Common.ButtonColors DataManager.MessageWindow::'<ClickedButton>k__BackingField'
    IL_0007:  ret
  } // end of method MessageWindow::set_ClickedButton

  .method public hidebysig specialname instance float64 
          get_ContentMaxWidth() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      float64 DataManager.MessageWindow::mContentMaxWidth
    IL_0006:  ret
  } // end of method MessageWindow::get_ContentMaxWidth

  .method public hidebysig specialname instance void 
          set_ContentMaxWidth(float64 'value') cil managed
  {
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      float64 DataManager.MessageWindow::mContentMaxWidth
    IL_0007:  ldarg.0
    IL_0008:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mTitleGrid
    IL_000d:  ldarg.1
    IL_000e:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MaxWidth(float64)
    IL_0013:  ldarg.0
    IL_0014:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mBodyTextStackPanel
    IL_0019:  ldarg.1
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MaxWidth(float64)
    IL_001f:  ret
  } // end of method MessageWindow::set_ContentMaxWidth

  .method public hidebysig specialname instance void 
          set_IsWindowClosable(bool 'value') cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  brfalse.s  IL_0010

    IL_0003:  ldarg.0
    IL_0004:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_0009:  ldc.i4.0
    IL_000a:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_000f:  ret

    IL_0010:  ldarg.0
    IL_0011:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_0016:  ldc.i4.1
    IL_0017:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_001c:  ret
  } // end of method MessageWindow::set_IsWindowClosable

  .method public hidebysig specialname instance void 
          set_IsWindowCloseButtonDisabled(bool 'value') cil managed
  {
    // Code size       51 (0x33)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  brfalse.s  IL_0032

    IL_0003:  ldarg.0
    IL_0004:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_0009:  ldnull
    IL_000a:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_ToolTip(object)
    IL_000f:  ldarg.0
    IL_0010:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_0015:  ldc.i4.1
    IL_0016:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_IsDisabled(bool)
    IL_001b:  ldarg.0
    IL_001c:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_0021:  ldarg.0
    IL_0022:  ldftn      instance void DataManager.MessageWindow::Close_PreviewMouseLeftButtonUp(object,
                                                                                                 class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0028:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_002d:  callvirt   instance void [PresentationCore]System.Windows.UIElement::remove_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_0032:  ret
  } // end of method MessageWindow::set_IsWindowCloseButtonDisabled

  .method public hidebysig specialname instance void 
          set_ImageName(string 'value') cil managed
  {
    // Code size       33 (0x21)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mTitleIcon
    IL_0006:  ldarg.1
    IL_0007:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_ImageName(string)
    IL_000c:  ldarg.1
    IL_000d:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0012:  brtrue.s   IL_0020

    IL_0014:  ldarg.0
    IL_0015:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mTitleIcon
    IL_001a:  ldc.i4.0
    IL_001b:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0020:  ret
  } // end of method MessageWindow::set_ImageName

  .method public hidebysig specialname instance void 
          set_IsWithoutButtons(bool 'value') cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  brfalse.s  IL_0010

    IL_0003:  ldarg.0
    IL_0004:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_0009:  ldc.i4.2
    IL_000a:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_000f:  ret

    IL_0010:  ldarg.0
    IL_0011:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_0016:  ldc.i4.0
    IL_0017:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_001c:  ret
  } // end of method MessageWindow::set_IsWithoutButtons

  .method public hidebysig specialname instance class [PresentationFramework]System.Windows.Controls.TextBlock 
          get_TitleTextBlock() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mHeaderText
    IL_0006:  ret
  } // end of method MessageWindow::get_TitleTextBlock

  .method public hidebysig specialname instance class ['VP-Common']VPhantom.Common.CustomPictureBox 
          get_MessageIcon() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mMessageIcon
    IL_0006:  ret
  } // end of method MessageWindow::get_MessageIcon

  .method public hidebysig specialname instance class [PresentationFramework]System.Windows.Controls.TextBlock 
          get_BodyTextBlockTitle() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mBodyTextBlockTitle
    IL_0006:  ret
  } // end of method MessageWindow::get_BodyTextBlockTitle

  .method public hidebysig specialname instance class [PresentationFramework]System.Windows.Controls.TextBlock 
          get_BodyTextBlock() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mBodyTextBlock
    IL_0006:  ret
  } // end of method MessageWindow::get_BodyTextBlock

  .method public hidebysig specialname instance class [PresentationFramework]System.Windows.Controls.TextBlock 
          get_UrlTextBlock() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mUrlTextBlock
    IL_0006:  ret
  } // end of method MessageWindow::get_UrlTextBlock

  .method public hidebysig specialname instance class [PresentationFramework]System.Windows.Documents.Hyperlink 
          get_UrlLink() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Documents.Hyperlink DataManager.MessageWindow::mUrlLink
    IL_0006:  ret
  } // end of method MessageWindow::get_UrlLink

  .method public hidebysig specialname instance class ['VP-Common']VPhantom.Common.CustomPictureBox 
          get_CloseButton() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_0006:  ret
  } // end of method MessageWindow::get_CloseButton

  .method public hidebysig specialname instance bool 
          get_IsDraggable() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      bool DataManager.MessageWindow::'<IsDraggable>k__BackingField'
    IL_0006:  ret
  } // end of method MessageWindow::get_IsDraggable

  .method public hidebysig specialname instance void 
          set_IsDraggable(bool 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      bool DataManager.MessageWindow::'<IsDraggable>k__BackingField'
    IL_0007:  ret
  } // end of method MessageWindow::set_IsDraggable

  .method family hidebysig virtual instance void 
          OnClosed(class [mscorlib]System.EventArgs e) cil managed
  {
    // Code size       8 (0x8)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  call       instance void ['VP-Common']VPhantom.Common.CustomWindow::OnClosed(class [mscorlib]System.EventArgs)
    IL_0007:  ret
  } // end of method MessageWindow::OnClosed

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       98 (0x62)
    .maxstack  3
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>>::.ctor()
    IL_0006:  stfld      class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> DataManager.MessageWindow::mDictActions
    IL_000b:  ldarg.0
    IL_000c:  ldc.i4.7
    IL_000d:  stfld      valuetype ['VP-Common']VPhantom.Common.ButtonColors DataManager.MessageWindow::'<ClickedButton>k__BackingField'
    IL_0012:  ldarg.0
    IL_0013:  call       instance void ['VP-Common']VPhantom.Common.CustomWindow::.ctor()
    IL_0018:  ldarg.0
    IL_0019:  call       instance void DataManager.MessageWindow::InitializeComponent()
    IL_001e:  ldarg.0
    IL_001f:  ldarg.0
    IL_0020:  ldftn      instance void DataManager.MessageWindow::CustomMessageWindow_Loaded(object,
                                                                                             class [PresentationCore]System.Windows.RoutedEventArgs)
    IL_0026:  newobj     instance void [PresentationCore]System.Windows.RoutedEventHandler::.ctor(object,
                                                                                                  native int)
    IL_002b:  call       instance void [PresentationFramework]System.Windows.FrameworkElement::add_Loaded(class [PresentationCore]System.Windows.RoutedEventHandler)
    IL_0030:  ldarg.0
    IL_0031:  ldarg.0
    IL_0032:  ldftn      instance void DataManager.MessageWindow::CustomMessageWindow_SizeChanged(object,
                                                                                                  class [PresentationFramework]System.Windows.SizeChangedEventArgs)
    IL_0038:  newobj     instance void [PresentationFramework]System.Windows.SizeChangedEventHandler::.ctor(object,
                                                                                                            native int)
    IL_003d:  call       instance void [PresentationFramework]System.Windows.FrameworkElement::add_SizeChanged(class [PresentationFramework]System.Windows.SizeChangedEventHandler)
    IL_0042:  ldarg.0
    IL_0043:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_0048:  callvirt   instance class [PresentationFramework]System.Windows.Controls.UIElementCollection [PresentationFramework]System.Windows.Controls.Panel::get_Children()
    IL_004d:  callvirt   instance void [PresentationFramework]System.Windows.Controls.UIElementCollection::Clear()
    IL_0052:  ldarg.0
    IL_0053:  ldc.r8     340.
    IL_005c:  call       instance void DataManager.MessageWindow::set_ContentMaxWidth(float64)
    IL_0061:  ret
  } // end of method MessageWindow::.ctor

  .method private hidebysig instance void 
          CustomMessageWindow_SizeChanged(object sender,
                                          class [PresentationFramework]System.Windows.SizeChangedEventArgs e) cil managed
  {
    // Code size       210 (0xd2)
    .maxstack  5
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_0006:  callvirt   instance float64 [PresentationFramework]System.Windows.FrameworkElement::get_ActualWidth()
    IL_000b:  ldarg.0
    IL_000c:  call       instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    IL_0011:  ble.un     IL_00d1

    IL_0016:  ldarg.0
    IL_0017:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton2
    IL_001c:  brfalse    IL_00c0

    IL_0021:  ldarg.0
    IL_0022:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_0027:  ldc.i4.1
    IL_0028:  callvirt   instance void [PresentationFramework]System.Windows.Controls.StackPanel::set_Orientation(valuetype [PresentationFramework]System.Windows.Controls.Orientation)
    IL_002d:  ldarg.0
    IL_002e:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_0033:  ldc.r8     90.
    IL_003c:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Height(float64)
    IL_0041:  ldarg.0
    IL_0042:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton1
    IL_0047:  ldarg.0
    IL_0048:  call       instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    IL_004d:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Width(float64)
    IL_0052:  ldarg.0
    IL_0053:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton1
    IL_0058:  ldc.r8     35.
    IL_0061:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Height(float64)
    IL_0066:  ldarg.0
    IL_0067:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton2
    IL_006c:  ldarg.0
    IL_006d:  call       instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    IL_0072:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Width(float64)
    IL_0077:  ldarg.0
    IL_0078:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton2
    IL_007d:  ldc.r8     35.
    IL_0086:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Height(float64)
    IL_008b:  ldarg.0
    IL_008c:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton2
    IL_0091:  ldc.r8     0.0
    IL_009a:  ldc.r8     15.
    IL_00a3:  ldc.r8     0.0
    IL_00ac:  ldc.r8     0.0
    IL_00b5:  newobj     instance void [PresentationFramework]System.Windows.Thickness::.ctor(float64,
                                                                                              float64,
                                                                                              float64,
                                                                                              float64)
    IL_00ba:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Margin(valuetype [PresentationFramework]System.Windows.Thickness)
    IL_00bf:  ret

    IL_00c0:  ldarg.0
    IL_00c1:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton1
    IL_00c6:  ldarg.0
    IL_00c7:  call       instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    IL_00cc:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MaxWidth(float64)
    IL_00d1:  ret
  } // end of method MessageWindow::CustomMessageWindow_SizeChanged

  .method public hidebysig instance void 
          CustomMessageWindow_Loaded(object sender,
                                     class [PresentationCore]System.Windows.RoutedEventArgs e) cil managed
  {
    // Code size       39 (0x27)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance class [PresentationFramework]System.Windows.Window [PresentationFramework]System.Windows.Window::get_Owner()
    IL_0006:  brfalse.s  IL_0011

    IL_0008:  ldarg.0
    IL_0009:  call       valuetype [PresentationFramework]System.Windows.WindowState ['VP-Common']VPhantom.Common.InteropWindow::FindMainWindowState(class [PresentationFramework]System.Windows.Window)
    IL_000e:  ldc.i4.1
    IL_000f:  bne.un.s   IL_0018

    IL_0011:  ldarg.0
    IL_0012:  ldc.i4.1
    IL_0013:  call       instance void [PresentationFramework]System.Windows.Window::set_WindowStartupLocation(valuetype [PresentationFramework]System.Windows.WindowStartupLocation)
    IL_0018:  ldarg.0
    IL_0019:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton2
    IL_001e:  brfalse.s  IL_0026

    IL_0020:  ldarg.0
    IL_0021:  call       instance void [PresentationCore]System.Windows.UIElement::UpdateLayout()
    IL_0026:  ret
  } // end of method MessageWindow::CustomMessageWindow_Loaded

  .method public hidebysig instance void 
          CloseButtonHandle(class [mscorlib]System.Predicate`1<object> handle,
                            [opt] object data) cil managed
  {
    .param [2] = nullref
    // Code size       15 (0xf)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      class [mscorlib]System.Predicate`1<object> DataManager.MessageWindow::mCloseButtonEventHandler
    IL_0007:  ldarg.0
    IL_0008:  ldarg.2
    IL_0009:  stfld      object DataManager.MessageWindow::mCloseButtonEventData
    IL_000e:  ret
  } // end of method MessageWindow::CloseButtonHandle

  .method public hidebysig instance void 
          CloseButtonHandle(class [mscorlib]System.EventHandler handle,
                            [opt] object data) cil managed
  {
    .param [2] = nullref
    // Code size       39 (0x27)
    .maxstack  3
    .locals init (class DataManager.MessageWindow/'<>c__DisplayClass48_0' V_0)
    IL_0000:  newobj     instance void DataManager.MessageWindow/'<>c__DisplayClass48_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      class [mscorlib]System.EventHandler DataManager.MessageWindow/'<>c__DisplayClass48_0'::handle
    IL_000d:  ldarg.0
    IL_000e:  ldloc.0
    IL_000f:  ldftn      instance bool DataManager.MessageWindow/'<>c__DisplayClass48_0'::'<CloseButtonHandle>b__0'(object)
    IL_0015:  newobj     instance void class [mscorlib]System.Predicate`1<object>::.ctor(object,
                                                                                         native int)
    IL_001a:  stfld      class [mscorlib]System.Predicate`1<object> DataManager.MessageWindow::mCloseButtonEventHandler
    IL_001f:  ldarg.0
    IL_0020:  ldarg.2
    IL_0021:  stfld      object DataManager.MessageWindow::mCloseButtonEventData
    IL_0026:  ret
  } // end of method MessageWindow::CloseButtonHandle

  .method private hidebysig instance void 
          HandleMouseDrag(object sender,
                          class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       43 (0x2b)
    .maxstack  2
    IL_0000:  ldarg.0
    IL_0001:  call       instance bool DataManager.MessageWindow::get_IsDraggable()
    IL_0006:  brfalse.s  IL_002a

    IL_0008:  ldarg.2
    IL_0009:  callvirt   instance object [PresentationCore]System.Windows.RoutedEventArgs::get_OriginalSource()
    IL_000e:  callvirt   instance class [mscorlib]System.Type [mscorlib]System.Object::GetType()
    IL_0013:  ldtoken    ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_0018:  call       class [mscorlib]System.Type [mscorlib]System.Type::GetTypeFromHandle(valuetype [mscorlib]System.RuntimeTypeHandle)
    IL_001d:  beq.s      IL_002a

    .try
    {
      IL_001f:  ldarg.0
      IL_0020:  call       instance void [PresentationFramework]System.Windows.Window::DragMove()
      IL_0025:  leave.s    IL_002a

    }  // end .try
    catch [mscorlib]System.Object 
    {
      IL_0027:  pop
      IL_0028:  leave.s    IL_002a

    }  // end handler
    IL_002a:  ret
  } // end of method MessageWindow::HandleMouseDrag

  .method public hidebysig instance void 
          AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors color,
                    string text,
                    class [mscorlib]System.EventHandler handle,
                    [opt] string image,
                    [opt] bool ChangeImageAlignment,
                    [opt] object data,
                    [opt] bool isEnabled) cil managed
  {
    .param [4] = nullref
    .param [5] = bool(false)
    .param [6] = nullref
    .param [7] = bool(true)
    // Code size       24 (0x18)
    .maxstack  9
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  newobj     instance void ['VP-Common']VPhantom.Common.CustomButton::.ctor(valuetype ['VP-Common']VPhantom.Common.ButtonColors)
    IL_0007:  ldarg.1
    IL_0008:  ldarg.2
    IL_0009:  ldarg.3
    IL_000a:  ldarg.s    image
    IL_000c:  ldarg.s    ChangeImageAlignment
    IL_000e:  ldarg.s    data
    IL_0010:  ldarg.s    isEnabled
    IL_0012:  call       instance void DataManager.MessageWindow::AddButtonInUI(class ['VP-Common']VPhantom.Common.CustomButton,
                                                                                valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                string,
                                                                                class [mscorlib]System.EventHandler,
                                                                                string,
                                                                                bool,
                                                                                object,
                                                                                bool)
    IL_0017:  ret
  } // end of method MessageWindow::AddButton

  .method public hidebysig instance void 
          AddButtonInUI(class ['VP-Common']VPhantom.Common.CustomButton button,
                        valuetype ['VP-Common']VPhantom.Common.ButtonColors color,
                        string text,
                        class [mscorlib]System.EventHandler handle,
                        string image,
                        bool ChangeImageAlignment,
                        object data,
                        bool isEnabled) cil managed
  {
    // Code size       290 (0x122)
    .maxstack  5
    IL_0000:  ldarg.1
    IL_0001:  brfalse    IL_00f9

    IL_0006:  ldarg.0
    IL_0007:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton1
    IL_000c:  brtrue.s   IL_0017

    IL_000e:  ldarg.0
    IL_000f:  ldarg.1
    IL_0010:  stfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton1
    IL_0015:  br.s       IL_004d

    IL_0017:  ldarg.0
    IL_0018:  ldarg.1
    IL_0019:  stfld      class ['VP-Common']VPhantom.Common.CustomButton DataManager.MessageWindow::mButton2
    IL_001e:  ldarg.1
    IL_001f:  ldc.r8     15.
    IL_0028:  ldc.r8     0.0
    IL_0031:  ldc.r8     0.0
    IL_003a:  ldc.r8     0.0
    IL_0043:  newobj     instance void [PresentationFramework]System.Windows.Thickness::.ctor(float64,
                                                                                              float64,
                                                                                              float64,
                                                                                              float64)
    IL_0048:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Margin(valuetype [PresentationFramework]System.Windows.Thickness)
    IL_004d:  ldarg.1
    IL_004e:  ldarg.s    isEnabled
    IL_0050:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_IsEnabled(bool)
    IL_0055:  ldarg.1
    IL_0056:  ldarg.0
    IL_0057:  ldftn      instance void DataManager.MessageWindow::Button_Click(object,
                                                                               class [PresentationCore]System.Windows.RoutedEventArgs)
    IL_005d:  newobj     instance void [PresentationCore]System.Windows.RoutedEventHandler::.ctor(object,
                                                                                                  native int)
    IL_0062:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.ButtonBase::add_Click(class [PresentationCore]System.Windows.RoutedEventHandler)
    IL_0067:  ldarg.1
    IL_0068:  ldc.r8     100.
    IL_0071:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MinWidth(float64)
    IL_0076:  ldarg.1
    IL_0077:  ldc.i4.0
    IL_0078:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_007d:  ldarg.1
    IL_007e:  ldarg.3
    IL_007f:  call       void ['VP-Common']VPhantom.Common.VPhantomUIBinding::Bind(class [PresentationFramework]System.Windows.Controls.Button,
                                                                                       string)
    IL_0084:  ldarg.s    image
    IL_0086:  brfalse.s  IL_00f9

    IL_0088:  ldarg.1
    IL_0089:  ldarg.s    image
    IL_008b:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomButton::set_ImageName(string)
    IL_0090:  ldarg.1
    IL_0091:  ldc.r8     0.0
    IL_009a:  ldc.r8     6.
    IL_00a3:  ldc.r8     5.
    IL_00ac:  ldc.r8     6.
    IL_00b5:  newobj     instance void [PresentationFramework]System.Windows.Thickness::.ctor(float64,
                                                                                              float64,
                                                                                              float64,
                                                                                              float64)
    IL_00ba:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomButton::set_ImageMargin(valuetype [PresentationFramework]System.Windows.Thickness)
    IL_00bf:  ldarg.s    ChangeImageAlignment
    IL_00c1:  brfalse.s  IL_00f9

    IL_00c3:  ldarg.1
    IL_00c4:  ldc.i4.1
    IL_00c5:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomButton::set_ImageOrder(valuetype ['VP-Common']VPhantom.Common.ButtonImageOrder)
    IL_00ca:  ldarg.1
    IL_00cb:  ldc.r8     5.
    IL_00d4:  ldc.r8     6.
    IL_00dd:  ldc.r8     0.0
    IL_00e6:  ldc.r8     6.
    IL_00ef:  newobj     instance void [PresentationFramework]System.Windows.Thickness::.ctor(float64,
                                                                                              float64,
                                                                                              float64,
                                                                                              float64)
    IL_00f4:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomButton::set_ImageMargin(valuetype [PresentationFramework]System.Windows.Thickness)
    IL_00f9:  ldarg.0
    IL_00fa:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_00ff:  callvirt   instance class [PresentationFramework]System.Windows.Controls.UIElementCollection [PresentationFramework]System.Windows.Controls.Panel::get_Children()
    IL_0104:  ldarg.1
    IL_0105:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.UIElementCollection::Add(class [PresentationCore]System.Windows.UIElement)
    IL_010a:  pop
    IL_010b:  ldarg.0
    IL_010c:  ldfld      class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> DataManager.MessageWindow::mDictActions
    IL_0111:  ldarg.1
    IL_0112:  ldarg.2
    IL_0113:  ldarg.s    handle
    IL_0115:  ldarg.s    data
    IL_0117:  newobj     instance void class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>::.ctor(!0,
                                                                                                                                                                                             !1,
                                                                                                                                                                                             !2)
    IL_011c:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>>::Add(!0,
                                                                                                                                                                                                                                                           !1)
    IL_0121:  ret
  } // end of method MessageWindow::AddButtonInUI

  .method public hidebysig instance void 
          AddHyperLinkInUI(string text,
                           class [System]System.Uri navigateUri,
                           class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler handle) cil managed
  {
    // Code size       109 (0x6d)
    .maxstack  3
    .locals init (class [PresentationFramework]System.Windows.Documents.Hyperlink V_0)
    IL_0000:  ldarg.1
    IL_0001:  newobj     instance void [PresentationFramework]System.Windows.Documents.Run::.ctor(string)
    IL_0006:  newobj     instance void [PresentationFramework]System.Windows.Documents.Hyperlink::.ctor(class [PresentationFramework]System.Windows.Documents.Inline)
    IL_000b:  dup
    IL_000c:  ldarg.2
    IL_000d:  callvirt   instance void [PresentationFramework]System.Windows.Documents.Hyperlink::set_NavigateUri(class [System]System.Uri)
    IL_0012:  stloc.0
    IL_0013:  ldloc.0
    IL_0014:  ldarg.3
    IL_0015:  ldftn      instance void [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler::Invoke(object,
                                                                                                                            class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs)
    IL_001b:  newobj     instance void [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler::.ctor(object,
                                                                                                                           native int)
    IL_0020:  callvirt   instance void [PresentationFramework]System.Windows.Documents.Hyperlink::add_RequestNavigate(class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler)
    IL_0025:  ldloc.0
    IL_0026:  ldstr      "#047CD2"
    IL_002b:  call       object [PresentationCore]System.Windows.Media.ColorConverter::ConvertFromString(string)
    IL_0030:  unbox.any  [PresentationCore]System.Windows.Media.Color
    IL_0035:  newobj     instance void [PresentationCore]System.Windows.Media.SolidColorBrush::.ctor(valuetype [PresentationCore]System.Windows.Media.Color)
    IL_003a:  callvirt   instance void [PresentationFramework]System.Windows.Documents.TextElement::set_Foreground(class [PresentationCore]System.Windows.Media.Brush)
    IL_003f:  ldarg.0
    IL_0040:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mUrlTextBlock
    IL_0045:  callvirt   instance class [PresentationFramework]System.Windows.Documents.InlineCollection [PresentationFramework]System.Windows.Controls.TextBlock::get_Inlines()
    IL_004a:  callvirt   instance void class [PresentationFramework]System.Windows.Documents.TextElementCollection`1<class [PresentationFramework]System.Windows.Documents.Inline>::Clear()
    IL_004f:  ldarg.0
    IL_0050:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mUrlTextBlock
    IL_0055:  callvirt   instance class [PresentationFramework]System.Windows.Documents.InlineCollection [PresentationFramework]System.Windows.Controls.TextBlock::get_Inlines()
    IL_005a:  ldloc.0
    IL_005b:  callvirt   instance void class [PresentationFramework]System.Windows.Documents.TextElementCollection`1<class [PresentationFramework]System.Windows.Documents.Inline>::Add(!0)
    IL_0060:  ldarg.0
    IL_0061:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mUrlTextBlock
    IL_0066:  ldc.i4.0
    IL_0067:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_006c:  ret
  } // end of method MessageWindow::AddHyperLinkInUI

  .method public hidebysig instance void 
          Button_Click(object sender,
                       class [PresentationCore]System.Windows.RoutedEventArgs e) cil managed
  {
    // Code size       93 (0x5d)
    .maxstack  3
    IL_0000:  ldarg.0
    IL_0001:  ldarg.0
    IL_0002:  ldfld      class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> DataManager.MessageWindow::mDictActions
    IL_0007:  ldarg.1
    IL_0008:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>>::get_Item(!0)
    IL_000d:  callvirt   instance !0 class ['VP-Common']VPhantom.Common.Tuple`1<valuetype ['VP-Common']VPhantom.Common.ButtonColors>::get_Item1()
    IL_0012:  call       instance void DataManager.MessageWindow::set_ClickedButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors)
    IL_0017:  ldarg.0
    IL_0018:  ldfld      class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> DataManager.MessageWindow::mDictActions
    IL_001d:  ldarg.1
    IL_001e:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>>::get_Item(!0)
    IL_0023:  callvirt   instance !1 class ['VP-Common']VPhantom.Common.Tuple`2<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler>::get_Item2()
    IL_0028:  brfalse.s  IL_0056

    IL_002a:  ldarg.0
    IL_002b:  ldfld      class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> DataManager.MessageWindow::mDictActions
    IL_0030:  ldarg.1
    IL_0031:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>>::get_Item(!0)
    IL_0036:  callvirt   instance !1 class ['VP-Common']VPhantom.Common.Tuple`2<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler>::get_Item2()
    IL_003b:  ldarg.0
    IL_003c:  ldfld      class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>> DataManager.MessageWindow::mDictActions
    IL_0041:  ldarg.1
    IL_0042:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<object,class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>>::get_Item(!0)
    IL_0047:  callvirt   instance !2 class ['VP-Common']VPhantom.Common.Tuple`3<valuetype ['VP-Common']VPhantom.Common.ButtonColors,class [mscorlib]System.EventHandler,object>::get_Item3()
    IL_004c:  newobj     instance void [mscorlib]System.EventArgs::.ctor()
    IL_0051:  callvirt   instance void [mscorlib]System.EventHandler::Invoke(object,
                                                                             class [mscorlib]System.EventArgs)
    IL_0056:  ldarg.0
    IL_0057:  call       instance void DataManager.MessageWindow::CloseWindow()
    IL_005c:  ret
  } // end of method MessageWindow::Button_Click

  .method private hidebysig instance void 
          Close_PreviewMouseLeftButtonUp(object sender,
                                         class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       35 (0x23)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [mscorlib]System.Predicate`1<object> DataManager.MessageWindow::mCloseButtonEventHandler
    IL_0006:  brfalse.s  IL_001c

    IL_0008:  ldarg.0
    IL_0009:  ldfld      class [mscorlib]System.Predicate`1<object> DataManager.MessageWindow::mCloseButtonEventHandler
    IL_000e:  ldarg.0
    IL_000f:  ldfld      object DataManager.MessageWindow::mCloseButtonEventData
    IL_0014:  callvirt   instance bool class [mscorlib]System.Predicate`1<object>::Invoke(!0)
    IL_0019:  brfalse.s  IL_001c

    IL_001b:  ret

    IL_001c:  ldarg.0
    IL_001d:  call       instance void DataManager.MessageWindow::CloseWindow()
    IL_0022:  ret
  } // end of method MessageWindow::Close_PreviewMouseLeftButtonUp

  .method public hidebysig instance void 
          CloseWindow() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Window::Close()
    IL_0006:  ret
  } // end of method MessageWindow::CloseWindow

  .method private hidebysig instance void 
          Minimize_PreviewMouseLeftButtonUp(object sender,
                                            class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       27 (0x1b)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance class [mscorlib]System.EventHandler DataManager.MessageWindow::get_MinimizeEventHandler()
    IL_0006:  dup
    IL_0007:  brtrue.s   IL_000c

    IL_0009:  pop
    IL_000a:  br.s       IL_0013

    IL_000c:  ldarg.0
    IL_000d:  ldnull
    IL_000e:  callvirt   instance void [mscorlib]System.EventHandler::Invoke(object,
                                                                             class [mscorlib]System.EventArgs)
    IL_0013:  ldarg.0
    IL_0014:  ldc.i4.1
    IL_0015:  call       instance void [PresentationFramework]System.Windows.Window::set_WindowState(valuetype [PresentationFramework]System.Windows.WindowState)
    IL_001a:  ret
  } // end of method MessageWindow::Minimize_PreviewMouseLeftButtonUp

  .method public hidebysig instance void 
          AddBulletInBody(string text) cil managed
  {
    // Code size       236 (0xec)
    .maxstack  5
    .locals init (class [PresentationFramework]System.Windows.Shapes.Ellipse V_0,
             class [PresentationFramework]System.Windows.Controls.TextBlock V_1,
             class [PresentationFramework]System.Windows.Controls.Primitives.BulletDecorator V_2)
    IL_0000:  newobj     instance void [PresentationFramework]System.Windows.Shapes.Ellipse::.ctor()
    IL_0005:  dup
    IL_0006:  ldc.r8     9.
    IL_000f:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Width(float64)
    IL_0014:  dup
    IL_0015:  ldc.r8     9.
    IL_001e:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Height(float64)
    IL_0023:  dup
    IL_0024:  ldc.i4.1
    IL_0025:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_VerticalAlignment(valuetype [PresentationFramework]System.Windows.VerticalAlignment)
    IL_002a:  stloc.0
    IL_002b:  ldloc.0
    IL_002c:  ldsfld     class [WindowsBase]System.Windows.DependencyProperty [PresentationFramework]System.Windows.Shapes.Shape::FillProperty
    IL_0031:  ldstr      "ContextMenuItemForegroundDimColor"
    IL_0036:  call       void ['VP-Common']VPhantom.Common.VPhantomUIBinding::BindColor(class [WindowsBase]System.Windows.DependencyObject,
                                                                                            class [WindowsBase]System.Windows.DependencyProperty,
                                                                                            string)
    IL_003b:  newobj     instance void [PresentationFramework]System.Windows.Controls.TextBlock::.ctor()
    IL_0040:  dup
    IL_0041:  ldc.r8     18.
    IL_004a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_FontSize(float64)
    IL_004f:  dup
    IL_0050:  ldc.r8     300.
    IL_0059:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MaxWidth(float64)
    IL_005e:  dup
    IL_005f:  call       valuetype [PresentationCore]System.Windows.FontWeight [PresentationCore]System.Windows.FontWeights::get_Regular()
    IL_0064:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_FontWeight(valuetype [PresentationCore]System.Windows.FontWeight)
    IL_0069:  stloc.1
    IL_006a:  ldloc.1
    IL_006b:  ldsfld     class [WindowsBase]System.Windows.DependencyProperty [PresentationFramework]System.Windows.Controls.Control::ForegroundProperty
    IL_0070:  ldstr      "ContextMenuItemForegroundDimColor"
    IL_0075:  call       void ['VP-Common']VPhantom.Common.VPhantomUIBinding::BindColor(class [WindowsBase]System.Windows.DependencyObject,
                                                                                            class [WindowsBase]System.Windows.DependencyProperty,
                                                                                            string)
    IL_007a:  ldloc.1
    IL_007b:  ldc.i4.2
    IL_007c:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_TextWrapping(valuetype [PresentationCore]System.Windows.TextWrapping)
    IL_0081:  ldloc.1
    IL_0082:  ldarg.1
    IL_0083:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0088:  ldloc.1
    IL_0089:  ldc.i4.0
    IL_008a:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_HorizontalAlignment(valuetype [PresentationFramework]System.Windows.HorizontalAlignment)
    IL_008f:  ldloc.1
    IL_0090:  ldc.i4.1
    IL_0091:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_VerticalAlignment(valuetype [PresentationFramework]System.Windows.VerticalAlignment)
    IL_0096:  ldloc.1
    IL_0097:  ldc.r8     0.0
    IL_00a0:  ldc.r8     0.0
    IL_00a9:  ldc.r8     0.0
    IL_00b2:  ldc.r8     10.
    IL_00bb:  newobj     instance void [PresentationFramework]System.Windows.Thickness::.ctor(float64,
                                                                                              float64,
                                                                                              float64,
                                                                                              float64)
    IL_00c0:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_Margin(valuetype [PresentationFramework]System.Windows.Thickness)
    IL_00c5:  newobj     instance void [PresentationFramework]System.Windows.Controls.Primitives.BulletDecorator::.ctor()
    IL_00ca:  dup
    IL_00cb:  ldloc.0
    IL_00cc:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.BulletDecorator::set_Bullet(class [PresentationCore]System.Windows.UIElement)
    IL_00d1:  dup
    IL_00d2:  ldloc.1
    IL_00d3:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Decorator::set_Child(class [PresentationCore]System.Windows.UIElement)
    IL_00d8:  stloc.2
    IL_00d9:  ldarg.0
    IL_00da:  ldfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mBodyTextStackPanel
    IL_00df:  callvirt   instance class [PresentationFramework]System.Windows.Controls.UIElementCollection [PresentationFramework]System.Windows.Controls.Panel::get_Children()
    IL_00e4:  ldloc.2
    IL_00e5:  callvirt   instance int32 [PresentationFramework]System.Windows.Controls.UIElementCollection::Add(class [PresentationCore]System.Windows.UIElement)
    IL_00ea:  pop
    IL_00eb:  ret
  } // end of method MessageWindow::AddBulletInBody

  .method private hidebysig instance void 
          mMessageIcon_IsVisibleChanged(object _1,
                                        valuetype [WindowsBase]System.Windows.DependencyPropertyChangedEventArgs _2) cil managed
  {
    // Code size       59 (0x3b)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mMessageIcon
    IL_0006:  callvirt   instance valuetype [PresentationCore]System.Windows.Visibility [PresentationCore]System.Windows.UIElement::get_Visibility()
    IL_000b:  brtrue.s   IL_0029

    IL_000d:  ldarg.0
    IL_000e:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mTitleGrid
    IL_0013:  ldarg.0
    IL_0014:  call       instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    IL_0019:  ldc.r8     85.
    IL_0022:  add
    IL_0023:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MaxWidth(float64)
    IL_0028:  ret

    IL_0029:  ldarg.0
    IL_002a:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mTitleGrid
    IL_002f:  ldarg.0
    IL_0030:  call       instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    IL_0035:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::set_MaxWidth(float64)
    IL_003a:  ret
  } // end of method MessageWindow::mMessageIcon_IsVisibleChanged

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
    IL_0001:  ldfld      bool DataManager.MessageWindow::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool DataManager.MessageWindow::_contentLoaded
    IL_0010:  ldstr      "/VP-DataManager;component/messagewindow.xaml"
    IL_0015:  ldc.i4.2
    IL_0016:  newobj     instance void [System]System.Uri::.ctor(string,
                                                                 valuetype [System]System.UriKind)
    IL_001b:  stloc.0
    IL_001c:  ldarg.0
    IL_001d:  ldloc.0
    IL_001e:  call       void [PresentationFramework]System.Windows.Application::LoadComponent(object,
                                                                                               class [System]System.Uri)
    IL_0023:  ret
  } // end of method MessageWindow::InitializeComponent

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
    // Code size       328 (0x148)
    .maxstack  3
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.1
    IL_0002:  sub
    IL_0003:  switch     ( 
                          IL_0045,
                          IL_0052,
                          IL_0076,
                          IL_0083,
                          IL_0090,
                          IL_009d,
                          IL_00c1,
                          IL_00e5,
                          IL_00f2,
                          IL_00ff,
                          IL_010c,
                          IL_0119,
                          IL_0126,
                          IL_0133)
    IL_0040:  br         IL_0140

    IL_0045:  ldarg.0
    IL_0046:  ldarg.2
    IL_0047:  castclass  [PresentationFramework]System.Windows.Controls.Border
    IL_004c:  stfld      class [PresentationFramework]System.Windows.Controls.Border DataManager.MessageWindow::mMaskBorder
    IL_0051:  ret

    IL_0052:  ldarg.0
    IL_0053:  ldarg.2
    IL_0054:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_0059:  stfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mParentGrid
    IL_005e:  ldarg.0
    IL_005f:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mParentGrid
    IL_0064:  ldarg.0
    IL_0065:  ldftn      instance void DataManager.MessageWindow::HandleMouseDrag(object,
                                                                                  class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_006b:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0070:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_MouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_0075:  ret

    IL_0076:  ldarg.0
    IL_0077:  ldarg.2
    IL_0078:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_007d:  stfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mTitleGrid
    IL_0082:  ret

    IL_0083:  ldarg.0
    IL_0084:  ldarg.2
    IL_0085:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_008a:  stfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mTitleIcon
    IL_008f:  ret

    IL_0090:  ldarg.0
    IL_0091:  ldarg.2
    IL_0092:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0097:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mHeaderText
    IL_009c:  ret

    IL_009d:  ldarg.0
    IL_009e:  ldarg.2
    IL_009f:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_00a4:  stfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_00a9:  ldarg.0
    IL_00aa:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mCustomMessageBoxCloseButton
    IL_00af:  ldarg.0
    IL_00b0:  ldftn      instance void DataManager.MessageWindow::Close_PreviewMouseLeftButtonUp(object,
                                                                                                 class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_00b6:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_00bb:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_00c0:  ret

    IL_00c1:  ldarg.0
    IL_00c2:  ldarg.2
    IL_00c3:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_00c8:  stfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mMessageIcon
    IL_00cd:  ldarg.0
    IL_00ce:  ldfld      class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::mMessageIcon
    IL_00d3:  ldarg.0
    IL_00d4:  ldftn      instance void DataManager.MessageWindow::mMessageIcon_IsVisibleChanged(object,
                                                                                                valuetype [WindowsBase]System.Windows.DependencyPropertyChangedEventArgs)
    IL_00da:  newobj     instance void [WindowsBase]System.Windows.DependencyPropertyChangedEventHandler::.ctor(object,
                                                                                                                native int)
    IL_00df:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_IsVisibleChanged(class [WindowsBase]System.Windows.DependencyPropertyChangedEventHandler)
    IL_00e4:  ret

    IL_00e5:  ldarg.0
    IL_00e6:  ldarg.2
    IL_00e7:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_00ec:  stfld      class [PresentationFramework]System.Windows.Controls.Grid DataManager.MessageWindow::mTextBlockGrid
    IL_00f1:  ret

    IL_00f2:  ldarg.0
    IL_00f3:  ldarg.2
    IL_00f4:  castclass  [PresentationFramework]System.Windows.Controls.StackPanel
    IL_00f9:  stfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mBodyTextStackPanel
    IL_00fe:  ret

    IL_00ff:  ldarg.0
    IL_0100:  ldarg.2
    IL_0101:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0106:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mBodyTextBlockTitle
    IL_010b:  ret

    IL_010c:  ldarg.0
    IL_010d:  ldarg.2
    IL_010e:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0113:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mBodyTextBlock
    IL_0118:  ret

    IL_0119:  ldarg.0
    IL_011a:  ldarg.2
    IL_011b:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_0120:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::mUrlTextBlock
    IL_0125:  ret

    IL_0126:  ldarg.0
    IL_0127:  ldarg.2
    IL_0128:  castclass  [PresentationFramework]System.Windows.Documents.Hyperlink
    IL_012d:  stfld      class [PresentationFramework]System.Windows.Documents.Hyperlink DataManager.MessageWindow::mUrlLink
    IL_0132:  ret

    IL_0133:  ldarg.0
    IL_0134:  ldarg.2
    IL_0135:  castclass  [PresentationFramework]System.Windows.Controls.StackPanel
    IL_013a:  stfld      class [PresentationFramework]System.Windows.Controls.StackPanel DataManager.MessageWindow::mStackPanel
    IL_013f:  ret

    IL_0140:  ldarg.0
    IL_0141:  ldc.i4.1
    IL_0142:  stfld      bool DataManager.MessageWindow::_contentLoaded
    IL_0147:  ret
  } // end of method MessageWindow::System.Windows.Markup.IComponentConnector.Connect

  .property instance class [mscorlib]System.EventHandler
          MinimizeEventHandler()
  {
    .get instance class [mscorlib]System.EventHandler DataManager.MessageWindow::get_MinimizeEventHandler()
    .set instance void DataManager.MessageWindow::set_MinimizeEventHandler(class [mscorlib]System.EventHandler)
  } // end of property MessageWindow::MinimizeEventHandler
  .property instance valuetype ['VP-Common']VPhantom.Common.ButtonColors
          ClickedButton()
  {
    .get instance valuetype ['VP-Common']VPhantom.Common.ButtonColors DataManager.MessageWindow::get_ClickedButton()
    .set instance void DataManager.MessageWindow::set_ClickedButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors)
  } // end of property MessageWindow::ClickedButton
  .property instance float64 ContentMaxWidth()
  {
    .get instance float64 DataManager.MessageWindow::get_ContentMaxWidth()
    .set instance void DataManager.MessageWindow::set_ContentMaxWidth(float64)
  } // end of property MessageWindow::ContentMaxWidth
  .property instance bool IsWindowClosable()
  {
    .set instance void DataManager.MessageWindow::set_IsWindowClosable(bool)
  } // end of property MessageWindow::IsWindowClosable
  .property instance bool IsWindowCloseButtonDisabled()
  {
    .set instance void DataManager.MessageWindow::set_IsWindowCloseButtonDisabled(bool)
  } // end of property MessageWindow::IsWindowCloseButtonDisabled
  .property instance string ImageName()
  {
    .set instance void DataManager.MessageWindow::set_ImageName(string)
  } // end of property MessageWindow::ImageName
  .property instance bool IsWithoutButtons()
  {
    .set instance void DataManager.MessageWindow::set_IsWithoutButtons(bool)
  } // end of property MessageWindow::IsWithoutButtons
  .property instance class [PresentationFramework]System.Windows.Controls.TextBlock
          TitleTextBlock()
  {
    .get instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_TitleTextBlock()
  } // end of property MessageWindow::TitleTextBlock
  .property instance class ['VP-Common']VPhantom.Common.CustomPictureBox
          MessageIcon()
  {
    .get instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
  } // end of property MessageWindow::MessageIcon
  .property instance class [PresentationFramework]System.Windows.Controls.TextBlock
          BodyTextBlockTitle()
  {
    .get instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
  } // end of property MessageWindow::BodyTextBlockTitle
  .property instance class [PresentationFramework]System.Windows.Controls.TextBlock
          BodyTextBlock()
  {
    .get instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
  } // end of property MessageWindow::BodyTextBlock
  .property instance class [PresentationFramework]System.Windows.Controls.TextBlock
          UrlTextBlock()
  {
    .get instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_UrlTextBlock()
  } // end of property MessageWindow::UrlTextBlock
  .property instance class [PresentationFramework]System.Windows.Documents.Hyperlink
          UrlLink()
  {
    .get instance class [PresentationFramework]System.Windows.Documents.Hyperlink DataManager.MessageWindow::get_UrlLink()
  } // end of property MessageWindow::UrlLink
  .property instance class ['VP-Common']VPhantom.Common.CustomPictureBox
          CloseButton()
  {
    .get instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_CloseButton()
  } // end of property MessageWindow::CloseButton
  .property instance bool IsDraggable()
  {
    .get instance bool DataManager.MessageWindow::get_IsDraggable()
    .set instance void DataManager.MessageWindow::set_IsDraggable(bool)
  } // end of property MessageWindow::IsDraggable
} // end of class DataManager.MessageWindow

.class public auto ansi beforefieldinit VPhantom.hyperDroid.DataManager.App
       extends [PresentationFramework]System.Windows.Application
       implements [WindowsBase]System.Windows.Markup.IComponentConnector
{
  .field private bool _contentLoaded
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
    IL_0001:  ldfld      bool VPhantom.hyperDroid.DataManager.App::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool VPhantom.hyperDroid.DataManager.App::_contentLoaded
    IL_0010:  ldstr      "/VP-DataManager;component/app.xaml"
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
    IL_0002:  stfld      bool VPhantom.hyperDroid.DataManager.App::_contentLoaded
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

} // end of class VPhantom.hyperDroid.DataManager.App

.class public auto ansi beforefieldinit VPhantom.DataManager.App
       extends [PresentationFramework]System.Windows.Application
{
  .class auto ansi nested public beforefieldinit Opt
         extends ['VP-Common']VPhantom.Common.GetOpt
  {
    .field public bool restore
    .field public bool backup
    .field public string path
    .field public string 'instance'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       18 (0x12)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldstr      "Nougat32"
      IL_0006:  stfld      string VPhantom.DataManager.App/Opt::'instance'
      IL_000b:  ldarg.0
      IL_000c:  call       instance void ['VP-Common']VPhantom.Common.GetOpt::.ctor()
      IL_0011:  ret
    } // end of method Opt::.ctor

  } // end of class Opt

  .field public static class VPhantom.DataManager.App/Opt sOpt
  .field public static class [mscorlib]System.Threading.Mutex sDataManagerLock
  .field public static class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> sBackUpInfoDict
  .method public hidebysig static void  Main(string[] args) cil managed
  {
    .entrypoint
    .custom instance void [mscorlib]System.STAThreadAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       79 (0x4f)
    .maxstack  4
    IL_0000:  call       void ['VP-Common']VPhantom.Common.SecurityProtocolTypeExtensions::SetSecurityProtocol()
    IL_0005:  call       void VPhantom.DataManager.App::InitExceptionHandlers()
    IL_000a:  newobj     instance void VPhantom.DataManager.App/Opt::.ctor()
    IL_000f:  stsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_0014:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_0019:  ldarg.0
    IL_001a:  callvirt   instance void ['VP-Common']VPhantom.Common.GetOpt::Parse(string[])
    IL_001f:  newobj     instance void VPhantom.DataManager.App::.ctor()
    IL_0024:  dup
    IL_0025:  ldnull
    IL_0026:  ldftn      void VPhantom.DataManager.App::Application_Startup(object,
                                                                              class [PresentationFramework]System.Windows.StartupEventArgs)
    IL_002c:  newobj     instance void [PresentationFramework]System.Windows.StartupEventHandler::.ctor(object,
                                                                                                        native int)
    IL_0031:  callvirt   instance void [PresentationFramework]System.Windows.Application::add_Startup(class [PresentationFramework]System.Windows.StartupEventHandler)
    IL_0036:  dup
    IL_0037:  ldnull
    IL_0038:  ldftn      void VPhantom.DataManager.App::Application_Exit(object,
                                                                           class [PresentationFramework]System.Windows.ExitEventArgs)
    IL_003e:  newobj     instance void [PresentationFramework]System.Windows.ExitEventHandler::.ctor(object,
                                                                                                     native int)
    IL_0043:  callvirt   instance void [PresentationFramework]System.Windows.Application::add_Exit(class [PresentationFramework]System.Windows.ExitEventHandler)
    IL_0048:  callvirt   instance int32 [PresentationFramework]System.Windows.Application::Run()
    IL_004d:  pop
    IL_004e:  ret
  } // end of method App::Main

  .method public hidebysig static void  Application_Startup(object sender,
                                                            class [PresentationFramework]System.Windows.StartupEventArgs ev) cil managed
  {
    // Code size       70 (0x46)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0)
    IL_0000:  call       void VPhantom.DataManager.App::CheckIfAlreadyRunning()
    .try
    {
      IL_0005:  ldstr      "DataManager"
      IL_000a:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::ApiInit(string)
      IL_000f:  pop
      IL_0010:  leave.s    IL_003b

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0012:  stloc.0
      IL_0013:  ldstr      "Error in BridgeApiInit -> DataManager. Ex: {0}, return code: {1}"
      IL_0018:  ldc.i4.2
      IL_0019:  newarr     [mscorlib]System.Object
      IL_001e:  dup
      IL_001f:  ldc.i4.0
      IL_0020:  ldloc.0
      IL_0021:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_0026:  stelem.ref
      IL_0027:  dup
      IL_0028:  ldc.i4.1
      IL_0029:  call       int32 ['VP-Common']VPhantom.Common.BridgeApis::get_BridgeApiInitReturnCode()
      IL_002e:  box        [mscorlib]System.Int32
      IL_0033:  stelem.ref
      IL_0034:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_0039:  leave.s    IL_003b

    }  // end handler
    IL_003b:  newobj     instance void VPhantom.DataManager.ProgressWindow::.ctor()
    IL_0040:  call       void VPhantom.DataManager.App::StartingProgressWindow(class VPhantom.DataManager.ProgressWindow)
    IL_0045:  ret
  } // end of method App::Application_Startup

  .method private hidebysig static void  CheckIfAlreadyRunning() cil managed
  {
    // Code size       48 (0x30)
    .maxstack  8
    IL_0000:  ldstr      "Global\\VPhantom_DataManager_Lock"
    IL_0005:  ldsflda    class [mscorlib]System.Threading.Mutex VPhantom.DataManager.App::sDataManagerLock
    IL_000a:  call       bool ['VP-Common']VPhantom.Common.ProcessUtils::CheckAlreadyRunningAndTakeLock(string,
                                                                                                          class [mscorlib]System.Threading.Mutex&)
    IL_000f:  brfalse.s  IL_002f

    IL_0011:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::GetCurrentProcess()
    IL_0016:  callvirt   instance string [System]System.Diagnostics.Process::get_ProcessName()
    IL_001b:  ldstr      " already running"
    IL_0020:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0025:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_002a:  call       void VPhantom.DataManager.App::ExitApplication()
    IL_002f:  ret
  } // end of method App::CheckIfAlreadyRunning

  .method private hidebysig static void  ShowWindow(class VPhantom.DataManager.ProgressWindow progress) cil managed
  {
    // Code size       42 (0x2a)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.0
    IL_0002:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0007:  ldarg.0
    IL_0008:  callvirt   instance void [PresentationFramework]System.Windows.Window::Show()
    IL_000d:  ldarg.0
    IL_000e:  callvirt   instance void [PresentationFramework]System.Windows.FrameworkElement::BringIntoView()
    IL_0013:  ldarg.0
    IL_0014:  callvirt   instance bool [PresentationFramework]System.Windows.Window::get_Topmost()
    IL_0019:  brtrue.s   IL_0029

    IL_001b:  ldarg.0
    IL_001c:  ldc.i4.1
    IL_001d:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Topmost(bool)
    IL_0022:  ldarg.0
    IL_0023:  ldc.i4.0
    IL_0024:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Topmost(bool)
    IL_0029:  ret
  } // end of method App::ShowWindow

  .method private hidebysig static void  StartingProgressWindow(class VPhantom.DataManager.ProgressWindow progressWindow) cil managed
  {
    // Code size       102 (0x66)
    .maxstack  4
    .locals init (string V_0)
    IL_0000:  ldarg.0
    IL_0001:  call       void VPhantom.DataManager.App::ShowWindow(class VPhantom.DataManager.ProgressWindow)
    IL_0006:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_DataDir()
    IL_000b:  stloc.0
    IL_000c:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_0011:  ldfld      bool VPhantom.DataManager.App/Opt::restore
    IL_0016:  brfalse.s  IL_0039

    IL_0018:  ldarg.0
    IL_0019:  newobj     instance void VPhantom.DataManager.Restore::.ctor(class VPhantom.DataManager.ProgressWindow)
    IL_001e:  ldloc.0
    IL_001f:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_0024:  ldfld      string VPhantom.DataManager.App/Opt::path
    IL_0029:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_002e:  ldfld      string VPhantom.DataManager.App/Opt::'instance'
    IL_0033:  callvirt   instance void VPhantom.DataManager.Restore::RestoreData(string,
                                                                                   string,
                                                                                   string)
    IL_0038:  ret

    IL_0039:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_003e:  ldfld      bool VPhantom.DataManager.App/Opt::backup
    IL_0043:  brfalse.s  IL_0065

    IL_0045:  ldarg.0
    IL_0046:  newobj     instance void VPhantom.DataManager.Backup::.ctor(class VPhantom.DataManager.ProgressWindow)
    IL_004b:  ldloc.0
    IL_004c:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_0051:  ldfld      string VPhantom.DataManager.App/Opt::path
    IL_0056:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
    IL_005b:  ldfld      string VPhantom.DataManager.App/Opt::'instance'
    IL_0060:  callvirt   instance void VPhantom.DataManager.Backup::BackupData(string,
                                                                                 string,
                                                                                 string)
    IL_0065:  ret
  } // end of method App::StartingProgressWindow

  .method private hidebysig static void  InitExceptionHandlers() cil managed
  {
    // Code size       149 (0x95)
    .maxstack  5
    IL_0000:  ldstr      "DataManager"
    IL_0005:  ldstr      "DataManager"
    IL_000a:  ldc.i4.0
    IL_000b:  call       void ['VP-Common']VPhantom.Common.Logger::InitLog(string,
                                                                             string,
                                                                             bool)
    IL_0010:  ldstr      "DataManager: Starting DataManager PID {0}"
    IL_0015:  ldc.i4.1
    IL_0016:  newarr     [mscorlib]System.Object
    IL_001b:  dup
    IL_001c:  ldc.i4.0
    IL_001d:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::GetCurrentProcess()
    IL_0022:  callvirt   instance int32 [System]System.Diagnostics.Process::get_Id()
    IL_0027:  box        [mscorlib]System.Int32
    IL_002c:  stelem.ref
    IL_002d:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0032:  ldstr      "DataManager: CLR version {0}"
    IL_0037:  ldc.i4.1
    IL_0038:  newarr     [mscorlib]System.Object
    IL_003d:  dup
    IL_003e:  ldc.i4.0
    IL_003f:  call       class [mscorlib]System.Version [mscorlib]System.Environment::get_Version()
    IL_0044:  stelem.ref
    IL_0045:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_004a:  ldstr      "DataManager: IsAdministrator: {0}"
    IL_004f:  ldc.i4.1
    IL_0050:  newarr     [mscorlib]System.Object
    IL_0055:  dup
    IL_0056:  ldc.i4.0
    IL_0057:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsAdministrator()
    IL_005c:  box        [mscorlib]System.Boolean
    IL_0061:  stelem.ref
    IL_0062:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0067:  ldc.i4.2
    IL_0068:  call       void [System.Windows.Forms]System.Windows.Forms.Application::SetUnhandledExceptionMode(valuetype [System.Windows.Forms]System.Windows.Forms.UnhandledExceptionMode)
    IL_006d:  ldnull
    IL_006e:  ldftn      void VPhantom.DataManager.App::Application_ThreadException(object,
                                                                                      class [System]System.Threading.ThreadExceptionEventArgs)
    IL_0074:  newobj     instance void [System]System.Threading.ThreadExceptionEventHandler::.ctor(object,
                                                                                                   native int)
    IL_0079:  call       void [System.Windows.Forms]System.Windows.Forms.Application::add_ThreadException(class [System]System.Threading.ThreadExceptionEventHandler)
    IL_007e:  call       class [mscorlib]System.AppDomain [mscorlib]System.AppDomain::get_CurrentDomain()
    IL_0083:  ldnull
    IL_0084:  ldftn      void VPhantom.DataManager.App::CurrentDomain_UnhandledException(object,
                                                                                           class [mscorlib]System.UnhandledExceptionEventArgs)
    IL_008a:  newobj     instance void [mscorlib]System.UnhandledExceptionEventHandler::.ctor(object,
                                                                                              native int)
    IL_008f:  callvirt   instance void [mscorlib]System.AppDomain::add_UnhandledException(class [mscorlib]System.UnhandledExceptionEventHandler)
    IL_0094:  ret
  } // end of method App::InitExceptionHandlers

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
    IL_001a:  call       void VPhantom.DataManager.App::ExitApplication()
    IL_001f:  ret
  } // end of method App::Application_ThreadException

  .method private hidebysig static void  CurrentDomain_UnhandledException(object sender,
                                                                          class [mscorlib]System.UnhandledExceptionEventArgs e) cil managed
  {
    // Code size       32 (0x20)
    .maxstack  8
    IL_0000:  ldstr      "Unhandled Application Exception:"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_000a:  ldarg.1
    IL_000b:  callvirt   instance object [mscorlib]System.UnhandledExceptionEventArgs::get_ExceptionObject()
    IL_0010:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0015:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_001a:  call       void VPhantom.DataManager.App::ExitApplication()
    IL_001f:  ret
  } // end of method App::CurrentDomain_UnhandledException

  .method private hidebysig static void  Application_Exit(object sender,
                                                          class [PresentationFramework]System.Windows.ExitEventArgs e) cil managed
  {
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  call       void VPhantom.DataManager.App::ExitApplication()
    IL_0005:  ret
  } // end of method App::Application_Exit

  .method private hidebysig static void  ExitApplication() cil managed
  {
    // Code size       28 (0x1c)
    .maxstack  8
    IL_0000:  ldsfld     class [mscorlib]System.Threading.Mutex VPhantom.DataManager.App::sDataManagerLock
    IL_0005:  brfalse.s  IL_0011

    IL_0007:  ldsfld     class [mscorlib]System.Threading.Mutex VPhantom.DataManager.App::sDataManagerLock
    IL_000c:  callvirt   instance void [mscorlib]System.Threading.WaitHandle::Close()
    IL_0011:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::GetCurrentProcess()
    IL_0016:  callvirt   instance void [System]System.Diagnostics.Process::Kill()
    IL_001b:  ret
  } // end of method App::ExitApplication

  .method public hidebysig static void  LaunchVPhantom() cil managed
  {
    // Code size       125 (0x7d)
    .maxstack  5
    .locals init (string V_0,
             string V_1,
             string V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0005:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
    IL_000a:  stloc.0
    IL_000b:  ldloc.0
    IL_000c:  ldstr      "VP-Launcher.exe"
    IL_0011:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0016:  stloc.1
    IL_0017:  ldloc.1
    IL_0018:  call       bool [mscorlib]System.IO.File::Exists(string)
    IL_001d:  brfalse.s  IL_0063

    .try
    {
      IL_001f:  ldstr      "--instance "
      IL_0024:  ldsfld     class VPhantom.DataManager.App/Opt VPhantom.DataManager.App::sOpt
      IL_0029:  ldfld      string VPhantom.DataManager.App/Opt::'instance'
      IL_002e:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0033:  stloc.2
      IL_0034:  ldloc.1
      IL_0035:  ldloc.2
      IL_0036:  ldloc.0
      IL_0037:  call       void ['VP-Common']VPhantom.Common.ProcessUtils::ExecuteProcessUnelevated(string,
                                                                                                      string,
                                                                                                      string)
      IL_003c:  call       void VPhantom.DataManager.App::ExitApplication()
      IL_0041:  leave.s    IL_0077

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0043:  stloc.3
      IL_0044:  ldstr      "Unable to launch VP-Launcher from {0}. Ex: {1}"
      IL_0049:  ldc.i4.2
      IL_004a:  newarr     [mscorlib]System.Object
      IL_004f:  dup
      IL_0050:  ldc.i4.0
      IL_0051:  ldloc.1
      IL_0052:  stelem.ref
      IL_0053:  dup
      IL_0054:  ldc.i4.1
      IL_0055:  ldloc.3
      IL_0056:  callvirt   instance string [mscorlib]System.Exception::get_Message()
      IL_005b:  stelem.ref
      IL_005c:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string,
                                                                               object[])
      IL_0061:  leave.s    IL_0077

    }  // end handler
    IL_0063:  ldstr      "{0} not present"
    IL_0068:  ldc.i4.1
    IL_0069:  newarr     [mscorlib]System.Object
    IL_006e:  dup
    IL_006f:  ldc.i4.0
    IL_0070:  ldloc.1
    IL_0071:  stelem.ref
    IL_0072:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                           object[])
    IL_0077:  call       void VPhantom.DataManager.App::ExitApplication()
    IL_007c:  ret
  } // end of method App::LaunchVPhantom

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Application::.ctor()
    IL_0006:  ret
  } // end of method App::.ctor

} // end of class VPhantom.DataManager.App

.class public auto ansi beforefieldinit VPhantom.DataManager.Backup
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass4_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Backup '<>4__this'
    .field public string dataDir
    .field public string path
    .field public string destination
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass4_0'::.ctor

    .method assembly hidebysig instance void 
            '<BackupData>b__0'(object obj,
                               class [System]System.ComponentModel.DoWorkEventArgs e) cil managed
    {
      // Code size       32 (0x20)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  ldarg.0
      IL_0009:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::dataDir
      IL_000e:  ldarg.0
      IL_000f:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::path
      IL_0014:  ldarg.0
      IL_0015:  ldflda     string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::destination
      IL_001a:  call       instance void VPhantom.DataManager.Backup::BackupThread_DoWork(object,
                                                                                            class [System]System.ComponentModel.DoWorkEventArgs,
                                                                                            string,
                                                                                            string,
                                                                                            string&)
      IL_001f:  ret
    } // end of method '<>c__DisplayClass4_0'::'<BackupData>b__0'

    .method assembly hidebysig instance void 
            '<BackupData>b__1'(object obj,
                               class [System]System.ComponentModel.ProgressChangedEventArgs e) cil managed
    {
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  call       instance void VPhantom.DataManager.Backup::BackupThread_ProgressChanged(object,
                                                                                                     class [System]System.ComponentModel.ProgressChangedEventArgs)
      IL_000d:  ret
    } // end of method '<>c__DisplayClass4_0'::'<BackupData>b__1'

    .method assembly hidebysig instance void 
            '<BackupData>b__2'(object obj,
                               class [System]System.ComponentModel.RunWorkerCompletedEventArgs e) cil managed
    {
      // Code size       20 (0x14)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  ldarg.0
      IL_0009:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::destination
      IL_000e:  call       instance void VPhantom.DataManager.Backup::BackupThread_RunWorkerCompleted(object,
                                                                                                        class [System]System.ComponentModel.RunWorkerCompletedEventArgs,
                                                                                                        string)
      IL_0013:  ret
    } // end of method '<>c__DisplayClass4_0'::'<BackupData>b__2'

  } // end of class '<>c__DisplayClass4_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass6_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Backup '<>4__this'
    .field public valuetype ['VP-Common']VPhantom.Common.DataManagerCodes flag
    .field public string dirPath
    .field public class [System]System.ComponentModel.DoWorkEventArgs e
    .field public class [mscorlib]System.EventHandler '<>9__2'
    .field public class [mscorlib]System.EventHandler '<>9__3'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass6_0'::.ctor

    .method assembly hidebysig instance void 
            '<BackupThread_DoWork>b__0'() cil managed
    {
      // Code size       165 (0xa5)
      .maxstack  3
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_0006:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_000b:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressText
      IL_0010:  ldstr      "STRING_BACKUP_PROGRESS"
      IL_0015:  ldstr      ""
      IL_001a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_001f:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0024:  ldarg.0
      IL_0025:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_002a:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_002f:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressWarningText
      IL_0034:  ldstr      "STRING_BACKUP_WARNING"
      IL_0039:  ldstr      ""
      IL_003e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0043:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0048:  ldarg.0
      IL_0049:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_004e:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_0053:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.DataManager.ProgressWindow::mBtnGrid
      IL_0058:  ldstr      "STRING_CANCEL"
      IL_005d:  ldstr      ""
      IL_0062:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0067:  callvirt   instance void [PresentationFramework]System.Windows.Controls.ContentControl::set_Content(object)
      IL_006c:  ldarg.0
      IL_006d:  ldarg.0
      IL_006e:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_0073:  ldarg.0
      IL_0074:  ldflda     string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
      IL_0079:  call       instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup::SelectBackupFolder(string&)
      IL_007e:  stfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
      IL_0083:  ldarg.0
      IL_0084:  ldfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
      IL_0089:  ldc.i4.s   -2
      IL_008b:  bne.un.s   IL_00a4

      IL_008d:  ldarg.0
      IL_008e:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
      IL_0093:  ldarg.0
      IL_0094:  ldfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
      IL_0099:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
      IL_009e:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
      IL_00a3:  ret

      IL_00a4:  ret
    } // end of method '<>c__DisplayClass6_0'::'<BackupThread_DoWork>b__0'

    .method assembly hidebysig instance void 
            '<BackupThread_DoWork>b__2'(object obj,
                                        class [mscorlib]System.EventArgs e1) cil managed
    {
      // Code size       73 (0x49)
      .maxstack  3
      IL_0000:  ldarg.0
      IL_0001:  ldarg.0
      IL_0002:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_0007:  ldarg.0
      IL_0008:  ldflda     string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
      IL_000d:  call       instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup::SelectBackupFolder(string&)
      IL_0012:  stfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
      IL_0017:  ldarg.0
      IL_0018:  ldfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
      IL_001d:  ldc.i4.s   -2
      IL_001f:  bne.un.s   IL_0038

      IL_0021:  ldarg.0
      IL_0022:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
      IL_0027:  ldarg.0
      IL_0028:  ldfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
      IL_002d:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
      IL_0032:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
      IL_0037:  ret

      IL_0038:  ldarg.0
      IL_0039:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_003e:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_0043:  callvirt   instance void [PresentationFramework]System.Windows.Window::Show()
      IL_0048:  ret
    } // end of method '<>c__DisplayClass6_0'::'<BackupThread_DoWork>b__2'

    .method assembly hidebysig instance void 
            '<BackupThread_DoWork>b__3'(object obj1,
                                        class [mscorlib]System.EventArgs e2) cil managed
    {
      // Code size       19 (0x13)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
      IL_0006:  ldc.i4.s   -3
      IL_0008:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
      IL_000d:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
      IL_0012:  ret
    } // end of method '<>c__DisplayClass6_0'::'<BackupThread_DoWork>b__3'

  } // end of class '<>c__DisplayClass6_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass6_1'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public int64 availSpace
    .field public int64 backupSize
    .field public class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' 'CS$<>8__locals1'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass6_1'::.ctor

    .method assembly hidebysig instance void 
            '<BackupThread_DoWork>b__1'() cil managed
    {
      // Code size       359 (0x167)
      .maxstack  9
      .locals init (float64 V_0,
               class [mscorlib]System.EventHandler V_1)
      IL_0000:  ldstr      "Available space: {0} < Backup size {1}, exiting backup"
      IL_0005:  ldc.i4.2
      IL_0006:  newarr     [mscorlib]System.Object
      IL_000b:  dup
      IL_000c:  ldc.i4.0
      IL_000d:  ldarg.0
      IL_000e:  ldfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::availSpace
      IL_0013:  box        [mscorlib]System.Int64
      IL_0018:  stelem.ref
      IL_0019:  dup
      IL_001a:  ldc.i4.1
      IL_001b:  ldarg.0
      IL_001c:  ldfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::backupSize
      IL_0021:  box        [mscorlib]System.Int64
      IL_0026:  stelem.ref
      IL_0027:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_002c:  ldarg.0
      IL_002d:  ldfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::backupSize
      IL_0032:  conv.r8
      IL_0033:  ldc.r8     1.
      IL_003c:  mul
      IL_003d:  ldc.r8     1073741824.
      IL_0046:  div
      IL_0047:  stloc.0
      IL_0048:  ldloc.0
      IL_0049:  ldc.i4.2
      IL_004a:  call       float64 VPhantom.DataManager.DataManagerUtils::RoundUp(float64,
                                                                                    int32)
      IL_004f:  stloc.0
      IL_0050:  newobj     instance void DataManager.MessageWindow::.ctor()
      IL_0055:  dup
      IL_0056:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
      IL_005b:  ldstr      "STRING_BACKUP_FAILED"
      IL_0060:  ldstr      ""
      IL_0065:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_006a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_006f:  dup
      IL_0070:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
      IL_0075:  ldstr      "STRING_COULD_NOT_BACKUP_INSUFFICIENT_SPACE"
      IL_007a:  ldstr      ""
      IL_007f:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0084:  ldloc.0
      IL_0085:  box        [mscorlib]System.Double
      IL_008a:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_008f:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0094:  dup
      IL_0095:  ldc.i4.5
      IL_0096:  ldstr      "STRING_CHANGE_LOCATION"
      IL_009b:  ldarg.0
      IL_009c:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_00a1:  ldfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>9__2'
      IL_00a6:  dup
      IL_00a7:  brtrue.s   IL_00c9

      IL_00a9:  pop
      IL_00aa:  ldarg.0
      IL_00ab:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_00b0:  ldarg.0
      IL_00b1:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_00b6:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<BackupThread_DoWork>b__2'(object,
                                                                                                                           class [mscorlib]System.EventArgs)
      IL_00bc:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_00c1:  dup
      IL_00c2:  stloc.1
      IL_00c3:  stfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>9__2'
      IL_00c8:  ldloc.1
      IL_00c9:  ldnull
      IL_00ca:  ldc.i4.0
      IL_00cb:  ldnull
      IL_00cc:  ldc.i4.1
      IL_00cd:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_00d2:  dup
      IL_00d3:  ldc.i4.2
      IL_00d4:  ldstr      "STRING_EXIT"
      IL_00d9:  ldarg.0
      IL_00da:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_00df:  ldfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>9__3'
      IL_00e4:  dup
      IL_00e5:  brtrue.s   IL_0107

      IL_00e7:  pop
      IL_00e8:  ldarg.0
      IL_00e9:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_00ee:  ldarg.0
      IL_00ef:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_00f4:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<BackupThread_DoWork>b__3'(object,
                                                                                                                           class [mscorlib]System.EventArgs)
      IL_00fa:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_00ff:  dup
      IL_0100:  stloc.1
      IL_0101:  stfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>9__3'
      IL_0106:  ldloc.1
      IL_0107:  ldnull
      IL_0108:  ldc.i4.0
      IL_0109:  ldnull
      IL_010a:  ldc.i4.1
      IL_010b:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_0110:  dup
      IL_0111:  ldnull
      IL_0112:  ldftn      void VPhantom.DataManager.Backup::DataManager_ExitBtnHandler(object,
                                                                                          class [mscorlib]System.EventArgs)
      IL_0118:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_011d:  ldnull
      IL_011e:  callvirt   instance void DataManager.MessageWindow::CloseButtonHandle(class [mscorlib]System.EventHandler,
                                                                                      object)
      IL_0123:  dup
      IL_0124:  ldarg.0
      IL_0125:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_012a:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_012f:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_0134:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
      IL_0139:  dup
      IL_013a:  ldc.i4.1
      IL_013b:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
      IL_0140:  dup
      IL_0141:  ldstr      "VPhantom"
      IL_0146:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
      IL_014b:  ldarg.0
      IL_014c:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_0151:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
      IL_0156:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_015b:  callvirt   instance void [PresentationFramework]System.Windows.Window::Hide()
      IL_0160:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
      IL_0165:  pop
      IL_0166:  ret
    } // end of method '<>c__DisplayClass6_1'::'<BackupThread_DoWork>b__1'

  } // end of class '<>c__DisplayClass6_1'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass11_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Backup '<>4__this'
    .field public class [System]System.ComponentModel.ProgressChangedEventArgs e
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass11_0'::.ctor

    .method assembly hidebysig instance void 
            '<BackupThread_ProgressChanged>b__0'() cil managed
    {
      // Code size       84 (0x54)
      .maxstack  3
      .locals init (int32 V_0)
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::'<>4__this'
      IL_0006:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_000b:  ldfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.DataManager.ProgressWindow::mProgressBar
      IL_0010:  ldarg.0
      IL_0011:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::e
      IL_0016:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
      IL_001b:  conv.r8
      IL_001c:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.RangeBase::set_Value(float64)
      IL_0021:  ldarg.0
      IL_0022:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::'<>4__this'
      IL_0027:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_002c:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressValue
      IL_0031:  ldarg.0
      IL_0032:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::e
      IL_0037:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
      IL_003c:  stloc.0
      IL_003d:  ldloca.s   V_0
      IL_003f:  call       instance string [mscorlib]System.Int32::ToString()
      IL_0044:  ldstr      "%"
      IL_0049:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_004e:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0053:  ret
    } // end of method '<>c__DisplayClass11_0'::'<BackupThread_ProgressChanged>b__0'

  } // end of class '<>c__DisplayClass11_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass12_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Backup '<>4__this'
    .field public string dirPath
    .field public class [System]System.ComponentModel.RunWorkerCompletedEventArgs e
    .field public class [mscorlib]System.EventHandler '<>9__3'
    .field public class [mscorlib]System.EventHandler '<>9__4'
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass12_0'::.ctor

    .method assembly hidebysig instance void 
            '<BackupThread_RunWorkerCompleted>b__1'(object obj,
                                                    class [System]System.ComponentModel.DoWorkEventArgs e1) cil managed
    {
      // Code size       20 (0x14)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  ldarg.0
      IL_0009:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::dirPath
      IL_000e:  call       instance void VPhantom.DataManager.Backup::CancelThread_DoWork(object,
                                                                                            class [System]System.ComponentModel.DoWorkEventArgs,
                                                                                            string)
      IL_0013:  ret
    } // end of method '<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__1'

    .method assembly hidebysig instance void 
            '<BackupThread_RunWorkerCompleted>b__2'() cil managed
    {
      // Code size       190 (0xbe)
      .maxstack  9
      .locals init (class [mscorlib]System.EventHandler V_0)
      IL_0000:  newobj     instance void DataManager.MessageWindow::.ctor()
      IL_0005:  dup
      IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
      IL_000b:  ldstr      "STRING_BACKUP_FAILED"
      IL_0010:  ldstr      ""
      IL_0015:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_001f:  dup
      IL_0020:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
      IL_0025:  ldstr      "STRING_BACKUP_FAIL_INFO"
      IL_002a:  ldstr      ""
      IL_002f:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0034:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0039:  dup
      IL_003a:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_003f:  ldstr      "ErrorIcon"
      IL_0044:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_ImageName(string)
      IL_0049:  dup
      IL_004a:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_004f:  ldc.i4.0
      IL_0050:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_0055:  dup
      IL_0056:  ldc.i4.5
      IL_0057:  ldstr      "STRING_LAUNCH_PLAYER"
      IL_005c:  ldarg.0
      IL_005d:  ldfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>9__3'
      IL_0062:  dup
      IL_0063:  brtrue.s   IL_007b

      IL_0065:  pop
      IL_0066:  ldarg.0
      IL_0067:  ldarg.0
      IL_0068:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__3'(object,
                                                                                                                                        class [mscorlib]System.EventArgs)
      IL_006e:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_0073:  dup
      IL_0074:  stloc.0
      IL_0075:  stfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>9__3'
      IL_007a:  ldloc.0
      IL_007b:  ldnull
      IL_007c:  ldc.i4.0
      IL_007d:  ldnull
      IL_007e:  ldc.i4.1
      IL_007f:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_0084:  dup
      IL_0085:  ldarg.0
      IL_0086:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
      IL_008b:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_0090:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
      IL_0095:  dup
      IL_0096:  ldc.i4.1
      IL_0097:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
      IL_009c:  dup
      IL_009d:  ldstr      "VPhantom"
      IL_00a2:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
      IL_00a7:  ldarg.0
      IL_00a8:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
      IL_00ad:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_00b2:  callvirt   instance void [PresentationFramework]System.Windows.Window::Hide()
      IL_00b7:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
      IL_00bc:  pop
      IL_00bd:  ret
    } // end of method '<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__2'

    .method assembly hidebysig instance void 
            '<BackupThread_RunWorkerCompleted>b__3'(object obj,
                                                    class [mscorlib]System.EventArgs e1) cil managed
    {
      // Code size       45 (0x2d)
      .maxstack  2
      .locals init (int32 V_0)
      IL_0000:  ldstr      "Exiting data manager with the exit code: "
      IL_0005:  ldarg.0
      IL_0006:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
      IL_000b:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
      IL_0010:  unbox.any  [mscorlib]System.Int32
      IL_0015:  stloc.0
      IL_0016:  ldloca.s   V_0
      IL_0018:  call       instance string [mscorlib]System.Int32::ToString()
      IL_001d:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0022:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0027:  call       void VPhantom.DataManager.App::LaunchVPhantom()
      IL_002c:  ret
    } // end of method '<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__3'

    .method assembly hidebysig instance void 
            '<BackupThread_RunWorkerCompleted>b__0'() cil managed
    {
      // Code size       274 (0x112)
      .maxstack  9
      .locals init (class [mscorlib]System.EventHandler V_0)
      IL_0000:  newobj     instance void DataManager.MessageWindow::.ctor()
      IL_0005:  dup
      IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
      IL_000b:  ldstr      "STRING_BACKUP_SUCCESSFUL_HEADER"
      IL_0010:  ldstr      ""
      IL_0015:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_001f:  dup
      IL_0020:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
      IL_0025:  ldstr      "STRING_BACKUP_SUCCESSFUL_BODY"
      IL_002a:  ldstr      ""
      IL_002f:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0034:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0039:  dup
      IL_003a:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_003f:  ldstr      "SuccessIcon"
      IL_0044:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_ImageName(string)
      IL_0049:  dup
      IL_004a:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_004f:  ldc.i4.0
      IL_0050:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_0055:  dup
      IL_0056:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_UrlTextBlock()
      IL_005b:  ldc.i4.0
      IL_005c:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_0061:  dup
      IL_0062:  callvirt   instance class [PresentationFramework]System.Windows.Documents.Hyperlink DataManager.MessageWindow::get_UrlLink()
      IL_0067:  callvirt   instance class [PresentationFramework]System.Windows.Documents.InlineCollection [PresentationFramework]System.Windows.Documents.Span::get_Inlines()
      IL_006c:  ldarg.0
      IL_006d:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::dirPath
      IL_0072:  callvirt   instance void [PresentationFramework]System.Windows.Documents.InlineCollection::Add(string)
      IL_0077:  dup
      IL_0078:  callvirt   instance class [PresentationFramework]System.Windows.Documents.Hyperlink DataManager.MessageWindow::get_UrlLink()
      IL_007d:  ldarg.0
      IL_007e:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::dirPath
      IL_0083:  newobj     instance void [System]System.Uri::.ctor(string)
      IL_0088:  callvirt   instance void [PresentationFramework]System.Windows.Documents.Hyperlink::set_NavigateUri(class [System]System.Uri)
      IL_008d:  dup
      IL_008e:  callvirt   instance class [PresentationFramework]System.Windows.Documents.Hyperlink DataManager.MessageWindow::get_UrlLink()
      IL_0093:  ldarg.0
      IL_0094:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
      IL_0099:  ldftn      instance void VPhantom.DataManager.Backup::MainWindow_UrlNavigationHandler(object,
                                                                                                        class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs)
      IL_009f:  newobj     instance void [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler::.ctor(object,
                                                                                                                             native int)
      IL_00a4:  callvirt   instance void [PresentationFramework]System.Windows.Documents.Hyperlink::add_RequestNavigate(class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler)
      IL_00a9:  dup
      IL_00aa:  ldc.i4.5
      IL_00ab:  ldstr      "STRING_LAUNCH_PLAYER"
      IL_00b0:  ldarg.0
      IL_00b1:  ldfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>9__4'
      IL_00b6:  dup
      IL_00b7:  brtrue.s   IL_00cf

      IL_00b9:  pop
      IL_00ba:  ldarg.0
      IL_00bb:  ldarg.0
      IL_00bc:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__4'(object,
                                                                                                                                        class [mscorlib]System.EventArgs)
      IL_00c2:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_00c7:  dup
      IL_00c8:  stloc.0
      IL_00c9:  stfld      class [mscorlib]System.EventHandler VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>9__4'
      IL_00ce:  ldloc.0
      IL_00cf:  ldnull
      IL_00d0:  ldc.i4.0
      IL_00d1:  ldnull
      IL_00d2:  ldc.i4.1
      IL_00d3:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_00d8:  dup
      IL_00d9:  ldarg.0
      IL_00da:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
      IL_00df:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_00e4:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
      IL_00e9:  dup
      IL_00ea:  ldc.i4.1
      IL_00eb:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
      IL_00f0:  dup
      IL_00f1:  ldstr      "VPhantom"
      IL_00f6:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
      IL_00fb:  ldarg.0
      IL_00fc:  ldfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
      IL_0101:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_0106:  callvirt   instance void [PresentationFramework]System.Windows.Window::Hide()
      IL_010b:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
      IL_0110:  pop
      IL_0111:  ret
    } // end of method '<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__0'

    .method assembly hidebysig instance void 
            '<BackupThread_RunWorkerCompleted>b__4'(object obj,
                                                    class [mscorlib]System.EventArgs e1) cil managed
    {
      // Code size       45 (0x2d)
      .maxstack  2
      .locals init (int32 V_0)
      IL_0000:  ldstr      "Exiting data manager with the exit code: "
      IL_0005:  ldarg.0
      IL_0006:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
      IL_000b:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
      IL_0010:  unbox.any  [mscorlib]System.Int32
      IL_0015:  stloc.0
      IL_0016:  ldloca.s   V_0
      IL_0018:  call       instance string [mscorlib]System.Int32::ToString()
      IL_001d:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0022:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_0027:  call       void VPhantom.DataManager.App::LaunchVPhantom()
      IL_002c:  ret
    } // end of method '<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__4'

  } // end of class '<>c__DisplayClass12_0'

  .field private class [System]System.ComponentModel.BackgroundWorker bgBackupThread
  .field private class VPhantom.DataManager.ProgressWindow progress
  .field private string launchedFromVm
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(class VPhantom.DataManager.ProgressWindow progress) cil managed
  {
    // Code size       36 (0x24)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void VPhantom.DataManager.ProgressWindow::.ctor()
    IL_0006:  stfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_000b:  ldarg.0
    IL_000c:  call       string ['VP-Common']VPhantom.Common.Strings::get_ImageName()
    IL_0011:  stfld      string VPhantom.DataManager.Backup::launchedFromVm
    IL_0016:  ldarg.0
    IL_0017:  call       instance void [mscorlib]System.Object::.ctor()
    IL_001c:  ldarg.0
    IL_001d:  ldarg.1
    IL_001e:  stfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0023:  ret
  } // end of method Backup::.ctor

  .method public hidebysig instance void 
          BackupData(string dataDir,
                     string path,
                     string vmName) cil managed
  {
    // Code size       207 (0xcf)
    .maxstack  3
    .locals init (class VPhantom.DataManager.Backup/'<>c__DisplayClass4_0' V_0)
    IL_0000:  newobj     instance void VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.1
    IL_000f:  stfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::dataDir
    IL_0014:  ldloc.0
    IL_0015:  ldarg.2
    IL_0016:  stfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::path
    IL_001b:  ldstr      "In backup data"
    IL_0020:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0025:  ldc.i4.1
    IL_0026:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_002b:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
    IL_0030:  ldc.i4.0
    IL_0031:  call       void ['VP-Common']VPhantom.Common.Utils::KillVPhantomProcesses(bool,
                                                                                            string,
                                                                                            bool)
    IL_0036:  ldloc.0
    IL_0037:  ldnull
    IL_0038:  stfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::destination
    IL_003d:  ldarg.0
    IL_003e:  ldarg.3
    IL_003f:  stfld      string VPhantom.DataManager.Backup::launchedFromVm
    IL_0044:  ldarg.0
    IL_0045:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_004a:  ldarg.0
    IL_004b:  ldftn      instance void VPhantom.DataManager.Backup::CancelButtonClickAction()
    IL_0051:  newobj     instance void VPhantom.DataManager.ProgressWindow/oncancelbuttonclick::.ctor(object,
                                                                                                        native int)
    IL_0056:  callvirt   instance void VPhantom.DataManager.ProgressWindow::add_CancelBtnClicked(class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick)
    IL_005b:  ldarg.0
    IL_005c:  newobj     instance void [System]System.ComponentModel.BackgroundWorker::.ctor()
    IL_0061:  stfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0066:  ldarg.0
    IL_0067:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_006c:  ldc.i4.1
    IL_006d:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::set_WorkerReportsProgress(bool)
    IL_0072:  ldarg.0
    IL_0073:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0078:  ldc.i4.1
    IL_0079:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::set_WorkerSupportsCancellation(bool)
    IL_007e:  ldarg.0
    IL_007f:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0084:  ldloc.0
    IL_0085:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<BackupData>b__0'(object,
                                                                                                                class [System]System.ComponentModel.DoWorkEventArgs)
    IL_008b:  newobj     instance void [System]System.ComponentModel.DoWorkEventHandler::.ctor(object,
                                                                                               native int)
    IL_0090:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_DoWork(class [System]System.ComponentModel.DoWorkEventHandler)
    IL_0095:  ldarg.0
    IL_0096:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_009b:  ldloc.0
    IL_009c:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<BackupData>b__1'(object,
                                                                                                                class [System]System.ComponentModel.ProgressChangedEventArgs)
    IL_00a2:  newobj     instance void [System]System.ComponentModel.ProgressChangedEventHandler::.ctor(object,
                                                                                                        native int)
    IL_00a7:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_ProgressChanged(class [System]System.ComponentModel.ProgressChangedEventHandler)
    IL_00ac:  ldarg.0
    IL_00ad:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_00b2:  ldloc.0
    IL_00b3:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass4_0'::'<BackupData>b__2'(object,
                                                                                                                class [System]System.ComponentModel.RunWorkerCompletedEventArgs)
    IL_00b9:  newobj     instance void [System]System.ComponentModel.RunWorkerCompletedEventHandler::.ctor(object,
                                                                                                           native int)
    IL_00be:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted(class [System]System.ComponentModel.RunWorkerCompletedEventHandler)
    IL_00c3:  ldarg.0
    IL_00c4:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_00c9:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::RunWorkerAsync()
    IL_00ce:  ret
  } // end of method Backup::BackupData

  .method private hidebysig instance void 
          CancelButtonClickAction() cil managed
  {
    // Code size       36 (0x24)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0006:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_000b:  ldarg.0
    IL_000c:  ldftn      instance void VPhantom.DataManager.Backup::'<CancelButtonClickAction>b__5_0'()
    IL_0012:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0017:  ldc.i4.0
    IL_0018:  newarr     [mscorlib]System.Object
    IL_001d:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0022:  pop
    IL_0023:  ret
  } // end of method Backup::CancelButtonClickAction

  .method private hidebysig instance void 
          BackupThread_DoWork(object sender,
                              class [System]System.ComponentModel.DoWorkEventArgs e,
                              string dataDir,
                              string path,
                              string& destination) cil managed
  {
    // Code size       509 (0x1fd)
    .maxstack  11
    .locals init (class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' V_0,
             class VPhantom.DataManager.Backup/'<>c__DisplayClass6_1' V_1,
             string V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  newobj     instance void VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.2
    IL_000f:  stfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
    IL_0014:  ldstr      "In BackupThread_DoWork"
    IL_0019:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_001e:  ldloc.0
    IL_001f:  ldarg.s    path
    IL_0021:  stfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
    IL_0026:  ldloc.0
    IL_0027:  ldc.i4.m1
    IL_0028:  stfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::flag
    IL_002d:  ldarg.s    path
    IL_002f:  brtrue     IL_00f5

    IL_0034:  ldstr      "Path provided for backup is null"
    IL_0039:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_003e:  ldarg.0
    IL_003f:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0044:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0049:  ldloc.0
    IL_004a:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::'<BackupThread_DoWork>b__0'()
    IL_0050:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0055:  ldc.i4.0
    IL_0056:  newarr     [mscorlib]System.Object
    IL_005b:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0060:  pop
    .try
    {
      IL_0061:  newobj     instance void VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::.ctor()
      IL_0066:  stloc.1
      IL_0067:  ldloc.1
      IL_0068:  ldloc.0
      IL_0069:  stfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_006e:  ldloc.1
      IL_006f:  ldfld      class VPhantom.DataManager.Backup/'<>c__DisplayClass6_0' VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'CS$<>8__locals1'
      IL_0074:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
      IL_0079:  call       string [mscorlib]System.IO.Path::GetPathRoot(string)
      IL_007e:  stloc.2
      IL_007f:  ldloc.1
      IL_0080:  ldloc.2
      IL_0081:  call       int64 ['VP-Common']VPhantom.Common.IOUtils::GetAvailableDiskSpaceOfDrive(string)
      IL_0086:  stfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::availSpace
      IL_008b:  ldloc.1
      IL_008c:  ldarg.3
      IL_008d:  call       int64 ['VP-Common']VPhantom.Common.IOUtils::GetDirectorySize(string)
      IL_0092:  stfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::backupSize
      IL_0097:  ldloc.1
      IL_0098:  ldloc.1
      IL_0099:  ldfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::backupSize
      IL_009e:  ldc.i4     0x40000000
      IL_00a3:  conv.i8
      IL_00a4:  add
      IL_00a5:  stfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::backupSize
      IL_00aa:  ldloc.1
      IL_00ab:  ldfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::availSpace
      IL_00b0:  ldloc.1
      IL_00b1:  ldfld      int64 VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::backupSize
      IL_00b6:  bge.s      IL_00db

      IL_00b8:  ldarg.0
      IL_00b9:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
      IL_00be:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
      IL_00c3:  ldloc.1
      IL_00c4:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass6_1'::'<BackupThread_DoWork>b__1'()
      IL_00ca:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                           native int)
      IL_00cf:  ldc.i4.0
      IL_00d0:  newarr     [mscorlib]System.Object
      IL_00d5:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                    object[])
      IL_00da:  pop
      IL_00db:  leave.s    IL_00f5

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00dd:  stloc.3
      IL_00de:  ldstr      "Exception while checking available space in the backup directory: "
      IL_00e3:  ldloc.3
      IL_00e4:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_00e9:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_00ee:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_00f3:  rethrow
    }  // end handler
    IL_00f5:  ldloc.0
    IL_00f6:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
    IL_00fb:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0100:  brtrue     IL_01e0

    IL_0105:  ldarg.0
    IL_0106:  ldloc.0
    IL_0107:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
    IL_010c:  call       instance bool VPhantom.DataManager.Backup::CheckForValidBackupPath(string)
    IL_0111:  brfalse.s  IL_018a

    IL_0113:  ldarg.0
    IL_0114:  ldfld      string VPhantom.DataManager.Backup::launchedFromVm
    IL_0119:  ldstr      "BackupAndRestoreStats"
    IL_011e:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0123:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
    IL_0128:  ldstr      "Backup"
    IL_012d:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0132:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_0137:  ldstr      "Backup started"
    IL_013c:  ldstr      "vph"
    IL_0141:  ldnull
    IL_0142:  ldnull
    IL_0143:  ldnull
    IL_0144:  ldc.i4.0
    IL_0145:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsAsync(string,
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
    IL_014a:  ldloc.0
    IL_014b:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
    IL_0150:  ldarg.0
    IL_0151:  ldarg.3
    IL_0152:  ldloc.0
    IL_0153:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
    IL_0158:  ldarg.s    destination
    IL_015a:  call       instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Backup::ActualBackup(string,
                                                                                                                                        string,
                                                                                                                                        string&)
    IL_015f:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_0164:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_0169:  ldloc.0
    IL_016a:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
    IL_016f:  callvirt   instance object [System]System.ComponentModel.DoWorkEventArgs::get_Result()
    IL_0174:  unbox.any  [mscorlib]System.Int32
    IL_0179:  ldc.i4.s   -4
    IL_017b:  bne.un.s   IL_0189

    IL_017d:  ldloc.0
    IL_017e:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
    IL_0183:  ldc.i4.1
    IL_0184:  callvirt   instance void [System]System.ComponentModel.CancelEventArgs::set_Cancel(bool)
    IL_0189:  ret

    IL_018a:  ldstr      "Invalid Path selected path = "
    IL_018f:  ldloc.0
    IL_0190:  ldfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::dirPath
    IL_0195:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_019a:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_019f:  ldstr      "STRING_BACKUP_ERROR_INVALID_PATH_SELECTED"
    IL_01a4:  ldstr      ""
    IL_01a9:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_01ae:  ldstr      "STRING_BACKUP_UNSUCCESSFUL"
    IL_01b3:  ldstr      ""
    IL_01b8:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_01bd:  ldarg.0
    IL_01be:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_01c3:  ldstr      "ErrorIcon"
    IL_01c8:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_01cd:  ldloc.0
    IL_01ce:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
    IL_01d3:  ldc.i4.s   -5
    IL_01d5:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_01da:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_01df:  ret

    IL_01e0:  ldstr      "Path is empty"
    IL_01e5:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_01ea:  ldloc.0
    IL_01eb:  ldfld      class [System]System.ComponentModel.DoWorkEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass6_0'::e
    IL_01f0:  ldc.i4.s   -3
    IL_01f2:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_01f7:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_01fc:  ret
  } // end of method Backup::BackupThread_DoWork

  .method private hidebysig static void  DataManager_ExitBtnHandler(object sender,
                                                                    class [mscorlib]System.EventArgs e) cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method Backup::DataManager_ExitBtnHandler

  .method private hidebysig instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes 
          SelectBackupFolder(string& dirPath) cil managed
  {
    // Code size       49 (0x31)
    .maxstack  3
    .locals init (class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog V_0)
    IL_0000:  newobj     instance void [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldstr      "STRING_SELECT_BACKUP_FOLDER"
    IL_000c:  ldstr      ""
    IL_0011:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0016:  callvirt   instance void [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::set_Description(string)
    IL_001b:  ldloc.0
    IL_001c:  callvirt   instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog()
    IL_0021:  ldc.i4.2
    IL_0022:  bne.un.s   IL_0027

    IL_0024:  ldc.i4.s   -2
    IL_0026:  ret

    IL_0027:  ldarg.1
    IL_0028:  ldloc.0
    IL_0029:  callvirt   instance string [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::get_SelectedPath()
    IL_002e:  stind.ref
    IL_002f:  ldc.i4.m1
    IL_0030:  ret
  } // end of method Backup::SelectBackupFolder

  .method private hidebysig instance bool 
          CheckForValidBackupPath(string backupPath) cil managed
  {
    // Code size       45 (0x2d)
    .maxstack  2
    .locals init (string V_0)
    IL_0000:  ldnull
    IL_0001:  stloc.0
    IL_0002:  call       bool ['VP-Common']VPhantom.Common.SystemUtils::IsOs64Bit()
    IL_0007:  brtrue.s   IL_0015

    IL_0009:  ldstr      "%ProgramFiles%"
    IL_000e:  call       string [mscorlib]System.Environment::ExpandEnvironmentVariables(string)
    IL_0013:  br.s       IL_001f

    IL_0015:  ldstr      "%ProgramFiles(x86)%"
    IL_001a:  call       string [mscorlib]System.Environment::ExpandEnvironmentVariables(string)
    IL_001f:  stloc.0
    IL_0020:  ldarg.1
    IL_0021:  ldloc.0
    IL_0022:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0027:  brtrue.s   IL_002b

    IL_0029:  ldc.i4.1
    IL_002a:  ret

    IL_002b:  ldc.i4.0
    IL_002c:  ret
  } // end of method Backup::CheckForValidBackupPath

  .method private hidebysig instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes 
          ActualBackup(string srcPath,
                       string destPath,
                       string& destination) cil managed
  {
    // Code size       290 (0x122)
    .maxstack  11
    .locals init (int32 V_0,
             string V_1,
             string V_2,
             valuetype [mscorlib]System.DateTime V_3,
             valuetype ['VP-Common']VPhantom.Common.DataManagerCodes V_4,
             class [mscorlib]System.Exception V_5)
    IL_0000:  newobj     instance void [mscorlib]System.Random::.ctor()
    IL_0005:  ldc.i4.0
    IL_0006:  ldc.i4     0x7ffffffe
    IL_000b:  callvirt   instance int32 [mscorlib]System.Random::Next(int32,
                                                                      int32)
    IL_0010:  stloc.0
    IL_0011:  call       valuetype [mscorlib]System.DateTime [mscorlib]System.DateTime::get_Now()
    IL_0016:  stloc.3
    IL_0017:  ldloca.s   V_3
    IL_0019:  call       instance string [mscorlib]System.DateTime::ToString()
    IL_001e:  pop
    IL_001f:  ldstr      "VPhantomBackup_{0}"
    IL_0024:  ldloc.0
    IL_0025:  box        [mscorlib]System.Int32
    IL_002a:  call       string [mscorlib]System.String::Format(string,
                                                                object)
    IL_002f:  stloc.1
    IL_0030:  ldarg.2
    IL_0031:  ldloc.1
    IL_0032:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0037:  stloc.2
    IL_0038:  ldarg.3
    IL_0039:  ldloc.2
    IL_003a:  stind.ref
    .try
    {
      IL_003b:  ldarg.0
      IL_003c:  ldarg.1
      IL_003d:  ldloc.2
      IL_003e:  call       instance void VPhantom.DataManager.Backup::BackupFullVPhantomData(string,
                                                                                                 string)
      IL_0043:  ldarg.0
      IL_0044:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
      IL_0049:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
      IL_004e:  brfalse.s  IL_0059

      IL_0050:  ldc.i4.s   -4
      IL_0052:  stloc.s    V_4
      IL_0054:  leave      IL_011f

      IL_0059:  ldarg.0
      IL_005a:  ldloc.2
      IL_005b:  call       instance int32 VPhantom.DataManager.Backup::BackUpUserInfo(string)
      IL_0060:  brfalse.s  IL_0071

      IL_0062:  ldloc.2
      IL_0063:  call       void VPhantom.DataManager.Backup::DeleteBackup(string)
      IL_0068:  ldc.i4.s   -6
      IL_006a:  stloc.s    V_4
      IL_006c:  leave      IL_011f

      IL_0071:  ldarg.0
      IL_0072:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
      IL_0077:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
      IL_007c:  brfalse.s  IL_0087

      IL_007e:  ldc.i4.s   -4
      IL_0080:  stloc.s    V_4
      IL_0082:  leave      IL_011f

      IL_0087:  ldarg.0
      IL_0088:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
      IL_008d:  ldc.i4.s   100
      IL_008f:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_0094:  ldc.i4     0x7d0
      IL_0099:  call       void [mscorlib]System.Threading.Thread::Sleep(int32)
      IL_009e:  ldarg.0
      IL_009f:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
      IL_00a4:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
      IL_00a9:  brfalse.s  IL_00b1

      IL_00ab:  ldc.i4.s   -4
      IL_00ad:  stloc.s    V_4
      IL_00af:  leave.s    IL_011f

      IL_00b1:  ldstr      "Backup successfully taken"
      IL_00b6:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_00bb:  ldarg.0
      IL_00bc:  ldfld      string VPhantom.DataManager.Backup::launchedFromVm
      IL_00c1:  ldstr      "BackupAndRestoreStats"
      IL_00c6:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_00cb:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
      IL_00d0:  ldstr      "Backup"
      IL_00d5:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_00da:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
      IL_00df:  ldstr      "Backup completed"
      IL_00e4:  ldstr      "vph"
      IL_00e9:  ldnull
      IL_00ea:  ldnull
      IL_00eb:  ldnull
      IL_00ec:  ldc.i4     0x3a98
      IL_00f1:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsAsync(string,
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
      IL_00f6:  ldc.i4.0
      IL_00f7:  stloc.s    V_4
      IL_00f9:  leave.s    IL_011f

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00fb:  stloc.s    V_5
      IL_00fd:  ldstr      "Error in taking Backup "
      IL_0102:  ldloc.s    V_5
      IL_0104:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0109:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_010e:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0113:  ldloc.2
      IL_0114:  call       void VPhantom.DataManager.Backup::DeleteDirectory(string)
      IL_0119:  ldc.i4.s   -7
      IL_011b:  stloc.s    V_4
      IL_011d:  leave.s    IL_011f

    }  // end handler
    IL_011f:  ldloc.s    V_4
    IL_0121:  ret
  } // end of method Backup::ActualBackup

  .method private hidebysig instance void 
          BackupThread_ProgressChanged(object sender,
                                       class [System]System.ComponentModel.ProgressChangedEventArgs e) cil managed
  {
    // Code size       96 (0x60)
    .maxstack  3
    .locals init (class VPhantom.DataManager.Backup/'<>c__DisplayClass11_0' V_0)
    IL_0000:  newobj     instance void VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.2
    IL_000f:  stfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::e
    IL_0014:  ldloc.0
    IL_0015:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::e
    IL_001a:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
    IL_001f:  ldc.i4.0
    IL_0020:  blt.s      IL_0031

    IL_0022:  ldloc.0
    IL_0023:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::e
    IL_0028:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
    IL_002d:  ldc.i4.s   100
    IL_002f:  ble.s      IL_0032

    IL_0031:  ret

    IL_0032:  ldstr      "In Progress Changed"
    IL_0037:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_003c:  ldarg.0
    IL_003d:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0042:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0047:  ldloc.0
    IL_0048:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass11_0'::'<BackupThread_ProgressChanged>b__0'()
    IL_004e:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0053:  ldc.i4.0
    IL_0054:  newarr     [mscorlib]System.Object
    IL_0059:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_005e:  pop
    IL_005f:  ret
  } // end of method Backup::BackupThread_ProgressChanged

  .method private hidebysig instance void 
          BackupThread_RunWorkerCompleted(object sender,
                                          class [System]System.ComponentModel.RunWorkerCompletedEventArgs e,
                                          string dirPath) cil managed
  {
    // Code size       320 (0x140)
    .maxstack  11
    .locals init (class VPhantom.DataManager.Backup/'<>c__DisplayClass12_0' V_0,
             string V_1,
             int32 V_2)
    IL_0000:  newobj     instance void VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Backup VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.3
    IL_000f:  stfld      string VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::dirPath
    IL_0014:  ldloc.0
    IL_0015:  ldarg.2
    IL_0016:  stfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
    IL_001b:  ldstr      "In RunWorkerCompleted"
    IL_0020:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0025:  ldloc.0
    IL_0026:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
    IL_002b:  callvirt   instance bool [System]System.ComponentModel.AsyncCompletedEventArgs::get_Cancelled()
    IL_0030:  brfalse.s  IL_004f

    IL_0032:  newobj     instance void [System]System.ComponentModel.BackgroundWorker::.ctor()
    IL_0037:  dup
    IL_0038:  ldloc.0
    IL_0039:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__1'(object,
                                                                                                                                      class [System]System.ComponentModel.DoWorkEventArgs)
    IL_003f:  newobj     instance void [System]System.ComponentModel.DoWorkEventHandler::.ctor(object,
                                                                                               native int)
    IL_0044:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_DoWork(class [System]System.ComponentModel.DoWorkEventHandler)
    IL_0049:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::RunWorkerAsync()
    IL_004e:  ret

    IL_004f:  ldloc.0
    IL_0050:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
    IL_0055:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_005a:  unbox.any  [mscorlib]System.Int32
    IL_005f:  brfalse.s  IL_00e0

    IL_0061:  ldstr      "Backup Failed, Exit Code: "
    IL_0066:  ldloc.0
    IL_0067:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
    IL_006c:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_0071:  unbox.any  [mscorlib]System.Int32
    IL_0076:  stloc.2
    IL_0077:  ldloca.s   V_2
    IL_0079:  call       instance string [mscorlib]System.Int32::ToString()
    IL_007e:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0083:  stloc.1
    IL_0084:  ldarg.0
    IL_0085:  ldfld      string VPhantom.DataManager.Backup::launchedFromVm
    IL_008a:  ldstr      "BackupAndRestoreStats"
    IL_008f:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0094:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
    IL_0099:  ldstr      "Backup"
    IL_009e:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_00a3:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_00a8:  ldloc.1
    IL_00a9:  ldstr      "vph"
    IL_00ae:  ldnull
    IL_00af:  ldnull
    IL_00b0:  ldnull
    IL_00b1:  ldc.i4     0x3a98
    IL_00b6:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsSync(string,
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
    IL_00bb:  ldarg.0
    IL_00bc:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_00c1:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_00c6:  ldloc.0
    IL_00c7:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__2'()
    IL_00cd:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_00d2:  ldc.i4.0
    IL_00d3:  newarr     [mscorlib]System.Object
    IL_00d8:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_00dd:  pop
    IL_00de:  br.s       IL_0103

    IL_00e0:  ldarg.0
    IL_00e1:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_00e6:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_00eb:  ldloc.0
    IL_00ec:  ldftn      instance void VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::'<BackupThread_RunWorkerCompleted>b__0'()
    IL_00f2:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_00f7:  ldc.i4.0
    IL_00f8:  newarr     [mscorlib]System.Object
    IL_00fd:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0102:  pop
    IL_0103:  ldstr      "Exiting data manager with the exit code: "
    IL_0108:  ldloc.0
    IL_0109:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
    IL_010e:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_0113:  unbox.any  [mscorlib]System.Int32
    IL_0118:  stloc.2
    IL_0119:  ldloca.s   V_2
    IL_011b:  call       instance string [mscorlib]System.Int32::ToString()
    IL_0120:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0125:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_012a:  ldloc.0
    IL_012b:  ldfld      class [System]System.ComponentModel.RunWorkerCompletedEventArgs VPhantom.DataManager.Backup/'<>c__DisplayClass12_0'::e
    IL_0130:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_0135:  unbox.any  [mscorlib]System.Int32
    IL_013a:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_013f:  ret
  } // end of method Backup::BackupThread_RunWorkerCompleted

  .method private hidebysig instance void 
          MainWindow_UrlNavigationHandler(object sender,
                                          class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs e) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.2
    IL_0001:  callvirt   instance class [System]System.Uri [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs::get_Uri()
    IL_0006:  callvirt   instance string [System]System.Uri::get_OriginalString()
    IL_000b:  call       void ['VP-Common']VPhantom.Common.Utils::OpenUrl(string)
    IL_0010:  ret
  } // end of method Backup::MainWindow_UrlNavigationHandler

  .method private hidebysig instance void 
          CancelThread_DoWork(object sender,
                              class [System]System.ComponentModel.DoWorkEventArgs e,
                              string dirPath) cil managed
  {
    // Code size       69 (0x45)
    .maxstack  3
    IL_0000:  ldstr      "In Cancel DoWork"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0010:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0015:  ldarg.0
    IL_0016:  ldftn      instance void VPhantom.DataManager.Backup::'<CancelThread_DoWork>b__14_0'()
    IL_001c:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0021:  ldc.i4.0
    IL_0022:  newarr     [mscorlib]System.Object
    IL_0027:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_002c:  pop
    IL_002d:  ldarg.3
    IL_002e:  call       void VPhantom.DataManager.Backup::DeleteBackupOnCancel(string)
    IL_0033:  ldstr      "Exiting data manager with the exit code: -4"
    IL_0038:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_003d:  ldc.i4.s   -4
    IL_003f:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_0044:  ret
  } // end of method Backup::CancelThread_DoWork

  .method private hidebysig instance void 
          BackupFullVPhantomData(string srcPath,
                                   string dirPath) cil managed
  {
    // Code size       126 (0x7e)
    .maxstack  5
    .locals init (int32 V_0)
    IL_0000:  ldstr      "In BackupFullVPhantomData"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  ldarg.2
    IL_000c:  call       instance void VPhantom.DataManager.Backup::MakeDirectory(string)
    IL_0011:  ldarg.0
    IL_0012:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0017:  ldc.i4.5
    IL_0018:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
    IL_001d:  ldarg.0
    IL_001e:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0023:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
    IL_0028:  brfalse.s  IL_002b

    IL_002a:  ret

    IL_002b:  ldc.i4.s   10
    IL_002d:  stloc.0
    IL_002e:  ldarg.0
    IL_002f:  ldloca.s   V_0
    IL_0031:  ldarg.1
    IL_0032:  ldarg.2
    IL_0033:  ldstr      "Engine"
    IL_0038:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_003d:  ldc.i4.1
    IL_003e:  call       instance void VPhantom.DataManager.Backup::DirectoryCopyForBackup(int32&,
                                                                                             string,
                                                                                             string,
                                                                                             bool)
    IL_0043:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_UserDefinedDir()
    IL_0048:  ldstr      "vphantom.conf"
    IL_004d:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0052:  ldarg.2
    IL_0053:  ldstr      "vphantom.conf"
    IL_0058:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_005d:  call       void [mscorlib]System.IO.File::Copy(string,
                                                             string)
    IL_0062:  ldarg.0
    IL_0063:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0068:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
    IL_006d:  brfalse.s  IL_0070

    IL_006f:  ret

    IL_0070:  ldarg.0
    IL_0071:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0076:  ldc.i4.s   70
    IL_0078:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
    IL_007d:  ret
  } // end of method Backup::BackupFullVPhantomData

  .method private hidebysig instance void 
          MakeDirectory(string path) cil managed
  {
    // Code size       16 (0x10)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_0006:  brtrue.s   IL_000f

    IL_0008:  ldarg.1
    IL_0009:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
    IL_000e:  pop
    IL_000f:  ret
  } // end of method Backup::MakeDirectory

  .method private hidebysig instance void 
          DirectoryCopyForBackup(int32& progressValue,
                                 string sourceDirName,
                                 string destDirName,
                                 bool copySubDirs) cil managed
  {
    // Code size       325 (0x145)
    .maxstack  5
    .locals init (class [mscorlib]System.IO.DirectoryInfo V_0,
             class [mscorlib]System.IO.DirectoryInfo[] V_1,
             class [mscorlib]System.IO.FileInfo[] V_2,
             int32 V_3,
             class [mscorlib]System.IO.FileInfo V_4,
             string V_5,
             class [mscorlib]System.IO.DirectoryInfo[] V_6,
             class [mscorlib]System.IO.DirectoryInfo V_7,
             string V_8)
    IL_0000:  ldarg.2
    IL_0001:  newobj     instance void [mscorlib]System.IO.DirectoryInfo::.ctor(string)
    IL_0006:  stloc.0
    IL_0007:  ldloc.0
    IL_0008:  callvirt   instance bool [mscorlib]System.IO.FileSystemInfo::get_Exists()
    IL_000d:  brtrue.s   IL_0020

    IL_000f:  ldstr      "Source directory does not exist or could not be found: "
    IL_0014:  ldarg.2
    IL_0015:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_001a:  newobj     instance void [mscorlib]System.IO.DirectoryNotFoundException::.ctor(string)
    IL_001f:  throw

    IL_0020:  ldloc.0
    IL_0021:  callvirt   instance class [mscorlib]System.IO.DirectoryInfo[] [mscorlib]System.IO.DirectoryInfo::GetDirectories()
    IL_0026:  stloc.1
    IL_0027:  ldarg.3
    IL_0028:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_002d:  brtrue.s   IL_0036

    IL_002f:  ldarg.3
    IL_0030:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
    IL_0035:  pop
    IL_0036:  ldarg.0
    IL_0037:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_003c:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
    IL_0041:  brfalse.s  IL_0044

    IL_0043:  ret

    IL_0044:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_0049:  dup
    IL_004a:  ldstr      "fastboot.vdi"
    IL_004f:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0054:  dup
    IL_0055:  ldstr      "root.vhd"
    IL_005a:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_005f:  dup
    IL_0060:  ldstr      "oem.cfg"
    IL_0065:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_006a:  dup
    IL_006b:  ldstr      "bzImage_hyperv"
    IL_0070:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0075:  dup
    IL_0076:  ldstr      "initrd_hyperv.img"
    IL_007b:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0080:  dup
    IL_0081:  ldstr      "HypervVm.json"
    IL_0086:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_008b:  pop
    IL_008c:  ldloc.0
    IL_008d:  callvirt   instance class [mscorlib]System.IO.FileInfo[] [mscorlib]System.IO.DirectoryInfo::GetFiles()
    IL_0092:  stloc.2
    IL_0093:  ldc.i4.0
    IL_0094:  stloc.3
    IL_0095:  br.s       IL_00ba

    IL_0097:  ldloc.2
    IL_0098:  ldloc.3
    IL_0099:  ldelem.ref
    IL_009a:  stloc.s    V_4
    IL_009c:  ldarg.3
    IL_009d:  ldloc.s    V_4
    IL_009f:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_00a4:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_00a9:  stloc.s    V_5
    IL_00ab:  ldloc.s    V_4
    IL_00ad:  ldloc.s    V_5
    IL_00af:  ldc.i4.1
    IL_00b0:  callvirt   instance class [mscorlib]System.IO.FileInfo [mscorlib]System.IO.FileInfo::CopyTo(string,
                                                                                                          bool)
    IL_00b5:  pop
    IL_00b6:  ldloc.3
    IL_00b7:  ldc.i4.1
    IL_00b8:  add
    IL_00b9:  stloc.3
    IL_00ba:  ldloc.3
    IL_00bb:  ldloc.2
    IL_00bc:  ldlen
    IL_00bd:  conv.i4
    IL_00be:  blt.s      IL_0097

    IL_00c0:  ldarg.0
    IL_00c1:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_00c6:  ldarg.1
    IL_00c7:  ldind.i4
    IL_00c8:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
    IL_00cd:  ldarg.0
    IL_00ce:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_00d3:  callvirt   instance bool [System]System.ComponentModel.BackgroundWorker::get_CancellationPending()
    IL_00d8:  brfalse.s  IL_00db

    IL_00da:  ret

    IL_00db:  ldarg.s    copySubDirs
    IL_00dd:  brfalse.s  IL_0144

    IL_00df:  ldloc.1
    IL_00e0:  stloc.s    V_6
    IL_00e2:  ldc.i4.0
    IL_00e3:  stloc.3
    IL_00e4:  br.s       IL_013d

    IL_00e6:  ldloc.s    V_6
    IL_00e8:  ldloc.3
    IL_00e9:  ldelem.ref
    IL_00ea:  stloc.s    V_7
    IL_00ec:  ldloc.s    V_7
    IL_00ee:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_00f3:  ldstr      "Logs"
    IL_00f8:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_00fd:  brtrue.s   IL_0139

    IL_00ff:  ldloc.s    V_7
    IL_0101:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0106:  ldstr      "Promotions"
    IL_010b:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0110:  brtrue.s   IL_0139

    IL_0112:  ldarg.3
    IL_0113:  ldloc.s    V_7
    IL_0115:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_011a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_011f:  stloc.s    V_8
    IL_0121:  ldarg.1
    IL_0122:  ldarg.1
    IL_0123:  ldind.i4
    IL_0124:  ldc.i4.5
    IL_0125:  add
    IL_0126:  stind.i4
    IL_0127:  ldarg.0
    IL_0128:  ldarg.1
    IL_0129:  ldloc.s    V_7
    IL_012b:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_0130:  ldloc.s    V_8
    IL_0132:  ldarg.s    copySubDirs
    IL_0134:  call       instance void VPhantom.DataManager.Backup::DirectoryCopyForBackup(int32&,
                                                                                             string,
                                                                                             string,
                                                                                             bool)
    IL_0139:  ldloc.3
    IL_013a:  ldc.i4.1
    IL_013b:  add
    IL_013c:  stloc.3
    IL_013d:  ldloc.3
    IL_013e:  ldloc.s    V_6
    IL_0140:  ldlen
    IL_0141:  conv.i4
    IL_0142:  blt.s      IL_00e6

    IL_0144:  ret
  } // end of method Backup::DirectoryCopyForBackup

  .method private hidebysig instance int32 
          BackUpUserInfo(string dirPath) cil managed
  {
    // Code size       275 (0x113)
    .maxstack  5
    .locals init (int32 V_0,
             class [mscorlib]System.Exception V_1)
    IL_0000:  ldstr      "BackUpUserInfo start"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    .try
    {
      IL_000a:  ldarg.1
      IL_000b:  ldstr      ".{0}"
      IL_0010:  ldstr      "VPh_UserInfo_Backup"
      IL_0015:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_001a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_001f:  dup
      IL_0020:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string)
      IL_0025:  dup
      IL_0026:  ldstr      "UserDefinedDir {0}"
      IL_002b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0030:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserDefinedDir()
      IL_0035:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_003a:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_003f:  dup
      IL_0040:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine()
      IL_0045:  dup
      IL_0046:  ldstr      "DataDir {0}"
      IL_004b:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_DataDir()
      IL_0050:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_0055:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_005a:  dup
      IL_005b:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine()
      IL_0060:  dup
      IL_0061:  ldstr      "InstallDir {0}"
      IL_0066:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_InstallDir()
      IL_006b:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_0070:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_0075:  dup
      IL_0076:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine()
      IL_007b:  dup
      IL_007c:  ldstr      "EngineVersion {0}"
      IL_0081:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0086:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
      IL_008b:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_0090:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_0095:  dup
      IL_0096:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine()
      IL_009b:  dup
      IL_009c:  ldstr      "UsersPath {0}"
      IL_00a1:  ldstr      "userprofile"
      IL_00a6:  call       string [mscorlib]System.Environment::GetEnvironmentVariable(string)
      IL_00ab:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_00b0:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_00b5:  dup
      IL_00b6:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine()
      IL_00bb:  dup
      IL_00bc:  ldstr      "Oem {0}"
      IL_00c1:  ldstr      "vph"
      IL_00c6:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_00cb:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_00d0:  dup
      IL_00d1:  callvirt   instance void [mscorlib]System.IO.TextWriter::WriteLine()
      IL_00d6:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_00db:  ldstr      "BackUpUserInfo end"
      IL_00e0:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_00e5:  dup
      IL_00e6:  call       valuetype [mscorlib]System.IO.FileAttributes [mscorlib]System.IO.File::GetAttributes(string)
      IL_00eb:  ldc.i4.1
      IL_00ec:  or
      IL_00ed:  call       void [mscorlib]System.IO.File::SetAttributes(string,
                                                                        valuetype [mscorlib]System.IO.FileAttributes)
      IL_00f2:  ldc.i4.0
      IL_00f3:  stloc.0
      IL_00f4:  leave.s    IL_0111

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_00f6:  stloc.1
      IL_00f7:  ldstr      "Error in creating userinfo file "
      IL_00fc:  ldloc.1
      IL_00fd:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0102:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0107:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_010c:  ldc.i4.s   -6
      IL_010e:  stloc.0
      IL_010f:  leave.s    IL_0111

    }  // end handler
    IL_0111:  ldloc.0
    IL_0112:  ret
  } // end of method Backup::BackUpUserInfo

  .method private hidebysig static void  DeleteBackup(string dirPath) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldstr      "Deleting Backup"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  call       void VPhantom.DataManager.Backup::DeleteDirectory(string)
    IL_0010:  ret
  } // end of method Backup::DeleteBackup

  .method private hidebysig static void  DeleteDirectory(string targetDir) cil managed
  {
    // Code size       168 (0xa8)
    .maxstack  5
    .locals init (class [mscorlib]System.Exception V_0,
             string[] V_1,
             int32 V_2)
    .try
    {
      IL_0000:  ldarg.0
      IL_0001:  ldc.i4.1
      IL_0002:  call       void [mscorlib]System.IO.Directory::Delete(string,
                                                                      bool)
      IL_0007:  leave      IL_00a7

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_000c:  stloc.0
      IL_000d:  ldstr      "Got exception when deleting {0} , err:{1}"
      IL_0012:  ldc.i4.2
      IL_0013:  newarr     [mscorlib]System.Object
      IL_0018:  dup
      IL_0019:  ldc.i4.0
      IL_001a:  ldarg.0
      IL_001b:  stelem.ref
      IL_001c:  dup
      IL_001d:  ldc.i4.1
      IL_001e:  ldloc.0
      IL_001f:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0024:  stelem.ref
      IL_0025:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                            object[])
      IL_002a:  ldarg.0
      IL_002b:  call       string[] [mscorlib]System.IO.Directory::GetFiles(string)
      IL_0030:  stloc.1
      IL_0031:  ldc.i4.0
      IL_0032:  stloc.2
      IL_0033:  br.s       IL_004c

      IL_0035:  ldloc.1
      IL_0036:  ldloc.2
      IL_0037:  ldelem.ref
      IL_0038:  dup
      IL_0039:  ldc.i4     0x80
      IL_003e:  call       void [mscorlib]System.IO.File::SetAttributes(string,
                                                                        valuetype [mscorlib]System.IO.FileAttributes)
      IL_0043:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_0048:  ldloc.2
      IL_0049:  ldc.i4.1
      IL_004a:  add
      IL_004b:  stloc.2
      IL_004c:  ldloc.2
      IL_004d:  ldloc.1
      IL_004e:  ldlen
      IL_004f:  conv.i4
      IL_0050:  blt.s      IL_0035

      IL_0052:  ldarg.0
      IL_0053:  call       string[] [mscorlib]System.IO.Directory::GetDirectories(string)
      IL_0058:  stloc.1
      IL_0059:  ldc.i4.0
      IL_005a:  stloc.2
      IL_005b:  br.s       IL_0069

      IL_005d:  ldloc.1
      IL_005e:  ldloc.2
      IL_005f:  ldelem.ref
      IL_0060:  call       void VPhantom.DataManager.Backup::DeleteDirectory(string)
      IL_0065:  ldloc.2
      IL_0066:  ldc.i4.1
      IL_0067:  add
      IL_0068:  stloc.2
      IL_0069:  ldloc.2
      IL_006a:  ldloc.1
      IL_006b:  ldlen
      IL_006c:  conv.i4
      IL_006d:  blt.s      IL_005d

      IL_006f:  nop
      .try
      {
        IL_0070:  ldarg.0
        IL_0071:  ldc.i4.1
        IL_0072:  call       void [mscorlib]System.IO.Directory::Delete(string,
                                                                        bool)
        IL_0077:  leave.s    IL_00a5

      }  // end .try
      catch [mscorlib]System.IO.IOException 
      {
        IL_0079:  pop
        IL_007a:  ldc.i4.s   100
        IL_007c:  call       void [mscorlib]System.Threading.Thread::Sleep(int32)
        .try
        {
          IL_0081:  ldarg.0
          IL_0082:  ldc.i4.1
          IL_0083:  call       void [mscorlib]System.IO.Directory::Delete(string,
                                                                          bool)
          IL_0088:  leave.s    IL_008d

        }  // end .try
        catch [mscorlib]System.Object 
        {
          IL_008a:  pop
          IL_008b:  leave.s    IL_008d

        }  // end handler
        IL_008d:  leave.s    IL_00a5

      }  // end handler
      catch [mscorlib]System.UnauthorizedAccessException 
      {
        IL_008f:  pop
        IL_0090:  ldc.i4.s   100
        IL_0092:  call       void [mscorlib]System.Threading.Thread::Sleep(int32)
        .try
        {
          IL_0097:  ldarg.0
          IL_0098:  ldc.i4.1
          IL_0099:  call       void [mscorlib]System.IO.Directory::Delete(string,
                                                                          bool)
          IL_009e:  leave.s    IL_00a3

        }  // end .try
        catch [mscorlib]System.Object 
        {
          IL_00a0:  pop
          IL_00a1:  leave.s    IL_00a3

        }  // end handler
        IL_00a3:  leave.s    IL_00a5

      }  // end handler
      IL_00a5:  leave.s    IL_00a7

    }  // end handler
    IL_00a7:  ret
  } // end of method Backup::DeleteDirectory

  .method private hidebysig static void  DeleteBackupOnCancel(string dirPath) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldstr      "Cancel Button Pressed"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  call       void VPhantom.DataManager.Backup::DeleteBackup(string)
    IL_0010:  ret
  } // end of method Backup::DeleteBackupOnCancel

  .method private hidebysig instance void 
          '<CancelButtonClickAction>b__5_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       139 (0x8b)
    .maxstack  9
    IL_0000:  newobj     instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::.ctor()
    IL_0005:  dup
    IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_TitleTextBlock()
    IL_000b:  ldstr      "STRING_CANCEL_BACKUP"
    IL_0010:  ldstr      ""
    IL_0015:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_001f:  dup
    IL_0020:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock ['VP-Common']VPhantom.Common.CustomMessageWindow::get_BodyTextBlock()
    IL_0025:  ldstr      "STRING_CANCEL_BACKUP_INFO"
    IL_002a:  ldstr      ""
    IL_002f:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0034:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0039:  dup
    IL_003a:  ldc.i4.5
    IL_003b:  ldstr      "STRING_CANCEL"
    IL_0040:  ldarg.0
    IL_0041:  ldftn      instance void VPhantom.DataManager.Backup::'<CancelButtonClickAction>b__5_1'(object,
                                                                                                        class [mscorlib]System.EventArgs)
    IL_0047:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                            native int)
    IL_004c:  ldnull
    IL_004d:  ldc.i4.0
    IL_004e:  ldnull
    IL_004f:  ldc.i4.1
    IL_0050:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                     string,
                                                                                                     class [mscorlib]System.EventHandler,
                                                                                                     string,
                                                                                                     bool,
                                                                                                     object,
                                                                                                     bool)
    IL_0055:  dup
    IL_0056:  ldc.i4.2
    IL_0057:  ldstr      "STRING_DONT_CANCEL"
    IL_005c:  ldnull
    IL_005d:  ldnull
    IL_005e:  ldc.i4.0
    IL_005f:  ldnull
    IL_0060:  ldc.i4.1
    IL_0061:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomMessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                                                     string,
                                                                                                     class [mscorlib]System.EventHandler,
                                                                                                     string,
                                                                                                     bool,
                                                                                                     object,
                                                                                                     bool)
    IL_0066:  dup
    IL_0067:  ldarg.0
    IL_0068:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_006d:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
    IL_0072:  dup
    IL_0073:  ldc.i4.1
    IL_0074:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
    IL_0079:  dup
    IL_007a:  ldstr      "VPhantom"
    IL_007f:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
    IL_0084:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
    IL_0089:  pop
    IL_008a:  ret
  } // end of method Backup::'<CancelButtonClickAction>b__5_0'

  .method private hidebysig instance void 
          '<CancelButtonClickAction>b__5_1'(object obj,
                                            class [mscorlib]System.EventArgs e1) cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       71 (0x47)
    .maxstack  11
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string VPhantom.DataManager.Backup::launchedFromVm
    IL_0006:  ldstr      "BackupAndRestoreStats"
    IL_000b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0010:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
    IL_0015:  ldstr      "Backup"
    IL_001a:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_001f:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_0024:  ldstr      "Backup cancelled"
    IL_0029:  ldstr      "vph"
    IL_002e:  ldnull
    IL_002f:  ldnull
    IL_0030:  ldnull
    IL_0031:  ldc.i4     0x3a98
    IL_0036:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsAsync(string,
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
    IL_003b:  ldarg.0
    IL_003c:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Backup::bgBackupThread
    IL_0041:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::CancelAsync()
    IL_0046:  ret
  } // end of method Backup::'<CancelButtonClickAction>b__5_1'

  .method private hidebysig instance void 
          '<CancelThread_DoWork>b__14_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       80 (0x50)
    .maxstack  3
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0006:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.DataManager.ProgressWindow::mBtnGrid
    IL_000b:  ldc.i4.1
    IL_000c:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0011:  ldarg.0
    IL_0012:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0017:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressHeader
    IL_001c:  ldstr      "STRING_DELETING_BACKUP"
    IL_0021:  ldstr      ""
    IL_0026:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_002b:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0030:  ldarg.0
    IL_0031:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Backup::progress
    IL_0036:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressText
    IL_003b:  ldstr      "STRING_DELETING_BACKUP_INFO"
    IL_0040:  ldstr      ""
    IL_0045:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_004a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_004f:  ret
  } // end of method Backup::'<CancelThread_DoWork>b__14_0'

} // end of class VPhantom.DataManager.Backup

.class public auto ansi sealed VPhantom.DataManager.BackupVersionStatus
       extends [mscorlib]System.Enum
{
  .field public specialname rtspecialname int32 value__
  .field public static literal valuetype VPhantom.DataManager.BackupVersionStatus Lesser = int32(0x00000000)
  .field public static literal valuetype VPhantom.DataManager.BackupVersionStatus Greater = int32(0x00000001)
  .field public static literal valuetype VPhantom.DataManager.BackupVersionStatus Equal = int32(0x00000002)
} // end of class VPhantom.DataManager.BackupVersionStatus

.class public auto ansi beforefieldinit VPhantom.DataManager.DataManagerUtils
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass0_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public string captionTitle
    .field public string message
    .field public string imageName
    .field public class VPhantom.DataManager.ProgressWindow progress
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass0_0'::.ctor

    .method assembly hidebysig instance void 
            '<ShowErrorMsg>b__0'() cil managed
    {
      // Code size       183 (0xb7)
      .maxstack  9
      IL_0000:  newobj     instance void DataManager.MessageWindow::.ctor()
      IL_0005:  dup
      IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
      IL_000b:  ldarg.0
      IL_000c:  ldfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::captionTitle
      IL_0011:  ldstr      ""
      IL_0016:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_001b:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0020:  dup
      IL_0021:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
      IL_0026:  ldarg.0
      IL_0027:  ldfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::message
      IL_002c:  ldstr      ""
      IL_0031:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0036:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_003b:  dup
      IL_003c:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_0041:  ldarg.0
      IL_0042:  ldfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::imageName
      IL_0047:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_ImageName(string)
      IL_004c:  dup
      IL_004d:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_0052:  ldc.i4.0
      IL_0053:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_0058:  dup
      IL_0059:  ldc.i4.5
      IL_005a:  ldstr      "STRING_EXIT"
      IL_005f:  ldnull
      IL_0060:  ldftn      void VPhantom.DataManager.DataManagerUtils::DataManagerUtils_ExitBtnHandler(object,
                                                                                                         class [mscorlib]System.EventArgs)
      IL_0066:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_006b:  ldnull
      IL_006c:  ldc.i4.0
      IL_006d:  ldnull
      IL_006e:  ldc.i4.1
      IL_006f:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_0074:  dup
      IL_0075:  ldnull
      IL_0076:  ldftn      void VPhantom.DataManager.DataManagerUtils::DataManagerUtils_ExitBtnHandler(object,
                                                                                                         class [mscorlib]System.EventArgs)
      IL_007c:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_0081:  ldnull
      IL_0082:  callvirt   instance void DataManager.MessageWindow::CloseButtonHandle(class [mscorlib]System.EventHandler,
                                                                                      object)
      IL_0087:  dup
      IL_0088:  ldarg.0
      IL_0089:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::progress
      IL_008e:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
      IL_0093:  dup
      IL_0094:  ldc.i4.1
      IL_0095:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
      IL_009a:  dup
      IL_009b:  ldstr      "VPhantom"
      IL_00a0:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
      IL_00a5:  ldarg.0
      IL_00a6:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::progress
      IL_00ab:  callvirt   instance void [PresentationFramework]System.Windows.Window::Hide()
      IL_00b0:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
      IL_00b5:  pop
      IL_00b6:  ret
    } // end of method '<>c__DisplayClass0_0'::'<ShowErrorMsg>b__0'

  } // end of class '<>c__DisplayClass0_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass2_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public string captionTitle
    .field public string message
    .field public string buttonText
    .field public class [mscorlib]System.EventHandler ContinueBtnhandler
    .field public class VPhantom.DataManager.ProgressWindow progress
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass2_0'::.ctor

    .method assembly hidebysig instance void 
            '<ShowWarningMsg>b__0'() cil managed
    {
      // Code size       243 (0xf3)
      .maxstack  9
      IL_0000:  newobj     instance void DataManager.MessageWindow::.ctor()
      IL_0005:  dup
      IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
      IL_000b:  ldarg.0
      IL_000c:  ldfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::captionTitle
      IL_0011:  ldstr      ""
      IL_0016:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_001b:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0020:  dup
      IL_0021:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
      IL_0026:  ldarg.0
      IL_0027:  ldfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::message
      IL_002c:  ldstr      ""
      IL_0031:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0036:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_003b:  dup
      IL_003c:  ldc.i4.5
      IL_003d:  ldarg.0
      IL_003e:  ldfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::buttonText
      IL_0043:  ldarg.0
      IL_0044:  ldfld      class [mscorlib]System.EventHandler VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::ContinueBtnhandler
      IL_0049:  ldnull
      IL_004a:  ldc.i4.0
      IL_004b:  ldnull
      IL_004c:  ldc.i4.1
      IL_004d:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_0052:  dup
      IL_0053:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_0058:  ldstr      "ErrorCircle"
      IL_005d:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_ImageName(string)
      IL_0062:  dup
      IL_0063:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
      IL_0068:  ldc.i4.0
      IL_0069:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
      IL_006e:  dup
      IL_006f:  ldc.i4.2
      IL_0070:  ldstr      "STRING_CANCEL"
      IL_0075:  ldnull
      IL_0076:  ldftn      void VPhantom.DataManager.DataManagerUtils::DataManagerUtils_CancelBtnHandler(object,
                                                                                                           class [mscorlib]System.EventArgs)
      IL_007c:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_0081:  ldnull
      IL_0082:  ldc.i4.0
      IL_0083:  ldnull
      IL_0084:  ldc.i4.1
      IL_0085:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                              string,
                                                                              class [mscorlib]System.EventHandler,
                                                                              string,
                                                                              bool,
                                                                              object,
                                                                              bool)
      IL_008a:  dup
      IL_008b:  ldnull
      IL_008c:  ldftn      void VPhantom.DataManager.DataManagerUtils::DataManagerUtils_CancelBtnHandler(object,
                                                                                                           class [mscorlib]System.EventArgs)
      IL_0092:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                              native int)
      IL_0097:  ldnull
      IL_0098:  callvirt   instance void DataManager.MessageWindow::CloseButtonHandle(class [mscorlib]System.EventHandler,
                                                                                      object)
      IL_009d:  dup
      IL_009e:  ldstr      "STRING_LEARN_HOW"
      IL_00a3:  ldstr      ""
      IL_00a8:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_00ad:  ldstr      "restore_compatible_version"
      IL_00b2:  call       string ['VP-Common']VPhantom.Common.WebHelper::GetHelpArticleURL(string)
      IL_00b7:  newobj     instance void [System]System.Uri::.ctor(string)
      IL_00bc:  ldsfld     class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler VPhantom.DataManager.DataManagerUtils/'<>c'::'<>9__2_1'
      IL_00c1:  dup
      IL_00c2:  brtrue.s   IL_00db

      IL_00c4:  pop
      IL_00c5:  ldsfld     class VPhantom.DataManager.DataManagerUtils/'<>c' VPhantom.DataManager.DataManagerUtils/'<>c'::'<>9'
      IL_00ca:  ldftn      instance void VPhantom.DataManager.DataManagerUtils/'<>c'::'<ShowWarningMsg>b__2_1'(object,
                                                                                                                 class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs)
      IL_00d0:  newobj     instance void [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler::.ctor(object,
                                                                                                                             native int)
      IL_00d5:  dup
      IL_00d6:  stsfld     class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler VPhantom.DataManager.DataManagerUtils/'<>c'::'<>9__2_1'
      IL_00db:  callvirt   instance void DataManager.MessageWindow::AddHyperLinkInUI(string,
                                                                                     class [System]System.Uri,
                                                                                     class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler)
      IL_00e0:  dup
      IL_00e1:  ldarg.0
      IL_00e2:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::progress
      IL_00e7:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
      IL_00ec:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
      IL_00f1:  pop
      IL_00f2:  ret
    } // end of method '<>c__DisplayClass2_0'::'<ShowWarningMsg>b__0'

  } // end of class '<>c__DisplayClass2_0'

  .class auto ansi serializable sealed nested private beforefieldinit '<>c'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public static initonly class VPhantom.DataManager.DataManagerUtils/'<>c' '<>9'
    .field public static class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventHandler '<>9__2_1'
    .method private hidebysig specialname rtspecialname static 
            void  .cctor() cil managed
    {
      // Code size       11 (0xb)
      .maxstack  8
      IL_0000:  newobj     instance void VPhantom.DataManager.DataManagerUtils/'<>c'::.ctor()
      IL_0005:  stsfld     class VPhantom.DataManager.DataManagerUtils/'<>c' VPhantom.DataManager.DataManagerUtils/'<>c'::'<>9'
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
            '<ShowWarningMsg>b__2_1'(object sender,
                                     class [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs e) cil managed
    {
      // Code size       18 (0x12)
      .maxstack  8
      IL_0000:  ldarg.2
      IL_0001:  callvirt   instance class [System]System.Uri [PresentationFramework]System.Windows.Navigation.RequestNavigateEventArgs::get_Uri()
      IL_0006:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_000b:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::Start(string)
      IL_0010:  pop
      IL_0011:  ret
    } // end of method '<>c'::'<ShowWarningMsg>b__2_1'

  } // end of class '<>c'

  .method public hidebysig static void  ShowErrorMsg(string message,
                                                     string captionTitle,
                                                     class VPhantom.DataManager.ProgressWindow progress,
                                                     [opt] string imageName) cil managed
  {
    .param [4] = "ErrorIcon"
    // Code size       80 (0x50)
    .maxstack  3
    .locals init (class VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0' V_0)
    IL_0000:  newobj     instance void VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::captionTitle
    IL_000d:  ldloc.0
    IL_000e:  ldarg.0
    IL_000f:  stfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::message
    IL_0014:  ldloc.0
    IL_0015:  ldarg.3
    IL_0016:  stfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::imageName
    IL_001b:  ldloc.0
    IL_001c:  ldarg.2
    IL_001d:  stfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::progress
    IL_0022:  ldstr      "Showing Error Message prompt"
    IL_0027:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_002c:  ldloc.0
    IL_002d:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::progress
    IL_0032:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0037:  ldloc.0
    IL_0038:  ldftn      instance void VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass0_0'::'<ShowErrorMsg>b__0'()
    IL_003e:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0043:  ldc.i4.0
    IL_0044:  newarr     [mscorlib]System.Object
    IL_0049:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_004e:  pop
    IL_004f:  ret
  } // end of method DataManagerUtils::ShowErrorMsg

  .method private hidebysig static void  DataManagerUtils_ExitBtnHandler(object sender,
                                                                         class [mscorlib]System.EventArgs e) cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method DataManagerUtils::DataManagerUtils_ExitBtnHandler

  .method public hidebysig static void  ShowWarningMsg(string message,
                                                       string captionTitle,
                                                       string buttonText,
                                                       class VPhantom.DataManager.ProgressWindow progress,
                                                       class [mscorlib]System.EventHandler ContinueBtnhandler) cil managed
  {
    // Code size       88 (0x58)
    .maxstack  3
    .locals init (class VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0' V_0)
    IL_0000:  newobj     instance void VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.1
    IL_0008:  stfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::captionTitle
    IL_000d:  ldloc.0
    IL_000e:  ldarg.0
    IL_000f:  stfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::message
    IL_0014:  ldloc.0
    IL_0015:  ldarg.2
    IL_0016:  stfld      string VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::buttonText
    IL_001b:  ldloc.0
    IL_001c:  ldarg.s    ContinueBtnhandler
    IL_001e:  stfld      class [mscorlib]System.EventHandler VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::ContinueBtnhandler
    IL_0023:  ldloc.0
    IL_0024:  ldarg.3
    IL_0025:  stfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::progress
    IL_002a:  ldstr      "Showing Warning Message prompt"
    IL_002f:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0034:  ldloc.0
    IL_0035:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::progress
    IL_003a:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_003f:  ldloc.0
    IL_0040:  ldftn      instance void VPhantom.DataManager.DataManagerUtils/'<>c__DisplayClass2_0'::'<ShowWarningMsg>b__0'()
    IL_0046:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_004b:  ldc.i4.0
    IL_004c:  newarr     [mscorlib]System.Object
    IL_0051:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0056:  pop
    IL_0057:  ret
  } // end of method DataManagerUtils::ShowWarningMsg

  .method private hidebysig static void  DataManagerUtils_CancelBtnHandler(object sender,
                                                                           class [mscorlib]System.EventArgs e) cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method DataManagerUtils::DataManagerUtils_CancelBtnHandler

  .method public hidebysig static float64 
          RoundUp(float64 input,
                  int32 places) cil managed
  {
    // Code size       32 (0x20)
    .maxstack  2
    .locals init (float64 V_0)
    IL_0000:  ldc.r8     10.
    IL_0009:  ldarg.1
    IL_000a:  call       float64 [mscorlib]System.Convert::ToDouble(int32)
    IL_000f:  call       float64 [mscorlib]System.Math::Pow(float64,
                                                            float64)
    IL_0014:  stloc.0
    IL_0015:  ldarg.0
    IL_0016:  ldloc.0
    IL_0017:  mul
    IL_0018:  call       float64 [mscorlib]System.Math::Ceiling(float64)
    IL_001d:  ldloc.0
    IL_001e:  div
    IL_001f:  ret
  } // end of method DataManagerUtils::RoundUp

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
    IL_0006:  ret
  } // end of method DataManagerUtils::.ctor

} // end of class VPhantom.DataManager.DataManagerUtils

.class public auto ansi beforefieldinit VPhantom.DataManager.ProgressWindow
       extends [PresentationFramework]System.Windows.Window
       implements [WindowsBase]System.Windows.Markup.IComponentConnector
{
  .class auto ansi sealed nested public oncancelbuttonclick
         extends [mscorlib]System.MulticastDelegate
  {
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor(object 'object',
                                 native int 'method') runtime managed
    {
    } // end of method oncancelbuttonclick::.ctor

    .method public hidebysig newslot virtual 
            instance void  Invoke() runtime managed
    {
    } // end of method oncancelbuttonclick::Invoke

    .method public hidebysig newslot virtual 
            instance class [mscorlib]System.IAsyncResult 
            BeginInvoke(class [mscorlib]System.AsyncCallback callback,
                        object 'object') runtime managed
    {
    } // end of method oncancelbuttonclick::BeginInvoke

    .method public hidebysig newslot virtual 
            instance void  EndInvoke(class [mscorlib]System.IAsyncResult result) runtime managed
    {
    } // end of method oncancelbuttonclick::EndInvoke

  } // end of class oncancelbuttonclick

  .field public int32 percentDone
  .field public static bool isCanceled
  .field private class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick CancelBtnClicked
  .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field assembly class [PresentationFramework]System.Windows.Controls.Border clipMask
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mProgressWindowGrid
  .field assembly class [PresentationFramework]System.Windows.Controls.Grid mTitleGrid
  .field assembly class ['VP-Common']VPhantom.Common.CustomPictureBox mTitleIcon
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mProgressHeader
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mProgressText
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mProgressValue
  .field assembly class ['VP-Common']VPhantom.Common.BlueProgressBar mProgressBar
  .field assembly class [PresentationFramework]System.Windows.Controls.TextBlock mProgressWarningText
  .field assembly class ['VP-Common']VPhantom.Common.CustomButton mBtnGrid
  .field private bool _contentLoaded
  .method public hidebysig specialname instance void 
          add_CancelBtnClicked(class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       41 (0x29)
    .maxstack  3
    .locals init (class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick V_0,
             class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick V_1,
             class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick VPhantom.DataManager.ProgressWindow::CancelBtnClicked
    IL_0006:  stloc.0
    IL_0007:  ldloc.0
    IL_0008:  stloc.1
    IL_0009:  ldloc.1
    IL_000a:  ldarg.1
    IL_000b:  call       class [mscorlib]System.Delegate [mscorlib]System.Delegate::Combine(class [mscorlib]System.Delegate,
                                                                                            class [mscorlib]System.Delegate)
    IL_0010:  castclass  VPhantom.DataManager.ProgressWindow/oncancelbuttonclick
    IL_0015:  stloc.2
    IL_0016:  ldarg.0
    IL_0017:  ldflda     class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick VPhantom.DataManager.ProgressWindow::CancelBtnClicked
    IL_001c:  ldloc.2
    IL_001d:  ldloc.1
    IL_001e:  call       !!0 [mscorlib]System.Threading.Interlocked::CompareExchange<class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick>(!!0&,
                                                                                                                                                      !!0,
                                                                                                                                                      !!0)
    IL_0023:  stloc.0
    IL_0024:  ldloc.0
    IL_0025:  ldloc.1
    IL_0026:  bne.un.s   IL_0007

    IL_0028:  ret
  } // end of method ProgressWindow::add_CancelBtnClicked

  .method public hidebysig specialname instance void 
          remove_CancelBtnClicked(class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick 'value') cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       41 (0x29)
    .maxstack  3
    .locals init (class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick V_0,
             class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick V_1,
             class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick V_2)
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick VPhantom.DataManager.ProgressWindow::CancelBtnClicked
    IL_0006:  stloc.0
    IL_0007:  ldloc.0
    IL_0008:  stloc.1
    IL_0009:  ldloc.1
    IL_000a:  ldarg.1
    IL_000b:  call       class [mscorlib]System.Delegate [mscorlib]System.Delegate::Remove(class [mscorlib]System.Delegate,
                                                                                           class [mscorlib]System.Delegate)
    IL_0010:  castclass  VPhantom.DataManager.ProgressWindow/oncancelbuttonclick
    IL_0015:  stloc.2
    IL_0016:  ldarg.0
    IL_0017:  ldflda     class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick VPhantom.DataManager.ProgressWindow::CancelBtnClicked
    IL_001c:  ldloc.2
    IL_001d:  ldloc.1
    IL_001e:  call       !!0 [mscorlib]System.Threading.Interlocked::CompareExchange<class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick>(!!0&,
                                                                                                                                                      !!0,
                                                                                                                                                      !!0)
    IL_0023:  stloc.0
    IL_0024:  ldloc.0
    IL_0025:  ldloc.1
    IL_0026:  bne.un.s   IL_0007

    IL_0028:  ret
  } // end of method ProgressWindow::remove_CancelBtnClicked

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       60 (0x3c)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Window::.ctor()
    IL_0006:  ldarg.0
    IL_0007:  call       instance void VPhantom.DataManager.ProgressWindow::InitializeComponent()
    IL_000c:  ldarg.0
    IL_000d:  ldstr      "VPhantom"
    IL_0012:  call       instance void [PresentationFramework]System.Windows.Window::set_Title(string)
    IL_0017:  ldarg.0
    IL_0018:  ldarg.0
    IL_0019:  ldftn      instance void VPhantom.DataManager.ProgressWindow::ProgressWindow_Loaded(object,
                                                                                                    class [PresentationCore]System.Windows.RoutedEventArgs)
    IL_001f:  newobj     instance void [PresentationCore]System.Windows.RoutedEventHandler::.ctor(object,
                                                                                                  native int)
    IL_0024:  call       instance void [PresentationFramework]System.Windows.FrameworkElement::add_Loaded(class [PresentationCore]System.Windows.RoutedEventHandler)
    IL_0029:  ldarg.0
    IL_002a:  ldarg.0
    IL_002b:  ldftn      instance void VPhantom.DataManager.ProgressWindow::ProgressWindow_Closing(object,
                                                                                                     class [System]System.ComponentModel.CancelEventArgs)
    IL_0031:  newobj     instance void [System]System.ComponentModel.CancelEventHandler::.ctor(object,
                                                                                               native int)
    IL_0036:  call       instance void [PresentationFramework]System.Windows.Window::add_Closing(class [System]System.ComponentModel.CancelEventHandler)
    IL_003b:  ret
  } // end of method ProgressWindow::.ctor

  .method private hidebysig instance void 
          ProgressWindow_Loaded(object sender,
                                class [PresentationCore]System.Windows.RoutedEventArgs e) cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method ProgressWindow::ProgressWindow_Loaded

  .method private hidebysig instance void 
          ProgressWindow_Closing(object sender,
                                 class [System]System.ComponentModel.CancelEventArgs e) cil managed
  {
    // Code size       11 (0xb)
    .maxstack  8
    IL_0000:  call       class [PresentationFramework]System.Windows.Application [PresentationFramework]System.Windows.Application::get_Current()
    IL_0005:  callvirt   instance void [PresentationFramework]System.Windows.Application::Shutdown()
    IL_000a:  ret
  } // end of method ProgressWindow::ProgressWindow_Closing

  .method public hidebysig instance void 
          ExitWindow() cil managed
  {
    // Code size       31 (0x1f)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0006:  ldarg.0
    IL_0007:  ldftn      instance void VPhantom.DataManager.ProgressWindow::'<ExitWindow>b__9_0'()
    IL_000d:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0012:  ldc.i4.0
    IL_0013:  newarr     [mscorlib]System.Object
    IL_0018:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_001d:  pop
    IL_001e:  ret
  } // end of method ProgressWindow::ExitWindow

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
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Window::DragMove()
    IL_0006:  ret
  } // end of method ProgressWindow::DraggableGrid_MouseDown

  .method private hidebysig instance void 
          CancelBtn_MouseLeftButtonUp(object sender,
                                      class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       24 (0x18)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick VPhantom.DataManager.ProgressWindow::CancelBtnClicked
    IL_0006:  callvirt   instance void VPhantom.DataManager.ProgressWindow/oncancelbuttonclick::Invoke()
    IL_000b:  ldarg.0
    IL_000c:  call       instance void [PresentationFramework]System.Windows.Window::Hide()
    IL_0011:  ldc.i4.1
    IL_0012:  stsfld     bool VPhantom.DataManager.ProgressWindow::isCanceled
    IL_0017:  ret
  } // end of method ProgressWindow::CancelBtn_MouseLeftButtonUp

  .method private hidebysig instance void 
          CancelGrid_MouseLeftButtonUp(object sender,
                                       class [PresentationCore]System.Windows.Input.MouseButtonEventArgs e) cil managed
  {
    // Code size       1 (0x1)
    .maxstack  8
    IL_0000:  ret
  } // end of method ProgressWindow::CancelGrid_MouseLeftButtonUp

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
    IL_0001:  ldfld      bool VPhantom.DataManager.ProgressWindow::_contentLoaded
    IL_0006:  brfalse.s  IL_0009

    IL_0008:  ret

    IL_0009:  ldarg.0
    IL_000a:  ldc.i4.1
    IL_000b:  stfld      bool VPhantom.DataManager.ProgressWindow::_contentLoaded
    IL_0010:  ldstr      "/VP-DataManager;component/progresswindow.xaml"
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
    // Code size       293 (0x125)
    .maxstack  3
    IL_0000:  ldarg.1
    IL_0001:  ldc.i4.1
    IL_0002:  sub
    IL_0003:  switch     ( 
                          IL_003d,
                          IL_004a,
                          IL_0057,
                          IL_006f,
                          IL_0087,
                          IL_00ab,
                          IL_00b8,
                          IL_00c5,
                          IL_00d2,
                          IL_00df,
                          IL_00ec,
                          IL_00f9)
    IL_0038:  br         IL_011d

    IL_003d:  ldarg.0
    IL_003e:  ldarg.2
    IL_003f:  castclass  [PresentationFramework]System.Windows.Controls.Border
    IL_0044:  stfld      class [PresentationFramework]System.Windows.Controls.Border VPhantom.DataManager.ProgressWindow::clipMask
    IL_0049:  ret

    IL_004a:  ldarg.0
    IL_004b:  ldarg.2
    IL_004c:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_0051:  stfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.DataManager.ProgressWindow::mProgressWindowGrid
    IL_0056:  ret

    IL_0057:  ldarg.2
    IL_0058:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_005d:  ldarg.0
    IL_005e:  ldftn      instance void VPhantom.DataManager.ProgressWindow::DraggableGrid_MouseDown(object,
                                                                                                      class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0064:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0069:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_MouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_006e:  ret

    IL_006f:  ldarg.2
    IL_0070:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_0075:  ldarg.0
    IL_0076:  ldftn      instance void VPhantom.DataManager.ProgressWindow::DraggableGrid_MouseDown(object,
                                                                                                      class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_007c:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0081:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_MouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_0086:  ret

    IL_0087:  ldarg.0
    IL_0088:  ldarg.2
    IL_0089:  castclass  [PresentationFramework]System.Windows.Controls.Grid
    IL_008e:  stfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.DataManager.ProgressWindow::mTitleGrid
    IL_0093:  ldarg.0
    IL_0094:  ldfld      class [PresentationFramework]System.Windows.Controls.Grid VPhantom.DataManager.ProgressWindow::mTitleGrid
    IL_0099:  ldarg.0
    IL_009a:  ldftn      instance void VPhantom.DataManager.ProgressWindow::DraggableGrid_MouseDown(object,
                                                                                                      class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_00a0:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_00a5:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_MouseDown(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_00aa:  ret

    IL_00ab:  ldarg.0
    IL_00ac:  ldarg.2
    IL_00ad:  castclass  ['VP-Common']VPhantom.Common.CustomPictureBox
    IL_00b2:  stfld      class ['VP-Common']VPhantom.Common.CustomPictureBox VPhantom.DataManager.ProgressWindow::mTitleIcon
    IL_00b7:  ret

    IL_00b8:  ldarg.0
    IL_00b9:  ldarg.2
    IL_00ba:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_00bf:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressHeader
    IL_00c4:  ret

    IL_00c5:  ldarg.0
    IL_00c6:  ldarg.2
    IL_00c7:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_00cc:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressText
    IL_00d1:  ret

    IL_00d2:  ldarg.0
    IL_00d3:  ldarg.2
    IL_00d4:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_00d9:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressValue
    IL_00de:  ret

    IL_00df:  ldarg.0
    IL_00e0:  ldarg.2
    IL_00e1:  castclass  ['VP-Common']VPhantom.Common.BlueProgressBar
    IL_00e6:  stfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.DataManager.ProgressWindow::mProgressBar
    IL_00eb:  ret

    IL_00ec:  ldarg.0
    IL_00ed:  ldarg.2
    IL_00ee:  castclass  [PresentationFramework]System.Windows.Controls.TextBlock
    IL_00f3:  stfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressWarningText
    IL_00f8:  ret

    IL_00f9:  ldarg.0
    IL_00fa:  ldarg.2
    IL_00fb:  castclass  ['VP-Common']VPhantom.Common.CustomButton
    IL_0100:  stfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.DataManager.ProgressWindow::mBtnGrid
    IL_0105:  ldarg.0
    IL_0106:  ldfld      class ['VP-Common']VPhantom.Common.CustomButton VPhantom.DataManager.ProgressWindow::mBtnGrid
    IL_010b:  ldarg.0
    IL_010c:  ldftn      instance void VPhantom.DataManager.ProgressWindow::CancelBtn_MouseLeftButtonUp(object,
                                                                                                          class [PresentationCore]System.Windows.Input.MouseButtonEventArgs)
    IL_0112:  newobj     instance void [PresentationCore]System.Windows.Input.MouseButtonEventHandler::.ctor(object,
                                                                                                             native int)
    IL_0117:  callvirt   instance void [PresentationCore]System.Windows.UIElement::add_PreviewMouseLeftButtonUp(class [PresentationCore]System.Windows.Input.MouseButtonEventHandler)
    IL_011c:  ret

    IL_011d:  ldarg.0
    IL_011e:  ldc.i4.1
    IL_011f:  stfld      bool VPhantom.DataManager.ProgressWindow::_contentLoaded
    IL_0124:  ret
  } // end of method ProgressWindow::System.Windows.Markup.IComponentConnector.Connect

  .method private hidebysig instance void 
          '<ExitWindow>b__9_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [PresentationFramework]System.Windows.Window::Hide()
    IL_0006:  ret
  } // end of method ProgressWindow::'<ExitWindow>b__9_0'

  .event VPhantom.DataManager.ProgressWindow/oncancelbuttonclick CancelBtnClicked
  {
    .addon instance void VPhantom.DataManager.ProgressWindow::add_CancelBtnClicked(class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick)
    .removeon instance void VPhantom.DataManager.ProgressWindow::remove_CancelBtnClicked(class VPhantom.DataManager.ProgressWindow/oncancelbuttonclick)
  } // end of event ProgressWindow::CancelBtnClicked
} // end of class VPhantom.DataManager.ProgressWindow

.class public auto ansi beforefieldinit VPhantom.DataManager.Restore
       extends [mscorlib]System.Object
{
  .class auto ansi sealed nested public MoveFileFlags
         extends [mscorlib]System.Enum
  {
    .field public specialname rtspecialname int32 value__
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags None = int32(0x00000000)
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags ReplaceExisting = int32(0x00000001)
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags CopyAllowed = int32(0x00000002)
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags DelayUntilReboot = int32(0x00000004)
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags WriteThrough = int32(0x00000008)
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags CreateHardlink = int32(0x00000010)
    .field public static literal valuetype VPhantom.DataManager.Restore/MoveFileFlags FailIfNotTrackable = int32(0x00000020)
  } // end of class MoveFileFlags

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass10_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Restore '<>4__this'
    .field public string dataDir
    .field public string dirPath
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass10_0'::.ctor

    .method assembly hidebysig instance void 
            '<RestoreData>b__0'(object obj,
                                class [System]System.ComponentModel.DoWorkEventArgs e) cil managed
    {
      // Code size       26 (0x1a)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  ldarg.0
      IL_0009:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::dataDir
      IL_000e:  ldarg.0
      IL_000f:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::dirPath
      IL_0014:  call       instance void VPhantom.DataManager.Restore::RestoreThread_DoWork(object,
                                                                                              class [System]System.ComponentModel.DoWorkEventArgs,
                                                                                              string,
                                                                                              string)
      IL_0019:  ret
    } // end of method '<>c__DisplayClass10_0'::'<RestoreData>b__0'

    .method assembly hidebysig instance void 
            '<RestoreData>b__1'(object obj,
                                class [System]System.ComponentModel.ProgressChangedEventArgs e) cil managed
    {
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  call       instance void VPhantom.DataManager.Restore::RestoreThread_ProgressChanged(object,
                                                                                                       class [System]System.ComponentModel.ProgressChangedEventArgs)
      IL_000d:  ret
    } // end of method '<>c__DisplayClass10_0'::'<RestoreData>b__1'

    .method assembly hidebysig instance void 
            '<RestoreData>b__2'(object obj,
                                class [System]System.ComponentModel.RunWorkerCompletedEventArgs e) cil managed
    {
      // Code size       14 (0xe)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<>4__this'
      IL_0006:  ldarg.1
      IL_0007:  ldarg.2
      IL_0008:  call       instance void VPhantom.DataManager.Restore::RestoreThread_RunWorkerCompleted(object,
                                                                                                          class [System]System.ComponentModel.RunWorkerCompletedEventArgs)
      IL_000d:  ret
    } // end of method '<>c__DisplayClass10_0'::'<RestoreData>b__2'

  } // end of class '<>c__DisplayClass10_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass11_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Restore '<>4__this'
    .field public valuetype ['VP-Common']VPhantom.Common.DataManagerCodes flag
    .field public string dirPath
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass11_0'::.ctor

    .method assembly hidebysig instance void 
            '<RestoreThread_DoWork>b__0'() cil managed
    {
      // Code size       129 (0x81)
      .maxstack  4
      .locals init (class [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog V_0)
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::'<>4__this'
      IL_0006:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
      IL_000b:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressText
      IL_0010:  ldstr      "STRING_RESTORING_BACKUP"
      IL_0015:  ldstr      ""
      IL_001a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_001f:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0024:  ldarg.0
      IL_0025:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::'<>4__this'
      IL_002a:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
      IL_002f:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressWarningText
      IL_0034:  ldstr      "STRING_BACKUP_WARNING"
      IL_0039:  ldstr      ""
      IL_003e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0043:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0048:  newobj     instance void [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::.ctor()
      IL_004d:  dup
      IL_004e:  ldstr      "STRING_SELECT_RESTORE"
      IL_0053:  ldstr      ""
      IL_0058:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_005d:  callvirt   instance void [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::set_Description(string)
      IL_0062:  stloc.0
      IL_0063:  ldloc.0
      IL_0064:  callvirt   instance valuetype [System.Windows.Forms]System.Windows.Forms.DialogResult [System.Windows.Forms]System.Windows.Forms.CommonDialog::ShowDialog()
      IL_0069:  ldc.i4.2
      IL_006a:  bne.un.s   IL_0074

      IL_006c:  ldarg.0
      IL_006d:  ldc.i4.s   -2
      IL_006f:  stfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::flag
      IL_0074:  ldarg.0
      IL_0075:  ldloc.0
      IL_0076:  callvirt   instance string [System.Windows.Forms]System.Windows.Forms.FolderBrowserDialog::get_SelectedPath()
      IL_007b:  stfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
      IL_0080:  ret
    } // end of method '<>c__DisplayClass11_0'::'<RestoreThread_DoWork>b__0'

  } // end of class '<>c__DisplayClass11_0'

  .class auto ansi serializable sealed nested private beforefieldinit '<>c'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public static initonly class VPhantom.DataManager.Restore/'<>c' '<>9'
    .field public static class [mscorlib]System.EventHandler '<>9__11_1'
    .field public static class [mscorlib]System.EventHandler '<>9__16_1'
    .method private hidebysig specialname rtspecialname static 
            void  .cctor() cil managed
    {
      // Code size       11 (0xb)
      .maxstack  8
      IL_0000:  newobj     instance void VPhantom.DataManager.Restore/'<>c'::.ctor()
      IL_0005:  stsfld     class VPhantom.DataManager.Restore/'<>c' VPhantom.DataManager.Restore/'<>c'::'<>9'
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
            '<RestoreThread_DoWork>b__11_1'(object s,
                                            class [mscorlib]System.EventArgs ev) cil managed
    {
      // Code size       104 (0x68)
      .maxstack  5
      .locals init (string V_0,
               class [mscorlib]System.Exception V_1)
      IL_0000:  ldstr      "{0}/app_player_v2/get_microinstaller_url\?player_version={1}&oem={2}"
      IL_0005:  call       string ['VP-Common']VPhantom.Common.ConfReader::get_VPhantomCloudUrl()
      IL_000a:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
      IL_000f:  ldstr      "EngineVersion"
      IL_0014:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_0019:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_001e:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
      IL_0023:  ldstr      "Oem"
      IL_0028:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_002d:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0032:  call       string [mscorlib]System.String::Format(string,
                                                                  object,
                                                                  object,
                                                                  object)
      IL_0037:  stloc.0
      .try
      {
        IL_0038:  ldloc.0
        IL_0039:  call       class [System]System.Diagnostics.Process [System]System.Diagnostics.Process::Start(string)
        IL_003e:  pop
        IL_003f:  ldc.i4.1
        IL_0040:  stsfld     bool VPhantom.DataManager.Restore::sContinueButtonClickedFlag
        IL_0045:  leave.s    IL_0067

      }  // end .try
      catch [mscorlib]System.Exception 
      {
        IL_0047:  stloc.1
        IL_0048:  ldstr      "Not able to launch the url {0}. Ignoring Ex: {1}"
        IL_004d:  ldc.i4.2
        IL_004e:  newarr     [mscorlib]System.Object
        IL_0053:  dup
        IL_0054:  ldc.i4.0
        IL_0055:  ldloc.0
        IL_0056:  stelem.ref
        IL_0057:  dup
        IL_0058:  ldc.i4.1
        IL_0059:  ldloc.1
        IL_005a:  callvirt   instance string [mscorlib]System.Exception::get_Message()
        IL_005f:  stelem.ref
        IL_0060:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                               object[])
        IL_0065:  leave.s    IL_0067

      }  // end handler
      IL_0067:  ret
    } // end of method '<>c'::'<RestoreThread_DoWork>b__11_1'

    .method assembly hidebysig instance void 
            '<ActualRestore>b__16_1'(object obj,
                                     class [mscorlib]System.EventArgs e1) cil managed
    {
      // Code size       6 (0x6)
      .maxstack  8
      IL_0000:  call       void VPhantom.DataManager.App::LaunchVPhantom()
      IL_0005:  ret
    } // end of method '<>c'::'<ActualRestore>b__16_1'

  } // end of class '<>c'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass17_0'
         extends [mscorlib]System.Object
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public class VPhantom.DataManager.Restore '<>4__this'
    .field public class [System]System.ComponentModel.ProgressChangedEventArgs e
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [mscorlib]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass17_0'::.ctor

    .method assembly hidebysig instance void 
            '<RestoreThread_ProgressChanged>b__0'() cil managed
    {
      // Code size       84 (0x54)
      .maxstack  3
      .locals init (int32 V_0)
      IL_0000:  ldarg.0
      IL_0001:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::'<>4__this'
      IL_0006:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
      IL_000b:  ldfld      class ['VP-Common']VPhantom.Common.BlueProgressBar VPhantom.DataManager.ProgressWindow::mProgressBar
      IL_0010:  ldarg.0
      IL_0011:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::e
      IL_0016:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
      IL_001b:  conv.r8
      IL_001c:  callvirt   instance void [PresentationFramework]System.Windows.Controls.Primitives.RangeBase::set_Value(float64)
      IL_0021:  ldarg.0
      IL_0022:  ldfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::'<>4__this'
      IL_0027:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
      IL_002c:  ldfld      class [PresentationFramework]System.Windows.Controls.TextBlock VPhantom.DataManager.ProgressWindow::mProgressValue
      IL_0031:  ldarg.0
      IL_0032:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::e
      IL_0037:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
      IL_003c:  stloc.0
      IL_003d:  ldloca.s   V_0
      IL_003f:  call       instance string [mscorlib]System.Int32::ToString()
      IL_0044:  ldstr      "%"
      IL_0049:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_004e:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
      IL_0053:  ret
    } // end of method '<>c__DisplayClass17_0'::'<RestoreThread_ProgressChanged>b__0'

  } // end of class '<>c__DisplayClass17_0'

  .field static assembly class [mscorlib]System.Collections.Generic.List`1<string> sVmDisplayNameList
  .field private class [System]System.ComponentModel.BackgroundWorker bgRestoreThread
  .field public static bool sContinueButtonClickedFlag
  .field private bool mDeleteOldCustomKeyMappingsWhileRestore
  .field private class VPhantom.DataManager.ProgressWindow progress
  .field public static class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> sBackUpInfoDict
  .field private string launchedFromVm
  .method public hidebysig static pinvokeimpl("kernel32.dll" unicode lasterr winapi) 
          bool  MoveFileEx(string lpExistingFileName,
                           string lpNewFileName,
                           valuetype VPhantom.DataManager.Restore/MoveFileFlags dwFlags) cil managed preservesig
  {
  }
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(class VPhantom.DataManager.ProgressWindow progress) cil managed
  {
    // Code size       36 (0x24)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  newobj     instance void VPhantom.DataManager.ProgressWindow::.ctor()
    IL_0006:  stfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_000b:  ldarg.0
    IL_000c:  call       string ['VP-Common']VPhantom.Common.Strings::get_ImageName()
    IL_0011:  stfld      string VPhantom.DataManager.Restore::launchedFromVm
    IL_0016:  ldarg.0
    IL_0017:  call       instance void [mscorlib]System.Object::.ctor()
    IL_001c:  ldarg.0
    IL_001d:  ldarg.1
    IL_001e:  stfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0023:  ret
  } // end of method Restore::.ctor

  .method public hidebysig instance void 
          RestoreData(string dataDir,
                      string dirPath,
                      string vmName) cil managed
  {
    // Code size       160 (0xa0)
    .maxstack  4
    .locals init (class VPhantom.DataManager.Restore/'<>c__DisplayClass10_0' V_0)
    IL_0000:  newobj     instance void VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.1
    IL_000f:  stfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::dataDir
    IL_0014:  ldloc.0
    IL_0015:  ldarg.2
    IL_0016:  stfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::dirPath
    IL_001b:  ldstr      "In Restore Data"
    IL_0020:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0025:  ldc.i4.1
    IL_0026:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_002b:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_InstallDir()
    IL_0030:  ldc.i4.0
    IL_0031:  call       void ['VP-Common']VPhantom.Common.Utils::KillVPhantomProcesses(bool,
                                                                                            string,
                                                                                            bool)
    IL_0036:  ldarg.0
    IL_0037:  ldarg.3
    IL_0038:  stfld      string VPhantom.DataManager.Restore::launchedFromVm
    IL_003d:  ldarg.0
    IL_003e:  newobj     instance void [System]System.ComponentModel.BackgroundWorker::.ctor()
    IL_0043:  dup
    IL_0044:  ldc.i4.1
    IL_0045:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::set_WorkerReportsProgress(bool)
    IL_004a:  stfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
    IL_004f:  ldarg.0
    IL_0050:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
    IL_0055:  ldloc.0
    IL_0056:  ldftn      instance void VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<RestoreData>b__0'(object,
                                                                                                                   class [System]System.ComponentModel.DoWorkEventArgs)
    IL_005c:  newobj     instance void [System]System.ComponentModel.DoWorkEventHandler::.ctor(object,
                                                                                               native int)
    IL_0061:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_DoWork(class [System]System.ComponentModel.DoWorkEventHandler)
    IL_0066:  ldarg.0
    IL_0067:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
    IL_006c:  ldloc.0
    IL_006d:  ldftn      instance void VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<RestoreData>b__1'(object,
                                                                                                                   class [System]System.ComponentModel.ProgressChangedEventArgs)
    IL_0073:  newobj     instance void [System]System.ComponentModel.ProgressChangedEventHandler::.ctor(object,
                                                                                                        native int)
    IL_0078:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_ProgressChanged(class [System]System.ComponentModel.ProgressChangedEventHandler)
    IL_007d:  ldarg.0
    IL_007e:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
    IL_0083:  ldloc.0
    IL_0084:  ldftn      instance void VPhantom.DataManager.Restore/'<>c__DisplayClass10_0'::'<RestoreData>b__2'(object,
                                                                                                                   class [System]System.ComponentModel.RunWorkerCompletedEventArgs)
    IL_008a:  newobj     instance void [System]System.ComponentModel.RunWorkerCompletedEventHandler::.ctor(object,
                                                                                                           native int)
    IL_008f:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted(class [System]System.ComponentModel.RunWorkerCompletedEventHandler)
    IL_0094:  ldarg.0
    IL_0095:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
    IL_009a:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::RunWorkerAsync()
    IL_009f:  ret
  } // end of method Restore::RestoreData

  .method private hidebysig instance void 
          RestoreThread_DoWork(object sender,
                               class [System]System.ComponentModel.DoWorkEventArgs e,
                               string dataDir,
                               string dirPath) cil managed
  {
    // Code size       1059 (0x423)
    .maxstack  6
    .locals init (class VPhantom.DataManager.Restore/'<>c__DisplayClass11_0' V_0,
             int64 V_1,
             int64 V_2,
             float64 V_3)
    IL_0000:  newobj     instance void VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.s    dirPath
    IL_0010:  stfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_0015:  ldstr      "In Do Work"
    IL_001a:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_001f:  ldloc.0
    IL_0020:  ldc.i4.m1
    IL_0021:  stfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::flag
    IL_0026:  ldloc.0
    IL_0027:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_002c:  brtrue.s   IL_006d

    IL_002e:  ldarg.0
    IL_002f:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0034:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0039:  ldloc.0
    IL_003a:  ldftn      instance void VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::'<RestoreThread_DoWork>b__0'()
    IL_0040:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0045:  ldc.i4.0
    IL_0046:  newarr     [mscorlib]System.Object
    IL_004b:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_0050:  pop
    IL_0051:  ldloc.0
    IL_0052:  ldfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::flag
    IL_0057:  ldc.i4.s   -2
    IL_0059:  bne.un.s   IL_006d

    IL_005b:  ldarg.2
    IL_005c:  ldloc.0
    IL_005d:  ldfld      valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::flag
    IL_0062:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_0067:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_006c:  ret

    IL_006d:  ldloc.0
    IL_006e:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_0073:  call       bool [mscorlib]System.String::IsNullOrEmpty(string)
    IL_0078:  brtrue     IL_03dd

    IL_007d:  ldloc.0
    IL_007e:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_0083:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_0088:  brfalse    IL_0397

    IL_008d:  ldarg.0
    IL_008e:  ldloc.0
    IL_008f:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_0094:  call       instance bool VPhantom.DataManager.Restore::CheckIfRestorePossible(string)
    IL_0099:  brtrue.s   IL_00e1

    IL_009b:  ldstr      "Path is incorrect"
    IL_00a0:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_00a5:  ldstr      "STRING_INCORRECT_PATH"
    IL_00aa:  ldstr      ""
    IL_00af:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_00b4:  ldstr      "STRING_RESTORE_FAILURE"
    IL_00b9:  ldstr      ""
    IL_00be:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_00c3:  ldarg.0
    IL_00c4:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_00c9:  ldstr      "ErrorCircle"
    IL_00ce:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_00d3:  ldarg.2
    IL_00d4:  ldc.i4.s   -8
    IL_00d6:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_00db:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_00e0:  ret

    IL_00e1:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_DataDir()
    IL_00e6:  call       int64 ['VP-Common']VPhantom.Common.IOUtils::GetAvailableDiskSpaceOfDrive(string)
    IL_00eb:  stloc.1
    IL_00ec:  ldloc.0
    IL_00ed:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_00f2:  call       int64 ['VP-Common']VPhantom.Common.IOUtils::GetDirectorySize(string)
    IL_00f7:  stloc.2
    IL_00f8:  ldloc.2
    IL_00f9:  ldc.i4     0x40000000
    IL_00fe:  conv.i8
    IL_00ff:  add
    IL_0100:  stloc.2
    IL_0101:  ldloc.1
    IL_0102:  ldloc.2
    IL_0103:  bge        IL_0190

    IL_0108:  ldstr      "Available space: {0} < Backup size {1}, exiting restore"
    IL_010d:  ldc.i4.2
    IL_010e:  newarr     [mscorlib]System.Object
    IL_0113:  dup
    IL_0114:  ldc.i4.0
    IL_0115:  ldloc.1
    IL_0116:  box        [mscorlib]System.Int64
    IL_011b:  stelem.ref
    IL_011c:  dup
    IL_011d:  ldc.i4.1
    IL_011e:  ldloc.2
    IL_011f:  box        [mscorlib]System.Int64
    IL_0124:  stelem.ref
    IL_0125:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                           object[])
    IL_012a:  ldloc.2
    IL_012b:  conv.r8
    IL_012c:  ldc.r8     1.
    IL_0135:  mul
    IL_0136:  ldc.r8     1073741824.
    IL_013f:  div
    IL_0140:  stloc.3
    IL_0141:  ldloc.3
    IL_0142:  ldc.i4.2
    IL_0143:  call       float64 VPhantom.DataManager.DataManagerUtils::RoundUp(float64,
                                                                                  int32)
    IL_0148:  stloc.3
    IL_0149:  ldstr      "STRING_COULD_NOT_RESOTRE_INSUFFICIENT_SPACE"
    IL_014e:  ldstr      ""
    IL_0153:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0158:  ldloc.3
    IL_0159:  box        [mscorlib]System.Double
    IL_015e:  call       string [mscorlib]System.String::Format(string,
                                                                object)
    IL_0163:  ldstr      "STRING_RESTORE_FAILURE"
    IL_0168:  ldstr      ""
    IL_016d:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0172:  ldarg.0
    IL_0173:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0178:  ldstr      "ErrorIcon"
    IL_017d:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_0182:  ldarg.2
    IL_0183:  ldc.i4.s   -10
    IL_0185:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_018a:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_018f:  ret

    IL_0190:  ldarg.0
    IL_0191:  ldloc.0
    IL_0192:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_0197:  call       instance void VPhantom.DataManager.Restore::GenerateBackUpInfoDictionary(string)
    IL_019c:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
    IL_01a1:  brtrue.s   IL_01e9

    IL_01a3:  ldstr      "VPh_UserInfo_file is missing"
    IL_01a8:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_01ad:  ldstr      "STRING_RESTORE_FAIL_INFO"
    IL_01b2:  ldstr      ""
    IL_01b7:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_01bc:  ldstr      "STRING_RESTORE_FAILURE"
    IL_01c1:  ldstr      ""
    IL_01c6:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_01cb:  ldarg.0
    IL_01cc:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_01d1:  ldstr      "ErrorIcon"
    IL_01d6:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_01db:  ldarg.2
    IL_01dc:  ldc.i4.s   -16
    IL_01de:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_01e3:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_01e8:  ret

    IL_01e9:  ldarg.0
    IL_01ea:  ldloc.0
    IL_01eb:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_01f0:  call       instance bool VPhantom.DataManager.Restore::CheckValidOEM(string)
    IL_01f5:  brtrue.s   IL_023d

    IL_01f7:  ldstr      "Invalid OEM passed, showing prompt to restart"
    IL_01fc:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0201:  ldstr      "STRING_RESTORE_FAIL_INFO"
    IL_0206:  ldstr      ""
    IL_020b:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0210:  ldstr      "STRING_RESTORE_FAILURE"
    IL_0215:  ldstr      ""
    IL_021a:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_021f:  ldarg.0
    IL_0220:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0225:  ldstr      "ErrorIcon"
    IL_022a:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_022f:  ldarg.2
    IL_0230:  ldc.i4.s   -9
    IL_0232:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_0237:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_023c:  ret

    IL_023d:  ldarg.0
    IL_023e:  ldstr      "2.52.66.8704"
    IL_0243:  call       instance valuetype VPhantom.DataManager.BackupVersionStatus VPhantom.DataManager.Restore::CheckBackUpVersionStatus(string)
    IL_0248:  brtrue.s   IL_0290

    IL_024a:  ldstr      "Backup version less than minimum version required, restore not possible"
    IL_024f:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0254:  ldstr      "STRING_RESTORE_NOT_POSSIBLE"
    IL_0259:  ldstr      ""
    IL_025e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0263:  ldstr      "STRING_RESTORE_FAILURE"
    IL_0268:  ldstr      ""
    IL_026d:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0272:  ldarg.0
    IL_0273:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0278:  ldstr      "ErrorCirlce"
    IL_027d:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_0282:  ldarg.2
    IL_0283:  ldc.i4.s   -18
    IL_0285:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_028a:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_028f:  ret

    IL_0290:  ldarg.0
    IL_0291:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0296:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_029b:  call       instance valuetype VPhantom.DataManager.BackupVersionStatus VPhantom.DataManager.Restore::CheckBackUpVersionStatus(string)
    IL_02a0:  brtrue     IL_0325

    IL_02a5:  ldstr      "Backup version lesser, restore possible showing warning"
    IL_02aa:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_02af:  ldc.i4.0
    IL_02b0:  stsfld     bool VPhantom.DataManager.Restore::sContinueButtonClickedFlag
    IL_02b5:  ldstr      "STRING_INCOMPATIBLE_BACKUP_VERSION_MESSAGE"
    IL_02ba:  ldstr      ""
    IL_02bf:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_02c4:  ldstr      "STRING_INCOMPATIBLE_BACKUP_VERSION_TITLE"
    IL_02c9:  ldstr      ""
    IL_02ce:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_02d3:  ldstr      "STRING_DOWNLOAD"
    IL_02d8:  ldarg.0
    IL_02d9:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_02de:  ldsfld     class [mscorlib]System.EventHandler VPhantom.DataManager.Restore/'<>c'::'<>9__11_1'
    IL_02e3:  dup
    IL_02e4:  brtrue.s   IL_02fd

    IL_02e6:  pop
    IL_02e7:  ldsfld     class VPhantom.DataManager.Restore/'<>c' VPhantom.DataManager.Restore/'<>c'::'<>9'
    IL_02ec:  ldftn      instance void VPhantom.DataManager.Restore/'<>c'::'<RestoreThread_DoWork>b__11_1'(object,
                                                                                                             class [mscorlib]System.EventArgs)
    IL_02f2:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                            native int)
    IL_02f7:  dup
    IL_02f8:  stsfld     class [mscorlib]System.EventHandler VPhantom.DataManager.Restore/'<>c'::'<>9__11_1'
    IL_02fd:  call       void VPhantom.DataManager.DataManagerUtils::ShowWarningMsg(string,
                                                                                      string,
                                                                                      string,
                                                                                      class VPhantom.DataManager.ProgressWindow,
                                                                                      class [mscorlib]System.EventHandler)
    IL_0302:  ldsfld     bool VPhantom.DataManager.Restore::sContinueButtonClickedFlag
    IL_0307:  brfalse.s  IL_0317

    IL_0309:  ldarg.2
    IL_030a:  ldc.i4.s   -23
    IL_030c:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_0311:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_0316:  ret

    IL_0317:  ldarg.2
    IL_0318:  ldc.i4.s   -20
    IL_031a:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_031f:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_0324:  ret

    IL_0325:  ldarg.0
    IL_0326:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_032b:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_0330:  call       instance valuetype VPhantom.DataManager.BackupVersionStatus VPhantom.DataManager.Restore::CheckBackUpVersionStatus(string)
    IL_0335:  ldc.i4.1
    IL_0336:  bne.un.s   IL_037e

    IL_0338:  ldstr      "Backup version greater, restore not possible"
    IL_033d:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0342:  ldstr      "STRING_RESTORE_NOT_PERMITTED"
    IL_0347:  ldstr      ""
    IL_034c:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0351:  ldstr      "STRING_RESTORE_FAILURE"
    IL_0356:  ldstr      ""
    IL_035b:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0360:  ldarg.0
    IL_0361:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0366:  ldstr      "ErrorCircle"
    IL_036b:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_0370:  ldarg.2
    IL_0371:  ldc.i4.s   -19
    IL_0373:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_0378:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_037d:  ret

    IL_037e:  ldarg.2
    IL_037f:  ldarg.0
    IL_0380:  ldloc.0
    IL_0381:  ldfld      string VPhantom.DataManager.Restore/'<>c__DisplayClass11_0'::dirPath
    IL_0386:  ldarg.3
    IL_0387:  call       instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Restore::ActualRestore(string,
                                                                                                                                          string)
    IL_038c:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_0391:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_0396:  ret

    IL_0397:  ldstr      "Path is incorrect"
    IL_039c:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_03a1:  ldstr      "STRING_INCORRECT_PATH"
    IL_03a6:  ldstr      ""
    IL_03ab:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_03b0:  ldstr      "STRING_RESTORE_FAILURE"
    IL_03b5:  ldstr      ""
    IL_03ba:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_03bf:  ldarg.0
    IL_03c0:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_03c5:  ldstr      "ErrorIcon"
    IL_03ca:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_03cf:  ldarg.2
    IL_03d0:  ldc.i4.s   -8
    IL_03d2:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_03d7:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_03dc:  ret

    IL_03dd:  ldstr      "Path is empty"
    IL_03e2:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_03e7:  ldstr      "STRING_INCORRECT_PATH"
    IL_03ec:  ldstr      ""
    IL_03f1:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_03f6:  ldstr      "STRING_RESTORE_FAILURE"
    IL_03fb:  ldstr      ""
    IL_0400:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0405:  ldarg.0
    IL_0406:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_040b:  ldstr      "ErrorIcon"
    IL_0410:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_0415:  ldarg.2
    IL_0416:  ldc.i4.s   -8
    IL_0418:  box        ['VP-Common']VPhantom.Common.DataManagerCodes
    IL_041d:  callvirt   instance void [System]System.ComponentModel.DoWorkEventArgs::set_Result(object)
    IL_0422:  ret
  } // end of method Restore::RestoreThread_DoWork

  .method private hidebysig instance bool 
          CheckIfRestorePossible(string backupDirPath) cil managed
  {
    // Code size       17 (0x11)
    .maxstack  8
    IL_0000:  ldarg.1
    IL_0001:  ldstr      "Engine"
    IL_0006:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_000b:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_0010:  ret
  } // end of method Restore::CheckIfRestorePossible

  .method private hidebysig instance bool 
          CheckValidOEM(string backupDirPath) cil managed
  {
    // Code size       76 (0x4c)
    .maxstack  2
    .locals init (bool V_0)
    .try
    {
      IL_0000:  ldstr      "Checking if backup matched current OEM: vph"
      IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_000a:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
      IL_000f:  ldstr      "Oem"
      IL_0014:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_0019:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_001e:  ldstr      "vph"
      IL_0023:  call       bool [mscorlib]System.String::op_Equality(string,
                                                                     string)
      IL_0028:  brfalse.s  IL_002e

      IL_002a:  ldc.i4.1
      IL_002b:  stloc.0
      IL_002c:  leave.s    IL_004a

      IL_002e:  leave.s    IL_0048

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0030:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0035:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_003a:  ldstr      "Couldn't parse OEM, continuing with restore"
      IL_003f:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_0044:  ldc.i4.0
      IL_0045:  stloc.0
      IL_0046:  leave.s    IL_004a

    }  // end handler
    IL_0048:  ldc.i4.0
    IL_0049:  ret

    IL_004a:  ldloc.0
    IL_004b:  ret
  } // end of method Restore::CheckValidOEM

  .method private hidebysig instance void 
          GenerateBackUpInfoDictionary(string dirPath) cil managed
  {
    // Code size       111 (0x6f)
    .maxstack  4
    .locals init (string V_0,
             string[] V_1,
             int32 V_2,
             char[] V_3,
             string[] V_4)
    IL_0000:  ldarg.1
    IL_0001:  ldstr      ".{0}"
    IL_0006:  ldstr      "VPh_UserInfo_Backup"
    IL_000b:  call       string [mscorlib]System.String::Format(string,
                                                                object)
    IL_0010:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0015:  stloc.0
    IL_0016:  ldloc.0
    IL_0017:  call       bool [mscorlib]System.IO.File::Exists(string)
    IL_001c:  brtrue.s   IL_001f

    IL_001e:  ret

    IL_001f:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
    IL_0024:  brtrue.s   IL_0030

    IL_0026:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_002b:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
    IL_0030:  ldloc.0
    IL_0031:  call       string[] [mscorlib]System.IO.File::ReadAllLines(string)
    IL_0036:  stloc.1
    IL_0037:  ldc.i4.0
    IL_0038:  stloc.2
    IL_0039:  br.s       IL_0068

    IL_003b:  ldloc.1
    IL_003c:  ldloc.2
    IL_003d:  ldelem.ref
    IL_003e:  ldstr      " "
    IL_0043:  callvirt   instance char[] [mscorlib]System.String::ToCharArray()
    IL_0048:  stloc.3
    IL_0049:  ldloc.3
    IL_004a:  ldc.i4.2
    IL_004b:  callvirt   instance string[] [mscorlib]System.String::Split(char[],
                                                                          int32)
    IL_0050:  stloc.s    V_4
    IL_0052:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
    IL_0057:  ldloc.s    V_4
    IL_0059:  ldc.i4.0
    IL_005a:  ldelem.ref
    IL_005b:  ldloc.s    V_4
    IL_005d:  ldc.i4.1
    IL_005e:  ldelem.ref
    IL_005f:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                   !1)
    IL_0064:  ldloc.2
    IL_0065:  ldc.i4.1
    IL_0066:  add
    IL_0067:  stloc.2
    IL_0068:  ldloc.2
    IL_0069:  ldloc.1
    IL_006a:  ldlen
    IL_006b:  conv.i4
    IL_006c:  blt.s      IL_003b

    IL_006e:  ret
  } // end of method Restore::GenerateBackUpInfoDictionary

  .method private hidebysig instance valuetype VPhantom.DataManager.BackupVersionStatus 
          CheckBackUpVersionStatus(string versionToCheckAgainst) cil managed
  {
    // Code size       103 (0x67)
    .maxstack  5
    .locals init (class [mscorlib]System.Version V_0,
             class [mscorlib]System.Version V_1)
    IL_0000:  ldsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
    IL_0005:  ldstr      "EngineVersion"
    IL_000a:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
    IL_000f:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0014:  newobj     instance void [mscorlib]System.Version::.ctor(string)
    IL_0019:  stloc.0
    IL_001a:  ldarg.1
    IL_001b:  newobj     instance void [mscorlib]System.Version::.ctor(string)
    IL_0020:  stloc.1
    IL_0021:  ldstr      "Version check: "
    IL_0026:  ldloc.0
    IL_0027:  dup
    IL_0028:  brtrue.s   IL_002e

    IL_002a:  pop
    IL_002b:  ldnull
    IL_002c:  br.s       IL_0033

    IL_002e:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0033:  ldstr      " - "
    IL_0038:  ldloc.1
    IL_0039:  dup
    IL_003a:  brtrue.s   IL_0040

    IL_003c:  pop
    IL_003d:  ldnull
    IL_003e:  br.s       IL_0045

    IL_0040:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0045:  call       string [mscorlib]System.String::Concat(string,
                                                                string,
                                                                string,
                                                                string)
    IL_004a:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_004f:  ldloc.0
    IL_0050:  ldloc.1
    IL_0051:  call       bool [mscorlib]System.Version::op_Equality(class [mscorlib]System.Version,
                                                                    class [mscorlib]System.Version)
    IL_0056:  brfalse.s  IL_005a

    IL_0058:  ldc.i4.2
    IL_0059:  ret

    IL_005a:  ldloc.0
    IL_005b:  ldloc.1
    IL_005c:  call       bool [mscorlib]System.Version::op_LessThan(class [mscorlib]System.Version,
                                                                    class [mscorlib]System.Version)
    IL_0061:  brfalse.s  IL_0065

    IL_0063:  ldc.i4.0
    IL_0064:  ret

    IL_0065:  ldc.i4.1
    IL_0066:  ret
  } // end of method Restore::CheckBackUpVersionStatus

  .method private hidebysig instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes 
          ActualRestore(string backupDir,
                        string dataDir) cil managed
  {
    // Code size       599 (0x257)
    .maxstack  11
    .locals init (string V_0,
             string V_1,
             string V_2,
             valuetype ['VP-Common']VPhantom.Common.DataManagerCodes V_3,
             class [mscorlib]System.Exception V_4)
    IL_0000:  ldstr      "Restoring data backup"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.0
    IL_000b:  ldfld      string VPhantom.DataManager.Restore::launchedFromVm
    IL_0010:  ldstr      "BackupAndRestoreStats"
    IL_0015:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_001a:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
    IL_001f:  ldstr      "Restore"
    IL_0024:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0029:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_002e:  ldstr      "Restore started"
    IL_0033:  ldstr      "vph"
    IL_0038:  ldnull
    IL_0039:  ldnull
    IL_003a:  ldnull
    IL_003b:  ldc.i4.0
    IL_003c:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsAsync(string,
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
    IL_0041:  ldarg.1
    IL_0042:  ldstr      "Engine"
    IL_0047:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_004c:  stloc.0
    IL_004d:  ldstr      "srcPath = {0} and destPath = {1}"
    IL_0052:  ldc.i4.2
    IL_0053:  newarr     [mscorlib]System.Object
    IL_0058:  dup
    IL_0059:  ldc.i4.0
    IL_005a:  ldloc.0
    IL_005b:  stelem.ref
    IL_005c:  dup
    IL_005d:  ldc.i4.1
    IL_005e:  ldarg.2
    IL_005f:  stelem.ref
    IL_0060:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string,
                                                                          object[])
    IL_0065:  ldarg.1
    IL_0066:  ldstr      ".{0}"
    IL_006b:  ldstr      "VPh_UserInfo_Backup"
    IL_0070:  call       string [mscorlib]System.String::Format(string,
                                                                object)
    IL_0075:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_007a:  call       bool [mscorlib]System.IO.File::Exists(string)
    IL_007f:  brfalse    IL_021a

    .try
    {
      IL_0084:  ldarg.0
      IL_0085:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
      IL_008a:  ldc.i4.s   10
      IL_008c:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_0091:  ldarg.0
      IL_0092:  ldloc.0
      IL_0093:  ldarg.2
      IL_0094:  call       instance void VPhantom.DataManager.Restore::DirectoryCopyForRestore(string,
                                                                                                 string)
      IL_0099:  ldarg.2
      IL_009a:  ldstr      "UserData\\MimMetaData.json"
      IL_009f:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00a4:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_00a9:  brfalse.s  IL_00bb

      IL_00ab:  ldarg.2
      IL_00ac:  ldstr      "UserData\\MimMetaData.json"
      IL_00b1:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00b6:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_00bb:  ldloc.0
      IL_00bc:  ldstr      "UserData\\MimMetaData.json"
      IL_00c1:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00c6:  stloc.1
      IL_00c7:  ldloc.1
      IL_00c8:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_00cd:  brfalse.s  IL_00e0

      IL_00cf:  ldloc.1
      IL_00d0:  ldarg.2
      IL_00d1:  ldstr      "UserData\\MimMetaData.json"
      IL_00d6:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00db:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string)
      IL_00e0:  ldarg.0
      IL_00e1:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
      IL_00e6:  ldc.i4.s   50
      IL_00e8:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_00ed:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_UserDefinedDir()
      IL_00f2:  ldstr      "vphantom.conf"
      IL_00f7:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_00fc:  stloc.2
      IL_00fd:  ldloc.2
      IL_00fe:  call       bool [mscorlib]System.IO.File::Exists(string)
      IL_0103:  brfalse.s  IL_010b

      IL_0105:  ldloc.2
      IL_0106:  call       void [mscorlib]System.IO.File::Delete(string)
      IL_010b:  ldarg.1
      IL_010c:  ldstr      "vphantom.conf"
      IL_0111:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0116:  ldloc.2
      IL_0117:  call       void [mscorlib]System.IO.File::Copy(string,
                                                               string)
      IL_011c:  ldarg.0
      IL_011d:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
      IL_0122:  ldc.i4.s   60
      IL_0124:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_0129:  ldarg.0
      IL_012a:  ldarg.1
      IL_012b:  ldarg.2
      IL_012c:  call       instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes VPhantom.DataManager.Restore::ConfiguringFilesForTheRestoreToWork(string,
                                                                                                                                                                  string)
      IL_0131:  pop
      IL_0132:  ldarg.0
      IL_0133:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
      IL_0138:  ldc.i4.s   78
      IL_013a:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_013f:  ldarg.0
      IL_0140:  ldarg.2
      IL_0141:  call       instance void VPhantom.DataManager.Restore::DeletingVphnPrevFilesIfExists(string)
      IL_0146:  ldarg.0
      IL_0147:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
      IL_014c:  ldc.i4.s   95
      IL_014e:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_0153:  ldarg.0
      IL_0154:  ldfld      class [System]System.ComponentModel.BackgroundWorker VPhantom.DataManager.Restore::bgRestoreThread
      IL_0159:  ldc.i4.s   99
      IL_015b:  callvirt   instance void [System]System.ComponentModel.BackgroundWorker::ReportProgress(int32)
      IL_0160:  ldarg.0
      IL_0161:  ldfld      string VPhantom.DataManager.Restore::launchedFromVm
      IL_0166:  ldstr      "BackupAndRestoreStats"
      IL_016b:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0170:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
      IL_0175:  ldstr      "Restore"
      IL_017a:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_017f:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
      IL_0184:  ldstr      "Restore completed"
      IL_0189:  ldstr      "vph"
      IL_018e:  ldnull
      IL_018f:  ldnull
      IL_0190:  ldnull
      IL_0191:  ldc.i4.0
      IL_0192:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsAsync(string,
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
      IL_0197:  ldarg.0
      IL_0198:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
      IL_019d:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
      IL_01a2:  ldarg.0
      IL_01a3:  ldftn      instance void VPhantom.DataManager.Restore::'<ActualRestore>b__16_0'()
      IL_01a9:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                           native int)
      IL_01ae:  ldc.i4.0
      IL_01af:  newarr     [mscorlib]System.Object
      IL_01b4:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                    object[])
      IL_01b9:  pop
      IL_01ba:  ldstr      "Data Successfully Restored"
      IL_01bf:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_01c4:  ldc.i4.0
      IL_01c5:  stloc.3
      IL_01c6:  leave      IL_0255

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_01cb:  stloc.s    V_4
      IL_01cd:  ldstr      "Exception restoring {0}"
      IL_01d2:  ldc.i4.1
      IL_01d3:  newarr     [mscorlib]System.Object
      IL_01d8:  dup
      IL_01d9:  ldc.i4.0
      IL_01da:  ldloc.s    V_4
      IL_01dc:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_01e1:  stelem.ref
      IL_01e2:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                             object[])
      IL_01e7:  ldstr      "STRING_RESTORE_FAIL_INFO"
      IL_01ec:  ldstr      ""
      IL_01f1:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_01f6:  ldstr      "STRING_RESTORE_FAILURE"
      IL_01fb:  ldstr      ""
      IL_0200:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                   string)
      IL_0205:  ldarg.0
      IL_0206:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
      IL_020b:  ldstr      "ErrorIcon"
      IL_0210:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                      string,
                                                                                      class VPhantom.DataManager.ProgressWindow,
                                                                                      string)
      IL_0215:  ldc.i4.s   -17
      IL_0217:  stloc.3
      IL_0218:  leave.s    IL_0255

    }  // end handler
    IL_021a:  ldstr      "User Backup info file not exist"
    IL_021f:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
    IL_0224:  ldstr      "STRING_RESTORE_FAIL_INFO"
    IL_0229:  ldstr      ""
    IL_022e:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0233:  ldstr      "STRING_RESTORE_FAILURE"
    IL_0238:  ldstr      ""
    IL_023d:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0242:  ldarg.0
    IL_0243:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0248:  ldstr      "ErrorIcon"
    IL_024d:  call       void VPhantom.DataManager.DataManagerUtils::ShowErrorMsg(string,
                                                                                    string,
                                                                                    class VPhantom.DataManager.ProgressWindow,
                                                                                    string)
    IL_0252:  ldc.i4.s   -14
    IL_0254:  ret

    IL_0255:  ldloc.3
    IL_0256:  ret
  } // end of method Restore::ActualRestore

  .method private hidebysig instance void 
          RestoreThread_ProgressChanged(object sender,
                                        class [System]System.ComponentModel.ProgressChangedEventArgs e) cil managed
  {
    // Code size       96 (0x60)
    .maxstack  3
    .locals init (class VPhantom.DataManager.Restore/'<>c__DisplayClass17_0' V_0)
    IL_0000:  newobj     instance void VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  stfld      class VPhantom.DataManager.Restore VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::'<>4__this'
    IL_000d:  ldloc.0
    IL_000e:  ldarg.2
    IL_000f:  stfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::e
    IL_0014:  ldloc.0
    IL_0015:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::e
    IL_001a:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
    IL_001f:  ldc.i4.0
    IL_0020:  blt.s      IL_0031

    IL_0022:  ldloc.0
    IL_0023:  ldfld      class [System]System.ComponentModel.ProgressChangedEventArgs VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::e
    IL_0028:  callvirt   instance int32 [System]System.ComponentModel.ProgressChangedEventArgs::get_ProgressPercentage()
    IL_002d:  ldc.i4.s   100
    IL_002f:  ble.s      IL_0032

    IL_0031:  ret

    IL_0032:  ldstr      "In Progress Changed"
    IL_0037:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_003c:  ldarg.0
    IL_003d:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_0042:  callvirt   instance class [WindowsBase]System.Windows.Threading.Dispatcher [WindowsBase]System.Windows.Threading.DispatcherObject::get_Dispatcher()
    IL_0047:  ldloc.0
    IL_0048:  ldftn      instance void VPhantom.DataManager.Restore/'<>c__DisplayClass17_0'::'<RestoreThread_ProgressChanged>b__0'()
    IL_004e:  newobj     instance void [System.Core]System.Action::.ctor(object,
                                                                         native int)
    IL_0053:  ldc.i4.0
    IL_0054:  newarr     [mscorlib]System.Object
    IL_0059:  callvirt   instance object [WindowsBase]System.Windows.Threading.Dispatcher::Invoke(class [mscorlib]System.Delegate,
                                                                                                  object[])
    IL_005e:  pop
    IL_005f:  ret
  } // end of method Restore::RestoreThread_ProgressChanged

  .method private hidebysig instance void 
          RestoreThread_RunWorkerCompleted(object sender,
                                           class [System]System.ComponentModel.RunWorkerCompletedEventArgs e) cil managed
  {
    // Code size       163 (0xa3)
    .maxstack  11
    .locals init (string V_0,
             int32 V_1)
    IL_0000:  ldstr      "In Restore thread RunWorkerCompleted"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.2
    IL_000b:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_0010:  unbox.any  [mscorlib]System.Int32
    IL_0015:  brfalse.s  IL_0070

    IL_0017:  ldstr      "Restore Failed, Exit Code: "
    IL_001c:  ldarg.2
    IL_001d:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_0022:  unbox.any  [mscorlib]System.Int32
    IL_0027:  stloc.1
    IL_0028:  ldloca.s   V_1
    IL_002a:  call       instance string [mscorlib]System.Int32::ToString()
    IL_002f:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_0034:  stloc.0
    IL_0035:  ldarg.0
    IL_0036:  ldfld      string VPhantom.DataManager.Restore::launchedFromVm
    IL_003b:  ldstr      "BackupAndRestoreStats"
    IL_0040:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0045:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserGuid()
    IL_004a:  ldstr      "Restore"
    IL_004f:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
    IL_0054:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_Version()
    IL_0059:  ldstr      "Restore failed"
    IL_005e:  ldstr      "vph"
    IL_0063:  ldloc.0
    IL_0064:  ldnull
    IL_0065:  ldnull
    IL_0066:  ldc.i4     0x3a98
    IL_006b:  call       void ['VP-Common']VPhantom.Common.Stats::SendMiscellaneousStatsSync(string,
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
    IL_0070:  ldstr      "Exiting data manager with the exit code: "
    IL_0075:  ldarg.2
    IL_0076:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_007b:  unbox.any  [mscorlib]System.Int32
    IL_0080:  stloc.1
    IL_0081:  ldloca.s   V_1
    IL_0083:  call       instance string [mscorlib]System.Int32::ToString()
    IL_0088:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_008d:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0092:  ldarg.2
    IL_0093:  callvirt   instance object [System]System.ComponentModel.RunWorkerCompletedEventArgs::get_Result()
    IL_0098:  unbox.any  [mscorlib]System.Int32
    IL_009d:  call       void [mscorlib]System.Environment::Exit(int32)
    IL_00a2:  ret
  } // end of method Restore::RestoreThread_RunWorkerCompleted

  .method private hidebysig instance void 
          DirectoryCopyForRestore(string sourceDirName,
                                  string destDirName) cil managed
  {
    // Code size       621 (0x26d)
    .maxstack  3
    .locals init (class [mscorlib]System.IO.DirectoryInfo V_0,
             class [mscorlib]System.IO.DirectoryInfo[] V_1,
             class [mscorlib]System.IO.FileInfo[] V_2,
             int32 V_3,
             class [mscorlib]System.IO.FileInfo V_4,
             string V_5,
             class [mscorlib]System.Exception V_6,
             string V_7,
             class [mscorlib]System.IO.DirectoryInfo[] V_8,
             class [mscorlib]System.IO.DirectoryInfo V_9,
             string V_10,
             string V_11)
    IL_0000:  ldarg.1
    IL_0001:  newobj     instance void [mscorlib]System.IO.DirectoryInfo::.ctor(string)
    IL_0006:  stloc.0
    IL_0007:  ldloc.0
    IL_0008:  callvirt   instance bool [mscorlib]System.IO.FileSystemInfo::get_Exists()
    IL_000d:  brtrue.s   IL_0020

    IL_000f:  ldstr      "Source directory does not exist or could not be found: "
    IL_0014:  ldarg.1
    IL_0015:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_001a:  newobj     instance void [mscorlib]System.IO.DirectoryNotFoundException::.ctor(string)
    IL_001f:  throw

    IL_0020:  ldloc.0
    IL_0021:  callvirt   instance class [mscorlib]System.IO.DirectoryInfo[] [mscorlib]System.IO.DirectoryInfo::GetDirectories()
    IL_0026:  stloc.1
    IL_0027:  ldarg.2
    IL_0028:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_002d:  brtrue.s   IL_0036

    IL_002f:  ldarg.2
    IL_0030:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
    IL_0035:  pop
    IL_0036:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_003b:  dup
    IL_003c:  ldstr      "fastboot.vdi"
    IL_0041:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0046:  dup
    IL_0047:  ldstr      "root.vdi"
    IL_004c:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0051:  dup
    IL_0052:  ldstr      "oem.cfg"
    IL_0057:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_005c:  dup
    IL_005d:  ldstr      "bzImage_hyperv"
    IL_0062:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0067:  dup
    IL_0068:  ldstr      "initrd_hyperv.img"
    IL_006d:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0072:  dup
    IL_0073:  ldstr      "Android.vphn.in"
    IL_0078:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_007d:  dup
    IL_007e:  ldstr      "VPh_UserInfo_Backup"
    IL_0083:  callvirt   instance void class [mscorlib]System.Collections.Generic.List`1<string>::Add(!0)
    IL_0088:  pop
    IL_0089:  ldloc.0
    IL_008a:  callvirt   instance class [mscorlib]System.IO.FileInfo[] [mscorlib]System.IO.DirectoryInfo::GetFiles()
    IL_008f:  stloc.2
    IL_0090:  ldc.i4.0
    IL_0091:  stloc.3
    IL_0092:  br         IL_01a2

    IL_0097:  ldloc.2
    IL_0098:  ldloc.3
    IL_0099:  ldelem.ref
    IL_009a:  stloc.s    V_4
    IL_009c:  ldloc.0
    IL_009d:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_00a2:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_00a7:  ldstr      "InputMapper"
    IL_00ac:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_00b1:  brfalse.s  IL_00fb

    IL_00b3:  ldloc.0
    IL_00b4:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_00b9:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_00be:  ldstr      "UserFiles"
    IL_00c3:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_00c8:  brtrue.s   IL_00fb

    IL_00ca:  ldloc.0
    IL_00cb:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_00d0:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_00d5:  ldstr      "UserScripts"
    IL_00da:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_00df:  brtrue.s   IL_00fb

    IL_00e1:  ldloc.0
    IL_00e2:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_00e7:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_00ec:  ldstr      "Crosshair"
    IL_00f1:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_00f6:  brfalse    IL_01ab

    IL_00fb:  ldloc.0
    IL_00fc:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_0101:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0106:  ldstr      "InputMapper"
    IL_010b:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0110:  brfalse.s  IL_0171

    IL_0112:  ldloc.0
    IL_0113:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_0118:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_011d:  ldstr      "UserFiles"
    IL_0122:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0127:  brfalse.s  IL_0171

    .try
    {
      IL_0129:  ldarg.2
      IL_012a:  ldloc.s    V_4
      IL_012c:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
      IL_0131:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0136:  stloc.s    V_5
      IL_0138:  ldloc.s    V_4
      IL_013a:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
      IL_013f:  call       string [mscorlib]System.IO.File::ReadAllText(string)
      IL_0144:  call       class [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject [Newtonsoft.Json]Newtonsoft.Json.Linq.JObject::Parse(string)
      IL_0149:  pop
      IL_014a:  ldloc.s    V_4
      IL_014c:  ldloc.s    V_5
      IL_014e:  ldc.i4.1
      IL_014f:  callvirt   instance class [mscorlib]System.IO.FileInfo [mscorlib]System.IO.FileInfo::CopyTo(string,
                                                                                                            bool)
      IL_0154:  pop
      IL_0155:  leave.s    IL_019e

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0157:  stloc.s    V_6
      IL_0159:  ldstr      "Some error while copying Userfiles err: "
      IL_015e:  ldloc.s    V_6
      IL_0160:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0165:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_016a:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_016f:  leave.s    IL_019e

    }  // end handler
    IL_0171:  ldloc.s    V_4
    IL_0173:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_0178:  ldstr      "MimMetaData"
    IL_017d:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0182:  brtrue.s   IL_019e

    IL_0184:  ldarg.2
    IL_0185:  ldloc.s    V_4
    IL_0187:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_018c:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_0191:  stloc.s    V_7
    IL_0193:  ldloc.s    V_4
    IL_0195:  ldloc.s    V_7
    IL_0197:  ldc.i4.1
    IL_0198:  callvirt   instance class [mscorlib]System.IO.FileInfo [mscorlib]System.IO.FileInfo::CopyTo(string,
                                                                                                          bool)
    IL_019d:  pop
    IL_019e:  ldloc.3
    IL_019f:  ldc.i4.1
    IL_01a0:  add
    IL_01a1:  stloc.3
    IL_01a2:  ldloc.3
    IL_01a3:  ldloc.2
    IL_01a4:  ldlen
    IL_01a5:  conv.i4
    IL_01a6:  blt        IL_0097

    IL_01ab:  ldloc.1
    IL_01ac:  stloc.s    V_8
    IL_01ae:  ldc.i4.0
    IL_01af:  stloc.3
    IL_01b0:  br         IL_0262

    IL_01b5:  ldloc.s    V_8
    IL_01b7:  ldloc.3
    IL_01b8:  ldelem.ref
    IL_01b9:  stloc.s    V_9
    IL_01bb:  ldarg.0
    IL_01bc:  ldfld      bool VPhantom.DataManager.Restore::mDeleteOldCustomKeyMappingsWhileRestore
    IL_01c1:  brfalse.s  IL_0207

    IL_01c3:  ldloc.s    V_9
    IL_01c5:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_01ca:  ldstr      "InputMapper"
    IL_01cf:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_01d4:  brfalse.s  IL_0207

    IL_01d6:  ldarg.2
    IL_01d7:  ldstr      "InputMapper\\UserFiles"
    IL_01dc:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_01e1:  stloc.s    V_11
    IL_01e3:  ldstr      "Creating Empty Directory: "
    IL_01e8:  ldloc.s    V_11
    IL_01ea:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_01ef:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_01f4:  ldloc.s    V_11
    IL_01f6:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_01fb:  brtrue.s   IL_025e

    IL_01fd:  ldloc.s    V_11
    IL_01ff:  call       class [mscorlib]System.IO.DirectoryInfo [mscorlib]System.IO.Directory::CreateDirectory(string)
    IL_0204:  pop
    IL_0205:  br.s       IL_025e

    IL_0207:  ldloc.s    V_9
    IL_0209:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_020e:  ldstr      "Logs"
    IL_0213:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_0218:  brtrue.s   IL_025e

    IL_021a:  ldloc.s    V_9
    IL_021c:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0221:  ldstr      "Backup"
    IL_0226:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_022b:  brtrue.s   IL_025e

    IL_022d:  ldloc.s    V_9
    IL_022f:  callvirt   instance string [mscorlib]System.Object::ToString()
    IL_0234:  ldstr      "Locales"
    IL_0239:  callvirt   instance bool [mscorlib]System.String::Contains(string)
    IL_023e:  brtrue.s   IL_025e

    IL_0240:  ldarg.2
    IL_0241:  ldloc.s    V_9
    IL_0243:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_Name()
    IL_0248:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_024d:  stloc.s    V_10
    IL_024f:  ldarg.0
    IL_0250:  ldloc.s    V_9
    IL_0252:  callvirt   instance string [mscorlib]System.IO.FileSystemInfo::get_FullName()
    IL_0257:  ldloc.s    V_10
    IL_0259:  call       instance void VPhantom.DataManager.Restore::DirectoryCopyForRestore(string,
                                                                                               string)
    IL_025e:  ldloc.3
    IL_025f:  ldc.i4.1
    IL_0260:  add
    IL_0261:  stloc.3
    IL_0262:  ldloc.3
    IL_0263:  ldloc.s    V_8
    IL_0265:  ldlen
    IL_0266:  conv.i4
    IL_0267:  blt        IL_01b5

    IL_026c:  ret
  } // end of method Restore::DirectoryCopyForRestore

  .method private hidebysig instance valuetype ['VP-Common']VPhantom.Common.DataManagerCodes 
          ConfiguringFilesForTheRestoreToWork(string srcDir,
                                              string destPath) cil managed
  {
    // Code size       348 (0x15c)
    .maxstack  4
    .locals init (string V_0,
             class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> V_1,
             string V_2,
             string[] V_3,
             int32 V_4,
             char[] V_5,
             string[] V_6,
             class [mscorlib]System.Exception V_7,
             valuetype ['VP-Common']VPhantom.Common.DataManagerCodes V_8)
    IL_0000:  ldstr      "In ConfiguringFilesForTheRestoreToWork"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  ldarg.1
    IL_000b:  ldstr      ".{0}"
    IL_0010:  ldstr      "VPh_UserInfo_Backup"
    IL_0015:  call       string [mscorlib]System.String::Format(string,
                                                                object)
    IL_001a:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_001f:  stloc.0
    IL_0020:  newobj     instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::.ctor()
    IL_0025:  stloc.1
    IL_0026:  ldloc.0
    IL_0027:  call       bool [mscorlib]System.IO.File::Exists(string)
    IL_002c:  brfalse    IL_0144

    IL_0031:  ldstr      "the user info temp file exists : "
    IL_0036:  ldloc.0
    IL_0037:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_003c:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    .try
    {
      IL_0041:  ldloc.0
      IL_0042:  call       string[] [mscorlib]System.IO.File::ReadAllLines(string)
      IL_0047:  stloc.3
      IL_0048:  ldc.i4.0
      IL_0049:  stloc.s    V_4
      IL_004b:  br.s       IL_007b

      IL_004d:  ldloc.3
      IL_004e:  ldloc.s    V_4
      IL_0050:  ldelem.ref
      IL_0051:  ldstr      " "
      IL_0056:  callvirt   instance char[] [mscorlib]System.String::ToCharArray()
      IL_005b:  stloc.s    V_5
      IL_005d:  ldloc.s    V_5
      IL_005f:  ldc.i4.2
      IL_0060:  callvirt   instance string[] [mscorlib]System.String::Split(char[],
                                                                            int32)
      IL_0065:  stloc.s    V_6
      IL_0067:  ldloc.1
      IL_0068:  ldloc.s    V_6
      IL_006a:  ldc.i4.0
      IL_006b:  ldelem.ref
      IL_006c:  ldloc.s    V_6
      IL_006e:  ldc.i4.1
      IL_006f:  ldelem.ref
      IL_0070:  callvirt   instance void class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::Add(!0,
                                                                                                                     !1)
      IL_0075:  ldloc.s    V_4
      IL_0077:  ldc.i4.1
      IL_0078:  add
      IL_0079:  stloc.s    V_4
      IL_007b:  ldloc.s    V_4
      IL_007d:  ldloc.3
      IL_007e:  ldlen
      IL_007f:  conv.i4
      IL_0080:  blt.s      IL_004d

      IL_0082:  ldloc.1
      IL_0083:  ldstr      "UserDefinedDir"
      IL_0088:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_008d:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_0092:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserDefinedDir()
      IL_0097:  call       bool [mscorlib]System.String::op_Inequality(string,
                                                                       string)
      IL_009c:  brfalse.s  IL_00ba

      IL_009e:  ldarg.0
      IL_009f:  ldloc.1
      IL_00a0:  ldstr      "UserDefinedDir"
      IL_00a5:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_00aa:  call       class ['VP-Common']VPhantom.Common.RegistryManager ['VP-Common']VPhantom.Common.RegistryManager::get_Instance()
      IL_00af:  callvirt   instance string ['VP-Common']VPhantom.Common.RegistryManager::get_UserDefinedDir()
      IL_00b4:  ldarg.2
      IL_00b5:  call       instance void VPhantom.DataManager.Restore::ReplaceTextInConfigurationFiles(string,
                                                                                                         string,
                                                                                                         string)
      IL_00ba:  ldloc.1
      IL_00bb:  ldstr      "InstallDir"
      IL_00c0:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_00c5:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_InstallDir()
      IL_00ca:  call       bool [mscorlib]System.String::op_Inequality(string,
                                                                       string)
      IL_00cf:  brfalse.s  IL_00e8

      IL_00d1:  ldarg.0
      IL_00d2:  ldloc.1
      IL_00d3:  ldstr      "InstallDir"
      IL_00d8:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_00dd:  call       string ['VP-Common']VPhantom.Common.RegistryStrings::get_InstallDir()
      IL_00e2:  ldarg.2
      IL_00e3:  call       instance void VPhantom.DataManager.Restore::ReplaceTextInConfigurationFiles(string,
                                                                                                         string,
                                                                                                         string)
      IL_00e8:  ldstr      "userprofile"
      IL_00ed:  call       string [mscorlib]System.Environment::GetEnvironmentVariable(string)
      IL_00f2:  stloc.2
      IL_00f3:  ldloc.1
      IL_00f4:  ldstr      "UsersPath"
      IL_00f9:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_00fe:  ldloc.2
      IL_00ff:  call       bool [mscorlib]System.String::op_Inequality(string,
                                                                       string)
      IL_0104:  brfalse.s  IL_0119

      IL_0106:  ldarg.0
      IL_0107:  ldloc.1
      IL_0108:  ldstr      "UsersPath"
      IL_010d:  callvirt   instance !1 class [mscorlib]System.Collections.Generic.Dictionary`2<string,string>::get_Item(!0)
      IL_0112:  ldloc.2
      IL_0113:  ldarg.2
      IL_0114:  call       instance void VPhantom.DataManager.Restore::ReplaceTextInConfigurationFiles(string,
                                                                                                         string,
                                                                                                         string)
      IL_0119:  leave.s    IL_0157

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_011b:  stloc.s    V_7
      IL_011d:  ldstr      "Some error in writing configuration files "
      IL_0122:  ldloc.s    V_7
      IL_0124:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0129:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_012e:  ldc.i4.0
      IL_012f:  newarr     [mscorlib]System.Object
      IL_0134:  call       string [mscorlib]System.String::Format(string,
                                                                  object[])
      IL_0139:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
      IL_013e:  ldc.i4.s   -15
      IL_0140:  stloc.s    V_8
      IL_0142:  leave.s    IL_0159

    }  // end handler
    IL_0144:  ldstr      "the user info file does not exist : "
    IL_0149:  ldloc.0
    IL_014a:  call       string [mscorlib]System.String::Concat(string,
                                                                string)
    IL_014f:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_0154:  ldc.i4.s   -14
    IL_0156:  ret

    IL_0157:  ldc.i4.0
    IL_0158:  ret

    IL_0159:  ldloc.s    V_8
    IL_015b:  ret
  } // end of method Restore::ConfiguringFilesForTheRestoreToWork

  .method private hidebysig instance void 
          ReplaceTextInConfigurationFiles(string patternString,
                                          string replaceString,
                                          string path) cil managed
  {
    // Code size       281 (0x119)
    .maxstack  3
    .locals init (string V_0,
             valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string> V_1,
             string V_2,
             string V_3,
             string V_4,
             string V_5,
             string V_6,
             string V_7,
             string V_8,
             string V_9)
    IL_0000:  ldstr      "In ReplaceTextInConfigurationFiles"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    IL_000a:  call       class [mscorlib]System.Collections.Generic.List`1<string> ['VP-Common']VPhantom.Common.ConfReader::get_VmList()
    IL_000f:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
    IL_0014:  stloc.1
    .try
    {
      IL_0015:  br         IL_00ad

      IL_001a:  ldloca.s   V_1
      IL_001c:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
      IL_0021:  stloc.2
      IL_0022:  ldarg.3
      IL_0023:  ldloc.2
      IL_0024:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0029:  stloc.3
      IL_002a:  ldloc.3
      IL_002b:  call       bool [mscorlib]System.IO.Directory::Exists(string)
      IL_0030:  brfalse.s  IL_00a3

      IL_0032:  ldloc.3
      IL_0033:  ldstr      "{0}.vphn"
      IL_0038:  ldloc.2
      IL_0039:  call       string [mscorlib]System.String::Format(string,
                                                                  object)
      IL_003e:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                    string)
      IL_0043:  stloc.s    V_4
      IL_0045:  ldloc.s    V_4
      IL_0047:  call       string [mscorlib]System.IO.File::ReadAllText(string)
      IL_004c:  stloc.s    V_5
      IL_004e:  ldloc.s    V_5
      IL_0050:  call       string [System.Web]System.Web.HttpUtility::HtmlDecode(string)
      IL_0055:  stloc.s    V_5
      IL_0057:  ldloc.s    V_5
      IL_0059:  ldarg.1
      IL_005a:  ldarg.2
      IL_005b:  callvirt   instance string [mscorlib]System.String::Replace(string,
                                                                            string)
      IL_0060:  stloc.s    V_5
      IL_0062:  ldloc.s    V_4
      IL_0064:  ldloc.s    V_5
      IL_0066:  call       void [mscorlib]System.IO.File::WriteAllText(string,
                                                                       string)
      IL_006b:  ldarg.1
      IL_006c:  ldc.i4.s   92
      IL_006e:  ldc.i4.s   47
      IL_0070:  callvirt   instance string [mscorlib]System.String::Replace(char,
                                                                            char)
      IL_0075:  stloc.s    V_6
      IL_0077:  ldarg.2
      IL_0078:  ldc.i4.s   92
      IL_007a:  ldc.i4.s   47
      IL_007c:  callvirt   instance string [mscorlib]System.String::Replace(char,
                                                                            char)
      IL_0081:  stloc.s    V_7
      IL_0083:  ldloc.s    V_5
      IL_0085:  ldloc.s    V_6
      IL_0087:  ldloc.s    V_7
      IL_0089:  callvirt   instance string [mscorlib]System.String::Replace(string,
                                                                            string)
      IL_008e:  stloc.s    V_5
      IL_0090:  ldloc.s    V_4
      IL_0092:  ldloc.s    V_5
      IL_0094:  call       void [mscorlib]System.IO.File::WriteAllText(string,
                                                                       string)
      IL_0099:  ldarg.0
      IL_009a:  ldloc.s    V_4
      IL_009c:  call       instance void VPhantom.DataManager.Restore::SaveFileInUnicode(string)
      IL_00a1:  br.s       IL_00ad

      IL_00a3:  ldstr      "Vm directory not exist"
      IL_00a8:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string)
      IL_00ad:  ldloca.s   V_1
      IL_00af:  call       instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
      IL_00b4:  brtrue     IL_001a

      IL_00b9:  leave.s    IL_00c9

    }  // end .try
    finally
    {
      IL_00bb:  ldloca.s   V_1
      IL_00bd:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
      IL_00c3:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_00c8:  endfinally
    }  // end handler
    IL_00c9:  ldarg.3
    IL_00ca:  ldstr      "Manager"
    IL_00cf:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_00d4:  stloc.0
    IL_00d5:  ldloc.0
    IL_00d6:  call       bool [mscorlib]System.IO.Directory::Exists(string)
    IL_00db:  brfalse.s  IL_0118

    IL_00dd:  ldloc.0
    IL_00de:  ldstr      "VphnGlobal.xml"
    IL_00e3:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                  string)
    IL_00e8:  stloc.s    V_8
    IL_00ea:  ldloc.s    V_8
    IL_00ec:  call       string [mscorlib]System.IO.File::ReadAllText(string)
    IL_00f1:  stloc.s    V_9
    IL_00f3:  ldloc.s    V_9
    IL_00f5:  call       string [System.Web]System.Web.HttpUtility::HtmlDecode(string)
    IL_00fa:  stloc.s    V_9
    IL_00fc:  ldloc.s    V_9
    IL_00fe:  ldarg.1
    IL_00ff:  ldarg.2
    IL_0100:  callvirt   instance string [mscorlib]System.String::Replace(string,
                                                                          string)
    IL_0105:  stloc.s    V_9
    IL_0107:  ldloc.s    V_8
    IL_0109:  ldloc.s    V_9
    IL_010b:  call       void [mscorlib]System.IO.File::WriteAllText(string,
                                                                     string)
    IL_0110:  ldarg.0
    IL_0111:  ldloc.s    V_8
    IL_0113:  call       instance void VPhantom.DataManager.Restore::SaveFileInUnicode(string)
    IL_0118:  ret
  } // end of method Restore::ReplaceTextInConfigurationFiles

  .method private hidebysig instance void 
          SaveFileInUnicode(string filePath) cil managed
  {
    // Code size       52 (0x34)
    .maxstack  3
    .locals init (string V_0,
             class [mscorlib]System.IO.StreamWriter V_1)
    IL_0000:  ldarg.1
    IL_0001:  call       string [mscorlib]System.IO.File::ReadAllText(string)
    IL_0006:  stloc.0
    IL_0007:  ldarg.1
    IL_0008:  ldc.i4.0
    IL_0009:  call       class [mscorlib]System.Text.Encoding [mscorlib]System.Text.Encoding::get_Unicode()
    IL_000e:  newobj     instance void [mscorlib]System.IO.StreamWriter::.ctor(string,
                                                                               bool,
                                                                               class [mscorlib]System.Text.Encoding)
    IL_0013:  stloc.1
    .try
    {
      IL_0014:  ldloc.1
      IL_0015:  ldloc.0
      IL_0016:  callvirt   instance void [mscorlib]System.IO.TextWriter::Write(string)
      IL_001b:  ldloc.1
      IL_001c:  callvirt   instance void [mscorlib]System.IO.TextWriter::Flush()
      IL_0021:  ldloc.1
      IL_0022:  callvirt   instance void [mscorlib]System.IO.TextWriter::Close()
      IL_0027:  leave.s    IL_0033

    }  // end .try
    finally
    {
      IL_0029:  ldloc.1
      IL_002a:  brfalse.s  IL_0032

      IL_002c:  ldloc.1
      IL_002d:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
      IL_0032:  endfinally
    }  // end handler
    IL_0033:  ret
  } // end of method Restore::SaveFileInUnicode

  .method private hidebysig instance void 
          DeletingVphnPrevFilesIfExists(string destPath) cil managed
  {
    // Code size       143 (0x8f)
    .maxstack  5
    .locals init (valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string> V_0,
             string V_1,
             string V_2,
             class [mscorlib]System.Exception V_3)
    IL_0000:  ldstr      "Deleting vphn-prev files if present"
    IL_0005:  call       void ['VP-Common']VPhantom.Common.Logger::Info(string)
    .try
    {
      IL_000a:  call       class [mscorlib]System.Collections.Generic.List`1<string> ['VP-Common']VPhantom.Common.ConfReader::get_VmList()
      IL_000f:  callvirt   instance valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<!0> class [mscorlib]System.Collections.Generic.List`1<string>::GetEnumerator()
      IL_0014:  stloc.0
      .try
      {
        IL_0015:  br.s       IL_005b

        IL_0017:  ldloca.s   V_0
        IL_0019:  call       instance !0 valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::get_Current()
        IL_001e:  stloc.1
        IL_001f:  ldarg.1
        IL_0020:  ldloc.1
        IL_0021:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0026:  ldstr      "{0}.vphn-prev"
        IL_002b:  ldloc.1
        IL_002c:  call       string [mscorlib]System.String::Format(string,
                                                                    object)
        IL_0031:  call       string [mscorlib]System.IO.Path::Combine(string,
                                                                      string)
        IL_0036:  stloc.2
        IL_0037:  ldloc.2
        IL_0038:  call       bool [mscorlib]System.IO.File::Exists(string)
        IL_003d:  brfalse.s  IL_0047

        IL_003f:  ldloc.2
        IL_0040:  call       void [mscorlib]System.IO.File::Delete(string)
        IL_0045:  br.s       IL_005b

        IL_0047:  ldstr      "File {0} not present"
        IL_004c:  ldc.i4.1
        IL_004d:  newarr     [mscorlib]System.Object
        IL_0052:  dup
        IL_0053:  ldc.i4.0
        IL_0054:  ldloc.2
        IL_0055:  stelem.ref
        IL_0056:  call       void ['VP-Common']VPhantom.Common.Logger::Error(string,
                                                                               object[])
        IL_005b:  ldloca.s   V_0
        IL_005d:  call       instance bool valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>::MoveNext()
        IL_0062:  brtrue.s   IL_0017

        IL_0064:  leave.s    IL_0074

      }  // end .try
      finally
      {
        IL_0066:  ldloca.s   V_0
        IL_0068:  constrained. valuetype [mscorlib]System.Collections.Generic.List`1/Enumerator<string>
        IL_006e:  callvirt   instance void [mscorlib]System.IDisposable::Dispose()
        IL_0073:  endfinally
      }  // end handler
      IL_0074:  leave.s    IL_008e

    }  // end .try
    catch [mscorlib]System.Exception 
    {
      IL_0076:  stloc.3
      IL_0077:  ldstr      "Unable to delete Vphn-prev file err: "
      IL_007c:  ldloc.3
      IL_007d:  callvirt   instance string [mscorlib]System.Object::ToString()
      IL_0082:  call       string [mscorlib]System.String::Concat(string,
                                                                  string)
      IL_0087:  call       void ['VP-Common']VPhantom.Common.Logger::Warning(string)
      IL_008c:  leave.s    IL_008e

    }  // end handler
    IL_008e:  ret
  } // end of method Restore::DeletingVphnPrevFilesIfExists

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       23 (0x17)
    .maxstack  8
    IL_0000:  newobj     instance void class [mscorlib]System.Collections.Generic.List`1<string>::.ctor()
    IL_0005:  stsfld     class [mscorlib]System.Collections.Generic.List`1<string> VPhantom.DataManager.Restore::sVmDisplayNameList
    IL_000a:  ldc.i4.0
    IL_000b:  stsfld     bool VPhantom.DataManager.Restore::sContinueButtonClickedFlag
    IL_0010:  ldnull
    IL_0011:  stsfld     class [mscorlib]System.Collections.Generic.Dictionary`2<string,string> VPhantom.DataManager.Restore::sBackUpInfoDict
    IL_0016:  ret
  } // end of method Restore::.cctor

  .method private hidebysig instance void 
          '<ActualRestore>b__16_0'() cil managed
  {
    .custom instance void [mscorlib]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       180 (0xb4)
    .maxstack  9
    IL_0000:  newobj     instance void DataManager.MessageWindow::.ctor()
    IL_0005:  dup
    IL_0006:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlockTitle()
    IL_000b:  ldstr      "STRING_RESTORE_SUCCESSFUL_HEADER"
    IL_0010:  ldstr      ""
    IL_0015:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_001a:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_001f:  dup
    IL_0020:  callvirt   instance class [PresentationFramework]System.Windows.Controls.TextBlock DataManager.MessageWindow::get_BodyTextBlock()
    IL_0025:  ldstr      "STRING_RESTORE_SUCCESSFUL_BODY"
    IL_002a:  ldstr      ""
    IL_002f:  call       string ['VP-Common']VPhantom.Common.LocaleStrings::GetLocalizedString(string,
                                                                                                 string)
    IL_0034:  callvirt   instance void [PresentationFramework]System.Windows.Controls.TextBlock::set_Text(string)
    IL_0039:  dup
    IL_003a:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
    IL_003f:  ldstr      "SuccessIcon"
    IL_0044:  callvirt   instance void ['VP-Common']VPhantom.Common.CustomPictureBox::set_ImageName(string)
    IL_0049:  dup
    IL_004a:  callvirt   instance class ['VP-Common']VPhantom.Common.CustomPictureBox DataManager.MessageWindow::get_MessageIcon()
    IL_004f:  ldc.i4.0
    IL_0050:  callvirt   instance void [PresentationCore]System.Windows.UIElement::set_Visibility(valuetype [PresentationCore]System.Windows.Visibility)
    IL_0055:  dup
    IL_0056:  ldc.i4.5
    IL_0057:  ldstr      "STRING_LAUNCH_PLAYER"
    IL_005c:  ldsfld     class [mscorlib]System.EventHandler VPhantom.DataManager.Restore/'<>c'::'<>9__16_1'
    IL_0061:  dup
    IL_0062:  brtrue.s   IL_007b

    IL_0064:  pop
    IL_0065:  ldsfld     class VPhantom.DataManager.Restore/'<>c' VPhantom.DataManager.Restore/'<>c'::'<>9'
    IL_006a:  ldftn      instance void VPhantom.DataManager.Restore/'<>c'::'<ActualRestore>b__16_1'(object,
                                                                                                      class [mscorlib]System.EventArgs)
    IL_0070:  newobj     instance void [mscorlib]System.EventHandler::.ctor(object,
                                                                            native int)
    IL_0075:  dup
    IL_0076:  stsfld     class [mscorlib]System.EventHandler VPhantom.DataManager.Restore/'<>c'::'<>9__16_1'
    IL_007b:  ldnull
    IL_007c:  ldc.i4.0
    IL_007d:  ldnull
    IL_007e:  ldc.i4.1
    IL_007f:  callvirt   instance void DataManager.MessageWindow::AddButton(valuetype ['VP-Common']VPhantom.Common.ButtonColors,
                                                                            string,
                                                                            class [mscorlib]System.EventHandler,
                                                                            string,
                                                                            bool,
                                                                            object,
                                                                            bool)
    IL_0084:  dup
    IL_0085:  ldarg.0
    IL_0086:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_008b:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Owner(class [PresentationFramework]System.Windows.Window)
    IL_0090:  dup
    IL_0091:  ldc.i4.1
    IL_0092:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_ShowInTaskbar(bool)
    IL_0097:  dup
    IL_0098:  ldstr      "VPhantom"
    IL_009d:  callvirt   instance void [PresentationFramework]System.Windows.Window::set_Title(string)
    IL_00a2:  ldarg.0
    IL_00a3:  ldfld      class VPhantom.DataManager.ProgressWindow VPhantom.DataManager.Restore::progress
    IL_00a8:  callvirt   instance void [PresentationFramework]System.Windows.Window::Hide()
    IL_00ad:  callvirt   instance valuetype [mscorlib]System.Nullable`1<bool> [PresentationFramework]System.Windows.Window::ShowDialog()
    IL_00b2:  pop
    IL_00b3:  ret
  } // end of method Restore::'<ActualRestore>b__16_0'

} // end of class VPhantom.DataManager.Restore


// =============================================================

// *********** DISASSEMBLY COMPLETE ***********************
// WARNING: Created Win32 resource file C:\Users\vik\.gemini\antigravity\brain\ca94741e-1df4-4e73-ad3e-0440f61fb148\scratch\il_dump\VP-DataManager.exe.res
