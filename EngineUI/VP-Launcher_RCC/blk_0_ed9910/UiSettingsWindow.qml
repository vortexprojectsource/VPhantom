/*
 * Copyright (C) 2020-2021 BlueStack Systems, Inc.
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF BLUESTACK SYSTEMS, INC.
 * The copyright notice above does not evidence any actual or intended
 * publication of such source code.
 */

import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0
import SettingElementModel 1.0
import SettingElementModelList 1.0

Window {
    id: iSettingsWindow
    objectName: "settingsWindow"
    color: "transparent"
    flags: Qt.Window | Qt.FramelessWindowHint
    modality: Qt.ApplicationModal
    title: qsTranslate("QObject", "Settings")

    screen: transientParent.screen
    readonly property alias pShadowThickness: iSettingsWindowShadowContainer.shadowThickness

    signal showRestartLoader()

    property int pCurrentTabIndex: 0
    property int pNewTabIndex: 0
    property bool pShowDiscardOverlay: false
    property string pParentWindow: ""
    readonly property string pShortcutsId:    "shortcuts"
    readonly property string pGameSettingsId:    "gameSettings"
    readonly property string pAdvanceSettingId: "advanceSettings"
    property SettingElementModelList pSettingsItems: SettingElementModelList { }
    Component.onCompleted: {
        if(pParentWindow == "plr") {
            plrBackend.setSettingsWindowObject()
            uiBackend.pIsShortcutsEnabled = false
        }
    }

    property UiToastPopup pUiSettingsToast: null
    Component {
        id: iSettingsToastComponent
        UiToastPopup { }
    }

    function fChangeSelectedSetting(newIndex) {
        pNewTabIndex = newIndex
        fSwitchSettingPanel()
        fSyncTabsSaveState()
    }

    function fSyncTabsSaveState() {
        for (var i = 0; i < pSettingsItems.pSettingElements.length; i++) {
            var obj = pSettingsItems.pSettingElements[i].pComponentObj
            if (obj && obj.fMonitorChange !== undefined)
                obj.fMonitorChange()
        }
    }

    function fIsGameSettingsChanged(index) {
        var isChanged = false
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if(pSettingsItems.pSettingElements[i].pButtonId === pGameSettingsId) {
                if(pSettingsItems.pSettingElements[i].pComponentObj && pSettingsItems.pSettingElements[i].pComponentObj.fIsAnyAppSettingsChanged !== undefined)
                    isChanged = isChanged || pSettingsItems.pSettingElements[i].pComponentObj.fIsAnyAppSettingsChanged()
            }
        }
        return isChanged
    }

    function fIsAnyAdvanceSettingChanged() {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if (pSettingsItems.pSettingElements[i].pButtonId === pAdvanceSettingId) {
                if (pSettingsItems.pSettingElements[i].pComponentObj.fAndroidTouchPointSettingChanged !== undefined) {
                    return pSettingsItems.pSettingElements[i].pComponentObj.fAndroidTouchPointSettingChanged()
                }
                break
            }
        }
        return false
    }

    function fClearGameSettingsData() {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if(pSettingsItems.pSettingElements[i].pButtonId === pGameSettingsId) {
                if(pSettingsItems.pSettingElements[i].pComponentObj && pSettingsItems.pSettingElements[i].pComponentObj.fClearChangedSettingsOfApp !== undefined)
                    pSettingsItems.pSettingElements[i].pComponentObj.fClearChangedSettingsOfApp()
            }
        }
    }

    function fClearAdvanceSettingData() {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if (pSettingsItems.pSettingElements[i].pButtonId === pAdvanceSettingId) {
                if (pSettingsItems.pSettingElements[i].pComponentObj.fResetAndroidTouchPointsSetting !== undefined) {
                    pSettingsItems.pSettingElements[i].pComponentObj.fResetAndroidTouchPointsSetting()
                }
                break
            }
        }
    }

    function fSwitchSettingPanel() {
        if (pCurrentTabIndex !== pNewTabIndex) {
            pCurrentTabIndex = pNewTabIndex

            var isShortcutTab = false
            for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
                if(i===pCurrentTabIndex && pSettingsItems.pSettingElements[i].pButtonId === pShortcutsId)
                    isShortcutTab = true
            }
            fEnableShortcutsEditingMode(isShortcutTab)
        }
    }

    function fPreferenceSettingChangedClbk(status) {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if(pSettingsItems.pSettingElements[i].pComponentObj.fPreferenceSettingChangedClbk !== undefined)
                pSettingsItems.pSettingElements[i].pComponentObj.fPreferenceSettingChangedClbk(status)
        }
    }

    function fAdvanceSettingChangedClbk(status) {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if(pSettingsItems.pSettingElements[i].pComponentObj.fAdvanceSettingChangedClbk !== undefined)
                pSettingsItems.pSettingElements[i].pComponentObj.fAdvanceSettingChangedClbk(status)
        }
    }

    function fRefreshAudioSettingModels(refreshOutputModel) {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if(pSettingsItems.pSettingElements[i].pComponentObj.fRefreshAudioSettingModels !== undefined)
                pSettingsItems.pSettingElements[i].pComponentObj.fRefreshAudioSettingModels(refreshOutputModel)
        }
    }

    function fReloadSettingComboboxes() {
        for(var i=0; i< pSettingsItems.pSettingElements.length; i++) {
            if(pSettingsItems.pSettingElements[i].pComponentObj.fReloadComboboxes !== undefined)
                pSettingsItems.pSettingElements[i].pComponentObj.fReloadComboboxes()
        }
    }

    function fShowToast(message) {
        pUiSettingsToast = iSettingsToastComponent.createObject(iSettingsWindow, { pToastMessage: message })
        pUiSettingsToast.fShowMessage({widthOffset:0})
    }

    function fSaveSettingsForMim(){
        for (var conf in updateConfList) {
            uiBackend.confSetString(conf, updateConfList[conf])
        }

        for (var instConf in updateInstanceConfList) {
            uiBackend.confSetInstanceString(instConf, updateInstanceConfList[instConf])
        }
        uiBackend.confCommit()
        close()
    }

    Component {
        id: iDiscardChangesAndClosePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Discard Changes")
            pDescription: qsTranslate("QObject", "Are you sure you want to discard changes and leave this tab?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject",  "Discard Changes")
                        onClicked: {
                            uiBackend.confDiscard()
                            fClearGameSettingsData()
                            fClearAdvanceSettingData()
                            close()
                            iSettingsWindow.close()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "No")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iDiscardChangesPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Discard Changes")
            pDescription: qsTranslate("QObject", "Are you sure you want to discard changes and leave this tab?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject",  "Discard Changes")
                        onClicked: {
                            if(pSettingsItems.pSettingElements[pCurrentTabIndex].pComponentObj.fDiscardChanges() !== undefined)
                                pSettingsItems.pSettingElements[pCurrentTabIndex].pComponentObj.fDiscardChanges()
                            fSwitchSettingPanel()
                            close()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "No")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    onClosing: function(close) {
        if (uiBackend.confIsModified() || fIsGameSettingsChanged() || fIsAnyAdvanceSettingChanged()) {
            close.accepted = false;
            pShowDiscardOverlay = true
        } else {
            pShowDiscardOverlay = false
            if (pUiSettingsToast != null)
                pUiSettingsToast.fClosePopup()
            fPlrResetSettingsObjects()
            pSettingsWindow.destroy()
        }
    }

    function fPlrResetSettingsObjects() {
        fEnableShortcutsEditingMode(false)
        if(pParentWindow == "plr") {
            uiBackend.pIsShortcutsEnabled = true
            plrBackend.clearSettingsWindowObject()
        }
    }

    function fEnableShortcutsEditingMode(enable) {
        if(pParentWindow == "plr")
            plrBackend.shortcutsEditingMode(enable)
    }

    function fSettingsNavAsset(qmlSrc) {
        if (!qmlSrc) return ""
        if (qmlSrc.indexOf("Performance") !== -1) return "SettingsNavPerf"
        if (qmlSrc.indexOf("Display") !== -1) return "SettingsNavDisplay"
        if (qmlSrc.indexOf("Graphics") !== -1) return "SettingsNavGraphics"
        if (qmlSrc.indexOf("GameSetting") !== -1) return "SettingsNavGame"
        if (qmlSrc.indexOf("Audio") !== -1) return "SettingsNavDevices"
        if (qmlSrc.indexOf("Preferences") !== -1 || qmlSrc.indexOf("Notification") !== -1) return "SettingsNavPrefs"
        if (qmlSrc.indexOf("DeviceSetting") !== -1) return "SettingsNavPhone"
        if (qmlSrc.indexOf("Shortcuts") !== -1) return "SettingsNavShortcuts"
        if (qmlSrc.indexOf("UserData") !== -1) return "SettingsNavUserData"
        if (qmlSrc.indexOf("Advanced") !== -1) return "SettingsNavAdvanced"
        if (qmlSrc.indexOf("About") !== -1) return "SettingsNavAbout"
        return ""
    }

    UiShadowContainer {
        id: iSettingsWindowShadowContainer
        shadowVisibility: false
        Rectangle {
            anchors.fill: parent
            radius: 12
            color: iSettingsWindow.width > 940 ? "#5207060C" : "transparent"

            UiDropShadowEffect {
                anchors.fill: iStudioModalBox
                color: "#B3040208"
                glowRadius: 16
                spread: 0.10
                cornerRadius: 12
            }

            Rectangle {
                id: iStudioModalBox
                width: Math.min(parent.width, 900)
                height: Math.min(parent.height, 640)
                anchors.centerIn: parent
                radius: 12
                border.width: 1
                border.color: "#292438"
                color: "#ED0D0B12"
                opacity: 1
                scale: 1
                NumberAnimation on opacity { from: 0.0; to: 1.0; duration: 140; easing.type: Easing.OutCubic }
                NumberAnimation on scale { from: 0.98; to: 1.0; duration: 140; easing.type: Easing.OutCubic }

                Item {
                    id: iSettingsStudioHeader
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    height: 46

                    UiRowLayout {
                        anchors.fill: parent
                        leftPadding: 18
                        rightPadding: 12
                        spacing: 10

                        UiImage {
                            asset: "BlueStacksLogo"
                            pImageWidth: 18
                            pImageHeight: 18
                            Layout.alignment: Qt.AlignVCenter
                        }

                        Text {
                            text: qsTranslate("QObject", "Settings")
                            font: Qt.font({ "family": "Rubik", "pixelSize": 15, "weight": Font.DemiBold })
                            color: UiTheme.colors.primary10
                            Layout.alignment: Qt.AlignVCenter
                        }

                        Item { Layout.fillWidth: true }

                        Rectangle {
                            Layout.alignment: Qt.AlignVCenter
                            width: 28
                            height: 28
                            radius: 6
                            color: iCloseBtnMouse.containsMouse ? "#1E1A2A" : "transparent"
                            UiImageButton {
                                anchors.centerIn: parent
                                asset: "TitlebarClose"
                                pImageWidth: 22
                                pImageHeight: 22
                                onClicked: iSettingsWindow.close()
                            }
                            MouseArea {
                                id: iCloseBtnMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                acceptedButtons: Qt.NoButton
                            }
                        }
                    }
                }

                // Horizontal Top-Tab Navigation Strip
                Rectangle {
                    id: iTopTabStrip
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: iSettingsStudioHeader.bottom
                    anchors.leftMargin: 1
                    anchors.rightMargin: 1
                    height: iTopTabFlow.implicitHeight + 12
                    color: "#0A080E"

                    Flow {
                        id: iTopTabFlow
                        anchors.left: parent.left
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.leftMargin: 16
                        anchors.rightMargin: 16
                        spacing: 4

                        Repeater {
                            model: pSettingsItems.pSettingElements
                            delegate: Component {
                                UiSettingsButton {
                                    id: iSettingBtn
                                    pSettingIdx: model.index
                                    pSettingBtnText: model.modelData.pButtonText
                                    pSettingAsset: iSettingsWindow.fSettingsNavAsset(model.modelData.pQmlSource)
                                    pSelected: model.index === pCurrentTabIndex
                                    pShowRedDot: model.modelData.pShowRedDot
                                    visible: model.modelData.pIsVisible
                                    onSettingClicked: {
                                        fChangeSelectedSetting(model.index)
                                    }
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    id: iStudioHeaderDivider
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: iTopTabStrip.bottom
                    anchors.leftMargin: 1
                    anchors.rightMargin: 1
                    height: 1
                    color: "#221D2E"
                }

                Item {
                    id: iContentLayout
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: iStudioHeaderDivider.bottom
                    anchors.bottom: parent.bottom
                    anchors.margins: 18
                    anchors.topMargin: 14

                    StackLayout {
                        id: iSelectedSettingControl
                        anchors.fill: parent
                        currentIndex: pCurrentTabIndex
                        Repeater {
                            model: pSettingsItems.pSettingElements
                            delegate: Loader {
                                opacity: index === pCurrentTabIndex ? 1.0 : 0.0
                                Behavior on opacity { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }
                                Component.onCompleted: {
                                    if(model.modelData.pComponentArgs !== null)
                                        setSource(model.modelData.pQmlSource, model.modelData.pComponentArgs)
                                    else
                                        setSource(model.modelData.pQmlSource)
                                }
                                onLoaded: {
                                    model.modelData.pComponentObj = item
                                    if(item.fOnQmlLoaded)
                                        item.fOnQmlLoaded()
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    id: iDiscardOverlay
                    z: 99
                    anchors.fill: parent
                    radius: 12
                    color: "#C407050C"
                    visible: opacity > 0.01
                    opacity: pShowDiscardOverlay ? 1.0 : 0.0
                    Behavior on opacity { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {}
                    }

                    UiDropShadowEffect {
                        anchors.fill: iDiscardCard
                        color: "#CC040208"
                        glowRadius: 18
                        spread: 0.14
                        cornerRadius: 14
                    }

                    Rectangle {
                        id: iDiscardCard
                        width: 400
                        height: iDiscardCardCol.implicitHeight + 40
                        anchors.centerIn: parent
                        radius: 14
                        color: "#151121"
                        border.width: 1
                        border.color: "#382E54"
                        scale: pShowDiscardOverlay ? 1.0 : 0.94
                        Behavior on scale { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }

                        UiColumnLayout {
                            id: iDiscardCardCol
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.margins: 20
                            spacing: 14

                            UiRowLayout {
                                Layout.fillWidth: true
                                spacing: 12

                                Rectangle {
                                    Layout.preferredWidth: 36
                                    Layout.preferredHeight: 36
                                    radius: 9
                                    color: "#241939"
                                    border.width: 1
                                    border.color: "#5B3899"
                                    Text {
                                        anchors.centerIn: parent
                                        text: "!"
                                        font: Qt.font({ "family": "Rubik", "pixelSize": 17, "weight": Font.Bold })
                                        color: "#C084FC"
                                    }
                                }

                                UiColumnLayout {
                                    Layout.fillWidth: true
                                    spacing: 2
                                    Text {
                                        text: qsTranslate("QObject", "Unsaved Settings")
                                        font: Qt.font({ "family": "Rubik", "pixelSize": 15, "weight": Font.DemiBold })
                                        color: "#F4F2FA"
                                        Layout.fillWidth: true
                                    }
                                    Text {
                                        text: qsTranslate("QObject", "Pending edits have not been applied")
                                        font: UiTheme.fonts.bodySmall
                                        color: "#9A92B2"
                                        Layout.fillWidth: true
                                    }
                                }
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                Layout.preferredHeight: 1
                                color: "#262038"
                            }

                            Text {
                                Layout.fillWidth: true
                                text: qsTranslate("QObject", "Close Settings and discard all unapplied changes?")
                                font: UiTheme.fonts.bodyMedium
                                color: "#D7D2E8"
                                wrapMode: Text.WordWrap
                            }

                            UiRowLayout {
                                Layout.fillWidth: true
                                Layout.topMargin: 4
                                spacing: 10

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 36
                                    radius: 8
                                    color: iKeepEditMouse.containsMouse ? "#28213B" : "#1D182C"
                                    border.width: 1
                                    border.color: "#3A3154"
                                    Behavior on color { ColorAnimation { duration: 110 } }
                                    Text {
                                        anchors.centerIn: parent
                                        text: qsTranslate("QObject", "Keep Editing")
                                        font: Qt.font({ "family": "Rubik", "pixelSize": 13, "weight": Font.Medium })
                                        color: "#EFEBF9"
                                    }
                                    MouseArea {
                                        id: iKeepEditMouse
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: pShowDiscardOverlay = false
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    Layout.preferredHeight: 36
                                    radius: 8
                                    color: iDiscardCloseMouse.containsMouse ? "#521A32" : "#3A1424"
                                    border.width: 1
                                    border.color: "#E11D48"
                                    Behavior on color { ColorAnimation { duration: 110 } }
                                    Text {
                                        anchors.centerIn: parent
                                        text: qsTranslate("QObject", "Discard & Close")
                                        font: Qt.font({ "family": "Rubik", "pixelSize": 13, "weight": Font.DemiBold })
                                        color: "#FFE4EC"
                                    }
                                    MouseArea {
                                        id: iDiscardCloseMouse
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            uiBackend.confDiscard()
                                            fClearGameSettingsData()
                                            fClearAdvanceSettingData()
                                            pShowDiscardOverlay = false
                                            iSettingsWindow.close()
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
