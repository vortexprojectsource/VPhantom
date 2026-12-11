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
import Qt.labs.platform 1.1
import QtQuick.Shapes 1.12

import RecordModeEnum 1.0

import UiToolTipControl 1.0
import UiShortcutToolTip 1.0
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0
import UiFolderDialog 1.0
import UiQuickWindow 1.0

Rectangle {
    id: iSidebar
    objectName: "sidebar"
    property int pSidebarElementSize: 32
    property int pVisibleSidebarElementsCount: 0

    property KmmEditorWindow pKmmEditorWindow: null
    property bool pGameControlsEnabled: true
    property bool pIsGameControlsOverlayEnabled: true
    property bool pGameControlsSensitivityEnabled: false
    property bool pGameControlsPopupLoaded: false
    property bool pOpeningKmmEditor: false

    property bool pGamepadControlsPresent: false
    property bool pGameControlsGamepadSelected: true

    property bool pIsMacroEnabled: true
    property bool pMouseCursorLocked: false
    property bool pIsEcoModeSoundEnabled: false
    property bool pRunTrimAnimation: false
    property var pMediaPrompt: null
    property UiMessageDialog pRestartGamePrompt

    property string pScreenshotFilename
    property string pScreenShotNoticeText
    property string pGameOrientationText
    property bool pIsSyncEnable: true
    property bool pIsSyncColorAsset: false

    property bool pIsMuted: false
    property int pCurrentVolumeLevel: 7
    property int pMaxVolumeLevel: 15
    property bool pIsAirplaneModeOn: false
    property Timer pVolumePopupTimer: null
    property bool pMediaLoaderRunning: false

    component PlrSidebarElement: QtObject {
        property string pElementId:""
        property string pAsset:""
        property string pTooltipText:""
        property var pConfShortcutProperty: [{}]
        property bool pIsFeatureEnable: true
        property bool pIsEnable: true
        property bool pShowViaRepeaterOnly: true
        property bool pShowOnKebabMenu: true
        property bool pRunImageAnimation: false
        property int pAcceptedMouseButtons: Qt.LeftButton

        property string pLoaderAsset: ""
        property bool pLoaderRunning: false
        property  string pExtn: ".svg"
        signal clicked(var mouseButton, var mouseModifier)
        signal mouseReleased(var mouseButton, var mouseModifier)
        signal positionChanged()
    }

    PlrSidebarProperties{id:iSidebarProperties}

    readonly property string pFullscreen    : "fullscreen"
    readonly property string pVolume        : "volume"
    readonly property string pLockCursor    : "lockCursor"
    readonly property string pGameControl   : "gameControl"
    readonly property string pSync          : "sync"
    readonly property string pMacro         : "macro"
    readonly property string pMemoryTrim    : "memoryTrim"
    readonly property string pInstallApk    : "installApk"
    readonly property string pScreenshot    : "screenShot"
    readonly property string pScreenRecord  : "screenRecord"
    readonly property string pMediaFolder   : "mediaFolder"
    readonly property string pRotate        : "rotate"
    readonly property string pSetLocation   : "setLocation"
    readonly property string pShake         : "shake"
    readonly property string pMim           : "mim"
    readonly property string pEcoMode       : "ecoMode"
    readonly property string pSidePanel     : "sidePanel"
    readonly property string pSettings      : "settings"
    readonly property string pBack          : "back"
    readonly property string pHome          : "home"
    readonly property string pRecent        : "recent"
    readonly property string pAirplaneMode  : "airplaneMode"
    readonly property string pChat          : "chat"
    readonly property string pLiveStream    : "liveStream"

    signal sidebarSettingClicked

    property UiWindowedPopup pKebabMenuWin: null
    property UiWindowedPopup pVolumeWin: null
    property UiWindowedPopup pEcoModeWin: null
    property UiWindowedPopup pGameControlsWin: null
    property UiWindowedPopup pRotateControlsWin: null
    property UiQuickWindow pFullScreenBlurbWin: null
    property UiQuickWindow   pGameControlBlurbWin: null
    property UiWindowedPopup pRecordingSavedWin: null

    property UiWindowedPopup pScreenRecordWin: null
    property UiWindowedPopup pRecordingCompleteWin: null

    property list<QtObject> pAllSidebarItems: [
        PlrSidebarElement {
            pElementId: pFullscreen
            pAsset: "SidebarFullScreen"
            pTooltipText: qsTranslate("QObject", "Fullscreen")
            pConfShortcutProperty: [{ value: "toggle_fullscreen"}]
            pIsFeatureEnable: iSidebarProperties.pIsFullScreenEnabled
            pIsEnable: iAppwin.pIsBootComplete
            onClicked: {
                plrBackend.logUIAction("Sidebar", "ToggleFullscreen")
                plrBackend.checkSplitAdAndSetFullScreen(true)
            }
        },
        PlrSidebarElement {
            pElementId: pVolume
            pAsset: pIsMuted ? "SidebarMute": "SidebarSound"
            pIsFeatureEnable: iSidebarProperties.pIsVolumeEnabled
            pConfShortcutProperty: [
                { text:  qsTranslate("QObject", "Volume up"), value: "increase_volume" },
                { text:  qsTranslate("QObject", "Volume down"), value: "decrease_volume" }
            ]

            pIsEnable: iAppwin.pIsBootComplete || iAppwin.pShowAndroidAd
            onClicked: {
                plrBackend.logUIAction("Sidebar", "Volume")
                fOpenVolumePopup(false)
            }
        },
        PlrSidebarElement {
            pElementId: pGameControl
            pAsset: "SidebarControls"
            pExtn: ".png"
            pIsFeatureEnable: iSidebarProperties.pIsGameControlEnabled
            pTooltipText: qsTranslate("QObject", "Input Overlay")
            pIsEnable: iAppwin.pIsBootComplete
            pAcceptedMouseButtons: Qt.LeftButton | Qt.RightButton
            onMouseReleased: function(mouseButton, mouseModifier) {
                plrBackend.logUIAction("Sidebar", "GameControls")
                if(mouseButton === Qt.LeftButton)
                    fOpenGameControlsPopup()
                else {
                    if (mouseButton === Qt.RightButton) {
                        if((mouseModifier & Qt.ControlModifier) && (mouseModifier & Qt.AltModifier)) {
                            fCheckSplitModeAndOpenEditorWindow(true)
                        }
                        else
                            fCheckSplitModeAndOpenEditorWindow(false)
                    }
                }
            }
        },
        PlrSidebarElement {
            pElementId: pInstallApk
            pAsset: "SidebarInstallApk"
            pTooltipText: qsTranslate("QObject", "Sideload APK")
            pConfShortcutProperty: [{ value: "install_apk"}]
            pIsEnable: iAppwin.pIsBootComplete
            pIsFeatureEnable: iSidebarProperties.pIsInstallApkEnabled
            onClicked: {
                plrBackend.logUIAction("Sidebar", "InstallApk")
                fHandleInstallApkBtnClicked()
            }
        },
        PlrSidebarElement {
            pElementId: pScreenshot
            pAsset: "SidebarScreenshot"
            pTooltipText: qsTranslate("QObject", "Snapshot")
            pConfShortcutProperty: [{ value: "take_screenshot"}]
            pIsEnable: iAppwin.pIsBootComplete
            pIsFeatureEnable: iSidebarProperties.pIsScreenshotEnabled
            onClicked: {
                plrBackend.logUIAction("Sidebar", "TakeScreenshot")
                fHandleScreenshotBtnClicked()
            }
        },
        PlrSidebarElement {
            pElementId: pRotate
            pAsset: "SidebarRotate"
            pTooltipText: qsTranslate("QObject", "Orientation")
            pConfShortcutProperty: [{ value: "rotate"}]
            pIsEnable: iAppwin.pIsBootComplete
            pIsFeatureEnable: iSidebarProperties.pIsRotateEnabled
            onClicked: {
                plrBackend.logUIAction("Sidebar", "Rotate")
                fOpenRotatePopUp()
            }
        },
        PlrSidebarElement {
            pElementId: pSettings
            pAsset: "SidebarSettings"
            pTooltipText: qsTranslate("QObject", "Settings")
            pConfShortcutProperty: [{ value: "open_settings"}]
            pShowViaRepeaterOnly: false
            pShowOnKebabMenu: false
            onClicked: {
                plrBackend.logUIAction("Sidebar", "Settings")
                sidebarSettingClicked()
            }
        },
        PlrSidebarElement {
            pElementId: pBack
            pAsset: "SidebarBack"
            pTooltipText: qsTranslate("QObject", "Back")
            pConfShortcutProperty: [{ value: "go_back"}]
            pIsEnable: iAppwin.pIsBootComplete
            pShowViaRepeaterOnly: false
            pShowOnKebabMenu: !iBackBtn.visible
            onClicked: {
                plrBackend.logUIAction("Sidebar", "Back")
                plrBackend.onBackClicked()
            }
        },
        PlrSidebarElement {
            pElementId: pHome
            pAsset: "SidebarHome"
            pTooltipText: qsTranslate("QObject", "Home")
            pConfShortcutProperty: [{ value: "go_home"}]
            pIsEnable: iAppwin.pIsBootComplete
            pShowViaRepeaterOnly: false
            pShowOnKebabMenu: !iHomeBtn.visible
            onClicked: {
                plrBackend.logUIAction("Sidebar", "Home")
                plrBackend.onHomeClicked()
            }
        },
        PlrSidebarElement {
            pElementId: pRecent
            pAsset: "SidebarRecents"
            pTooltipText: qsTranslate("QObject", "Recent apps")
            pConfShortcutProperty: [{ value: "open_recent_apps"}]
            pIsEnable: iAppwin.pIsBootComplete
            pShowViaRepeaterOnly: false
            pShowOnKebabMenu: !iRecentBtn.visible
            onClicked: {
                plrBackend.logUIAction("Sidebar", "RecentApps")
                plrBackend.onRecentAppsClicked()
            }
        }
    ]

    property list<QtObject> pSidebarItems
    Component.onCompleted: {
        pIsGameControlsOverlayEnabled = uiBackend.confGetBool("bst.key_controls_overlay_enabled")
        pIsAirplaneModeOn = uiBackend.confGetInstanceBool("airplane_mode_active")
        pGameControlsEnabled = uiBackend.confGetInstanceBool("game_controls_enabled")
    }

    onWidthChanged: {
        fResetSidebar()
    }

    function fResetSidebar() {
        var availableWidth = iSidebar.width - 28

        if(availableWidth >= 110) {
            iBackBtn.visible = true
            iHomeBtn.visible = true
            iRecentBtn.visible = true
            iSettingsBtn.visible = false
            availableWidth = availableWidth - 110
        } else {
            iBackBtn.visible = false
            iHomeBtn.visible = false
            iRecentBtn.visible = false
            iSettingsBtn.visible = false
        }

        pSidebarItems = []
        if(availableWidth > 0) {
            var repeaterElements = 0
            for (var i = 0; i < pAllSidebarItems.length; i++)
                if(pAllSidebarItems[i].pShowViaRepeaterOnly && pAllSidebarItems[i].pIsFeatureEnable)
                {
                    pSidebarItems.push(pAllSidebarItems[i]);
                    repeaterElements++
                }
            var slotWidth = pSidebarElementSize + 4
            var count = Math.floor(availableWidth / slotWidth)
            if(count >= repeaterElements)
            {
                iKebabMenuBtn.visible = false
                pVisibleSidebarElementsCount = repeaterElements

            } else {
                iKebabMenuBtn.visible = true
                pVisibleSidebarElementsCount = Math.max(0, count - 1)
            }
        }
    }

    Component {
        id: iFileDialogComponent
        FileDialog {
            id: iFileDialog
            title: qsTranslate("QObject", "Please choose a file")
            nameFilters: ["Android Files (*.apk *.xapk)"]
            fileMode: FileDialog.OpenFiles
            visible: false
            onAccepted: {
                iFileDialog.close()
                iFileDialog.destroy()
                for (var i = 0; i < iFileDialog.files.length; ++i) {
                    var path = iFileDialog.files[i].toString()
                    path = path.replace(/^(file:\/{3})|(qrc:\/{2})|(http:\/{2})/, "")
                    plrBackend.onInstallApkClicked(path)
                }
            }
        }
    }

    Component {
        id: iSelectMediaFolderDialogComponent
        UiFolderDialog {
            id: iSelectMediaFolderDialog
            visible: false
            folder: StandardPaths.standardLocations(StandardPaths.PicturesLocation)[0]
            onAccepted: {
                iSelectMediaFolderDialog.close()
                iSelectMediaFolderDialog.destroy()
                var currentPath = currentFolder.toString()
                currentPath = currentPath.replace( /^(file:\/{3})|(qrc:\/{2})|(http:\/{2})/, "")
                if (plrBackend.isDirWritable(currentPath) && !plrBackend.isDirInInstallationFolder(currentPath)) {
                    if (pMediaPrompt != null)
                        pMediaPrompt.close()
                    uiBackend.confSetString("bst.media_folder", currentPath)
                    uiBackend.confCommit()
                    plrBackend.takeScreenshot(currentPath)
                } else {
                    pScreenShotNoticeText = qsTranslate("QObject", "Cannot save snapshots to this directory.")
                    if (pMediaPrompt != null)
                        pMediaPrompt.pNotice = pScreenShotNoticeText
                }
            }
        }
    }

    Component {
        id: iSelectMediaPrompt
        Window {
            id: iSnapshotSaveSheet
            title: qsTranslate("QObject", "Screenshot Location")
            property string pFolderPath: pScreenShotNoticeText
            property string pNotice: ""
            width: 424 + 2 * iSnapShadow.shadowThickness
            height: iSnapshotCard.implicitHeight + 2 * iSnapShadow.shadowThickness
            color: "transparent"
            flags: Qt.Dialog | Qt.FramelessWindowHint
            modality: Qt.ApplicationModal
            screen: transientParent ? transientParent.screen : undefined

            Component.onCompleted: {
                if (typeof(uiBackend) !== "undefined")
                    uiBackend.pIsShortcutsEnabled = false
            }
            onClosing: {
                if (typeof(uiBackend) !== "undefined")
                    uiBackend.pIsShortcutsEnabled = true
                if (pMediaPrompt === iSnapshotSaveSheet)
                    pMediaPrompt = null
                iSnapshotSaveSheet.destroy()
            }
            onVisibleChanged: {
                if (visible && transientParent != null) {
                    x = transientParent.x + (transientParent.width - width) / 2
                    y = transientParent.y + (transientParent.height - height) / 2
                    iSnapshotCard.forceActiveFocus()
                }
            }

            UiShadowContainer {
                id: iSnapShadow
                cornerRadius: 10
                UiColumnLayout {
                    id: iSnapshotCard
                    anchors.left: parent.left
                    anchors.right: parent.right
                    radius: 10
                    color: "#0E0B16"
                    border.width: 1
                    border.color: "#241E35"
                    leftPadding: 22
                    rightPadding: 22
                    topPadding: 18
                    bottomPadding: 20
                    spacing: 12
                    focus: true

                    Keys.onEscapePressed: iSnapshotSaveSheet.close()
                    Keys.onReturnPressed: {
                        plrBackend.takeScreenshot("")
                        iSnapshotSaveSheet.close()
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        color: "transparent"
                        UiImage {
                            asset: "BlueStacksLogo"
                            pImageWidth: 16
                            pImageHeight: 16
                            Layout.alignment: Qt.AlignVCenter
                        }
                        Text {
                            text: qsTranslate("QObject", "Screenshot Location")
                            font: UiTheme.fonts.titleMedium
                            color: "#F4F2FA"
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                        }
                        UiImageButton {
                            asset: "TitlebarClose"
                            pImageWidth: 16
                            pImageHeight: 16
                            Layout.alignment: Qt.AlignVCenter
                            onClicked: iSnapshotSaveSheet.close()
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: qsTranslate("QObject", "Choose where desktop screenshots are saved.")
                        font: UiTheme.fonts.bodyLarge
                        color: "#ACA4BE"
                        wrapMode: Text.Wrap
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 38
                        radius: 8
                        color: "#151120"
                        border.width: 1
                        border.color: "#27203B"

                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            anchors.rightMargin: 6
                            spacing: 8

                            Text {
                                Layout.fillWidth: true
                                text: iSnapshotSaveSheet.pFolderPath
                                font: UiTheme.fonts.bodyMedium
                                color: "#EAE5F8"
                                elide: Text.ElideMiddle
                            }

                            Rectangle {
                                Layout.preferredWidth: iChangeTxt.implicitWidth + 18
                                Layout.preferredHeight: 26
                                radius: 6
                                color: iSnapPickMouse.containsMouse ? "#2B2340" : "#211B31"
                                border.width: 1
                                border.color: "#332A4B"
                                Text {
                                    id: iChangeTxt
                                    anchors.centerIn: parent
                                    text: qsTranslate("QObject", "Change")
                                    font: UiTheme.fonts.bodySmall
                                    color: "#E4DFF4"
                                }
                                MouseArea {
                                    id: iSnapPickMouse
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: iSelectMediaFolderDialogComponent.createObject().open()
                                }
                            }
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        visible: text !== ""
                        text: iSnapshotSaveSheet.pNotice
                        font: UiTheme.fonts.bodySmall
                        color: "#F87171"
                        wrapMode: Text.Wrap
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        Layout.topMargin: 4
                        spacing: 10
                        color: "transparent"
                        Item { Layout.fillWidth: true }

                        UiButton {
                            pSize: UiTheme.buttons.sizes.medium
                            pColor: UiTheme.buttons.colors.secondary
                            text: qsTranslate("QObject", "Cancel")
                            onClicked: iSnapshotSaveSheet.close()
                        }

                        UiButton {
                            pSize: UiTheme.buttons.sizes.medium
                            pColor: UiTheme.buttons.colors.accent
                            text: qsTranslate("QObject", "Save Screenshot")
                            onClicked: {
                                plrBackend.takeScreenshot("")
                                iSnapshotSaveSheet.close()
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: iRestartGamePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Restart App")
            pDescription: qsTranslate("QObject", "In order to apply and save this change, app restart is required.")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Save and Restart")
                        onClicked: {
                            plrBackend.setGameOrientation(pGameOrientationText)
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
        id: iVolumePopupTimerComponent
        Timer {
            repeat: false
            interval: 2000
            running: false
            onTriggered: {
                fCloseVolumePopup()
            }
        }
    }

    function fStartVolumePopupTimer() {
        if (pVolumePopupTimer == null)
            pVolumePopupTimer = iVolumePopupTimerComponent.createObject()

        pVolumePopupTimer.restart()
    }

    function fCloseVolumePopup() {
        if (pVolumeWin != null && pVolumeWin.visible)
            pVolumeWin.close()

        if (pVolumePopupTimer != null)
            pVolumePopupTimer.destroy()
    }

    Component {
        id: iVolumePopupComponent
        UiWindowedPopup {
            onHeightChanged: {
                y = fGetPopupAboveDockY(height, shadowThickness)
            }
            contentWidth: 180
            contentHeight: iVolumePopupLayout.implicitHeight
            visible: false

            UiColumnLayout {
                id: iVolumePopupLayout
                spacing: 8
                radius: 6
                color: "#15121D"
                padding: 10
                border.width: 1
                border.color: "#292338"
                anchors.fill: parent
                Layout.margins: 8

                MouseArea {
                    Layout.preferredHeight: iVolumeSliderLayout.implicitHeight
                    hoverEnabled: true
                    onEntered: {
                        if (pVolumePopupTimer != null)
                            pVolumePopupTimer.stop()
                    }
                    onExited: {
                        fStartVolumePopupTimer()
                    }
                    UiRowLayout {
                        id: iVolumeSliderLayout
                        spacing: 6
                        color: "transparent"

                        UiImageButton {
                            asset: pIsMuted ? "VolumeMute" : "Volume"
                            pImageHeight: 16
                            pImageWidth: 16
                            pUseShortcutTooltip: true
                            UiShortcutToolTip.text: qsTranslate("QObject", "Mute/Unmute")
                            UiShortcutToolTip.shortcutMap: [{ value: "mute_unmute" }]
                            onClicked: {
                                fRequestMuteUnmute()
                            }
                        }

                        UiSlider {
                            pSize: UiTheme.sliders.sizes.small
                            from: 0
                            to: pMaxVolumeLevel
                            stepSize: 1
                            live: false
                            value: pCurrentVolumeLevel
                            Layout.preferredWidth: 144
                            onValueChanged: {
                                if (pCurrentVolumeLevel !== parseInt(value))
                                    fVolumeSliderChanged(parseInt(value))
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: iGameControlsPopupComponent
        UiWindowedPopup {
            id: iGameControlsPopup
            contentWidth: iContentRect.width
            contentHeight: iContentRect.height
            visible: false
            property alias schemeModel: iSchemeCombobox.model
            property alias schemeIdx: iSchemeCombobox.currentIndex

            onSchemeModelChanged: {
                if (schemeModel.length < 1)
                    iSchemeColumn.visible = false

                if(schemeModel.length > 1)
                    iSchemeShortcutText.visible = true
                else
                    iSchemeShortcutText.visible = false
            }
            onWidthChanged: {
                iGameControlsPopup.x = fGetPopupLeftPoint(pGameControl, width)
            }
            onHeightChanged: {
                iGameControlsPopup.y = fGetPopupAboveDockY(height, shadowThickness)
            }
            function updateSenstivity() {
                iMouseSensitivityXSpinBox.realValue =  kmmBackend.mouseSensitivityX
                iMouseSensitivityYSpinBox.realValue =  kmmBackend.mouseSensitivityY
            }

            Rectangle {
                id: iContentRect
                width: iContentLayout.width + iContentLayout.anchors.leftMargin + iContentLayout.anchors.rightMargin
                height: iContentLayout.height + iContentLayout.anchors.topMargin + iContentLayout.anchors.bottomMargin
                radius: 10
                color: "#110D1B"
                border.width: 1
                border.color: "#2B2244"

                Connections {
                    target: iSidebar
                    function onPGameControlsEnabledChanged() {
                        if (iGameControlsToggleBtn.checked !== pGameControlsEnabled)
                            iGameControlsToggleBtn.checked = pGameControlsEnabled
                    }
                    function onPIsGameControlsOverlayEnabledChanged() {
                        if (iOverlayToggleBtn.checked !== pIsGameControlsOverlayEnabled)
                            iOverlayToggleBtn.checked = pIsGameControlsOverlayEnabled
                    }
                }

                ColumnLayout {
                    id: iContentLayout
                    width: Math.max(236, childrenRect.width)
                    anchors.centerIn: parent
                    anchors.margins: 12
                    spacing: 10

                    RowLayout {
                        spacing: 8
                        Layout.fillWidth: true
                        Layout.preferredHeight: childrenRect.height

                        Rectangle {
                            width: 7
                            height: 7
                            radius: 3.5
                            color: iGameControlsToggleBtn.checked ? "#8B5CF6" : "#4A4163"
                            Layout.alignment: Qt.AlignVCenter
                        }
                        Text {
                            text: qsTranslate("QObject", "HUD & Keymap")
                            font.family: UiTheme.fonts.titleExtraSmall.family
                            font.pixelSize: 13
                            font.weight: Font.DemiBold
                            color: "#F4F2FA"
                            horizontalAlignment: Text.AlignLeft
                        }
                        Item { Layout.fillWidth: true }
                        Rectangle {
                            Layout.preferredWidth: iMasterStateLbl.implicitWidth + 10
                            Layout.preferredHeight: 16
                            radius: 4
                            color: iGameControlsToggleBtn.checked ? "#2A1B52" : "#1B1628"
                            border.width: 1
                            border.color: iGameControlsToggleBtn.checked ? "#6D28D9" : "#2D2542"
                            Text {
                                id: iMasterStateLbl
                                anchors.centerIn: parent
                                text: iGameControlsToggleBtn.checked ? qsTranslate("QObject", "ON") : qsTranslate("QObject", "OFF")
                                font.family: UiTheme.fonts.overlineSmall.family
                                font.pixelSize: 9
                                font.weight: Font.Bold
                                color: iGameControlsToggleBtn.checked ? "#C4B5FD" : "#7D7496"
                            }
                        }
                        UiToggleButton {
                            id: iGameControlsToggleBtn
                            checked: pGameControlsEnabled
                            pSize: UiTheme.toggleButtons.sizes.small
                            pUseShortcutTooltip: true
                            UiShortcutToolTip.text: qsTranslate("QObject", "Toggle input overlay")
                            UiShortcutToolTip.shortcutMap: [{ value: "enable_disable_game_controls" }]
                            onToggled: {
                                if (pGameControlsPopupLoaded) {
                                    pGameControlsEnabled = checked
                                    kmmBackend.setKeyMappingState(checked)
                                    kmmBackend.toggleOverlayVisibility(checked ? iOverlayToggleBtn.checked : false, false)
                                }
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: iHudInnerCol.implicitHeight + 16
                        radius: 8
                        color: "#171224"
                        border.width: 1
                        border.color: "#27203B"

                        ColumnLayout {
                            id: iHudInnerCol
                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.top: parent.top
                            anchors.margins: 8
                            spacing: 8

                            RowLayout {
                                id: iOverlayRow
                                Layout.fillWidth: true
                                Layout.preferredHeight: childrenRect.height
                                spacing: 6
                                enabled: iGameControlsToggleBtn.checked
                                opacity: enabled ? 1 : 0.45

                                Text {
                                    text: qsTranslate("QObject", "Key hints")
                                    font.family: UiTheme.fonts.bodySmall.family
                                    font.pixelSize: 12
                                    font.weight: Font.Medium
                                    color: "#ECE8F8"
                                }
                                Rectangle {
                                    Layout.preferredWidth: iHintShortcutLbl.implicitWidth + 10
                                    Layout.preferredHeight: 16
                                    radius: 4
                                    color: "#201933"
                                    border.width: 1
                                    border.color: "#382C59"
                                    visible: iHintShortcutLbl.text !== ""
                                    Text {
                                        id: iHintShortcutLbl
                                        anchors.centerIn: parent
                                        text: plrBackend.getDisplayComboFromNameCombo(uiBackend.confGetString("bst.shortcut.show_hide_on_screen_controls"))
                                        font.family: UiTheme.fonts.overlineSmall.family
                                        font.pixelSize: 9
                                        color: "#A78BFA"
                                    }
                                }
                                Item { Layout.fillWidth: true }
                                UiToggleButton {
                                    id: iOverlayToggleBtn
                                    pSize: UiTheme.toggleButtons.sizes.small
                                    checked: pIsGameControlsOverlayEnabled
                                    pUseShortcutTooltip: true
                                    UiShortcutToolTip.text: qsTranslate("QObject", "Show/Hide key hints")
                                    UiShortcutToolTip.shortcutMap: [{ value: "show_hide_on_screen_controls" }]
                                    onToggled: {
                                        pIsGameControlsOverlayEnabled = checked
                                        kmmBackend.toggleOverlayVisibility(iGameControlsToggleBtn.checked && checked, true)
                                    }
                                }
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                Layout.preferredHeight: childrenRect.height
                                spacing: 6
                                enabled: iOverlayRow.enabled && iOverlayToggleBtn.checked
                                opacity: enabled ? 1 : 0.45

                                Text {
                                    text: qsTranslate("QObject", "Opacity")
                                    font: UiTheme.fonts.bodySmall
                                    color: "#B4ACC9"
                                    horizontalAlignment: Text.AlignLeft
                                }
                                Item { Layout.fillWidth: true }
                                Text {
                                    text: Math.round(iOpacitySlider.value) + "%"
                                    font.family: UiTheme.fonts.overlineSmall.family
                                    font.pixelSize: 10
                                    font.weight: Font.Medium
                                    color: "#C4B5FD"
                                    Layout.preferredWidth: 32
                                    horizontalAlignment: Text.AlignRight
                                }
                                UiSlider {
                                    id: iOpacitySlider
                                    pSize: UiTheme.sliders.sizes.small
                                    from: 0
                                    to: 100
                                    stepSize: 1
                                    value: uiBackend.confGetI32("bst.key_controls_overlay_opacity")
                                    Layout.preferredWidth: 94
                                    onValueChanged: kmmBackend.setOverlayTransparency(parseInt(value))
                                    onPressedChanged: if (!pressed) kmmBackend.saveOverlayOpacityInConf(parseInt(value))
                                }
                            }
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        Layout.preferredHeight: childrenRect.height
                        spacing: 8
                        visible: false
                        enabled: false
                        UiImageButton {
                            asset: "Keyboard_click"
                            pImageHeight: 16
                            pImageWidth: 16
                            onClicked: {
                                pGameControlsGamepadSelected = false
                                kmmBackend.gamepadControlsSelected = false
                            }
                        }
                    }

                    ColumnLayout {
                        id: iSchemeColumn
                        Layout.fillWidth: true
                        Layout.preferredHeight: childrenRect.height
                        spacing: 4
                        enabled: iOverlayRow.enabled
                        opacity: enabled ? 1 : 0.45
                        Text {
                            text: qsTranslate("QObject", "Keymap Profile")
                            font: UiTheme.fonts.bodySmall
                            color: "#C4BBD9"
                        }
                        UiComboBox {
                            id: iSchemeCombobox
                            pSize: UiTheme.comboBoxes.sizes.small
                            Layout.preferredHeight: 26
                            Layout.fillWidth: true
                            onActivated: {
                                if (pGameControlsPopupLoaded) {
                                    kmmBackend.setActiveScheme(model[currentIndex])
                                    pGameControlsSensitivityEnabled = kmmBackend.hasPanControl()
                                    pGamepadControlsPresent = false
                                    if(pGameControlsSensitivityEnabled)
                                        updateSenstivity()
                                }
                            }
                        }
                    }

                    Rectangle {
                        id: iSchemeShortcutText
                        visible: false
                        Layout.fillWidth: true
                        implicitHeight: 0
                        UiRowLayout { id: contentLayout }
                    }

                    ColumnLayout {
                        Layout.fillWidth: true
                        Layout.preferredHeight: childrenRect.height
                        spacing: 4
                        enabled: iOverlayRow.enabled
                        visible: pGameControlsSensitivityEnabled
                        opacity: enabled ? 1 : 0.45
                        Text {
                            text: qsTranslate("QObject", "Aim sensitivity")
                            font: UiTheme.fonts.bodySmall
                            color: "#C4BBD9"
                        }
                        RowLayout {
                            spacing: 16
                            Layout.preferredWidth: childrenRect.width
                            Layout.preferredHeight: childrenRect.height
                            RowLayout {
                                Layout.preferredWidth: childrenRect.width
                                Layout.preferredHeight: childrenRect.height
                                spacing: 8
                                Text {
                                    text: "X"
                                    font: UiTheme.fonts.bodySmall
                                    color: UiTheme.colors.primary20
                                    horizontalAlignment: Text.AlignLeft
                                }
                                UiSpinBox {
                                    id: iMouseSensitivityXSpinBox
                                    Layout.preferredWidth: 58
                                    Layout.preferredHeight: 24
                                    realFrom: 0.01
                                    realTo: 10
                                    realStepSize: 0.01
                                    decimalPlaces: 2
                                    inputMethodHints: Qt.ImhFormattedNumbersOnly
                                    validator: RegularExpressionValidator { regularExpression: /^(?=.*[0-9])\d{1}(?:\.\d{0,2})?$|^10$/}
                                    onValueChanged: sensitivityChanged()
                                }
                            }
                            RowLayout {
                                Layout.preferredWidth: childrenRect.width
                                Layout.preferredHeight: childrenRect.height
                                spacing: 8
                                Text {
                                    text: "Y"
                                    font: UiTheme.fonts.bodySmall
                                    color: UiTheme.colors.primary20
                                    horizontalAlignment: Text.AlignLeft
                                }
                                UiSpinBox {
                                    id: iMouseSensitivityYSpinBox
                                    Layout.preferredWidth: 58
                                    Layout.preferredHeight: 24
                                    realFrom: 0.01
                                    realTo: 10
                                    realStepSize: 0.01
                                    decimalPlaces: 2
                                    inputMethodHints: Qt.ImhFormattedNumbersOnly
                                    validator: RegularExpressionValidator { regularExpression: /^(?=.*[0-9])\d{1}(?:\.\d{0,2})?$|^10$/}
                                    onValueChanged: sensitivityChanged()
                                }
                            }
                        }
                    }

                    Rectangle {
                        id: iOpenEditorCta
                        Layout.fillWidth: true
                        Layout.preferredHeight: 34
                        radius: 8
                        enabled: iGameControlsToggleBtn.checked
                        opacity: enabled ? 1 : 0.45
                        color: iOpenEditorMouse.containsMouse ? "#8B5CF6" : "#6D28D9"
                        border.width: 1
                        border.color: iOpenEditorMouse.containsMouse ? "#A78BFA" : "#7C3AED"
                        Behavior on color { ColorAnimation { duration: 120; easing.type: Easing.OutCubic } }
                        RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 10
                            anchors.rightMargin: 10
                            spacing: 6
                            Text {
                                id: iOpenEditorTxt
                                Layout.fillWidth: true
                                text: qsTranslate("QObject", "Keymap Studio")
                                font.family: UiTheme.fonts.bodySmall.family
                                font.pixelSize: 12
                                font.weight: Font.DemiBold
                                color: "#FFFFFF"
                                horizontalAlignment: Text.AlignLeft
                            }
                            Text {
                                text: plrBackend.getDisplayComboFromNameCombo(uiBackend.confGetString("bst.shortcut.open_controls_editor"))
                                font.family: UiTheme.fonts.overlineSmall.family
                                font.pixelSize: 9
                                color: "#DDD6FE"
                            }
                            UiImage {
                                asset: "RightArrow"
                                pImageWidth: 10
                                pImageHeight: 10
                            }
                        }
                        MouseArea {
                            id: iOpenEditorMouse
                            anchors.fill: parent
                            hoverEnabled: true
                            cursorShape: containsMouse ? Qt.PointingHandCursor : Qt.ArrowCursor
                            onClicked: {
                                pOpeningKmmEditor = true
                                iGameControlsPopup.destroy()
                                fCheckSplitModeAndOpenEditorWindow(false)
                            }
                        }
                    }
                }
            }

            onClosePopup: {
                sensitivityChanged();

                if (pGameControlsPopupLoaded)
                    kmmBackend.kmmPopupCommit()

                pGameControlsPopupLoaded = false
                pGameControlsEnabled = iGameControlsToggleBtn.checked
                uiBackend.confSetInstanceBool("game_controls_enabled", pGameControlsEnabled)
                uiBackend.confCommit()
                kmmBackend.setKeyMappingState(pGameControlsEnabled)
                if (!pOpeningKmmEditor) {
                    kmmBackend.toggleOverlayVisibility(pGameControlsEnabled && pIsGameControlsOverlayEnabled, false)
                }
                pOpeningKmmEditor = false
            }

            function sensitivityChanged() {
                if (pGameControlsPopupLoaded && pGameControlsSensitivityEnabled) {
                    kmmBackend.setMouseSensitivity(
                                iMouseSensitivityXSpinBox.value / iMouseSensitivityXSpinBox.factor,
                                iMouseSensitivityYSpinBox.value / iMouseSensitivityYSpinBox.factor)
                }
            }
        }
    }

    Component {
        id: iKebabMenuPopupComponent
        UiWindowedPopup {
            id: iKebabMenuPopup
            property int pKebabMenuElementsCount: 0
            contentWidth: pSidebarElementSize * Math.ceil(pKebabMenuElementsCount / 4)
            contentHeight: Math.min(pSidebarElementSize * 4, pSidebarElementSize * pKebabMenuElementsCount)
            Rectangle {
                anchors.fill: parent
                radius: 8
                color: "#120F1B"
                border.width: 1
                border.color: "#282238"
                Flow {
                    spacing: 0
                    anchors.fill: parent
                    flow: Flow.TopToBottom
                    Repeater {
                        model: pSidebarItems
                        delegate: UiImageButton {
                            Component.onCompleted: if(visible) pKebabMenuElementsCount++
                            asset: model.modelData.pAsset
                            extn: model.modelData.pExtn
                            pImageHeight: pSidebarElementSize
                            pImageWidth: pSidebarElementSize
                            enabled: model.modelData.pIsEnable
                            pUseShortcutTooltip: true
                            UiShortcutToolTip.text: model.modelData.pTooltipText
                            UiShortcutToolTip.shortcutMap: modelData.pConfShortcutProperty
                            pImageAnimationRunning: model.modelData.pRunImageAnimation
                            visible: (index > pVisibleSidebarElementsCount-1) && model.modelData.pIsFeatureEnable && model.modelData.pShowOnKebabMenu
                            MouseArea {
                                anchors.fill: parent
                                acceptedButtons: model.modelData.pAcceptedMouseButtons
                                onPressed: function(mouse) {
                                    UiShortcutToolTip.visible = false
                                    model.modelData.clicked(mouse.button, mouse.modifiers)
                                }
                                onReleased: function(mouse) {
                                    if(pKebabMenuWin != null)
                                        pKebabMenuWin.close()
                                    model.modelData.mouseReleased(mouse.button, mouse.modifiers)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: iRotatePopupComponent
        UiWindowedPopup {
            id: iRotatePopup
            contentWidth: iRotatePopupRect.width
            contentHeight: iRotatePopupRect.height
            visible: false
            onWidthChanged: {
                iRotatePopup.x = fGetPopupLeftPoint(pRotate, width)
            }
            onHeightChanged: {
                iRotatePopup.y = fGetPopupAboveDockY(height, shadowThickness)
            }

            Rectangle {
                id: iRotatePopupRect
                width: iRotateContentLayout.width
                height: iRotateContentLayout.height
                radius: 6
                color: "#15121D"
                border.width: 1
                border.color: "#292338"
                ColumnLayout {
                    id: iRotateContentLayout
                    anchors.centerIn: parent
                    anchors.margins: 8
                    spacing: 2

                    UiImageLabel {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 32
                        radius: 7
                        pText: qsTranslate("QObject", "Rotate")
                        pImageAsset: "RotateIcon"
                        leftPadding: 10
                        rightPadding: 10
                        pBackgroundColor: pHovered ? "#281D45" : "transparent"
                        onClicked:{
                            fHandleRotateButtonClicked("")
                        }
                    }
                    UiImageLabel {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 32
                        radius: 7
                        pText: qsTranslate("QObject", "Portrait")
                        pImageAsset: "PortraitIcon"
                        leftPadding: 10
                        rightPadding: 10
                        enabled: plrBackend.isGameOrientationSupported()
                        pBackgroundColor: pHovered ? "#281D45" : "transparent"
                        onClicked:{
                            fHandleRotateButtonClicked("Portrait")
                        }
                    }

                    UiImageLabel {
                        Layout.fillWidth: true
                        Layout.preferredHeight: 32
                        radius: 7
                        pText: qsTranslate("QObject", "Landscape")
                        pImageAsset: "LandscapeIcon"
                        leftPadding: 10
                        rightPadding: 10
                        enabled: plrBackend.isGameOrientationSupported()
                        pBackgroundColor: pHovered ? "#281D45" : "transparent"
                        onClicked:{
                            fHandleRotateButtonClicked("Landscape")
                        }
                    }
                }
            }
        }
    }

    // Top hairline separating Viewport from Bottom Transport Deck
    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 1
        color: "#1E1A2A"
    }

    UiRowLayout {
        anchors.fill: parent
        leftPadding: 10
        rightPadding: 10
        topPadding: 3
        bottomPadding: 3
        spacing: 6

        // Left Android Navigation Transport Controls
        UiRowLayout {
            Layout.alignment: Qt.AlignVCenter
            spacing: 4
            color: "transparent"

            UiImageButton {
                id: iBackBtn
                pImageHeight: 28
                pImageWidth: 28
                Layout.alignment: Qt.AlignVCenter
                enabled: iAppwin.pIsBootComplete || iAppwin.pShowAndroidAd
                asset: "SidebarBack"
                pUseShortcutTooltip: true
                UiShortcutToolTip.text: qsTranslate("QObject", "Back")
                UiShortcutToolTip.shortcutMap: [{ value: "go_back" }]
                onClicked: plrBackend.onBackClicked()
            }
            UiImageButton {
                id: iHomeBtn
                pImageHeight: 28
                pImageWidth: 28
                Layout.alignment: Qt.AlignVCenter
                enabled: iAppwin.pIsBootComplete || iAppwin.pShowAndroidAd
                asset: "SidebarHome"
                pUseShortcutTooltip: true
                UiShortcutToolTip.text: qsTranslate("QObject", "Home")
                UiShortcutToolTip.shortcutMap: [{ value: "go_home" }]
                onClicked: plrBackend.onHomeClicked()
            }
            UiImageButton {
                id: iRecentBtn
                pImageHeight: 28
                pImageWidth: 28
                Layout.alignment: Qt.AlignVCenter
                enabled: iAppwin.pIsBootComplete || iAppwin.pShowAndroidAd
                asset: "SidebarRecents"
                pUseShortcutTooltip: true
                UiShortcutToolTip.text: qsTranslate("QObject", "App Switcher")
                UiShortcutToolTip.shortcutMap: [{ value: "open_recent_apps" }]
                onClicked: plrBackend.onRecentAppsClicked()
            }

            Rectangle {
                visible: false
                Layout.preferredWidth: 1
                Layout.preferredHeight: 16
                Layout.leftMargin: 4
                Layout.rightMargin: 4
                Layout.alignment: Qt.AlignVCenter
                color: "#231E30"
            }

            Item {
                id: iSettingsBtn
                visible: false
                Layout.preferredWidth: 28
                Layout.preferredHeight: 28
                Layout.alignment: Qt.AlignVCenter
                UiImageButton {
                    anchors.fill: parent
                    pImageHeight: 28
                    pImageWidth: 28
                    asset: "SidebarSettings"
                    pUseShortcutTooltip: true
                    UiShortcutToolTip.text: qsTranslate("QObject", "Settings")
                    UiShortcutToolTip.shortcutMap: [{ value: "open_settings" }]
                    onClicked: sidebarSettingClicked()
                }
                Loader {
                    visible: sourceComponent != undefined
                    sourceComponent: plrBackend.pDiskOptimizationOnboarding ? iRedDotComponent : undefined
                    anchors.top: iSettingsBtn.top
                    anchors.right: iSettingsBtn.right
                    anchors.topMargin: 2
                    anchors.rightMargin: 2
                }
            }
        }

        Item {
            id: iFooterSpacer
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row {
                id: iFpsFooterBadge
                property bool pFpsEnabled: false
                property int pLiveFps: 0
                property string pLiveText: pLiveFps > 0 ? pLiveFps.toString() : "--"
                anchors.centerIn: parent
                spacing: 5
                visible: pFpsEnabled && iAppwin.pIsBootComplete && iFooterSpacer.width >= (width + 8)

                Text {
                    text: "FPS:"
                    font.family: "Segoe UI"
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                    color: "#8E88A4"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    text: iFpsFooterBadge.pLiveText
                    font.family: "Consolas"
                    font.pixelSize: 12
                    font.weight: Font.Bold
                    color: "#F4F2FA"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Timer {
                    id: iFpsPollTimer
                    property int pConfigTick: 0
                    interval: iFpsFooterBadge.pFpsEnabled ? 500 : 2000
                    running: iAppwin.visible && iAppwin.pIsBootComplete
                    repeat: true
                    triggeredOnStart: true
                    onTriggered: {
                        pConfigTick = (pConfigTick + 1) & 3
                        if (!iFpsFooterBadge.pFpsEnabled || pConfigTick === 0) {
                            iFpsFooterBadge.pFpsEnabled = uiBackend.confGetInstanceBool("enable_fps_display")
                        }
                        if (iFpsFooterBadge.pFpsEnabled && iAppwin.pIsBootComplete) {
                            var val = plrBackend.getAdsScreenWidth()
                            iFpsFooterBadge.pLiveFps = (val > 0 && val < 9999) ? val : 0
                        } else {
                            iFpsFooterBadge.pLiveFps = 0
                        }
                    }
                }
            }
        }

        // Right Hardware & Capture Tool Deck
        UiRowLayout {
            Layout.alignment: Qt.AlignVCenter
            spacing: 4
            color: "transparent"

            Repeater {
                id: iToolsRepeater
                model: pSidebarItems
                delegate: Component {
                    Rectangle {
                        id: iRootRect
                        height: 28
                        width: 28
                        Layout.alignment: Qt.AlignVCenter
                        color: "transparent"
                        visible: (index <= pVisibleSidebarElementsCount-1) && model.modelData.pIsFeatureEnable && model.modelData.pShowViaRepeaterOnly

                        onXChanged: {
                            model.modelData.positionChanged()
                        }

                        onYChanged: {
                            model.modelData.positionChanged()
                        }

                        Connections {
                            target: iAppwin
                            function onXChanged() {
                                model.modelData.positionChanged()
                            }
                            function onYChanged() {
                                model.modelData.positionChanged()
                            }
                        }

                        UiImageButton {
                            id: iBtn
                            asset: model.modelData.pAsset
                            extn: model.modelData.pExtn
                            pImageHeight: 28
                            pImageWidth: 28
                            enabled: model.modelData.pIsEnable
                            pUseShortcutTooltip: true
                            UiShortcutToolTip.text: model.modelData.pTooltipText
                            UiShortcutToolTip.shortcutMap: modelData.pConfShortcutProperty
                            pImageAnimationRunning: model.modelData.pRunImageAnimation
                            MouseArea {
                                anchors.fill: parent
                                acceptedButtons: model.modelData.pAcceptedMouseButtons
                                onPressed: function(mouse) {
                                    UiShortcutToolTip.visible = false
                                    model.modelData.clicked(mouse.button, mouse.modifiers)
                                }
                                onReleased: function(mouse) {
                                    model.modelData.mouseReleased(mouse.button, mouse.modifiers)
                                }
                            }
                        }

                        UiImage {
                            id: iLoader
                            asset: model.modelData.pLoaderAsset
                            pImageWidth: 8
                            pImageHeight: 8
                            anchors.right: iRootRect.right
                            anchors.bottom: iRootRect.bottom
                            anchors.rightMargin: 6
                            anchors.bottomMargin: 6
                            visible: model.modelData.pLoaderAsset !== "" && model.modelData.pLoaderRunning

                            RotationAnimation on rotation {
                                loops: Animation.Infinite
                                duration: 1000
                                from: 0
                                to: 360
                                direction: RotationAnimation.Clockwise
                                running: model.modelData.pLoaderRunning
                            }
                        }
                    }
                }
            }
            UiImageButton {
                id: iKebabMenuBtn
                Layout.alignment: Qt.AlignVCenter
                pImageHeight: 28
                pImageWidth: 28

                asset: pKebabMenuWin == null? "SidebarKebabClosed" : "SidebarKebabOpen"
                onPressed: {
                    if (pKebabMenuWin != null)
                    {
                        if (pKebabMenuWin.visible)
                            pKebabMenuWin.close()
                        return
                    }
                    pKebabMenuWin = iKebabMenuPopupComponent.createObject(iAppwin)
                    pKebabMenuWin.x = fGetPopupLeftPoint("kebab", pKebabMenuWin.width)
                    pKebabMenuWin.y = fGetPopupAboveDockY(pKebabMenuWin.height, pKebabMenuWin.shadowThickness)
                    pKebabMenuWin.show()
                }
            }
        }
    }

    function fGetFullScreenBtbEnabled() {
        return iSidebarProperties.pIsFullScreenEnabled
    }

    function fGetVolumeBtnEnabled() {
        return iSidebarProperties.pIsVolumeEnabled
    }

    function fGetLockMouseCursorBtnEnabled() {
        return iSidebarProperties.pIsLockMouseCurosrEnabled
    }

    function fGetGameControlBtnEnabled() {
        return iSidebarProperties.pIsGameControlEnabled
    }

    function fGetSyncBtnEnabled() { return false }

    function fGetTrimMemoryBtnEnabled() { return false }

    function fGetInstallApkBtnEnabled() {
        return iSidebarProperties.pIsInstallApkEnabled
    }

    function fGetScreenshotBtnEnabled() {
        return iSidebarProperties.pIsScreenshotEnabled
    }

    function fGetOpenMediaFolderBtnEnabled() { return false }

    function fGetRotateBtnEnabled() {
        return iSidebarProperties.pIsRotateEnabled
    }

    function fGetShakeBtnEnabled() { return false }

    function fGetLocationBtnEnabled() { return false }

    function fGetMimBtnEnabled() { return false }

    function fGetEcoModeBtnEnabled() { return false }

    function fGetMacroBtnEnabled() { return false }

    function fUpdateMouseCursorImage(mouseStateLocked) {
        pMouseCursorLocked = mouseStateLocked
    }

    function fUpdateMacroBtnEnabled(enable) { pIsMacroEnabled = false }

    function fTrimMemoryClick() { return }

    function fHideTrimMemoryLoader() { return }

    function fHandleInstallApkBtnClicked() {
        iFileDialogComponent.createObject().open()
    }

    function fHandleScreenshotBtnClicked() {
        var mediaFolder = uiBackend.confGetString("bst.media_folder")
        if (mediaFolder === "") {
            mediaFolder = plrBackend.getMediaFolder()
            pScreenShotNoticeText = ""
            pMediaPrompt = iSelectMediaPrompt.createObject(iAppwin, { "transientParent": iAppwin, "pFolderPath": mediaFolder })
            pMediaPrompt.show()
        } else { plrBackend.takeScreenshot(mediaFolder) }
    }

    function fOpenVolumePopup(startTimer) {
        if (startTimer)
            fStartVolumePopupTimer()

        if (pVolumeWin != null)
        {
            if (pVolumeWin.visible)
                pVolumeWin.closePopup()
            return
        }
        pVolumeWin = iVolumePopupComponent.createObject(iAppwin)
        pVolumeWin.x = fGetPopupLeftPoint(pVolume, pVolumeWin.width)
        pVolumeWin.y = fGetPopupAboveDockY(pVolumeWin.height, pVolumeWin.shadowThickness)
        pVolumeWin.show()
    }

    function fOpenEcoModePopup() { return }

    function fOpenGameControl(mouse) {
        if(mouse.button === Qt.RightButton)
            fCheckSplitModeAndOpenEditorWindow(false)
        else
            fOpenGameControlsPopup()
    }
    function fOpenGameControlsPopup() {
        if (pGameControlsWin != null)
        {
            if (pGameControlsWin.visible)
                pGameControlsWin.close()
            return
        }
        pGameControlsEnabled = uiBackend.confGetInstanceBool("game_controls_enabled")
        pIsGameControlsOverlayEnabled = uiBackend.confGetBool("bst.key_controls_overlay_enabled")
        pOpeningKmmEditor = false
        kmmBackend.kmmPopupStart()
        pGameControlsWin = iGameControlsPopupComponent.createObject(iAppwin)

        var schemeInfo = kmmBackend.popupSchemes
        pGameControlsWin.schemeModel = schemeInfo[1]
        pGameControlsWin.schemeIdx = schemeInfo[0]
        pGameControlsSensitivityEnabled = kmmBackend.hasPanControl()
        pGamepadControlsPresent = false
        pGameControlsGamepadSelected = false
        kmmBackend.gamepadControlsSelected = false
        if(pGameControlsSensitivityEnabled)
            pGameControlsWin.updateSenstivity()

        pGameControlsWin.x = fGetPopupLeftPoint(pGameControl, pGameControlsWin.width)
        pGameControlsWin.y = fGetPopupAboveDockY(pGameControlsWin.height, pGameControlsWin.shadowThickness)
        pGameControlsPopupLoaded = true
        pGameControlsWin.show()
        kmmBackend.toggleOverlayVisibility(pGameControlsEnabled && pIsGameControlsOverlayEnabled, false)
    }

    function fCheckSplitModeAndOpenEditorWindow(isDevModeEnabled = false) {
        if (pKmmEditorWindow != null) return
        kmmBackend.devModeEnabled = isDevModeEnabled
        if(uiBackend.confGetInstanceBool("split_ad_enabled")) {
            plrBackend.temporarilyToggleSplitAds(false, true)
        }
        else {
            fOpenControlsEditorWindow(isDevModeEnabled)
        }
    }

    function fOpenControlsEditorWindow(isDevModeEnabled = false) {
        if (pKmmEditorWindow != null) return
        kmmBackend.devModeEnabled = isDevModeEnabled

        var component = Qt.createComponent("KmmEditorWindow.qml")
        if (component.status === Component.Ready) {
            pKmmEditorWindow = component.createObject(iAppwin)
            if (pKmmEditorWindow != null) {
                adsBackend.editorWindowVisible = true
                kmmBackend.kmmEditorStart()
                var schemeInfo = kmmBackend.editorSchemes
                pKmmEditorWindow.schemeModel = schemeInfo[1]
                pKmmEditorWindow.schemeIdx = schemeInfo[0]
                pKmmEditorWindow.pBuiltinIndex = schemeInfo[2]
                var availRight = Screen.virtualX + Screen.desktopAvailableWidth
                var availBottom = Screen.virtualY + Screen.desktopAvailableHeight
                pKmmEditorWindow.x = iAppwin.x
                pKmmEditorWindow.y = iAppwin.y
                pKmmEditorWindow.width = Math.max(iAppwin.width, Math.min(iAppwin.x + iAppwin.width + pKmmEditorWindow.pKmmEditorPanelWidth, availRight) - iAppwin.x)
                pKmmEditorWindow.height = Math.min(iAppwin.height, Math.max(300, availBottom - iAppwin.y))
                pKmmEditorWindow.show()
                if(kmmBackend.gamepadTabSelected && !uiBackend.confGetBool("bst.gamepad_editing_onboarding_done", false)) {
                    pKmmEditorWindow.fOpenGamepadInfoPopup()
                    uiBackend.confSetBool("bst.gamepad_editing_onboarding_done", true)
                    uiBackend.confCommit()
                }
            }
        }
    }

    function fResizeControlsEditorWindow() {
        if (pKmmEditorWindow == null) return
        kmmBackend.kmmEditorStartAdjust()
        var availRight = Screen.virtualX + Screen.desktopAvailableWidth
        var availBottom = Screen.virtualY + Screen.desktopAvailableHeight
        pKmmEditorWindow.x = iAppwin.x
        pKmmEditorWindow.y = iAppwin.y
        pKmmEditorWindow.width = Math.max(iAppwin.width, Math.min(iAppwin.x + iAppwin.width + pKmmEditorWindow.pKmmEditorPanelWidth, availRight) - iAppwin.x)
        pKmmEditorWindow.height = Math.min(iAppwin.height, Math.max(300, availBottom - iAppwin.y))
        pKmmEditorWindow.show()
    }

    function fToggleGameControlsState(isEnabled) {
        pGameControlsEnabled = isEnabled
        kmmBackend.toggleOverlayVisibility(isEnabled ? pIsGameControlsOverlayEnabled : isEnabled, false)
        uiBackend.confSetInstanceBool("game_controls_enabled", pGameControlsEnabled)
        uiBackend.confCommit()
    }

    function fToggleGameControlsVisibility(isVisible) {
        pIsGameControlsOverlayEnabled = isVisible
    }

    function fToggleGamepadControlsState(isSelected) {
        pGameControlsGamepadSelected = isSelected
        kmmBackend.gamepadControlsSelected = isSelected
    }

    function fGetPopupLeftPoint(elementId, popupWidth) {
        var rawX = iKebabMenuBtn.mapToGlobal(0, 0).x
        if (typeof(iToolsRepeater) !== "undefined") {
            for (var i = 0; i < pSidebarItems.length && i < iToolsRepeater.count; i++) {
                if (pSidebarItems[i].pElementId === elementId && i <= pVisibleSidebarElementsCount - 1) {
                    var item = iToolsRepeater.itemAt(i)
                    if (item)
                        rawX = item.mapToGlobal(0, 0).x
                    break
                }
            }
        }
        var maxRight = iAppwin.x + iAppwin.width - Math.max(200, popupWidth) - 8
        var minLeft = iAppwin.x + 8
        return Math.max(minLeft, Math.min(maxRight, rawX))
    }

    function fGetPopupAboveDockY(popupHeight, shadowTh) {
        return iSidebar.mapToGlobal(0, 0).y - popupHeight + shadowTh - 4
    }

    function fGetPopupTopPoint(elementId) {
        return iSidebar.mapToGlobal(0, 0).y - 120
    }

    function fVolumeChangedCb(isMute, vol) {
        if (isMute !== pIsMuted)
            pIsMuted = isMute

        if (vol !== pCurrentVolumeLevel)
            pCurrentVolumeLevel = vol

        pIsEcoModeSoundEnabled = pIsEcoModeEnabled ? !isMute : false
    }

    function fInitVolume(isMute, vol, maxVol) {
        pIsMuted = isMute
        pCurrentVolumeLevel = vol
        pMaxVolumeLevel = maxVol
    }

    function fRequestMuteUnmute() {
        pIsMuted = !pIsMuted
        plrBackend.requestSetVolume(pIsMuted, pCurrentVolumeLevel, pMaxVolumeLevel)
    }

    function fVolumeSliderChanged(vol) {
        plrBackend.requestSetVolume(false, vol, pMaxVolumeLevel)
    }

    function fCloseAllPopupsOnOrientationChange() {
        fCloseVolumePopup();
        if (pGameControlsWin != null && pGameControlsWin.visible)
            pGameControlsWin.close()
        if (pEcoModeWin != null && pEcoModeWin.visible)
            pEcoModeWin.close()
        if (pKebabMenuWin != null && pKebabMenuWin.visible)
            pKebabMenuWin.close()
    }

    function fOpenRotatePopUp()
    {
        if (pRotateControlsWin != null)
        {
            if (pRotateControlsWin.visible)
                pRotateControlsWin.close()
            return
        }
        pRotateControlsWin = iRotatePopupComponent.createObject(iAppwin)
        pRotateControlsWin.x = fGetPopupLeftPoint(pRotate, pRotateControlsWin.width)
        pRotateControlsWin.y = fGetPopupAboveDockY(pRotateControlsWin.height, pRotateControlsWin.shadowThickness)
        pRotateControlsWin.show()
    }

    function fHandleRotateButtonClicked(mode) {
        if(pRotateControlsWin != null)
        {
            if (pRotateControlsWin.visible)
                pRotateControlsWin.close()
        }
        pGameOrientationText = mode
        if (mode === "Landscape" || mode === "Portrait" ) {
            pRestartGamePrompt = iRestartGamePrompt.createObject(iAppwin, { "transientParent": iAppwin })
            pRestartGamePrompt.show()
        } else {
            plrBackend.onRotateClicked()
        }
    }

    function fToggleAirplaneModeSetting(enable){
        pIsAirplaneModeOn = enable
    }

    function fShowFullScreenBlurbPrompt() { return }

    function fShowGameControlsBlurbPrompt() { return }

    function fCloseIntroductionBlurbs() { return }

    function fToggleScreenRecordingStatus(started) { return }

    function fShowScreenRecordingToast(screenRecordingStarted) { return }

    function fShowToast(strMsg) {
        var message = qsTranslate("QObject", strMsg)
        var toast = iToastComponent.createObject(iAppwin, { "pToastMessage": message,
                                                     "color": "#120E1C",
                                                     "pBackground.border.color" : "#27203B",
                                                     "pBackground.color" : "#120E1C",
                                                     "pBackground.radius" : 8,
                                                     "pBackground.opacity" : 0.96,
                                                     "pBackground.leftPadding": 20,
                                                     "pBackground.rightPadding": 20,
                                                     "pBackground.topPadding": 10,
                                                     "pBackground.bottomPadding": 10,
                                                     "pToastTimer.interval": 3000})
        toast.fShowMessage()
    }

    function fOpenScreenRecordPopup() { return }

    function fShowMomentRunningToast(msg) { return }

    function fToggleMediaLoaderState(state, popupMsg) { return }

    function fShowMediaSavedPopup(popupMsg) { return }

    function fHandleScreenRecordingShortcut() { return }

    function fCheckIfMomentsNotificationIsVisible() { return false }

    function fHandleScreenStreamingClicked(start, isAlreadyActive) { return }
}
