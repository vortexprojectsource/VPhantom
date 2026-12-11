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
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0

Window {
    id: iCreateCloneInstanceWindow
    width: iCloneInstanceLayout.width
    height: iCloneInstanceLayout.implicitHeight
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"
    screen: transientParent.screen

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

    signal cloneInstanceWindowClosed()
    property var pInstanceCreationProgressWindow
    property var pUiValueObject: ({})

    property bool pCompLoaded: false

    property var pCurrentCpu: "4"
    property var pCurrentRam: "4096"

    property var pResWidth: "1920"
    property var pResHeight: "1080"
    property var pPrevResElement: null
    property var pSelectedIndexLandscapeMode: "3"
    property var pSelectedIndexPortraitMode: "3"
    
    property var pCloneFromInstanceIndex: "0"
    property var pDpiValue: "240"
    property int pCountInstance : 1
    property var pCloneFromVm: ""

    property int pMaxRam: 4096
    property string pDefaultWidth: ""
    property string pDefaultHeight: ""
    property var pIsCloneFromVm64Bit: "0"

    Component.onCompleted: {
        if (!pCompLoaded) {
            fPreLoadCommonData()
            if(pCloneFromVm !==""){
                var index= iCloneFromCmbx.find(pCloneFromVm)
                pCloneFromInstanceIndex = index
            }
        }
        fPreLoadDataFromCloneInstance()

        pDefaultHeight = pResHeight
        pDefaultWidth = pResWidth
        pCompLoaded = true
        fMonitorChange()
    }

    function fMonitorChange() {
        if (iCpuCombobox.currentIndex < 0 ||  iRamCombobox.currentIndex < 0
                || (iCustomWidthTextField.visible && !iCustomWidthTextField.acceptableInput)
                || (iCustomHeightTextField.visible && !iCustomHeightTextField.acceptableInput)
                || (iCustomRamTextField.visible && !iCustomRamTextField.acceptableInput)
                || (!iCloneInstCount.acceptableInput)) {
            iSaveBtn.enabled = false
        } else {
            iSaveBtn.enabled = true
        }

    }

    function fCreateCloneInstance() {
        if (mimBackend.checkIfInstanceRunning(pCloneFromInstanceIndex)) {
            cloneInstanceWindowClosed()
            iCloneRunningInstanceWarningBx.createObject(iAppwin, { "transientParent": iAppwin }).show()
            return
        }

        pDpiValue= iDpiBtnGrp.checkedButton.text
        var pPerformanceMode = iPerformanceModeCombobox.currentIndex
        var component = Qt.createComponent("MimInstanceCreationProgress.qml");
        iAppwin.pInstanceCreationProgressWindow = component.createObject(iAppwin);
        iAppwin.pInstanceCreationProgressWindow.pIsFresh = false
        if (iAppwin.pInstanceCreationProgressWindow !== null) {
            iCreateCloneInstanceWindow.hide()
            iAppwin.pInstanceCreationProgressWindow.instanceCreationProgressClosed.connect(fCloseInstanceProgressWindow)
            iAppwin.pInstanceCreationProgressWindow.show();
        }
        // replace cloneFromInstanceIndex with cloneFromInstance once displayText works properly for UiComboBox
        mimBackend.createCloneInstance(pCountInstance,pCloneFromInstanceIndex,pCurrentCpu,pCurrentRam,pResWidth,pResHeight,pDpiValue, pPerformanceMode, iResolutionCombobox.currentIndex > 1 ? true : false)
    }

    function fCloseInstanceProgressWindow() {
        if(iAppwin.pInstanceCreationProgressWindow !== null){
            iAppwin.pInstanceCreationProgressWindow.close()
        }
        fCloseCurrentWindow()
    }

    function fCloseCurrentWindow(){
        iCreateCloneInstanceWindow.close()
        cloneInstanceWindowClosed()
    }

    function fPreLoadCommonData()
    {
        iCpuCombobox.currentIndex = 0
        iRamCombobox.currentIndex = 0

        var memPcrEnabled = uiBackend.confGetBool("bst.mem_pcr_enabled")
        var memPcrPcLimit = uiBackend.confGetI32("bst.mem_pcr_pclimit")
        if (!memPcrEnabled) {
            iPerformanceModeCombobox.currentIndex = 1
        }
        else if (memPcrPcLimit < 80) {
            iPerformanceModeCombobox.currentIndex = 2
        }
        else {
            iPerformanceModeCombobox.currentIndex = 0
        }
    }

    function fPreLoadDataFromCloneInstance(){

        pUiValueObject =  mimBackend.confGetCloneFromInstanceData(pCloneFromInstanceIndex, imageName)
        pIsCloneFromVm64Bit = pUiValueObject["is64Bit"]
        fGetMaxRam()

        iCpuCombobox.visible = true
        switch(pUiValueObject["cpus"]) {
        case "4":
            pCurrentCpu = "4"
            iCpuCombobox.currentIndex = 0
            break;
        case "2":
            pCurrentCpu = "2"
            iCpuCombobox.currentIndex = 1
            break;
        case "1":
            pCurrentCpu = "1"
            iCpuCombobox.currentIndex = 2
            break;
        default:
            iCpuCombobox.currentIndex = 3
            iCpuCoresCombobox.currentIndex = (pUiValueObject["cpus"] -1)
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
        iCustomRamTextField.text = pUiValueObject["ram"]
        pCurrentRam = iCustomRamTextField.text

        for(var i = 0; i < pRamModel.length; ++i) {
            if (pUiValueObject["ram"] === pRamModel[i].value) {
                pCurrentRam = pRamModel[i].value
                iRamCombobox.currentIndex = i
            }
        }

        if (iRamCombobox.currentValue !== "*") {
            iCustomRamTextField.visible = false
        }
        else{
            iCustomRamTextField.visible = true
        }

        switch(pUiValueObject["dpi"]) {
        case "160":
            iLowBtn.checked = true
            break;
        case "240":
            iMediumBtn.checked = true
            break;
        case "320":
            iHighBtn.checked =  true
            break;
        }

        pResWidth = pUiValueObject["fb_width"]
        pResHeight = pUiValueObject["fb_height"]

        pPrevResElement = (pResWidth + " x "  + pResHeight)
        var result= find(iLandscapeModel,
                         function(item) { return item.text === pPrevResElement });
        if(result !== null){
            iResolutionCombobox.currentIndex =0
            iResValueCombobox.visible = true
            iResValueCombobox.model =  iLandscapeModel
            pSelectedIndexLandscapeMode = result
            iCustomResolution.visible = false
        }
        else{
            result= find(iPortraitModel,
                         function(item) { return item.text === pPrevResElement });
            if(result !== null){
                iResolutionCombobox.currentIndex =1
                iResValueCombobox.visible = true
                iResValueCombobox.model =  iPortraitModel
                pSelectedIndexPortraitMode = result
                iCustomResolution.visible = false
            }
            else{
                iResolutionCombobox.currentIndex = 2
                iResValueCombobox.visible = false
                iCustomResolution.visible = true
                iCustomWidthTextField.text = pResWidth
                iCustomHeightTextField.text =  pResHeight
            }
        }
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
        var pSelectedResolution = pResWidth + " x " + pResHeight
        iResValueCombobox.model = iResolutionCombobox.currentIndex === 1 ? iPortraitModel : iLandscapeModel
        var idx= iResValueCombobox.find(pSelectedResolution)
        if(resolutionIndex === 0) {
            pSelectedIndexLandscapeMode = idx
        }
        else if(resolutionIndex === 1) {
            pSelectedIndexPortraitMode = idx
        }
    }


    function find(model, criteria) {
        for(var i = 0; i < model.count; ++i)
            if (criteria(model.get(i)))
                return i
        return null
    }

    function fShowRamSelectionOption(memInGb) {
        var maxRam = parseFloat(uiBackend.getMachineRAM()) * 0.75
        if (pIsCloneFromVm64Bit == "1" && maxRam >= (memInGb * 1024))
            return true

        return false
    }

    function fGetMaxRam() {
        var machineRam = parseFloat(uiBackend.getMachineRAM())
        var maxRam = machineRam * 0.75
        if (pIsCloneFromVm64Bit == "1" || maxRam < pMaxRam)
            pMaxRam = maxRam
    }

    UiColumnLayout {
        id: iCloneInstanceLayout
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
            Text {
                text: qsTranslate("QObject", "Clone instance")
                color: UiTheme.colors.primary10
                font : UiTheme.fonts.titleMedium
            }
            UiImageButton {
                asset: "TitlebarClose"
                UiToolTip.text: qsTranslate("QObject", "Close")
                pImageWidth: 28
                pImageHeight: 28
                Layout.alignment: Qt.AlignRight
                onClicked: cloneInstanceWindowClosed()
            }
        }

        UiColumnLayout {
            color: "transparent"
            Layout.fillWidth: true
            padding: 12
            spacing: 12
            UiRowLayout {
                Layout.fillWidth: true
                spacing: 12
                Text {
                    Layout.preferredWidth: 154
                    text: qsTranslate("QObject", "Clone from")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    elide: Qt.ElideRight
                }
                UiComboBox {
                    id: iCloneFromCmbx
                    Layout.fillWidth: true
                    pSize: UiTheme.comboBoxes.sizes.small
                    model: mimBackend.vmList
                    currentIndex: pCloneFromInstanceIndex
                    onActivated: {
                        if (pCompLoaded) {
                            pCloneFromInstanceIndex = currentIndex
                            fPreLoadDataFromCloneInstance()
                        }
                    }
                }
            }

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
                    text: qsTranslate("QObject","Memory allocation")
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
                                if (currentIndex === 0) {
                                    iResValueCombobox.visible = true
                                    iCustomResolution.visible = false
                                }
                                else if (currentIndex === 1) {
                                    iResValueCombobox.visible = true
                                    iCustomResolution.visible = false
                                }
                                else {
                                    iResValueCombobox.visible = false
                                    iCustomResolution.visible = true
                                    iCustomWidthTextField.text = pDefaultWidth
                                    iCustomHeightTextField.text = pDefaultHeight
                                }
                                fMonitorChange()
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
                                if (acceptableInput) {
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
                                if (acceptableInput) {
                                    pResHeight = text
                                }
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
                            id: iLowBtn
                            pSize: UiTheme.radioButtons.sizes.small
                            text: "160"
                            ButtonGroup.group: iDpiBtnGrp
                        }
                        UiRadioButton {
                            id: iMediumBtn
                            pSize: UiTheme.radioButtons.sizes.small
                            text: "240"
                            checked: true
                            ButtonGroup.group: iDpiBtnGrp
                        }
                        UiRadioButton {
                            id: iHighBtn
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
                    id: iCloneInstCount
                    text: pCountInstance
                    Layout.preferredWidth: 40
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
                                pCountInstance = parseInt(iCloneInstCount.text)
                        }
                    }
                }
                UiButton {
                    id: iSaveBtn
                    pSize: UiTheme.buttons.sizes.small
                    pColor: UiTheme.buttons.colors.accent
                    text: qsTranslate("QObject", "Create")
                    opacity: enabled ? 1 :0.4
                    onClicked: fCreateCloneInstance()
                }
            }
        }
    }

    Component {
        id: iCloneRunningInstanceWarningBx
        UiMessageDialog {
            title: qsTranslate("QObject", "Cannot clone instance")
            pDescription: qsTranslate("QObject", "Unfortunately, the instances cannot be cloned while they are running. May we request you to close the running instances before proceeding to clone them?")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Ok")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }
}
