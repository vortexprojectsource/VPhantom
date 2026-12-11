/*
 * Copyright (C) 2020-2021 BlueStack Systems, Inc.
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF BLUESTACK SYSTEMS, INC.
 * The copyright notice above does not evidence any actual or intended
 * publication of such source code.
 */

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15
import UiToolTipControl 1.0
import UiAndroidImageTrait 1.0

Window {
    id: iCreateFreshInstanceWindow
    width: iFreshInstanceLayout.width
    height: iFreshInstanceLayout.implicitHeight
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"
    screen: transientParent.screen

    ListModel {
        id: iAbiModel
        ListElement { text: "x86"}
        ListElement { text: "ARM"}
        ListElement {text: "x86 && ARM"}
    }

    ListModel {
        id: iLandscapeModel
        ListElement { text: "960 x 540" }
        ListElement { text: "1280 x 720" }
        ListElement { text: "1600 x 900" }
        ListElement { text: "1920 x 1080" }
        ListElement { text: "2560 x 1440" }
        ListElement { text: "3840 x 2160" }
    }

    ListModel {
        id: iPortraitModel
        ListElement { text: "540 x 960" }
        ListElement { text: "720 x 1280" }
        ListElement { text: "900 x 1600" }
        ListElement { text: "1080 x 1920" }
        ListElement { text: "1440 x 2560" }
        ListElement { text: "2160 x 3840" }
    }

    property list<QtObject> pRamModel: [
        QtObject {
            property string text: qsTranslate("QObject", "Extreme %1").arg("(12 GB)")
            property string value: "12288"
            property bool visible: fShowRamSelectionOption(12)
        },
        QtObject {
            property string text: qsTranslate("QObject", "High %1").arg("(8 GB)")
            property string value: "8192"
            property bool visible: fShowRamSelectionOption(8)
        },
        QtObject {
            property string text: qsTranslate("QObject", "Enhanced %1").arg("(4 GB)")
            property string value: "4096"
            property bool visible: true
        },
        QtObject {
            property string text: qsTranslate("QObject", "Standard %1").arg("(2 GB)")
            property string value: "2048"
            property bool visible: true
        },
        QtObject {
            property string text: qsTranslate("QObject", "Basic %1").arg("(1 GB)")
            property string value: "1024"
            property bool visible: true
        },
        QtObject {
            property string text: qsTranslate("QObject", "Custom %1").arg("(MB)")
            property string value: "*"
            property bool visible: true
        }
    ]

    property list<QtObject> pCpuModel: [
        QtObject {
            property string text: qsTranslate("QObject", "High (%1 Cores)").arg("4")
            property string value: "4"
        },
        QtObject {
            property string text: qsTranslate("QObject", "Medium (%1 Cores)").arg("2")
            property string value: "2"
        },
        QtObject {
            property string text: qsTranslate("QObject", "Low (1 Core)")
            property string value: "1"
        },
        QtObject {
            property string text: qsTranslate("QObject", "Custom")
            property string value: "1"
        }
    ]

    ButtonGroup {
        id: iDpiBtnGrp
    }

    signal freshInstanceWindowClosed()
    property bool pCompLoaded: false

    property string pCurrentCpu: "4"
    property string pCurrentRam: "4096"

    property string pResWidth: ""
    property string pResHeight: ""
    property string pSelectedIndexLandscapeMode: "3"
    property string pSelectedIndexPortraitMode: "3"

    property string pDpiValue: "240"
    property int pCountInstance : 1
    property string pSelectedResolution: ""

    property int pMaxRam: 4096
    property string pDefaultWidth: ""
    property string pDefaultHeight: ""
    property int pAbiValue: 0
    property var pImageTraits: null


    Component.onCompleted: {
        if (!pCompLoaded) {
            fGetMaxRam()
            fSetDefaultResolution()
        }
        if (pImageTraits.is64Bit) {
            iAbiModel.append( { text: qsTranslate("QObject", "Custom") })
        }
        var cpu = uiBackend.confGetI32("bst.fresh_cpu_core")
        var ram = uiBackend.confGetI32("bst.fresh_cpu_ram")
        if(cpu !== "" && ram !== 0){
            fPreLoadDataFromFreshInstance()
        }
        pCompLoaded = true
        fMonitorChange()
    }

    function fSetDefaultResolution(){
        var sWidth = Screen.width * Screen.devicePixelRatio
        var sHeight = Screen.height * Screen.devicePixelRatio
        var resolutionIndex = iResolutionCombobox.currentIndex
        if (sWidth > 1920 && sHeight > 1080)
        {
            if(resolutionIndex === 0 || resolutionIndex === 2) {
                pResWidth = "1920"
                pResHeight = "1080"
            }
            else {
                pResHeight = "1920"
                pResWidth = "1080"
            }
        }
        else if (sWidth > 1600 && sHeight > 900)
        {
            if(resolutionIndex === 0 || resolutionIndex === 2) {
                pResWidth = "1600"
                pResHeight = "900"
            }
            else {
                pResHeight = "1600"
                pResWidth = "900"
            }
        }
        else if (sWidth > 1280 && sHeight > 720)
        {
            if(resolutionIndex === 0 || resolutionIndex === 2) {
                pResWidth = "1280"
                pResHeight = "720"
            }
            else {
                pResHeight = "1280"
                pResWidth = "720"
            }
        }
        else
        {
            if(resolutionIndex === 0 || resolutionIndex === 2) {
                pResWidth = "960"
                pResHeight = "540"
            }
            else {
                pResHeight = "960"
                pResWidth = "540"}
        }

        pDefaultHeight = pResHeight
        pDefaultWidth = pResWidth
        pSelectedResolution = pResWidth + " x " + pResHeight
        var idx= iResValueCombobox.find(pSelectedResolution)
        if(resolutionIndex === 0) {
            pSelectedIndexLandscapeMode = idx
        }
        else if(resolutionIndex === 1) {
            pSelectedIndexPortraitMode = idx
        }
        fMonitorChange()
    }

    function fCreateFreshInstance(){
        if (!pImageTraits.is64Bit)
        {
            if (iAbiSettingCombobox.currentIndex === 0){
                pAbiValue = 1
            }
            else if (iAbiSettingCombobox.currentIndex === 1) {
                pAbiValue = 4
            }
            else if (iAbiSettingCombobox.currentIndex === 2) {
                pAbiValue = 5
            }
        }
        else
        {
            if (iAbiSettingCombobox.currentIndex === 0){
                pAbiValue = 3
            }
            else if (iAbiSettingCombobox.currentIndex === 1) {
                pAbiValue = 12
            }
            else if (iAbiSettingCombobox.currentIndex === 2) {
                pAbiValue = 15
            }
            else {
                pAbiValue = 0
                if (ix8632Bit.checked)
                {
                    pAbiValue += 1;
                }
                if (ix8664Bit.checked)
                {
                    pAbiValue += 2
                }
                if (iArm32Bit.checked)
                {
                    pAbiValue += 4
                }
                if (iArm64Bit.checked)
                {
                    pAbiValue += 8
                }

            }
        }
        pDpiValue= iDpiBtnGrp.checkedButton.text
        var pPerformanceMode = iPerformanceModeCombobox.currentIndex
        if(mimBackend.getInstalledImages().includes(pImageTraits.imageName)) {
            var component = Qt.createComponent("MimInstanceCreationProgress.qml");
            iAppwin.pInstanceCreationProgressWindow = component.createObject(iAppwin);
            iAppwin.pInstanceCreationProgressWindow.pIsFresh = true
            if (iAppwin.pInstanceCreationProgressWindow !== null) {
                iCreateFreshInstanceWindow.hide()
                iAppwin.pInstanceCreationProgressWindow.instanceCreationProgressClosed.connect(fCloseInstanceProgressWindow)
                iAppwin.pInstanceCreationProgressWindow.show();
            }
            mimBackend.createFreshInstance(pCountInstance,pCurrentCpu,pCurrentRam,pResWidth,pResHeight,pDpiValue, pImageTraits.imageName, pAbiValue, "", "", "", "", pPerformanceMode, iResolutionCombobox.currentIndex > 1 ? true : false)
        }
        else {
            freshInstanceWindowClosed()
            mimBackend.downloadImage(pImageTraits.imageName, pCurrentCpu, pCurrentRam, pResWidth, pResHeight, pDpiValue, pAbiValue, "", "", "", "", pPerformanceMode, iResolutionCombobox.currentIndex > 1 ? true : false);
        }
    }

    function fPreLoadDataFromFreshInstance(){

        var cpu = uiBackend.confGetI32("bst.fresh_cpu_core")
        var ram = uiBackend.confGetI32("bst.fresh_cpu_ram")

        iCpuCombobox.visible = true
        switch(cpu) {
        case 4:
            pCurrentCpu = "4"
            iCpuCombobox.currentIndex = 0
            break;
        case 2:
            pCurrentCpu = "2"
            iCpuCombobox.currentIndex = 1
            break;
        case 1:
            pCurrentCpu = "1"
            iCpuCombobox.currentIndex = 2
            break;
        default:
            iCpuCombobox.currentIndex = 3
            iCpuCoresCombobox.currentIndex = (cpu -1)
            pCurrentCpu = iCpuCoresCombobox.currentIndex +1
            break;
        }

        if (iCpuCombobox.currentIndex !== 3) {
            iCpuCoresCombobox.visible = false
        }
        else{
            iCpuCoresCombobox.visible = true
        }

        iRamCombobox.currentIndex = pRamModel.length - 1
        iCustomRamTextField.text = ram
        pCurrentRam = iCustomRamTextField.text

        for(var i = 0; i < pRamModel.length; ++i) {
            if (ram === parseInt(pRamModel[i].value)) {
                pCurrentRam = pRamModel[i].value
                iRamCombobox.currentIndex = i
            }
        }

        if (iRamCombobox.currentValue !== "*") {
            iCustomRamTextField.visible = false
            if(!pImageTraits.is64Bit && iRamCombobox.currentIndex < 2)
                iRamCombobox.currentIndex = -1
        }
        else{
            iCustomRamTextField.visible = true
        }

    }

    function fCloseInstanceProgressWindow() {
        if(iAppwin.pInstanceCreationProgressWindow !== null){
            iAppwin.pInstanceCreationProgressWindow.close()
        }
        fCloseCurrentWindow()
    }

    function fCloseCurrentWindow(){
        iCreateFreshInstanceWindow.close()
        freshInstanceWindowClosed()
    }

    function fMonitorChange() {
        if (iCpuCombobox.currentIndex < 0 ||  iRamCombobox.currentIndex < 0
                || (iCustomWidthTextField.visible && !iCustomWidthTextField.acceptableInput)
                || (iCustomHeightTextField.visible && !iCustomHeightTextField.acceptableInput)
                || (iCustomRamTextField.visible && !iCustomRamTextField.acceptableInput)
                || (iAbiSettingCombobox.currentIndex === 3 && !ix8632Bit.checked && !ix8664Bit.checked && !iArm32Bit.checked && !iArm64Bit.checked)
                || (!iFreshInstCount.acceptableInput)  ) {
            iSaveBtn.enabled = false
        } else {
            iSaveBtn.enabled = true
        }
    }

    function fShowRamSelectionOption(memInGb) {
        var maxRam = parseFloat(uiBackend.getMachineRAM()) * 0.75
        if (pImageTraits.is64Bit && maxRam >= (memInGb * 1024))
            return true

        return false
    }

    function fGetMaxRam() {
        var machineRam = parseFloat(uiBackend.getMachineRAM())
        var maxRam = machineRam * 0.75
        if (pImageTraits.is64Bit || maxRam < pMaxRam)
            pMaxRam = maxRam
    }

    UiColumnLayout {
        id: iFreshInstanceLayout
        width: 462
        color: "#0E0B16"
        radius: 10
        clip: true
        border.color: "#241E35"
        border.width: 1
        padding: 1
        UiRowLayout {
            color: "transparent"
            Layout.preferredHeight: 36
            Layout.fillWidth: true
            leftPadding: 16
            rightPadding: 8
            topPadding: 6
            UiRowLayout {
                Text {
                    text: qsTranslate("QObject", "Fresh Instance")
                    color: UiTheme.colors.primary10
                    font : UiTheme.fonts.titleMedium
                }
                Text {
                    text:  " - " + qsTranslate("QObject", pImageTraits.displayName)
                    color: UiTheme.colors.primary20
                    font : UiTheme.fonts.titleExtraSmall
                }
            }
            UiImageButton {
                asset: "TitlebarClose"
                UiToolTip.text: qsTranslate("QObject", "Close")
                pImageWidth: 28
                pImageHeight: 28
                Layout.alignment: Qt.AlignRight
                onClicked: freshInstanceWindowClosed()
            }
        }

        UiColumnLayout{
            color: "transparent"
            Layout.fillWidth: true
            padding: 12
            spacing: 12
            UiRowLayout {
                Layout.fillWidth: true
                spacing: 12
                Text {
                    Layout.preferredWidth: 154
                    text: qsTranslate("QObject", "CPU cores")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiComboBox {
                    id: iCpuCombobox
                    Layout.fillWidth: true
                    pSize: UiTheme.comboBoxes.sizes.small
                    model: pCpuModel
                    textRole: "text"
                    valueRole: "value"
                    currentIndex: -1
                    displayText: currentIndex == -1 ? qsTranslate("QObject","Select") : currentText
                    onActivated: {
                        if (pCompLoaded) {
                            if (currentIndex !== 3) {
                                pCurrentCpu = currentValue
                                iCpuCoresCombobox.visible = false
                            }
                            else {
                                pCurrentCpu = iCpuCoresCombobox.currentIndex + 1
                                iCpuCoresCombobox.visible = true
                            }
                            fMonitorChange()
                        }
                    }
                }
                UiComboBox {
                    id: iCpuCoresCombobox
                    Layout.preferredWidth: 146
                    pSize: UiTheme.comboBoxes.sizes.small
                    visible: false
                    model: [qsTranslate("QObject","1 Core"), qsTranslate("QObject","%1 Cores").arg("2"), qsTranslate("QObject","%1 Cores").arg("3"), qsTranslate("QObject","%1 Cores").arg("4"), qsTranslate("QObject","%1 Cores").arg("5"), qsTranslate("QObject","%1 Cores").arg("6"), qsTranslate("QObject","%1 Cores").arg("7"), qsTranslate("QObject","%1 Cores").arg("8")]
                    onActivated: {
                        if (pCompLoaded) {
                            pCurrentCpu = currentIndex + 1
                            fMonitorChange()
                        }
                    }
                }
            }

            Text {
                text: qsTranslate("QObject", "Assigning all CPU cores to %1 will cause overall system to lag/slowdown").arg("VPhantom")
                color: UiTheme.colors.warning
                font: UiTheme.fonts.bodySmall
                visible: iCpuCoresCombobox.visible && iCpuCoresCombobox.currentIndex === 7
                Layout.fillWidth: true
                Layout.leftMargin: 167
                wrapMode: Text.Wrap
            }

            UiRowLayout {
                Layout.fillWidth: true
                spacing: 12
                Text {
                    Layout.preferredWidth: 154
                    text: qsTranslate("QObject", "Memory allocation")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiComboBox {
                    id: iRamCombobox
                    Layout.fillWidth: true
                    pSize: UiTheme.comboBoxes.sizes.small
                    model: pRamModel
                    textRole: "text"
                    valueRole: "value"
                    pVisibilityRole: "visible"
                    currentIndex: -1
                    displayText: currentIndex == -1 ? qsTranslate("QObject","Select") : currentText
                    onActivated: {
                        if (pCompLoaded) {
                            if(currentValue === "*") {
                                if(iCustomRamTextField.acceptableInput) {
                                    pCurrentRam = iCustomRamTextField.text
                                }
                                iCustomRamTextField.visible = true
                            }
                            else {
                                pCurrentRam = currentValue
                                iCustomRamTextField.visible = false
                            }
                            fMonitorChange()
                        }
                    }
                }
                UiTextField {
                    id: iCustomRamTextField
                    pSize: UiTheme.textFields.sizes.small
                    Layout.preferredWidth: 146
                    visible: false
                    text: "1024"
                    validator: IntValidator {bottom: 600; top: pMaxRam}
                    inputMethodHints: Qt.ImhDigitsOnly
                    maximumLength: 5
                    pInputValidationState: acceptableInput ? UiTextField.InputValidation.Valid : UiTextField.InputValidation.Error
                    pOpenErrorTemplate: activeFocus && pInputValidationState === UiTextField.InputValidation.Error
                    pErrorTemplateContent: qsTranslate("QObject", "Supported memory allocation range is: %1 MB").arg("600-" + pMaxRam)
                    onTextChanged: {
                        if (pCompLoaded) {
                            if(acceptableInput) {
                                pCurrentRam = text
                            }
                            fMonitorChange()
                        }
                    }
                }
            }

            UiRowLayout {
                Layout.fillWidth: true
                spacing: 12
                Text {
                    Layout.preferredWidth: 154
                    text: qsTranslate("QObject", "Resolution")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiRowLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    UiComboBox {
                        id: iResolutionCombobox
                        Layout.preferredWidth: 131
                        pSize: UiTheme.comboBoxes.sizes.small
                        model: [
                            qsTranslate("QObject", "Landscape"),
                            qsTranslate("QObject", "Portrait"),
                            qsTranslate("QObject", "Custom")
                        ]
                        onActivated: {
                            if (pCompLoaded) {
                                fSetDefaultResolution()
                                if (currentIndex === 0){
                                    iResValueCombobox.visible = true
                                    iCustomResolution.visible = false
                                }
                                else if (currentIndex === 1){
                                    iResValueCombobox.visible = true
                                    iCustomResolution.visible = false
                                }
                                else {
                                    iResValueCombobox.visible = false
                                    iCustomResolution.visible = true
                                    iCustomWidthTextField.text = pDefaultWidth
                                    iCustomHeightTextField.text = pDefaultHeight
                                }
                            }
                        }
                    }
                    UiComboBox {
                        id: iResValueCombobox
                        Layout.preferredWidth: 131
                        pSize: UiTheme.comboBoxes.sizes.small
                        model: iResolutionCombobox.currentIndex === 1 ? iPortraitModel : iLandscapeModel
                        currentIndex: iResolutionCombobox.currentIndex === 1 ? pSelectedIndexPortraitMode : pSelectedIndexLandscapeMode
                        onActivated: {
                            if (pCompLoaded) {
                                if(iResolutionCombobox.currentIndex == 0){
                                    pSelectedIndexLandscapeMode =  currentIndex
                                    if (currentIndex === 0){
                                        pResWidth = "960"
                                        pResHeight = "540"
                                    }
                                    else if (currentIndex === 1){
                                        pResWidth = "1280"
                                        pResHeight = "720"
                                    }
                                    else if (currentIndex === 2){
                                        pResWidth = "1600"
                                        pResHeight = "900"
                                    }
                                    else if (currentIndex === 3){
                                        pResWidth = "1920"
                                        pResHeight = "1080"
                                    }
                                    else if (currentIndex === 4){
                                        pResWidth = "2560"
                                        pResHeight = "1440"
                                    }
                                    else if (currentIndex === 5){
                                        pResWidth = "3840"
                                        pResHeight = "2160"
                                    }
                                }
                                else if(iResolutionCombobox.currentIndex == 1){
                                    pSelectedIndexPortraitMode =  currentIndex
                                    if (currentIndex === 0){
                                        pResHeight = "960"
                                        pResWidth = "540"
                                    }
                                    else if (currentIndex === 1){
                                        pResHeight = "1280"
                                        pResWidth = "720"
                                    }
                                    else if (currentIndex === 2){
                                        pResHeight = "1600"
                                        pResWidth = "900"
                                    }
                                    else if (currentIndex === 3){
                                        pResHeight = "1920"
                                        pResWidth = "1080"
                                    }
                                    else if (currentIndex === 4){
                                        pResHeight = "2560"
                                        pResWidth = "1440"
                                    }
                                    else if (currentIndex === 5){
                                        pResHeight = "3840"
                                        pResWidth = "2160"
                                    }
                                }
                            }
                        }
                    }
                }
            }

            UiRowLayout {
                id: iCustomResolution
                Layout.fillWidth: true
                visible: false
                spacing: 12

                Text {
                    Layout.preferredWidth: 154
                    text: qsTranslate("QObject", "W ✕ H")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiRowLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    UiTextField {
                        id: iCustomWidthTextField
                        pSize: UiTheme.textFields.sizes.small
                        Layout.preferredWidth: 131
                        Layout.alignment: Qt.AlignVCenter
                        text: "1920"
                        validator: IntValidator {bottom: 480; top: 3840}
                        inputMethodHints: Qt.ImhDigitsOnly
                        maximumLength: 4
                        pInputValidationState: acceptableInput ? UiTextField.InputValidation.Valid : UiTextField.InputValidation.Error
                        pOpenErrorTemplate: activeFocus && pInputValidationState === UiTextField.InputValidation.Error
                        pErrorTemplateContent: qsTranslate("QObject", "Supported resolution range for Width is : %1").arg("480-3840")
                        onTextChanged: {
                            if (pCompLoaded) {
                                if (iCustomWidthTextField.acceptableInput) {
                                    pResWidth = text
                                }
                                fMonitorChange()
                            }
                        }
                    }
                    UiTextField {
                        id: iCustomHeightTextField
                        pSize: UiTheme.textFields.sizes.small
                        Layout.preferredWidth: 131
                        text: "1080"
                        validator: IntValidator {bottom: 480; top: 3840}
                        inputMethodHints: Qt.ImhDigitsOnly
                        maximumLength: 4
                        pInputValidationState: acceptableInput ? UiTextField.InputValidation.Valid : UiTextField.InputValidation.Error
                        pOpenErrorTemplate: activeFocus && pInputValidationState === UiTextField.InputValidation.Error
                        pErrorTemplateContent: qsTranslate("QObject", "Supported resolution range for Height is") + " : " + "480-3840"
                        onTextChanged: {
                            if (pCompLoaded) {
                                if (iCustomHeightTextField.acceptableInput) {
                                    pResHeight = text
                                }
                                fMonitorChange()
                            }
                        }
                    }
                }

            }

            UiRowLayout {
                spacing: 12
                UiRowLayout {
                    Layout.preferredWidth: 154
                    spacing: 4
                    Text {
                        text: qsTranslate("QObject", "ABI setting")
                        color: UiTheme.colors.primary10
                        font: UiTheme.fonts.bodySmall
                        elide: Text.ElideRight
                        Layout.maximumWidth: 138
                    }
                    UiImageButton {
                        visible: false
                        asset: "MenuHelp"
                        pImageWidth: 12
                        pImageHeight: 12
                        UiToolTip.text: qsTranslate("QObject", "Help")
                        pMouseCursor: hovered ? Qt.PointingHandCursor : Qt.ArrowCursor
                        onClicked: uiBackend.openHelpArticle("ABI_Help")
                    }
                    Item {
                        Layout.fillWidth: true
                    }
                }

                UiComboBox {
                    id: iAbiSettingCombobox
                    Layout.preferredWidth: 146
                    Layout.alignment: Qt.AlignLeft
                    pSize: UiTheme.comboBoxes.sizes.small
                    model: iAbiModel
                    displayText: currentText.replace("&&", "&")
                    currentIndex: 2
                    onActivated: {
                        if(pCompLoaded)
                            fMonitorChange()
                    }
                }
            }

            UiRowLayout {
                id: iCustomAbi
                Layout.fillWidth: true
                visible: iAbiSettingCombobox.currentIndex === 3
                spacing: 12
                Layout.leftMargin: 166
                UiColumnLayout {
                    Layout.fillWidth: true
                    spacing: 12

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        UiCheckBox {
                            id: ix8632Bit
                            Layout.fillWidth: true
                            pSize: UiTheme.checkBoxes.sizes.small
                            text: qsTranslate("QObject", "x86 32 bit")
                            checked: true
                            onCheckedChanged: {
                                if(pCompLoaded)
                                    fMonitorChange()
                            }
                        }

                        UiCheckBox {
                            id: iArm32Bit
                            Layout.fillWidth: true
                            pSize: UiTheme.checkBoxes.sizes.small
                            text: qsTranslate("QObject", "ARM 32 bit")
                            checked: true
                            onCheckedChanged: {
                                if(pCompLoaded)
                                    fMonitorChange()
                            }
                        }
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 12
                        UiCheckBox {
                            id: ix8664Bit
                            Layout.fillWidth: true
                            pSize: UiTheme.checkBoxes.sizes.small
                            text: qsTranslate("QObject", "x86 64 bit")
                            checked: true
                            onCheckedChanged: {
                                if(pCompLoaded)
                                    fMonitorChange()
                            }
                        }

                        UiCheckBox {
                            id: iArm64Bit
                            Layout.fillWidth: true
                            pSize: UiTheme.checkBoxes.sizes.small
                            text: qsTranslate("QObject", "ARM 64 bit")
                            checked: true
                            onCheckedChanged: {
                                if(pCompLoaded)
                                    fMonitorChange()
                            }
                        }
                    }
                }
            }

            UiRowLayout {
                Layout.fillWidth: true
                spacing: 12
                UiColumnLayout {
                    Layout.alignment: Qt.AlignTop
                    Layout.preferredWidth: 154
                    spacing: 2
                    UiRowLayout {
                        spacing: 4
                        Text {
                            text: qsTranslate("QObject", "Performance mode")
                            color: UiTheme.colors.primary10
                            font: UiTheme.fonts.bodySmall
                            elide: Qt.ElideRight
                            Layout.maximumWidth: 138
                        }
                        UiImageButton {
                            visible: false
                            asset: "MenuHelp"
                            pImageWidth: 12
                            pImageHeight: 12
                            UiToolTip.text: qsTranslate("QObject", "Help")
                            pMouseCursor: hovered ? Qt.PointingHandCursor : Qt.ArrowCursor
                            onClicked: uiBackend.openHelpArticle("PerformanceMode_Help")
                        }
                        Item {
                            Layout.fillWidth: true
                        }
                    }
                    Text {
                        text: qsTranslate("QObject", "(Applied to all instances)")
                        color: UiTheme.colors.primary30
                        font: UiTheme.fonts.bodySmallest
                        wrapMode: Text.Wrap
                        Layout.fillWidth: true
                    }
                }
                UiColumnLayout {
                    Layout.fillWidth: true
                    spacing: 2
                    UiComboBox {
                        id: iPerformanceModeCombobox
                        Layout.fillWidth: true
                        pSize: UiTheme.comboBoxes.sizes.small
                        model: [
                            qsTranslate("QObject", "Standard") ,
                            qsTranslate("QObject", "High") ,
                            qsTranslate("QObject", "Minimum")
                        ]
                        currentIndex: 2
                    }
                    UiTextUrl {
                        Layout.fillWidth: true
                        text: qsTranslate("QObject", "Low memory mode is recommended for multi-instance gaming. ") + "<a href=\"javascript:void(0)\">" + qsTranslate("QObject", "Learn more") + "</a>"
                        font: UiTheme.fonts.bodySmallest
                        color: UiTheme.colors.warning
                        linkColor: UiTheme.colors.accentNormal
                        onLinkActivated: uiBackend.openHelpArticle("low_memory_mode_help")
                    }
                }
            }

            UiRowLayout {
                Layout.fillWidth: true
                spacing: 12
                Text {
                    Layout.preferredWidth: 154
                    text: qsTranslate("QObject","DPI")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiRowLayout {
                    Layout.fillWidth: true
                    UiRowLayout{
                        spacing: 36
                        UiRadioButton {
                            pSize: UiTheme.radioButtons.sizes.small
                            text: "160"
                            ButtonGroup.group: iDpiBtnGrp
                        }
                        UiRadioButton {
                            pSize: UiTheme.radioButtons.sizes.small
                            text: "240"
                            checked: true
                            ButtonGroup.group: iDpiBtnGrp
                        }
                        UiRadioButton {
                            pSize: UiTheme.radioButtons.sizes.small
                            text: "320"
                            ButtonGroup.group: iDpiBtnGrp
                        }
                    }
                }
            }

            UiRowLayout {
                Layout.alignment: Qt.AlignRight
                spacing: 10
                Text {
                    text: qsTranslate("QObject", "Instance Count")
                    color: UiTheme.colors.primary20
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiTextField {
                    id: iFreshInstCount
                    text: pCountInstance
                    Layout.preferredWidth: 40
                    enabled: mimBackend.getInstalledImages().includes(pImageTraits.imageName)
                    opacity: enabled ? 1 :0.4
                    pSize: UiTheme.textFields.sizes.small
                    validator: IntValidator{bottom: 1;top: 100}
                    inputMethodHints: Qt.ImhDigitsOnly
                    maximumLength: 4
                    pInputValidationState: acceptableInput?UiTextField.InputValidation.Valid: UiTextField.InputValidation.Error
                    pOpenErrorTemplate: activeFocus && pInputValidationState === UiTextField.InputValidation.Error
                    pErrorTemplateContent: qsTranslate("QObject","Supported range is 1-100")
                    onTextChanged: {
                        if(pCompLoaded){
                            fMonitorChange()
                            if(text !== "")
                                pCountInstance = parseInt(iFreshInstCount.text)
                        }
                    }
                }
                UiButton {
                    id: iSaveBtn
                    pSize: UiTheme.buttons.sizes.small
                    pColor: UiTheme.buttons.colors.accent
                    text: mimBackend.getInstalledImages().includes(pImageTraits.imageName) ? qsTranslate("QObject", "Create")  : qsTranslate("QObject", "Download")
                    opacity: enabled ? 1 :0.4
                    onClicked: fCreateFreshInstance()
                }
            }
        }
    }
}
