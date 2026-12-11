/*
 * Copyright (C) 2020-2021 BlueStack Systems, Inc.
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF BLUESTACK SYSTEMS, INC.
 * The copyright notice above does not evidence any actual or intended
 * publication of such source code.
 */

import Qt.labs.platform 1.1
import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import UiToolTipControl 1.0
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0

import "KmmUtils.js" as Utils

Window {
    id: iKmmEditorWin
    objectName: "controlsEditorWin"
    color: "#00000000"
    flags: Qt.Window | Qt.FramelessWindowHint
    modality: Qt.ApplicationModal
    title: "VPhantom" + " - Keymap Studio"

    screen: transientParent.screen

    property int pKmmEditorPanelWidth: 272
    property bool pLoaded: false
    readonly property int pGlTopOffset: iAppwin.pGlTopOffset
    readonly property int pGlBottomOffset: iAppwin.pGlBottomOffset
    readonly property int pAppHeight: iAppwin.height

    property alias schemeModel: iSchemeCombobox.model
    property alias schemeIdx: iSchemeCombobox.currentIndex
    property int pBuiltinIndex: 0

    property bool pEnableReset: false
    property bool pEnableSave: false
    property bool pUpdateCfgInProgress: false

    property var pSchemeExportWindow
    property var pSchemeImportWindow
    property var pDeleteSchemeIndex
    property var pDeleteSchemeName

    property var pGeneratedCanvasTap: null

    property var pChildWinList: []

    Component.onCompleted: {
        if (!pLoaded) {
            iEditableControlsList.append({ label: qsTranslate("QObject", "Touch Point"), image: "Tap", type: "Tap" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Rapid Tap"), image: "RepeatedTap", type: "TapRepeat" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Move Pad"), image: "Dpad", type: "Dpad" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Crosshair Aim"), image: "Aim", type: "Pan" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Orbit Look"), image: "FreeLook", type: "FreeLook" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Flick Swipe"), image: "Swipe", type: "Swipe" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Pinch Scale"), image: "Zoom", type: "Zoom" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Analog Stick"), image: "MOBA-PAD", type: "MobaDpad" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Radial Cast"), image: "SkillPad", type: "MobaSkill" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Border Pan"), image: "EdgeScroll", type: "EdgeScroll" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Track Scroll"), image: "Scroll", type: "Scroll" })
            iEditableControlsList.append({ label: qsTranslate("QObject", "Wheel Zoom"), image: "MouseZoom", type: "MouseZoom" })

            if(kmmBackend.devModeEnabled) {
                iEditableControlsList.append({ label: qsTranslate("QObject", "State"), image: "State", type: "State" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Dont forward keys"), image: "DontForwardKeys", type: "DontForwardKeys" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Send original keys"), image: "SendOriginalKeys", type: "SendOriginalKeys" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Callback"), image: "Callback", type: "Callback" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Lock cursor"), image: "MouseLock", type: "LockCursor" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Weapon switch"), image: "SmartScroll", type: "SmartScroll" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Native cursor"), image: "NativeCursor", type: "NativeCursor" })
                iEditableControlsList.append({ label: qsTranslate("QObject", "Quick select wheel"), image: "Rotate", type: "QuickSelectWheel" })
            }

            uiBackend.pIsShortcutsEnabled = false
        }

        pLoaded = true
    }

    MouseArea {
        anchors.fill: parent
        z:0
        onClicked: forceActiveFocus()
    }

    ListModel {
        id: iEditableControlsList
    }

    Component {
        id: iSaveChangesPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Save Keymap")
            pDescription: qsTranslate("QObject", "Save changes to your control mapping before closing?")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Save")
                        onClicked: {
                            close()
                            fSaveAndClose()
                            plrBackend.resetSplitAdsState()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Discard")
                        onClicked: {
                            close()
                            iKmmEditorWin.close()
                            plrBackend.resetSplitAdsState()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iDeleteSchemeConfirmationPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Delete Profile")
            pDescription: qsTranslate("QObject", "Remove this control profile?")
            pDialogType: UiDialogWindow.Simple
            pCheckBoxState: false
            pCheckBoxText: qsTranslate("QObject", "Do not ask again")
            onCheckBoxClicked: {
                uiBackend.confSetBool("bst.show_scheme_delete_warning", !checked)
                uiBackend.confCommit()
            }
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Delete")
                        onClicked: {
                            fDeleteScheme(pDeleteSchemeName, pDeleteSchemeIndex)
                            close()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Cancel")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iResetChangesPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Reset Profile")
            pDescription: qsTranslate("QObject", "Restore default keymap bindings? Custom edits will be lost.")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Reset")
                        onClicked: {
                            close()
                            pEnableSave = false
                            pEnableReset = false
                            kmmBackend.kmmEditorResetAndReload()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Cancel")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iUpdateCfgPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Sync Profiles")
            pDescription: qsTranslate("QObject", "Refresh built-in control profiles? Any custom edits will be overwritten.")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Sync")
                        onClicked: {
                            close()
                            pUpdateCfgInProgress = true
                            kmmBackend.onUpdateCfgClicked()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Cancel")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iIncompatibleImportCfgPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Unsupported Profile")
            pDescription: qsTranslate("QObject", "This file is not valid for the selected VPhantom keymap or .cfg import format.")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iImportModePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Import HUD / Preset")
            pDescription: qsTranslate("QObject", "Select a keymap format to import into VPhantom Keymap Studio.")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Import VPhantom")
                        onClicked: {
                            close()
                            iImportVpFileDialog.open()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Import .cfg")
                        onClicked: {
                            close()
                            iImportCfgFileDialog.open()
                        }
                    }
                ]
            }
        }
    }

    FileDialog {
        id: iImportVpFileDialog
        title: qsTranslate("QObject", "Import VPhantom Keymap")
        nameFilters: ["VPhantom Keymap (*.vp)"]
        fileMode: FileDialog.OpenFile
        visible: false

        acceptLabel: qsTranslate("QObject", "Import")
        onAccepted: {
            iImportVpFileDialog.close()
            var component = Qt.createComponent("KmmSchemesImportWindow.qml");
            if (component.status === Component.Ready) {
                var fStr = file.toString()
                if (fStr.endsWith(".lnk"))
                    return
                if (!fStr.toLowerCase().endsWith(".vp")) {
                    iIncompatibleImportCfgPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                    return
                }
                var isVpCompatible = kmmBackend.getImportSchemesModel(fStr + "?vpmode=vp")
                if (isVpCompatible) {
                    pSchemeImportWindow = component.createObject(iAppwin);
                    pSchemeImportWindow.show();
                } else {
                    iIncompatibleImportCfgPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                }
            }
        }
    }

    FileDialog {
        id: iImportCfgFileDialog
        title: qsTranslate("QObject", "Import .cfg Profile")
        nameFilters: ["BlueStacks Config (*.cfg)"]
        fileMode: FileDialog.OpenFile
        visible: false

        acceptLabel: qsTranslate("QObject", "Import")
        onAccepted: {
            iImportCfgFileDialog.close()
            var component = Qt.createComponent("KmmSchemesImportWindow.qml");
            if (component.status === Component.Ready) {
                var fStr = file.toString()
                if (fStr.endsWith(".lnk"))
                    return
                if (fStr.toLowerCase().endsWith(".vp")) {
                    iIncompatibleImportCfgPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                    return
                }
                var isCfgCompatible = kmmBackend.getImportSchemesModel(file)
                if (isCfgCompatible) {
                    pSchemeImportWindow = component.createObject(iAppwin);
                    pSchemeImportWindow.show();
                } else {
                    iIncompatibleImportCfgPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                }
            }
        }
    }

    Item {
        id: iEditorMainContainer
        anchors.fill: parent

        //canvas window
        Rectangle {
            id: iCanvasRect
            x: 0
            y: 0
            width: iAppwin.width
            height: iKmmEditorWin.height
            color: Qt.rgba(8.0 / 255, 10.0 / 255, 31.0 / 255, 0.55)

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton

                onReleased: function(mouse) {
                    var gr = Utils.getGlRect()
                    var gx = gr[0]
                    var gy = gr[1]
                    var gw = gr[2]
                    var gh = gr[3]

                    if(pGeneratedCanvasTap !== null && pGeneratedCanvasTap.pActiveFocus && pGeneratedCanvasTap.pDeleteOnActiveFocusLost){
                        if(pGeneratedCanvasTap.pKmmControl.key[0] === "" && pGeneratedCanvasTap.pKmmControl.key[1] === "") {
                            Utils.deleteControl(pGeneratedCanvasTap, pGeneratedCanvasTap.pKmmControl)
                            kmmBackend.setFocusedVisualItem(null)
                        }
                        pGeneratedCanvasTap.pDeleteOnActiveFocusLost = false
                        pGeneratedCanvasTap = null
                        focus = true
                        return
                    }

                    if (mouse.x < gx || mouse.x > (gx + gw) || mouse.y < gy || mouse.y > (gy + gh))
                        return

                    var clamped = Utils.clampCenterPercent(mouse.x, mouse.y, 36, 36)
                    var itemComponent = Qt.createComponent("KmmEditorTap.qml")
                    if (itemComponent.status === Component.Ready) {
                        var draggedItem = itemComponent.createObject(iKmmEditorWin, {x: clamped.cx - 18, y: clamped.cy - 18});
                        pGeneratedCanvasTap = draggedItem
                        draggedItem.fCreateNewControl()
                        draggedItem.pKmmControl.x = clamped.xPct
                        draggedItem.pKmmControl.y = clamped.yPct
                        draggedItem.pDeleteOnActiveFocusLost = true
                        draggedItem.fInEditableMode()
                    }
                }
            }

            Rectangle {
                id: iKeyControlsSwitchBar
                visible: false
                width: 0
                height: 0
                Rectangle { id: iGamepadRect; visible: false }
                Component.onCompleted: {
                    kmmBackend.gamepadTabSelected = false
                }
            }
        }

        //editor controls (docked beside window when space permits, floating & draggable otherwise)
        Rectangle {
            id: iEditorControlsRect
            property bool pPanelDragged: false
            property bool pOverlayMode: iKmmEditorWin.width < (iAppwin.width + pKmmEditorPanelWidth)
            property bool pFloating: pOverlayMode || pPanelDragged

            width: pKmmEditorPanelWidth
            height: pFloating ? Math.min(iKmmEditorWin.height - 16, 620) : iKmmEditorWin.height
            x: pOverlayMode ? Math.max(8, iKmmEditorWin.width - pKmmEditorPanelWidth - 8) : iAppwin.width
            y: pOverlayMode ? 8 : 0
            color: "#0E0B16"
            radius: pFloating ? 10 : 0
            border.width: pFloating ? 1 : 0
            border.color: "#2C2442"
            z: 5

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.AllButtons
                hoverEnabled: true
                z: -1
            }

            Rectangle {
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 1
                visible: !iEditorControlsRect.pFloating
                color: "#221C31"
                z: 2
            }

            UiColumnLayout {
                anchors.fill: parent
                spacing: 10

                Item {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40

                    MouseArea {
                        id: iHeaderDragArea
                        anchors.fill: parent
                        anchors.rightMargin: 36
                        z: 2
                        hoverEnabled: true
                        cursorShape: pressed ? Qt.ClosedHandCursor : Qt.OpenHandCursor
                        drag.target: iEditorControlsRect
                        drag.axis: Drag.XAndYAxis
                        drag.minimumX: 6
                        drag.maximumX: Math.max(6, iKmmEditorWin.width - iEditorControlsRect.width - 6)
                        drag.minimumY: 6
                        drag.maximumY: Math.max(6, iKmmEditorWin.height - iEditorControlsRect.height - 6)
                        onPressed: {
                            iEditorControlsRect.pPanelDragged = true
                            iEditorControlsRect.y = Math.max(6, Math.min(iEditorControlsRect.y, iKmmEditorWin.height - iEditorControlsRect.height - 6))
                        }
                    }

                    UiRowLayout {
                        anchors.fill: parent
                        leftPadding: 14
                        rightPadding: 8
                        topPadding: 8
                        bottomPadding: 4
                        color: "transparent"
                        spacing: 8
                        UiImage {
                            asset: "BlueStacksLogo"
                            pImageWidth: 16
                            pImageHeight: 16
                            Layout.alignment: Qt.AlignVCenter
                        }
                        Text {
                            Layout.fillWidth: true
                            font: UiTheme.fonts.titleExtraSmall
                            color: "#F5F2FF"
                            text: qsTranslate("QObject", "Keymap Studio")
                            elide: Text.ElideRight
                        }
                        UiImageButton {
                            id: iCloseEditorBtn
                            asset: "TitlebarClose"
                            pImageWidth: 24
                            pImageHeight: 24
                            UiToolTip.text: qsTranslate("QObject", "Close")
                            onClicked: {
                                if (pEnableSave)
                                    iSaveChangesPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                                else {
                                    iKmmEditorWin.close()
                                    plrBackend.resetSplitAdsState()
                                }
                            }
                        }
                    }
                }

                UiColumnLayout {
                    spacing: 8
                    padding: 10
                    radius: 8
                    color: "#14101F"
                    border.width: 1
                    border.color: "#241E35"
                    Layout.fillWidth: true
                    Layout.leftMargin: 12
                    Layout.rightMargin: 12
                    UiRowLayout {
                        spacing: 8
                        Layout.fillWidth: true
                        Text {
                            font: UiTheme.fonts.bodyExtraSmall
                            color: "#9A91B4"
                            text: qsTranslate("QObject", "Profile")
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }
                        UiImage {
                            id: iLoader
                            asset: "Spinner_bright"
                            pImageWidth: 16
                            pImageHeight: 16
                            visible: pUpdateCfgInProgress
                            cache: false
                            RotationAnimation on rotation {
                                loops: Animation.Infinite
                                duration: 2000
                                from: 0
                                to: 360
                                direction: RotationAnimation.Clockwise
                                running: iLoader.visible
                            }
                        }
                        UiImageButton {
                            asset: "Import"
                            pImageWidth: 16
                            pImageHeight: 16
                            UiToolTip.text: qsTranslate("QObject", "Import")
                            onClicked: iImportModePrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                        }
                        UiImageButton {
                            asset: "Export"
                            pImageWidth: 16
                            pImageHeight: 16
                            UiToolTip.text: qsTranslate("QObject", "Export")
                            enabled: iSchemeCombobox.count > 0
                            onClicked: {
                                var component = Qt.createComponent("KmmSchemesExportWindow.qml");
                                if (component.status === Component.Ready) {
                                    var list = kmmBackend.exportSchemesModel
                                    pSchemeExportWindow = component.createObject(iAppwin, {"pModel": list[0], "pPackage": list[1]});
                                    pSchemeExportWindow.show();
                                }
                            }
                        }
                        UiImageButton {
                            asset: "Folder"
                            pImageWidth: 16
                            pImageHeight: 16
                            UiToolTip.text: qsTranslate("QObject", "Open folder")
                            onClicked: kmmBackend.onOpenUserfilesFolderClick()
                        }
                    }

                    UiComboBox {
                        id: iSchemeCombobox
                        pSize: UiTheme.comboBoxes.sizes.small
                        Layout.fillWidth: true
                        displayText: (schemeIdx === -1 || iSchemeCombobox.count === 0) ? qsTranslate("QObject", "Custom"): currentText
                        delegate: UiRowLayout {
                            id: iDelegate
                            width: ListView.view.width
                            height: iSchemeCombobox.height
                            color: pMouseArea.containsMouse || iMouseArea.containsMouse
                                   ? UiTheme.comboBoxes.colors.accent.dropDownHighlight
                                   : (iSchemeCombobox.currentIndex === index
                                      ? UiTheme.comboBoxes.colors.accent.dropDownSelection
                                      : UiTheme.comboBoxes.colors.accent.normal.background)
                            spacing: 8
                            leftPadding: 8
                            rightPadding: 8

                            pMouseArea {
                                enabled: true
                                anchors.fill: iDelegate
                                hoverEnabled: true
                                onClicked: {
                                    iSchemeCombobox.currentIndex = index
                                    iSchemeCombobox.popup.close()
                                    if (pLoaded)
                                        kmmBackend.schemeChanged(modelData)
                                }
                            }

                            property var pIsSavedOnFocusLost : false

                            function fRenameScheme() {
                                iEditImg.asset = "EditIcon"
                                iEditImg.UiToolTip.text = qsTranslate("QObject", "Edit")

                                var trimmedNewName = iTextField.text.trim()
                                if(trimmedNewName !== "")
                                {
                                    var ind = iSchemeCombobox.model.indexOf(trimmedNewName)
                                    if(/^[^</*?"\\>:|]+$/.test(trimmedNewName) && ind === -1) {
                                        iText.text = trimmedNewName
                                        var list = kmmBackend.onSchemeNameChanged(modelData, trimmedNewName)
                                        fSetModelAndIndex(list[1], parseInt(list[0]), list[2])
                                        iSchemeCombobox.currentIndex = parseInt(list[0])
                                    }
                                    else{
                                        iTextField.text = modelData
                                        if(/^[^</*?"\\>:|]+$/.test(trimmedNewName) == false)
                                            fShowErrorMessageToast(qsTranslate("QObject", "Error: Scheme name cannot contain") + "\n\\ / | ? * < > : \"")
                                        else if(ind !== index)
                                            fShowErrorMessageToast(qsTranslate("QObject", "Error: Invalid scheme name"))
                                    }
                                }
                                else {
                                    iTextField.text = modelData
                                    fShowErrorMessageToast(qsTranslate("QObject", "Error: Invalid scheme name"))
                                }
                            }

                            Text {
                                id: iText
                                text: modelData
                                Layout.fillWidth: true
                                elide: Text.ElideRight
                                font: UiTheme.fonts.bodySmall
                                color: UiTheme.colors.primary10
                                visible: iEditImg.asset === "EditIcon" ? true : false
                                UiToolTip.text: text
                                UiToolTip.visible: iMouseArea.containsMouse && truncated
                                MouseArea {
                                    id: iMouseArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    onClicked: {
                                        iSchemeCombobox.currentIndex = index
                                        iSchemeCombobox.popup.close()
                                        kmmBackend.schemeChanged(modelData)
                                    }
                                }
                            }
                            UiTextField {
                                id: iTextField
                                text: modelData
                                Layout.fillWidth: true
                                pSize: UiTheme.textFields.sizes.extraSmall
                                font: UiTheme.fonts.bodySmall
                                color: UiTheme.colors.primary10
                                visible: iEditImg.asset === "SaveSmall" ? true : false
                                onFocusChanged:{
                                    if(!focus)
                                        pIsSavedOnFocusLost = true
                                }
                                onEditingFinished: fRenameScheme()
                                onVisibleChanged: {
                                    if(visible){
                                        selectAll()
                                    }
                                }
                            }
                            UiImageButton {
                                id: iEditImg
                                asset: "EditIcon"
                                UiToolTip.text: qsTranslate("QObject", "Edit")
                                pImageWidth: 12
                                pImageHeight: 12
                                enabled: index < pBuiltinIndex ? false : true
                                opacity: index < pBuiltinIndex ? 0 : 1
                                onPressed: {
                                    if(asset === "SaveSmall") {
                                        fRenameScheme()
                                    }
                                    else if(!pIsSavedOnFocusLost){
                                        iTextField.focus = true
                                        asset = "SaveSmall"
                                        UiToolTip.text = qsTranslate("QObject", "Save")
                                    }
                                    else
                                        pIsSavedOnFocusLost = false
                                }
                            }
                            UiImageButton {
                                asset: "DuplicateSmall"
                                pImageWidth: 12
                                pImageHeight: 12
                                UiToolTip.text: qsTranslate("QObject", "Copy")
                                onClicked: {
                                    var list = kmmBackend.cloneScheme(modelData)
                                    fSetModelAndIndex(list[1], parseInt(list[0]), list[2])
                                }
                            }

                            UiImageButton {
                                asset: "DeleteSmall"
                                pImageWidth: 12
                                pImageHeight: 12
                                UiToolTip.text: qsTranslate("QObject", "Delete")
                                enabled: index < pBuiltinIndex ? false : true
                                opacity: index < pBuiltinIndex ? 0 : 1
                                onClicked: {
                                    if(uiBackend.confGetBool("bst.show_scheme_delete_warning")){
                                        pDeleteSchemeIndex = index
                                        pDeleteSchemeName = modelData
                                        iDeleteSchemeConfirmationPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                                    }
                                    else
                                        fDeleteScheme(modelData, index)
                                }
                            }
                        }

                        popup: Popup {
                            y: iSchemeCombobox.height
                            width: iSchemeCombobox.width
                            padding: 0

                            onOpened: fDestroyChildWindows()
                            contentItem: UiColumnLayout {
                                padding: 1
                                border.width: 1
                                border.color: iSchemeCombobox.pColor.normal.border
                                ListView {
                                    implicitHeight: Math.min(contentHeight, iSchemeCombobox.pSize.maxDropDownHeight, iSchemeCombobox.Window.height)
                                    Layout.fillWidth: true
                                    model: iSchemeCombobox.delegateModel
                                    currentIndex: iSchemeCombobox.highlightedIndex
                                    highlightMoveDuration: 0
                                    clip: true

                                    ScrollBar.vertical: UiScrollBar {
                                        policy: parent.contentHeight > parent.height ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
                                    }
                                }
                                UiRowLayout {
                                    id: iContentFooter
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: iSchemeCombobox.height
                                    color: pMouseArea.containsMouse ? UiTheme.colors.primary80 : UiTheme.colors.primary90
                                    leftPadding: 8
                                    rightPadding: 8
                                    spacing: 8
                                    UiImage {
                                        asset: "AddSmall"
                                        pImageWidth: 12
                                        pImageHeight: 12
                                    }
                                    Text {
                                        Layout.fillWidth: true
                                        text: qsTranslate("QObject", "Create new profile")
                                        font: UiTheme.fonts.bodySmall
                                        color: UiTheme.colors.primary10
                                        elide: Text.ElideRight
                                    }

                                    pMouseArea {
                                        enabled: true
                                        anchors.fill: iContentFooter
                                        hoverEnabled: true
                                        onPressed: {
                                            var list = kmmBackend.cloneScheme("")
                                            schemeModel = list[1]
                                            schemeIdx = parseInt(list[0])
                                            pBuiltinIndex = list[2]
                                        }
                                    }
                                }
                            }

                            background: Rectangle {
                                color: iSchemeCombobox.pColor.normal.background
                            }
                        }
                    }
                }

                Rectangle {
                    id: iSchemeShortcutText
                    visible: false
                    Layout.preferredHeight: 0
                    UiRowLayout { id: contentLayout }
                }
                UiColumnLayout {
                    spacing: 8
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    UiColumnLayout {
                        leftPadding: 14
                        rightPadding: 14
                        topPadding: 2
                        spacing: 0
                        Layout.fillWidth: true
                        Text {
                            Layout.fillWidth: true
                            font: UiTheme.fonts.bodyExtraSmall
                            color: "#9A91B4"
                            text: qsTranslate("QObject", "Elements (Drag onto canvas)")
                        }
                    }

                    UiScrollView {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        leftPadding: 12
                        rightPadding: 12
                        clip: true
                        contentWidth: parent.width - 24
                        contentHeight: iEditableControlsPanel.implicitHeight

                        GridLayout {
                            id: iEditableControlsPanel
                            columns: 2
                            columnSpacing: 6
                            rowSpacing: 6
                            width: parent.width
                            Repeater {
                                model: iEditableControlsList
                                delegate: KmmEditorDragControls {
                                    id: iControlRect
                                    Layout.fillWidth: true
                                    Layout.preferredWidth: 120
                                    Layout.preferredHeight: 40
                                }
                            }
                        }
                    }
                }

                UiRowLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 12
                    Layout.rightMargin: 12
                    Layout.bottomMargin: 12
                    spacing: 8
                    color: "transparent"
                    UiButton {
                        pSize: UiTheme.buttons.sizes.small
                        pColor: UiTheme.buttons.colors.secondary
                        Layout.fillWidth: true
                        text: qsTranslate("QObject", "Reset")
                        opacity: pEnableReset ? 1 : 0.4
                        enabled: pEnableReset
                        onClicked: {
                            fDestroyChildWindows()
                            iResetChangesPrompt.createObject(iKmmEditorWin, { "transientParent": iKmmEditorWin }).show()
                        }
                    }
                    UiButton {
                        pSize: UiTheme.buttons.sizes.small
                        pColor: UiTheme.buttons.colors.accent
                        Layout.fillWidth: true
                        text: qsTranslate("QObject", "Save")
                        opacity: pEnableSave ? 1 : 0.4
                        enabled: pEnableSave
                        onClicked: {
                            pEnableSave = false
                            pEnableReset = true

                            fDestroyChildWindows()
                            kmmBackend.kmmEditorSaveAndReload()
                            fShowErrorMessageBottomToast(qsTranslate("QObject", "Changes saved"))
                            pEnableSave = false
                        }
                    }
                }
            }

            UiToast {
                id: iToast
                anchors.horizontalCenter: parent.horizontalCenter
                pMaximumWidth: pKmmEditorPanelWidth - 16
                pShowCross: false
            }
        }

        Popup {
            id: iControlContextMenu
            objectName: "iControlContextMenu"
            parent: Overlay.overlay
            modal: false
            focus: true
            padding: 4
            implicitWidth: 138
            closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

            property var pOnAdditional: null
            property var pOnDelete: null

            background: Rectangle {
                radius: 8
                color: "#120E1D"
                border.width: 1
                border.color: "#2C2442"
            }

            contentItem: ColumnLayout {
                spacing: 2

                Rectangle {
                    id: iCtxAdditionalRow
                    objectName: "iCtxAdditionalRow"
                    Layout.fillWidth: true
                    implicitHeight: 30
                    radius: 6
                    visible: iControlContextMenu.pOnAdditional !== null
                    color: iCtxAdditionalMA.containsMouse ? "#231B36" : "transparent"

                    Rectangle {
                        width: 2
                        height: 14
                        radius: 1
                        color: "#8B5CF6"
                        anchors.left: parent.left
                        anchors.leftMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                        visible: iCtxAdditionalMA.containsMouse
                    }

                    Text {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 10
                        verticalAlignment: Text.AlignVCenter
                        text: qsTranslate("QObject", "Additional")
                        font: UiTheme.fonts.bodySmall
                        color: iCtxAdditionalMA.containsMouse ? "#FFFFFF" : "#EDEAF8"
                    }

                    MouseArea {
                        id: iCtxAdditionalMA
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var fn = iControlContextMenu.pOnAdditional
                            iControlContextMenu.close()
                            if (fn) fn()
                        }
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.leftMargin: 6
                    Layout.rightMargin: 6
                    implicitHeight: 1
                    color: "#241D36"
                    visible: iControlContextMenu.pOnAdditional !== null && iControlContextMenu.pOnDelete !== null
                }

                Rectangle {
                    id: iCtxDeleteRow
                    objectName: "iCtxDeleteRow"
                    Layout.fillWidth: true
                    implicitHeight: 30
                    radius: 6
                    visible: iControlContextMenu.pOnDelete !== null
                    color: iCtxDeleteMA.containsMouse ? "#2E1622" : "transparent"

                    Rectangle {
                        width: 2
                        height: 14
                        radius: 1
                        color: "#F87171"
                        anchors.left: parent.left
                        anchors.leftMargin: 5
                        anchors.verticalCenter: parent.verticalCenter
                        visible: iCtxDeleteMA.containsMouse
                    }

                    Text {
                        anchors.fill: parent
                        anchors.leftMargin: 12
                        anchors.rightMargin: 10
                        verticalAlignment: Text.AlignVCenter
                        text: qsTranslate("QObject", "Delete")
                        font: UiTheme.fonts.bodySmall
                        color: iCtxDeleteMA.containsMouse ? "#FCA5A5" : "#F87171"
                    }

                    MouseArea {
                        id: iCtxDeleteMA
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            var fn = iControlContextMenu.pOnDelete
                            iControlContextMenu.close()
                            if (fn) {
                                fn()
                                pEnableSave = true
                            }
                        }
                    }
                }
            }
        }
    }

    function fOpenControlMenu(anchorItem, localX, localY, onAdditional, onDelete) {
        if (!anchorItem)
            return
        iControlContextMenu.pOnAdditional = onAdditional ? onAdditional : null
        iControlContextMenu.pOnDelete = onDelete ? onDelete : null
        var pt = anchorItem.mapToItem(iEditorMainContainer, localX, localY)
        var estH = (onAdditional ? 30 : 0) + ((onAdditional && onDelete) ? 5 : 0) + (onDelete ? 30 : 0) + 10
        iControlContextMenu.x = Math.max(8, Math.min(pt.x + 6, iKmmEditorWin.width - iControlContextMenu.implicitWidth - 8))
        iControlContextMenu.y = Math.max(8, Math.min(pt.y + 6, iKmmEditorWin.height - estH - 8))
        iControlContextMenu.open()
    }

    onClosing: {
        iKmmEditorWin.destroy()
        kmmBackend.gamepadTabSelected = false
        kmmBackend.kmmEditorClose()
        uiBackend.pIsShortcutsEnabled = true
        uiBackend.pIsEditingTextfield = false
        
        plrBackend.resetSplitAdsState()
    }

    Component {
        id: iGamepadInfoPopupComponent
        UiHelpPopup {
            id: iGampepadInfoPopup
            contentWidth: 228
            visible: false
            x: iKmmEditorWin.x + (iKmmEditorWin.width - pKmmEditorPanelWidth - iGamepadRect.width)/2
            y: iKmmEditorWin.y + 16
            arrowPosition: UiHelpPopup.ArrowPosition.TopCenter
            pInnerLayout {
                border.color: UiTheme.colors.accentNormal
                color: UiTheme.colors.accentNormal
                padding: 8
                spacing: 8
            }

            Text {
                text: qsTranslate("QObject", "Create or edit your gamepad controls here.")
                font: UiTheme.fonts.titleExtraSmall
                color: UiTheme.colors.primary10
                horizontalAlignment: Text.AlignLeft
                Layout.fillWidth: true
                wrapMode: Text.Wrap
            }
        }
    }

    function fOpenGamepadInfoPopup() {
        return
    }

    function fDisableAll() {
        pEnableSave = pEnableReset = false
    }

    function fSaveAndClose() {
        kmmBackend.kmmEditorSave()
        iKmmEditorWin.close()
    }

    function fSetModelAndIndex(model, idx, builtinIndex){
        schemeModel = model
        schemeIdx = idx
        pBuiltinIndex = builtinIndex
    }

    function fShowErrorMessageToast(msg){
        if(pUpdateCfgInProgress)
            pUpdateCfgInProgress = false
        iToast.y = 20
        iToast.fShow(msg, 2000)
    }

    function fShowErrorMessageBottomToast(msg) {
        if(pUpdateCfgInProgress)
            pUpdateCfgInProgress = false
        iToast.y = iEditorControlsRect.height - 60
        iToast.fShow(msg, 2000)
    }

    function fDestroyChildWindows() {
        for (var i = pChildWinList.length - 1; i >= 0; --i) {
            if (pChildWinList[i] !== null && pChildWinList[i].contentItem !== undefined) {
                pChildWinList[i].close()
            }
            pChildWinList.pop()
        }
    }

    function fReinitWindow(){
        pEnableReset = false
        pEnableSave = false
        var schemeInfo = kmmBackend.editorSchemes
        schemeModel = schemeInfo[1]
        schemeIdx = schemeInfo[0]
        pBuiltinIndex = schemeInfo[2]
    }

    function fRelayoutWindow() {
        var availRight = Screen.virtualX + Screen.desktopAvailableWidth
        var availBottom = Screen.virtualY + Screen.desktopAvailableHeight
        iKmmEditorWin.x = iAppwin.x
        iKmmEditorWin.y = iAppwin.y
        iKmmEditorWin.width = Math.max(iAppwin.width, Math.min(iAppwin.x + iAppwin.width + iKmmEditorWin.pKmmEditorPanelWidth, availRight) - iAppwin.x)
        iKmmEditorWin.height = Math.min(iAppwin.height, Math.max(300, availBottom - iAppwin.y))
        if (iEditorControlsRect.pPanelDragged) {
            iEditorControlsRect.x = Math.max(6, Math.min(iEditorControlsRect.x, iKmmEditorWin.width - iEditorControlsRect.width - 6))
            iEditorControlsRect.y = Math.max(6, Math.min(iEditorControlsRect.y, iKmmEditorWin.height - iEditorControlsRect.height - 6))
        }
    }

    function fDeleteScheme(name, index){

        var i = iSchemeCombobox.currentIndex
        if(index < i)
            i--;
        else if (index === i)
            i = 0;
        fSetModelAndIndex(kmmBackend.deleteScheme(iSchemeCombobox.model, name, index), parseInt(i), pBuiltinIndex)
    }
}
