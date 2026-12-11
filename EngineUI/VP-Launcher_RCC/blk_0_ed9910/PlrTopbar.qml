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
import UiShortcutToolTip 1.0
import QtQuick.Shapes 1.12
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0
import UiQuickWindow 1.0
import UiOverlayControl 1.0

import RecordModeEnum 1.0

import Qt5Compat.GraphicalEffects

Rectangle {
    id: iRoot
    objectName: "topbar"

    signal sidebarBtnClicked()
    signal sidebarHideClicked()
    signal hamburgerSettingClicked()

    property bool pCompLoaded: false
    property int pIconSize: 28
    property bool pCurrentTopmostState: false
    property bool pFixedWindowSizeState: false
    property real pFixedElementsWidth: (24 + iBrandCapsule.width) +
                                       iWindowDockCapsule.width + 28 +
                                       (iSidebarShowBtn.visible ? iSidebarShowBtn.width : 0) +
                                       (iDisablePinToTopBtn.visible ? iDisablePinToTopBtn.width : 0)

    property var pMacroRecordingStartTime: -1
    property var pMacroRecordingPausedTime: -1
    property var pScreenRecordingStartTime: -1
    property bool pEnableTimer: false
    property bool pMacroRecordingInProcess: false
    property bool pMacroTimerRunning: false
    property string pMacroIterationText: ""
    property string pCurrentRunningMacroName: ""
    property string pCurrentRunningDependentMacroName: ""
    property string pScreenRecordingTimerText: ""
    property bool pIsScreenRecording: false

    property bool pSyncControlVisible: false
    property bool pSyncSource: true

    property string pTopActivityAppLabel: ""
    property string pTopActivityAppPackage: ""
    property bool pShowFeedbackPopup: false
    property bool pShowQuestText: true
    property bool pIsQuestEnabled : false
    property bool pIsNowbuxEnabled: false
    property bool pShowNowbuxRewardsRedDot: false
    property bool pShowNowbuxLabel: true
    property string pLiveStreamingUsername: ""

    property UiWindowedPopup hamburgerWin: null
    property UiWindowedPopup helpWin: null
    property UiHelpPopup nowbuxRewardsWin: null
    property UiWindowedPopup nowggAccountSignoutWin: null
    property UiWindowedPopup nowggAccountSigninWin: null

    property UiQuickWindow pNowbuxAddGiftCardWindow: null

    component PlrTopbarElement: QtObject {
        property bool pVisible: true
        property int pWidth: 0

        signal changeVisibility(var visibility)
    }

    property list<QtObject> pNonFixedTopbarDynamicItems

    property list<QtObject> pNonFixedTopbarItems: [
        PlrTopbarElement {
            pVisible: true
            pWidth: (12 + iBstTxt.implicitWidth)
            onChangeVisibility: function(visibility) {
                iVersionImgLayout.visible = false
                if (!visibility) {
                    iBstTxt.visible = false
                    iBstTxt.pPreferredWidth = Math.max(0, iTopbarRow.width - pFixedElementsWidth - iCfgBtn.width)
                } else {
                    iBstTxt.visible = true
                    iBstTxt.pPreferredWidth = iBstTxt.implicitWidth
                }
            }
        },
        PlrTopbarElement {
            pVisible: true
            pWidth: iCfgBtn.width
            onChangeVisibility: function(visibility) {
                iCfgBtn.visible = visibility
            }
        },
        PlrTopbarElement {
            pVisible: iAppwin.pIsRawMode
            pWidth: iRawModeWarningBtn.width
            onChangeVisibility: function(visibility) {
                iRawModeWarningBtn.visible = visibility
            }
        }
    ]

    MouseArea {
        anchors.fill: parent
        property var startingPosition
        property bool isPressed: false

        onPressed: function(mouse) {
            isPressed = true
            startingPosition  = Qt.point(mouse.x, mouse.y)
        }
        onReleased: {
            isPressed = false
            if ( iAppwin.y < Screen.virtualY) {
                iAppwin.y = Screen.virtualY
            }
        }

        onPositionChanged: function(mouse) {
            if (isPressed && iAppwin.visibility !== ApplicationWindow.Maximized) {
                iAppwin.x = mouseProvider.cursorPos().x - startingPosition.x - adsBackend.pExtendedBannerAdWidth
                iAppwin.y = mouseProvider.cursorPos().y - startingPosition.y
            }
        }

        onDoubleClicked: {
            iAppwin.visibility === ApplicationWindow.Windowed ?
                        plrBackend.onMaximizeClicked() :
                        plrBackend.onRestoreClicked()
        }
    }

    Component.onCompleted: {
        if (!pCompLoaded) {
            pCurrentTopmostState = uiBackend.confGetInstanceBool("pin_to_top")
            if (true === pCurrentTopmostState)
                iAppwin.flags = iAppwin.flags | Qt.WindowStaysOnTopHint

            pShowNowbuxRewardsRedDot = uiBackend.confGetInstanceBool("show_nowbux_rewards_red_dot_onboarding")

            pCompLoaded = true
        }
    }

    onWidthChanged: {
        if (pCompLoaded) {
            fReloadTopbarElements()
        }
    }

    // Flush bottom hairline separating top bar from viewport
    Rectangle {
        z: 5
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: "#1E1A2A"
    }

    UiRowLayout {
        id: iTopbarRow
        anchors.fill: parent
        leftPadding: 10 + adsBackend.pSplitBannerAdWidth
        rightPadding: 8
        topPadding: 3
        bottomPadding: 4
        spacing: 8

        // Brand Identity (no bordered capsule)
        UiRowLayout {
            id: iBrandCapsule
            Layout.preferredHeight: 26
            Layout.alignment: Qt.AlignVCenter
            spacing: 7
            color: "transparent"

            UiImage {
                id: iProductLogo
                asset: "BlueStacksLogo"
                Layout.alignment: Qt.AlignVCenter
                pImageWidth: 17
                pImageHeight: 17
            }

            UiColumnLayout {
                id: iTitleLayout
                Layout.alignment: Qt.AlignVCenter
                Text {
                    property int pPreferredWidth: iBstTxt.implicitWidth
                    id: iBstTxt
                    text: plrBackend.title
                    color: "#EAE6F5"
                    font: Qt.font({
                        "family": "Rubik",
                        "pixelSize": 13,
                        "weight": Font.Medium,
                        "letterSpacing": 0.15
                    })
                    fontSizeMode: Text.Fit
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                    Layout.preferredWidth: pPreferredWidth
                }
                UiRowLayout {
                    id: iVersionImgLayout
                    visible: false
                    Text { id: iVersionTxt; text: ""; visible: false }
                    Text { id: iImageTxt; text: ""; visible: false }
                }
            }

            Rectangle {
                visible: false
                width: 0
                height: 0
                Text {
                    id: iBetaTagTxt
                    text: ""
                }
            }
        }

        Rectangle {
            visible: false
            Layout.preferredWidth: 0
            Layout.preferredHeight: 0
            Layout.alignment: Qt.AlignVCenter
            color: "#221E2E"
        }

        // Workstation Quick Command Tabs in Header
        UiRowLayout {
            id: iHeaderWorkstationTabs
            visible: false
            enabled: false
            Layout.preferredWidth: 0
            Layout.preferredHeight: 0
            Layout.alignment: Qt.AlignVCenter
            spacing: 0
            color: "transparent"

            Rectangle {
                Layout.preferredHeight: 24
                Layout.preferredWidth: iTabInputRow.implicitWidth + 16
                radius: 5
                color: iTabInputMouse.containsMouse ? "#1B1726" : "transparent"
                Behavior on color { ColorAnimation { duration: 120 } }
                enabled: iAppwin.pIsBootComplete
                opacity: enabled ? 1.0 : 0.45
                UiRowLayout {
                    id: iTabInputRow
                    anchors.centerIn: parent
                    spacing: 5
                    UiImage { asset: "Tap"; pImageWidth: 13; pImageHeight: 13; Layout.alignment: Qt.AlignVCenter }
                    Text {
                        text: qsTranslate("QObject", "Keymap Studio")
                        font: UiTheme.fonts.bodySmall
                        color: iTabInputMouse.containsMouse ? "#F4F2FA" : "#B5AFC7"
                        Layout.alignment: Qt.AlignVCenter
                    }
                }
                MouseArea {
                    id: iTabInputMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: iSidebar.fCheckSplitModeAndOpenEditorWindow(false)
                }
            }

            Rectangle {
                Layout.preferredHeight: 24
                Layout.preferredWidth: iTabInstRow.implicitWidth + 16
                radius: 5
                color: iTabInstMouse.containsMouse ? "#1B1726" : "transparent"
                Behavior on color { ColorAnimation { duration: 120 } }
                UiRowLayout {
                    id: iTabInstRow
                    anchors.centerIn: parent
                    spacing: 5
                    UiImage { asset: "SidebarInstanceManager"; pImageWidth: 13; pImageHeight: 13; Layout.alignment: Qt.AlignVCenter }
                    Text {
                        text: qsTranslate("QObject", "Instances")
                        font: UiTheme.fonts.bodySmall
                        color: iTabInstMouse.containsMouse ? "#F4F2FA" : "#B5AFC7"
                        Layout.alignment: Qt.AlignVCenter
                    }
                }
                MouseArea {
                    id: iTabInstMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: plrBackend.launchMultiInstanceManager()
                }
            }

            Rectangle {
                Layout.preferredHeight: 24
                Layout.preferredWidth: iTabCfgRow.implicitWidth + 16
                radius: 5
                color: iTabCfgMouse.containsMouse ? "#1B1726" : "transparent"
                Behavior on color { ColorAnimation { duration: 120 } }
                UiRowLayout {
                    id: iTabCfgRow
                    anchors.centerIn: parent
                    spacing: 5
                    UiImage { asset: "MenuSettings"; pImageWidth: 13; pImageHeight: 13; Layout.alignment: Qt.AlignVCenter }
                    Text {
                        text: qsTranslate("QObject", "Preferences")
                        font: UiTheme.fonts.bodySmall
                        color: iTabCfgMouse.containsMouse ? "#F4F2FA" : "#B5AFC7"
                        Layout.alignment: Qt.AlignVCenter
                    }
                }
                MouseArea {
                    id: iTabCfgMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: hamburgerSettingClicked()
                }
            }
        }

        // Bottom dock collapse/expand button
        UiImageButton {
            id: iSidebarShowBtn
            visible: false
            enabled: false
            Layout.preferredWidth: 0
            Layout.preferredHeight: 0
            Layout.alignment: Qt.AlignVCenter
            asset: iSidebar.visible ? "TitlebarCollapse" : "TitlebarExpand"
            pImageHeight: 0
            pImageWidth: 0
            UiToolTip.text: iSidebar.visible ? qsTranslate("QObject", "Hide bottom deck") : qsTranslate("QObject", "Show bottom deck")
            onClicked: {
                if (iSidebar.visible) {
                    plrBackend.logUIAction("Sidebar", "CollapseSidebar")
                    sidebarHideClicked()
                }
                else {
                    plrBackend.logUIAction("Topbar", "ExpandSidebar")
                    sidebarBtnClicked()
                }
            }
        }

        UiRowLayout {
            id: iNavCapsule
            visible: false
            Layout.preferredWidth: 0
            Layout.preferredHeight: 0
            UiImageButton { id: iBackBtn; visible: false; asset: "SidebarBack" }
            UiImageButton { id: iHomeBtn; visible: false; asset: "SidebarHome" }
            UiImageButton { id: iRecentBtn; visible: false; asset: "SidebarRecents" }
        }

        UiText {
            text: "ENGG"
            Layout.leftMargin: 6
            font: UiTheme.fonts.titleMedium
            color: UiTheme.colors.dangerHover
            verticalAlignment: Text.AlignVCenter
            visible: plrBackend.pEnggEnvIndicatorVisible ? true : false
        }

        Item {
            Layout.fillWidth: true
        }

        // Flat utility actions + window controls (no noisy capsules or purple boxes)
        UiRowLayout {
            id: iUtilityCapsule
            Layout.preferredHeight: 28
            Layout.alignment: Qt.AlignVCenter
            spacing: 4
            color: "transparent"

            UiImageButton {
                id: iRawModeWarningBtn
                visible: false
                asset: "TitlebarError"
                pImageWidth: 24
                pImageHeight: 24
                onClicked: {
                    plrBackend.logUIAction("Topbar", "RawModeWarning")
                    iAppwin.fShowRawModeWarning(false)
                }
            }

            UiImageButton {
                id: iDisablePinToTopBtn
                Layout.alignment: Qt.AlignVCenter
                asset: "TitlebarDisablePinTop"
                pImageWidth: 24
                pImageHeight: 24
                visible: pCurrentTopmostState
                UiToolTip.text: qsTranslate("QObject", "Disable Pin to Top")
                onPressed: {
                    plrBackend.logUIAction("Topbar", "DisablePinToTop")
                    iCfgBtn.visible = true
                    pCurrentTopmostState = false
                    fHandlePinToTop()
                    plrBackend.sendMiniModeStats(true)
                }
            }

            UiImageButton {
                id: iHelpBtn
                Layout.preferredWidth: 0
                Layout.preferredHeight: 0
                visible: false
                enabled: false
                asset: "TitlebarHelp"
            }

            Item {
                id: iCfgBtn
                Layout.alignment: Qt.AlignVCenter
                Layout.preferredWidth: 24
                Layout.preferredHeight: 24
                UiImageButton {
                    anchors.centerIn: parent
                    asset: "SidebarSettings"
                    pImageWidth: 17
                    pImageHeight: 17
                    UiToolTip.text: qsTranslate("QObject", "Settings")
                    onClicked: {
                        plrBackend.pSettingWindowInitializing = true
                        plrBackend.logUIAction("Topbar", "HamburgerSettings")
                        hamburgerSettingClicked()
                    }
                }
                Loader {
                    visible: sourceComponent != undefined
                    sourceComponent: plrBackend.pDiskOptimizationOnboarding ? iRedDotComponent : undefined
                    anchors.top: iCfgBtn.top
                    anchors.right: iCfgBtn.right
                    anchors.topMargin: 2
                    anchors.rightMargin: 2
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: 1
            Layout.preferredHeight: 14
            Layout.alignment: Qt.AlignVCenter
            color: "#252033"
        }

        // Clean borderless window controls
        UiRowLayout {
            id: iWindowDockCapsule
            Layout.preferredHeight: 28
            Layout.alignment: Qt.AlignVCenter
            spacing: 2
            color: "transparent"

            UiImageButton {
                id: iMinimizeBtn
                Layout.alignment: Qt.AlignVCenter
                asset: "TitlebarMinimize"
                pImageWidth: 24
                pImageHeight: 24
                UiToolTip.text: qsTranslate("QObject", "Minimize")
                onClicked: {
                    plrBackend.logUIAction("Topbar", "Minimize")
                    iAppwin.showMinimized()
                }
            }

            UiImageButton {
                id: iFixedResizeBtn
                Layout.alignment: Qt.AlignVCenter
                asset: iAppwin.visibility === ApplicationWindow.Windowed ? "TitlebarMaximize" : "TitlebarRestore"
                pImageWidth: 24
                pImageHeight: 24
                UiToolTip.text: iAppwin.visibility === ApplicationWindow.Windowed ? qsTranslate("QObject", "Maximize") : qsTranslate("QObject", "Restore")
                onClicked: {
                    if (iAppwin.visibility === ApplicationWindow.Windowed) {
                        plrBackend.logUIAction("Topbar", "Maximize")
                        plrBackend.onMaximizeClicked()
                    }
                    else {
                        plrBackend.logUIAction("Topbar", "Restore")
                        plrBackend.onRestoreClicked()
                    }
                }
            }

            UiImageButton {
                id: iCloseBtn
                Layout.alignment: Qt.AlignVCenter
                asset: "TitlebarClose"
                pImageWidth: 24
                pImageHeight: 24
                UiToolTip.text: qsTranslate("QObject", "Close")
                onClicked: {
                    plrBackend.logUIAction("Topbar", "Close")
                    fShowClosePlrMsg()
                }
            }
        }
    }

    Component {
        id: iClosePlrPrompt
        Window {
            id: iExitConfirmWin
            width: 368 + 2 * iExitShadow.shadowThickness
            height: iExitCard.implicitHeight + 2 * iExitShadow.shadowThickness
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
                iExitConfirmWin.destroy()
            }
            onVisibleChanged: {
                if (visible && transientParent != null) {
                    x = transientParent.x + (transientParent.width - width) / 2
                    y = transientParent.y + (transientParent.height - height) / 2
                    iExitCard.forceActiveFocus()
                }
            }

            UiShadowContainer {
                id: iExitShadow
                cornerRadius: 10
                UiColumnLayout {
                    id: iExitCard
                    anchors.left: parent.left
                    anchors.right: parent.right
                    color: "#0E0B16"
                    radius: 10
                    border.width: 1
                    border.color: "#241E35"
                    leftPadding: 22
                    rightPadding: 22
                    topPadding: 18
                    bottomPadding: 20
                    spacing: 14
                    focus: true

                    Keys.onEscapePressed: iExitConfirmWin.close()
                    Keys.onReturnPressed: {
                        iExitConfirmWin.close()
                        plrBackend.onCloseCalled()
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
                            text: qsTranslate("QObject", "Close %1").arg(uiBackend.confGetInstanceString("display_name"))
                            font: UiTheme.fonts.titleMedium
                            color: "#F4F2FA"
                            Layout.fillWidth: true
                            elide: Text.ElideRight
                            Layout.alignment: Qt.AlignVCenter
                        }

                        UiImageButton {
                            Layout.alignment: Qt.AlignVCenter
                            asset: "TitlebarClose"
                            pImageWidth: 16
                            pImageHeight: 16
                            onClicked: iExitConfirmWin.close()
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: qsTranslate("QObject", "Would you like to exit %1?").arg(uiBackend.confGetInstanceString("display_name"))
                        font: UiTheme.fonts.bodyLarge
                        color: "#ACA4BE"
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
                            onClicked: iExitConfirmWin.close()
                        }

                        UiButton {
                            pSize: UiTheme.buttons.sizes.medium
                            pColor: UiTheme.buttons.colors.danger
                            text: qsTranslate("QObject", "Close")
                            onClicked: {
                                iExitConfirmWin.close()
                                plrBackend.onCloseCalled()
                            }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: iFeedbackPopupComponent
        UiMessageDialog {
            property string feedbackAppLabel: ""
            property string feedbackAppPackage: ""
            title: feedbackAppLabel != ""
                   ? qsTranslate("QObject", "Enjoyed playing %1 on %2?").arg(feedbackAppLabel).arg("VPhantom")
                   : qsTranslate("QObject", "Enjoyed playing on %1?").arg("VPhantom")
            pDescription: qsTranslate("QObject", "Tell us about your experience. We're listening!")
            pDialogType: UiDialogWindow.Tall
            pDialogImageSource: "Feedback"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Share feedback")
                        onClicked: {
                            close()
                            plrBackend.openAppSurvey(feedbackAppPackage)
                            plrBackend.onCloseCalled()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Close %1").arg("VPhantom")
                        onClicked: {
                            close()
                            plrBackend.onCloseCalled()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iHelpMenuComponent
        UiWindowedPopup {
            id: iHelpMenu
            contentWidth: iHelpMenuLayout.implicitWidth
            contentHeight: iHelpMenuLayout.implicitHeight
            visible: false

            UiColumnLayout {
                id: iHelpMenuLayout
                anchors.left: parent.left
                anchors.right: parent.right
                topPadding: 6
                bottomPadding: 6
                leftPadding: 6
                rightPadding: 6
                spacing: 2
                radius: 12
                color: "#F2100B1C"
                border.width: 1
                border.color: "#36275E"
                UiImageLabel {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 32
                    pText : qsTranslate("QObject", "Help Center")
                    pImageAsset: "FAQ"
                    leftPadding: 10
                    rightPadding: 10
                    radius: 7
                    pBackgroundColor: pHovered ? "#281D45" : "transparent"
                    onClicked:{
                        plrBackend.logUIAction("Topbar", "SupportFAQs")
                        iHelpMenu.close()
                        uiBackend.openHelpArticle("BS5_help")
                    }
                }
                UiImageLabel {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 32
                    pText : qsTranslate("QObject", "Report a problem")
                    pImageAsset: "Error"
                    leftPadding: 10
                    rightPadding: 10
                    radius: 7
                    pBackgroundColor: pHovered ? "#281D45" : "transparent"
                    onClicked:{
                        plrBackend.logUIAction("Topbar", "ReportAProblem")
                        iHelpMenu.close()
                        uiBackend.runLogCollector("-instance="+plrBackend.getVmName())
                    }
                }
            }
        }
    }

    Component {
        id: iHamburgerMenuComponent
        UiWindowedPopup {
            id: iHamburgerMenu
            contentWidth: iHamburgerMenuLayout.implicitWidth
            contentHeight: iHamburgerMenuLayout.implicitHeight
            visible: false

            UiColumnLayout {
                id: iHamburgerMenuLayout
                anchors.left: parent.left
                anchors.right: parent.right
                topPadding: 6
                bottomPadding: 6
                leftPadding: 6
                rightPadding: 6
                spacing: 2
                radius: 10
                color: "#16131F"
                border.width: 1
                border.color: "#292338"
                UiRowLayout {
                    id: iHamburgerSettingsLayout
                    Layout.fillWidth: true
                    radius: 7
                    color: pMouseArea.containsMouse ? "#281D45" : "transparent"
                    pMouseArea {
                        enabled: true
                        anchors.fill : iHamburgerSettingsLayout
                        hoverEnabled: true
                        onClicked: {
                            plrBackend.pSettingWindowInitializing = true
                            plrBackend.logUIAction("Topbar", "HamburgerSettings")
                            iHamburgerMenu.close()
                            hamburgerSettingClicked()
                        }
                    }
                UiImageLabel {
                    Layout.preferredHeight: 32
                    pText : qsTranslate("QObject", "Settings")
                    pImageAsset: "MenuSettings"
                    leftPadding: 10
                    rightPadding: 10
                    radius: 5
                    pHovered: iHamburgerSettingsLayout.pMouseArea.containsMouse
                    hoverEnabled: false
                    onClicked: {
                        plrBackend.pSettingWindowInitializing = true
                        plrBackend.logUIAction("Topbar", "HamburgerSettings")
                        iHamburgerMenu.close()
                        hamburgerSettingClicked()
                    }
                }
                Rectangle {
                    visible: plrBackend.pDiskOptimizationOnboarding
                    Layout.preferredWidth: 6
                    Layout.preferredHeight: 6
                    radius: 3
                    color: UiTheme.colors.dangerNormal
                    Layout.alignment: Qt.AlignVCenter
                }
                Item {
                    Layout.fillWidth: true
                }
            }
        }
        }
    }

    function fReloadTopbarElements() {
        var availableWidth = iTopbarRow.width - pFixedElementsWidth
        var dynamicItemsAvailableWidth = availableWidth
        var showElements = true

        for(var i = 0; i < pNonFixedTopbarItems.length; i++) {
            if (pNonFixedTopbarItems[i].pVisible)
                dynamicItemsAvailableWidth -= pNonFixedTopbarItems[i].pWidth
        }

        for(var j = 0; j < pNonFixedTopbarDynamicItems.length; j++) {
            if(showElements && pNonFixedTopbarDynamicItems[j].pVisible) {
                if(dynamicItemsAvailableWidth > pNonFixedTopbarDynamicItems[j].pWidth) {
                    pNonFixedTopbarDynamicItems[j].changeVisibility(true)
                    dynamicItemsAvailableWidth = dynamicItemsAvailableWidth - pNonFixedTopbarDynamicItems[j].pWidth
                }
                else {
                    pNonFixedTopbarDynamicItems[j].changeVisibility(false)
                    showElements = false
                }
            } else {
                pNonFixedTopbarDynamicItems[j].changeVisibility(false)
            }
        }

        showElements = true

        for(var i = 0; i < pNonFixedTopbarItems.length; i++) {
            if(showElements && pNonFixedTopbarItems[i].pVisible) {
                if(availableWidth > pNonFixedTopbarItems[i].pWidth) {
                    pNonFixedTopbarItems[i].changeVisibility(true)
                    availableWidth = availableWidth - pNonFixedTopbarItems[i].pWidth
                }
                else {
                    pNonFixedTopbarItems[i].changeVisibility(false)
                    showElements = false
                }
            } else {
                pNonFixedTopbarItems[i].changeVisibility(false)
            }
        }
    }

    function fOpenHelpPopup() {
        if (helpWin != null)
        {
            if (helpWin.visible)
                helpWin.close()
            return
        }

        helpWin = iHelpMenuComponent.createObject(iAppwin)
        var point = iHelpBtn.mapToGlobal(0, 0)
        helpWin.x = point.x - helpWin.width + iHelpBtn.width + helpWin.shadowThickness
        helpWin.y = point.y + iHelpBtn.height - helpWin.shadowThickness
        helpWin.show()
    }

    function fOpenHamburgerPopup() {
        plrBackend.pSettingWindowInitializing = true
        plrBackend.logUIAction("Topbar", "HamburgerSettings")
        hamburgerSettingClicked()
    }

    function fOpenNowggAccountSigninPopup() { return }

    function fOpenNowggAccountSignoutPopup() { return }

    function fOpenNowbuxRewardsPopup(selectedTabName = "balance") { return }

    function fStopMacro() { pIsMacroRunning = false }

    function fToggleMacroPause(isShortcutUsed) { return }

    function fPauseResumeSync() { return }

    function fUpdateSyncState(isSyncing) { pSyncControlVisible = false }

    function fSetImageName(imageName) {
        iVersionImgLayout.visible = false;
        fReloadTopbarElements();
    }

    function fShowClosePlrMsg() {
        iClosePlrPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
    }

    function fShowFeedbackPopup(appPackage, appLabel, showFeedbackPopup) {
        pTopActivityAppPackage = appPackage
        pTopActivityAppLabel = appLabel
        pShowFeedbackPopup = showFeedbackPopup
    }

    function fToggleTopbarIconAfterBoot(isQuestVisible, isNowbuxVisible) { return }

    function fHandleMiniModeClicked() {
        if (iAppwin.visibility === ApplicationWindow.Maximized)
            plrBackend.onRestoreClicked()

        pCurrentTopmostState = true
        fHandlePinToTop()

        plrBackend.resizeToMiniPlayer()

        fReloadTopbarElements()
    }

    function fHandlePinToTop() {
        if (true === pCurrentTopmostState)
            iAppwin.flags = iAppwin.flags | Qt.WindowStaysOnTopHint
        else
            iAppwin.flags = iAppwin.flags & ~Qt.WindowStaysOnTopHint
        plrBackend.setPinToTop(pCurrentTopmostState)

        uiBackend.confSetInstanceBool("pin_to_top", pCurrentTopmostState)
        uiBackend.confCommit()
    }

    function fHandleScreenRecordingStateChanged() { pIsScreenRecording = false }

    function fShowNowbuxIapRewardDialog(data) { return }

    function fShowNowbuxAddGiftCardDialog() { return }

    function fShowNowbuxRedeemGiftCardDialog(success, errorMsg) { return }

    function fClearTopBarIconsList()
    {
        pNonFixedTopbarDynamicItems = []
    }
}
