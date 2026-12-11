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
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0
import SettingElementModel 1.0
import SettingElementModelList 1.0
import UiLaunchAppWindow 1.0
import UiOverlayControl 1.0
import BannerAdUiModel 1.0
import BannerAdUi 1.0
import UiQuickWindow 1.0
import UiToolTipControl 1.0

ApplicationWindow {
    id: iAppwin
    x: 10
    y: 10
    width: 960
    height: 540
    flags: Qt.Window | Qt.FramelessWindowHint
    color: uiBackend.oem === "msi5" ? UiTheme.colors.overLayTint : UiTheme.colors.primary60

    property bool pCompLoaded: false
    property int pBorderWidth: 1
    property int pSidebarWidth: 38
    readonly property int pGlTopOffset: iTopbar.visible ? (iTopbar.height + pBorderWidth) : 0
    readonly property int pGlBottomOffset: iSidebar.visible ? (iSidebar.height + pBorderWidth) : (iTopbar.visible ? pBorderWidth : 0)
    property bool pIsEcoModeEnabled: false
    property bool pSidebarVisibleBeforeFullscreen: true
    property bool pIsMacroRunning: false
    property bool pIsMacroPause: false
    property bool pIsRawMode: false
    property bool pIsBootComplete: false
    property bool pShowAndroidAd: false
    property string pArticleKey: ""
    property bool pIsTroubleSigningInBtnShown: false
    property bool pIsQuestNotificationOpen: false

    property UiSettingsWindow pSettingsWindow: null
    property UiLoadingScreen pLoadingScreenControl: null
    property PlrFullScreenPopup pFullScreenPopupControl: null
    property Window pMacroManagerWindow: null
    property Window pSyncOperationsWindow: null
    property UiLaunchAppWindow pFlePopupWindow: null
    property Window pNotificationBarWindow: null
    property Window pScreenTranslateWindow: null
    property UiQuickWindow pLaunchBsxWindow: null
    property UiQuickWindow pMediaGalleryWindow: null
    property UiMessageDialog pGamepadDetectedDialog: null
    property UiMessageDialog pGameControlsUpdatedDialog: null
    property UiMessageDialog pMultipleCamerasDetectedDialog: null
    property UiMessageDialog pChargerWarningPopupWindow: null
    property UiMessageDialog pSigninSuccessfulPopupWindow: null
    property UiMessageDialog pDisableMomentsPopupWindow: null
    property UiMessageDialog pDisableRecordingPopupWindow: null
    property UiMessageDialog pCheckBrowserPopupWindow: null
    property UiMessageDialog pLowDiskSpacePopupWindow: null
    property UiMessageDialog pSignOutPopupWindow: null
    property UiMessageDialog pSignOutConfirmationPopupWindow: null
    property UiWindowedPopup pTroubleSigningInBtn: null
    property UiWindowedPopup pSignInScrollBtn: null
    property Window pBrowserWindow: null
    property Window pBlueStacksStoreWindow: null
    property PlrExitFullScreenPopup pExitFullScreenControl: null
    property Window pSigninRequiredWindow: null
    property Window pLinkNowggAccountWindow: null
    property Window pInterstitialAdsInfoWindow: null
    property UiQuickWindow pNowbuxSigninSuccessfulPopupWindow: null
    property UiQuickWindow pNowggSigninpopupWindow: null
    property Window pSplitScreenOverlayWindow: null
    property Window pStartLiveStreamingWindow: null
    property Window pGameRoomChatWindow: null
    property Window pBrowserWin: null
    property UiDialogWindow pLiveStreamInfoWindow: null
    property UiDialogWindow pStreamMsgWindow: null
    property UiDialogWindow pLiveStreamOnboardingWindow: null
    property UiDialogWindow pLiveStreamExploreWindow: null

    property real pBootStartTime: new Date().getTime()

    // Enabling pinToTop on maximize breaks the restore functionality
    // Saving app geometry for restoring
    property int pX: 0
    property int pY: 0
    property int pWidth: 0
    property int pHeight: 0

    property bool pIsShowMaximizedCalled: false
    property int pPreviousWindowState: 2
    property int pWindowStateBeforeMinimized: -1

    property int pWindowStateBeforeBrowserPopup: 2

    onVisibilityChanged: function(visibility) {
        if (visibility === ApplicationWindow.Hidden)
            return

        plrBackend.setWindowMinimizedState(visibility === ApplicationWindow.Minimized)

        //setting variables required to set the correct windowState when restored from minimized windowState
        if (visibility === ApplicationWindow.Minimized)
            pWindowStateBeforeMinimized = pPreviousWindowState
        else
            pPreviousWindowState = visibility

        //handling for window automatically going to fullscreen on maximizing when window geometry is equal to screen geometry
        if (visibility === ApplicationWindow.FullScreen && pIsShowMaximizedCalled) {
            iAppwin.visibility = ApplicationWindow.Maximized
            pIsShowMaximizedCalled = false
        }

        //handling to set the correct windowState when restored from minimized state
        if ((pWindowStateBeforeMinimized == ApplicationWindow.Maximized || pWindowStateBeforeMinimized == ApplicationWindow.FullScreen)
                && (visibility === ApplicationWindow.Windowed || visibility === ApplicationWindow.FullScreen)) {
            pWindowStateBeforeMinimized = -1
            pIsShowMaximizedCalled = false
            if (pFullScreenPopupControl != null)
                pFullScreenPopupControl.fClosePopup()
            if (pExitFullScreenControl != null)
                pExitFullScreenControl.fClosePopup()
            iAppwin.showMaximized()
            pIsShowMaximizedCalled = true
        }
    }

    onClosing: function(close) {
        console.info("plr onClosing signal called")
        if(uiBackend.isOsShuttingDown())
        {
            plrBackend.onCloseCalled("OS_shutting_down");
        }
        else
        {
            close.accepted = false
            iTopbar.fShowClosePlrMsg()
        }
    }

    Component.onCompleted: {
        if (!pCompLoaded)
            fSetUiParams(iSidebar.visible)

        pCompLoaded = true
    }

    Connections {
        target: pSettingsWindow

        function onShowRestartLoader() {
            pLoadingScreenControl = iLoadingScreen.createObject(iAppwin)
            pLoadingScreenControl.show()
        }
    }

    Component {
        id: iLoadingScreen
        UiLoadingScreen {
            width: iAppwin.width
            height: iAppwin.height
        }
    }

    Component {
        id: iToastComponent
        UiToastPopup { }
    }

    Component {
        id:iFullScreenPopupControlComponent
        PlrFullScreenPopup { }
    }

    Component {
        id:iExitFullScreenPopupControlComponent
        PlrExitFullScreenPopup { }
    }

    Component {
        id: iBootProgressComponent
        PlrBootProgressBar {}
    }

    Component {
        id: iFeedbackPillComponent

        UiWindowedPopup {
            id: iFeedbackPillWindow
            flags: Qt.Tool | Qt.FramelessWindowHint | Qt.WindowDoesNotAcceptFocus
            x: iAppwin.x + plrBackend.inputWinOffsets[0] + 32
            y: iAppwin.y + plrBackend.inputWinOffsets[1] + plrBackend.inputWinOffsets[3] - contentHeight - 32

            visible: iAppwin.height > 260
            contentWidth: iTroubleSigningInBtn.implicitWidth
            contentHeight: iTroubleSigningInBtn.implicitHeight
            closeOnPressOutside: false
            shadowVisibility: false
            UiRowLayout {
                id: iTroubleSigningInBtn
                spacing: 8
                topPadding: 12
                bottomPadding: 12
                leftPadding: 16
                rightPadding: 16
                radius: 24
                color: pMouseArea.containsMouse ? UiTheme.colors.dangerHover : UiTheme.colors.dangerNormal

                pMouseArea {
                    anchors.fill: iTroubleSigningInBtn
                    enabled: true
                    hoverEnabled: true
                    cursorShape: iTroubleSigningInBtn.pMouseArea.containsMouse ? Qt.PointingHandCursor : Qt.ArrowCursor
                    onClicked:{
                        uiBackend.openHelpArticle("trouble_google_play_sign_in")
                        plrBackend.sendTroubleSigningInBtnStats("trouble_signing_in_clicked")
                    }
                }
                UiImage {
                    asset: "HelpGoogleSignIn"
                    pImageWidth: 24
                    pImageHeight: 24
                }
                Text {
                    text: qsTranslate("QObject", "Trouble signing in?")
                    font: UiTheme.fonts.titleSmall
                    color: UiTheme.colors.primary10
                    visible: iAppwin.width > 360 && iAppwin.height > 360
                }
            }
        }
    }

    Component {
        id: iSignInScrollBtnComponent

        UiWindowedPopup {
            id: iSignInScrollBtnWindow
            flags: Qt.Tool | Qt.FramelessWindowHint | Qt.WindowDoesNotAcceptFocus
            x: iAppwin.x + plrBackend.inputWinOffsets[0] + (7 / 8 * plrBackend.inputWinOffsets[2]) - (contentWidth / 2)
            y: iAppwin.y + plrBackend.inputWinOffsets[1] + plrBackend.inputWinOffsets[3] - contentHeight - 32

            visible: iAppwin.height > 260
            contentWidth: 48
            contentHeight: 48
            closeOnPressOutside: false
            shadowVisibility: false
            UiRowLayout {
                id: iSignInScrollBtn
                anchors.fill: parent
                radius: 32
                color: UiTheme.colors.secondaryHover

                pMouseArea {
                    anchors.fill: iSignInScrollBtn
                    enabled: true
                    hoverEnabled: true
                    cursorShape: iSignInScrollBtn.pMouseArea.containsMouse ? Qt.PointingHandCursor : Qt.ArrowCursor
                    onClicked:{
                        plrBackend.handleMouseScrollOnSignIn()
                    }
                }
                UiImage {
                    Layout.alignment: Qt.AlignCenter
                    asset: "DownPointingArrow"
                    pImageWidth: 24
                    pImageHeight: 24
                }
            }
        }
    }

    Component {
        id: iSplitScreenOverlayComponent
        Window {
            id: iSplitScreenOverlayPopup
            x: iAppwin.x + plrBackend.plrWinOffsets[0]
            y: iAppwin.y + plrBackend.plrWinOffsets[2]
            width: iAppwin.width - plrBackend.plrWinOffsets[0] - plrBackend.plrWinOffsets[1]
            height: iAppwin.height - plrBackend.plrWinOffsets[2] - plrBackend.plrWinOffsets[3]
            color: "#000000"
            flags: Qt.Tool | Qt.FramelessWindowHint | Qt.WindowTransparentForInput
            screen: transientParent.screen
            opacity: 1
            visible: false

            Connections {
                target: plrBackend
                function onPlrWinPinToTopChanged(enabled) {
                    if (enabled)
                        iSplitScreenOverlayPopup.flags = iSplitScreenOverlayPopup.flags | Qt.WindowStaysOnTopHint
                    else
                        iSplitScreenOverlayPopup.flags = iSplitScreenOverlayPopup.flags & ~Qt.WindowStaysOnTopHint
                }
            }

            onVisibleChanged: {
                if(visible)
                    fadeInAnimation.start()
                else
                    fadeInAnimation.stop()
            }

            Component.onCompleted: {
                if(iTopbar.pCurrentTopmostState)
                    iSplitScreenOverlayPopup.flags = iSplitScreenOverlayPopup.flags | Qt.WindowStaysOnTopHint
            }

            onClosing: {
                fadeInAnimation.stop()
                iSplitScreenOverlayPopup.destroy()
            }

            SequentialAnimation {
                id: fadeInAnimation
                PropertyAnimation {
                    target: iSplitScreenOverlayPopup
                    property: "opacity"
                    from: 1
                    to: 0
                    easing.type: Easing.OutCubic
                    duration: 1500
                }
                onFinished: {
                    iSplitScreenOverlayPopup.hide()
                }
            }
        }
    }

    Component {
        id: iGlContainerComponent
        Rectangle {
            color: "#000000"
        }
    }

    Component {
        id: iSettingsItems
        SettingElementModelList {
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "Engine");          pQmlSource: "UiPerformanceSetting.qml"
                pComponentArgs: { "pVmName": plrBackend.getVmName(), "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "Display");         pQmlSource:"UiDisplaySetting.qml"
                pComponentArgs:{ "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "Renderer");        pQmlSource:"UiGraphicsSetting.qml"
                pComponentArgs:{ "pVmName": plrBackend.getVmName(), "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonId: "gameSettings";                             pButtonText: qsTranslate("QObject", "App Rules");
                pQmlSource:"PlrGameSetting.qml";                       pComponentArgs:{ "pParentWindow": "plr"}
                pIsVisible: false
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "Audio");           pQmlSource: "PlrAudioSetting.qml"
                pComponentArgs:{ "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "General");         pQmlSource:"PlrPreferencesSetting.qml"
                pComponentArgs:{ "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "Profile");         pQmlSource: "PlrDeviceSetting.qml"
                pComponentArgs:{ "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonId: "shortcuts";                                 pButtonText: qsTranslate("QObject", "Hotkeys");
                pQmlSource:"PlrShortcutsSetting.qml";                   pComponentArgs:{ "pParentWindow": "plr"}
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "Storage");
                pQmlSource:"PlrUserDataSetting.qml";                    pComponentArgs:{ "pParentWindow": "plr"}
                pShowRedDot: plrBackend.pDiskOptimizationOnboarding
                pIsVisible: false
            }
            SettingElementModel {
                pButtonId: "advanceSettings";
                pButtonText: qsTranslate("QObject", "Advanced");        pQmlSource:"PlrAdvancedSetting.qml"
                pComponentArgs:{ "pParentWindow": "plr"}
                pIsVisible : false
            }
            SettingElementModel {
                pButtonText: qsTranslate("QObject", "About");           pQmlSource:"PlrAboutSetting.qml"
                pComponentArgs:{ "pParentWindow": "plr"}
            }
        }
    }

    Component {
        id: iRedDotComponent
        Rectangle {
            width: 6
            height: 6
            radius: 3
            color: UiTheme.colors.dangerNormal
        }
    }

    Component {
        id: iApkInstallFailurePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Installation error")
            pDescription: qsTranslate(
                              "QObject",
                              "Unfortunately, this app could not be installed. Please verify the installation file before trying again.")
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

    Component {
        id: iGamepadDetectionMessageComponent
        UiMessageDialog {
            id: iGamepadMessage
            pDialogType: UiDialogWindow.Simple
            title: qsTranslate("QObject", "Controller Connected")
            pDescription: qsTranslate("QObject", "External gamepad mapped for %1.").arg("VPhantom")
            pHyperlink: ""
            pDialogImageSource: "GamepadLarge"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            iGamepadMessage.close()
                        }
                    }
                ]
            }
            pCheckBoxText: qsTranslate("QObject", "Do not show again")
            onCheckBoxClicked: {
                uiBackend.confSetBool("bst.show_gamepad_detection_message", !checked)
                uiBackend.confCommit()
            }
        }
    }

    Component {
        id: iGameControlsUpdatedPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Game controls updated")
            pDescription: qsTranslate(
                              "QObject",
                              "The default game controls have been updated. If you have created your own controls, they won't be affected.")
            pDialogType: UiDialogWindow.Descriptive
            pDialogImageSource: "Info"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: pArticleKey === "" ? qsTranslate("QObject", "Okay") : qsTranslate("QObject", "Know more")
                        onClicked: {
                            if(pArticleKey !== "")
                                Qt.openUrlExternally(pArticleKey)
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iMultipleCamerasConnectedPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Multiple cameras detected")
            pDescription: qsTranslate(
                              "QObject",
                              "Select default video input from Settings > Audio")
            pDialogType: UiDialogWindow.Simple
            pCloseBtnVisible: false
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: close()
                    }
                ]
            }
            pCheckBoxText: qsTranslate("QObject", "Do not show this again")
            onCheckBoxClicked: {
                uiBackend.confSetBool("bst.show_camera_detection_message", !checked)
                uiBackend.confCommit()
            }
        }
    }

    Component {
        id: iChargerWarningComponent
        UiMessageDialog {
            id: iChargerWarningPopup
            pDialogType: UiDialogWindow.Graphic
            title: qsTranslate("QObject", "Connect your charger")
            pDescription: qsTranslate("QObject", "If you want to get the most out of your gaming sessions, make sure your laptop is plugged in. You'll have a smoother, more enjoyable experience.")
            pDialogImageSource: "Charger"
            pCloseBtnVisible: false
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay, got it")
                        onClicked: {
                            if (iChargerWarningPopup.pCheckBoxState) {
                                uiBackend.confSetBool("bst.show_charger_warning", false)
                                uiBackend.confCommit()
                            }
                            iChargerWarningPopup.close()
                        }
                    }
                ]
            }
            pCheckBoxText: qsTranslate("QObject", "Do not show this again")
            onClosed: {
                pChargerWarningPopupWindow = null
                plrBackend.releaseDisplayChargerWarningLock()
            }
        }
    }

    Component {
        id: iLowDiskSpacePrompt
        UiMessageDialog {
            id: iRoot
            title: qsTranslate("QObject", "Warning!")
            pDescription: qsTranslate("QObject", "Your system is running low on disk space. Please free up some space to avoid any issues.")
            pDialogType: UiDialogWindow.DescriptiveNarrow
            pDialogImageSource: "WarningLarge"

            property bool isMoment: true

            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            if (iRoot.isMoment)
                                nowggBackend.startMomentMode()
                            else
                                nowggBackend.recordScreen()

                            close()
                        }
                    }
                ]
            }
        }
    }

    Rectangle {
        id: iMainContentLayout
        anchors.fill: parent
        anchors.margins: iAppwin.visibility == ApplicationWindow.FullScreen ? 0 : pBorderWidth
        color: "#000000"

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: iTopbar.bottom
            anchors.bottom: iSidebar.visible ? iSidebar.top : parent.bottom

            Loader {
                id: iBootLoader
                anchors.fill: parent
                sourceComponent: pIsBootComplete || pShowAndroidAd ? iGlContainerComponent : iBootProgressComponent
            }

            UiRowLayout {
                id: iProgressLayout
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                visible: false
                height: 0
                color: "transparent"

                Text {
                    visible: false
                    text: ""
                }
                UiProgressBar {
                    id: iProgressBar
                    visible: false
                    from: 0
                    to: 99
                    value: 1

                    property real lastProgressTime : pBootStartTime

                    Timer {
                        interval: 40
                        repeat: true
                        running: pIsBootComplete ? false : true
                        onTriggered: {
                            iProgressBar.value += 100* (new Date().getTime() - iProgressBar.lastProgressTime)/(plrBackend.getBootDuration() * 1.1)
                            iProgressBar.lastProgressTime = new Date().getTime()

                            if(iProgressBar.value >= 95)
                                iProgressBar.value += 0.025

                            if(iProgressBar.value >= 99)
                                iProgressBar.value = 99
                        }
                    }
                }
                UiButton {
                    id: iBootImageBtn
                    Layout.minimumWidth: 80
                    pSize: UiTheme.buttons.sizes.small
                    pColor: enabled ? UiTheme.buttons.colors.accent : UiTheme.buttons.colors.tertiary
                    enabled: false
                    opacity: enabled ? 1 : 0.6
                    visible: plrBackend.pShowProgrammaticAdsSkipBtn
                    text: qsTranslate("QObject", "Home")
                    asset: "RightHomeIcon"
                    pImageAfterText: true
                    onClicked:  {
                        plrBackend.onHomeClicked()
                    }

                    Timer {
                        interval: plrBackend.pProgrammaticAdsSkipBtnTimerMSecs
                        repeat: false
                        running: pShowAndroidAd
                        onTriggered: {
                            iBootImageBtn.enabled = true
                        }
                    }
                }
            }
        }

        UiRowLayout {
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
        }

        Rectangle {
            color: UiTheme.colors.primary60
            width: adsBackend.pExtendedBannerAdWidth > 0 ? 1 : 0
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.leftMargin: adsBackend.pExtendedBannerAdWidth
        }

        PlrTopbar {
            id: iTopbar
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.leftMargin: adsBackend.pExtendedBannerAdWidth > 0  ? adsBackend.pExtendedBannerAdWidth + pBorderWidth : adsBackend.pExtendedBannerAdWidth
            height: 36
            color: "#0D0B12"
            onSidebarBtnClicked: {
                iSidebar.visible = true
                fSetUiParams(true)
                uiBackend.confSetInstanceBool("show_sidebar", true)
                plrBackend.onSidebarVisibilityChanged()
                iTopbar.fReloadTopbarElements()
            }

            onSidebarHideClicked: {
                // Static bottom deck cannot be hidden
                iSidebar.visible = true
                fSetUiParams(true)
                uiBackend.confSetInstanceBool("show_sidebar", true)
                plrBackend.onSidebarVisibilityChanged()
                iTopbar.fReloadTopbarElements()
            }

            onHamburgerSettingClicked: fOpenSettingsWindow()
        }
        PlrSidebar {
            id: iSidebar
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: adsBackend.pExtendedBannerAdWidth > 0 ? adsBackend.pExtendedBannerAdWidth + pBorderWidth : adsBackend.pExtendedBannerAdWidth
            color: "#0C0A10"
            height: pSidebarWidth
            visible: true
            onVisibleChanged: {
                if (!visible && iAppwin.visibility !== ApplicationWindow.FullScreen)
                    visible = true
            }
            onSidebarSettingClicked: fOpenSettingsWindow()
        }
    }

    function fCloseAllChildWindows() {
        if (pSettingsWindow != null)
            pSettingsWindow.destroy()

        fDestroyMacroManagerWindow()

        fCloseFlePopup()

        if (pSyncOperationsWindow != null)
            pSyncOperationsWindow.destroy()

        if (pScreenTranslateWindow != null)
            pScreenTranslateWindow.destroy()

        if (pLoadingScreenControl != null)
            pLoadingScreenControl.destroy()

        if (pFullScreenPopupControl != null)
            pFullScreenPopupControl.fClosePopup()

        if (pNotificationBarWindow != null)
            pNotificationBarWindow.close()

        if (pChargerWarningPopupWindow != null)
            pChargerWarningPopupWindow.destroy()

        if(pTroubleSigningInBtn != null)
            pTroubleSigningInBtn.destroy()

        if(pSignInScrollBtn != null)
            pSignInScrollBtn.destroy()

        if (pExitFullScreenControl != null)
            pExitFullScreenControl.fClosePopup()

        if(pMediaGalleryWindow != null)
            pMediaGalleryWindow.destroy()

        if (pNowbuxSigninSuccessfulPopupWindow != null)
            pNowbuxSigninSuccessfulPopupWindow.destroy()

        iSidebar.fCloseIntroductionBlurbs()

        if(pNowggSigninpopupWindow != null)
            pNowggSigninpopupWindow.destroy()


        adsBackend.closeBannerAds()

        if (pBrowserWindow != null)
            pBrowserWindow.close()

        if (pInterstitialAdsInfoWindow != null)
            pInterstitialAdsInfoWindow.destroy()

        if (pSplitScreenOverlayWindow != null)
            pSplitScreenOverlayWindow.destroy()

        plrBackend.closeChatWindow()
        plrBackend.closeGamePopupWindow()

        fCloseStreamingPopups()
    }

    function fSetUiParams(sidebarVisible) {
        plrBackend.setBackendUiParams(
                    pBorderWidth + adsBackend.pExtendedBannerAdWidth + (adsBackend.pExtendedBannerAdWidth > 0 ? pBorderWidth : 0),
                    iTopbar.height + pBorderWidth,
                    pBorderWidth,
                    pBorderWidth + (sidebarVisible ? iAppwin.pSidebarWidth : 0),
                    7 * iTopbar.height + 50 + pBorderWidth * 2)
    }

    function fUiShowNormal() {
        pIsShowMaximizedCalled = false
        iTopbar.visible = true
        iSidebar.visible = true
        fSetUiParams(true)
        if (pFullScreenPopupControl != null)
            pFullScreenPopupControl.fClosePopup()

        if (pExitFullScreenControl != null)
            pExitFullScreenControl.fClosePopup()
        iAppwin.showNormal()
        iAppwin.x = pX
        iAppwin.y =pY
        iAppwin.width = pWidth
        iAppwin.height = pHeight

        plrBackend.onRestoreOrientation()
    }

    function fUiShowMaximized() {
        fUISaveSize()
        pIsShowMaximizedCalled = false
        iTopbar.visible = true
        iSidebar.visible = true
        fSetUiParams(true)
        if (pFullScreenPopupControl != null)
            pFullScreenPopupControl.fClosePopup()
        if (pExitFullScreenControl != null)
            pExitFullScreenControl.fClosePopup()
        iAppwin.showMaximized()

        pIsShowMaximizedCalled = true
    }

    function fUISaveSize() {
        if (iAppwin.visibility === ApplicationWindow.Windowed)
        {
            pX = iAppwin.x
            pY = iAppwin.y
            pWidth = iAppwin.width
            pHeight = iAppwin.height
        }
    }

    function fUiShowFullscreen(showPopup) {
        fUISaveSize()
        iTopbar.visible = false
        pIsShowMaximizedCalled = false
        plrBackend.setBackendUiParams(0, 0, 0, 0, 6 * iTopbar.height + pBorderWidth * 2)
        iSidebar.fCloseIntroductionBlurbs()
        pSidebarVisibleBeforeFullscreen = iSidebar.visible
        iSidebar.visible = false
        iAppwin.showFullScreen()
        plrBackend.updatePlrMouseCoordinates()
        if(showPopup)
        {
            if (pFullScreenPopupControl != null) {
                pFullScreenPopupControl.fClosePopup()
            }
            pFullScreenPopupControl = iFullScreenPopupControlComponent.createObject(iAppwin, {"pMessage": qsTranslate("QObject", "Press {%1} to exit fullscreen").arg(
                                                                                                              plrBackend.getDisplayComboFromNameCombo(uiBackend.confGetString("bst.shortcut.toggle_fullscreen")))})
            pFullScreenPopupControl.fShowMessage(true, plrBackend.showFullScreenSetting())
        }
    }

    function fShowAndroidAdInProgressBar() {
        pShowAndroidAd = true
    }

    function fUiHideBootProgressBar(showAdInfoPopup) {
        console.info("fUiHideBootProgressBar called with showAdInfoPopup: " + showAdInfoPopup)
        pIsBootComplete = true
        iSidebar.visible = true
        uiBackend.confSetInstanceBool("show_sidebar", true)
        fSetUiParams(true)
        iSidebar.fResetSidebar()

        uiBackend.confSetInstanceI32("boot_duration",(new Date().getTime() - pBootStartTime))
        uiBackend.confCommit()

        if(showAdInfoPopup)
            fShowAdsInfoPrompt(true)
        fGamepadDetectionMessage()
    }

    function fUpdateForRawMode() {
        pIsRawMode = true;
        iTopbar.fReloadTopbarElements()
    }

    function fChangeBootPromotion(imagePath, buttonText, buttonClickMessage) {
        if(!pShowAndroidAd)
            iBootLoader.item.fSetBootPromotion(imagePath, buttonText, buttonClickMessage)
    }

    function fSetDefaultAppSpecificBootBanner(fileName, title, appDetails) {
        if(!pShowAndroidAd)
            iBootLoader.item.fSetDefaultAppSpecificBootBanner(fileName, title, appDetails);
    }

    function fUiEnableMouseCursorLock(enabled) {
        if (enabled) {
            if (pFullScreenPopupControl != null) {
                pFullScreenPopupControl.fClosePopup()
            }
            var keyText = uiBackend.confGetBool("bst.enable_esc_mousecursor") ?
                        plrBackend.getDisplayComboFromNameCombo("Esc") :
                        plrBackend.getDisplayComboFromNameCombo(uiBackend.confGetString("bst.shortcut.toggle_mouse_cursor_lock"))
            pFullScreenPopupControl = iFullScreenPopupControlComponent.createObject(iAppwin, {"pMessage" : qsTranslate("QObject", "Press {%1} to unlock mouse cursor").arg(keyText)})
            pFullScreenPopupControl.fShowMessage(true)
        }
        else {
            if (pFullScreenPopupControl != null)
                pFullScreenPopupControl.fClosePopup()
        }

        iSidebar.fUpdateMouseCursorImage(enabled)
    }

    function fOpenSettingsWindow() {
        if (pSettingsWindow != null)
            return

        var component = Qt.createComponent("UiSettingsWindow.qml")
        if (component.status === Component.Ready) {
            pSettingsWindow = component.createObject(iAppwin, { "pParentWindow": "plr", "pSettingsItems": iSettingsItems.createObject() })
            if (pSettingsWindow != null) {
                var shadowWidthDiff = 2 * pSettingsWindow.pShadowThickness
                var settingsWidth = Math.max(iAppwin.width + shadowWidthDiff,
                                             (840 + shadowWidthDiff))
                var settingsHeight = Math.max(iAppwin.height + shadowWidthDiff,
                                              (475 + shadowWidthDiff))
                var settingsX = iAppwin.x - ((settingsWidth - iAppwin.width) / 2)
                var settingsY = iAppwin.y - ((settingsHeight - iAppwin.height) / 2)

                if (settingsX < pSettingsWindow.screen.virtualX) {
                    if (iAppwin.x < pSettingsWindow.screen.virtualX)
                        settingsX = pSettingsWindow.screen.virtualX
                    else
                        settingsX = iAppwin.x - (shadowWidthDiff / 2)
                }
                if (settingsY < pSettingsWindow.screen.virtualY) {
                    if (iAppwin.y < pSettingsWindow.screen.virtualY)
                        settingsY = pSettingsWindow.screen.virtualY
                    else
                        settingsY = iAppwin.y - (shadowWidthDiff / 2)
                }

                if (iAppwin.visibility != ApplicationWindow.Maximized
                        && ((settingsX + settingsWidth) > pSettingsWindow.screen.virtualX
                            + pSettingsWindow.screen.width)) {
                    settingsX = pSettingsWindow.screen.virtualX
                            + pSettingsWindow.screen.width - settingsWidth
                }
                if (iAppwin.visibility != ApplicationWindow.Maximized
                        && ((settingsY + settingsHeight) > pSettingsWindow.screen.virtualY
                            + pSettingsWindow.screen.height)) {
                    settingsY = pSettingsWindow.screen.virtualY
                            + pSettingsWindow.screen.height - settingsHeight
                }

                pSettingsWindow.width = settingsWidth
                pSettingsWindow.height = settingsHeight
                pSettingsWindow.x = settingsX
                pSettingsWindow.y = settingsY

                pSettingsWindow.show()

                plrBackend.pSettingWindowInitializing = false
            }
        }
    }

    function fOpenMacroManagerWindow() { return }

    function fShowInstallApkFailureMsg() {
        iApkInstallFailurePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
    }

    function fStopMacro() { return }

    function fToggleMacroPause() { return }

    function fPauseResumeSync() { return }

    function fToggleEcoMode(enable) { pIsEcoModeEnabled = false }

    function fTopbarMacroControlVisibility(visible, isMacroRecording, enableTimer) { pIsMacroRunning = false }

    function fTopbarMacroControlNameUpdate(macroName, dependentName) { return }

    function fTopbarMacroControlIterationUpdate(count) { return }

    function fShowMacroMessageToast(code) { return }

    function fShowMacroImportSuccessToast(code, count) { return }

    function fShowMemoryTrimmedToast(mbMemory) { return }

    function fShowFileNotSupported(fileName) {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "%1 file not supported").arg(fileName) } )
        toast.fShowMessage()
    }

    function fShowRawModeWarning(editConf) {
        plrBackend.showRawModeWarningPopup()
        if (editConf) {
            uiBackend.confSetBool("bst.show_raw_mode_warning", false)
            uiBackend.confCommit()
        }
    }

    function fImportMacros() { return }

    function fSetImageName(imageName) {
        iTopbar.fSetImageName(imageName)
    }

    function fUpdateSyncUiState(visible, source) { return }

    function fOpenSyncOperationsWindow() { return }

    function fOpenLaunchBsxWindow() { return }

    function fCloseSyncWindow() { return }

    function fStopSyncOperations() { return }

    function fShowSettingToast(message) {
        pSettingsWindow.fShowToast(qsTranslate("QObject", message))
    }

    function fCloseMacroManagerWindow() { return }

    function fDestroyMacroManagerWindow() { return }

    function fShowImportSuccessPopup() {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "File(s) imported to Media Manager") } )
        toast.fShowMessage()
    }

    function fShowAllImportFailedPopup() {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "Error importing files to Media Manager") } )
        toast.fShowMessage()
    }

    function fShowPartialImportFailedPopup() {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "Error importing some files. Check Media Manager to review") } )
        toast.fShowMessage()
    }

    function fShowImportFolderUnsupportedPopup() {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "Error: Importing a folder is not supported") } )
        toast.fShowMessage()
    }

    function fOpenScreenTranslateWindow() { return }

    function fTranslatedImageResponse(success) { return }

    function fReOpenScreenTranslateWindow() { return }

    function fUiShowPanControlTooltip(panKey) {
        pFullScreenPopupControl = iFullScreenPopupControlComponent.createObject(iAppwin, {"pMessage" : qsTranslate("QObject", "Press {%1} to use mouse for look around.").arg(panKey)})
        pFullScreenPopupControl.fShowMessage(true)
    }

    function fGamepadDetectionMessage() {
        return
    }

    function fShowGamepadDetectionMessage() {
        return
    }

    function fShowCheckEffectUpgrade() {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "Checking Effect Update...") } )
        toast.fShowMessage()
    }

    function fShowEffectUpgradeFinished() {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "Effects have been updated") } )
        toast.fShowMessage()
    }

    function fShowGameControlsUpdatedInfo(articleKey) {
        if (pGameControlsUpdatedDialog != null || (!iSidebar.pIsSyncEnable && !iTopbar.pSyncSource))
            return

        pArticleKey = articleKey
        pGameControlsUpdatedDialog = iGameControlsUpdatedPrompt.createObject(iAppwin, { "transientParent": iAppwin })
        pGameControlsUpdatedDialog.show()
    }

    function fShowMultipleCameraDetectedPrompt() {
        return
    }

    function fCreateFlePopup(packageName, instance) {
        if(pFlePopupWindow != null)
            return

        var component = Qt.createComponent("PlrLaunchAppWindow.qml")
        if (component.status === Component.Ready) {
            pFlePopupWindow = component.createObject(iAppwin, {
                                                         "transientParent": iAppwin,
                                                         "x": Qt.binding(function() { return iAppwin.x + plrBackend.plrWinOffsets[0] - adsBackend.pExtendedBannerAdWidth + (iAppwin.width - plrBackend.plrWinOffsets[0] + adsBackend.pExtendedBannerAdWidth - plrBackend.plrWinOffsets[1] - this.width) / 2 }),
                                                         "y": Qt.binding(function() { return iAppwin.y + plrBackend.plrWinOffsets[2] + (iAppwin.height - plrBackend.plrWinOffsets[2] - plrBackend.plrWinOffsets[3] - this.height) / 2 })
                                                     })
            pFlePopupWindow.loadWindow(packageName, instance)
        }
    }

    function fCloseFlePopup() {
        if(pFlePopupWindow != null)
            pFlePopupWindow.destroy()
    }

    function fShowFlePopup(store, packageName, extraData, source, instance) {
        fCreateFlePopup(packageName, instance)

        pFlePopupWindow.installClicked.connect(function() {
            plrBackend.launchAppStore(store, packageName, extraData, source)
        });

        pFlePopupWindow.show()
    }

    function fShowQuestNotificationWindow(notificationJson, contentTitle, contentText, buttonText, disableSound) { return }

    function fNotificationBarButtonClicked(notificationJson) {
        plrBackend.onNotificationBarButtonClicked(notificationJson)
        plrBackend.sendNotificationBarStats("notification_bar_claimBtn_clicked", notificationJson)
    }

    function fShowChargerWarning() {
        uiBackend.confSetBool("bst.show_charger_warning", false)
        uiBackend.confCommit()
        plrBackend.releaseDisplayChargerWarningLock()
    }

    function fShowSigninRequiredDialog(loginTrigger) { return }

    function fShowLinkNowggAccountDialog(videoId, showDoNotShowAgain) { return }

    function fShowNowbuxIapRewardDialog(success, data) { return }

    function fShowNowbuxSigninRewardDialog(success, data, loginWithIapTransactions) { return }

    function fCloseNowbuxSigninSuccessfulPopupWindow() { return }

    function fShowNowbuxSigninSuccessfulDialog() { return }

    function fShowSigninSuccessfulDialog(loginTrigger) { return }

    function fShowNowbuxSignInDialog(skipLoginEnabled, fromTopBar, packageName) { return }

    function fShowDisableMomentsDialog() { return }

    function fShowDisableRecordingDialog() { return }

    function fShowCheckBrowserDialog(source) { return }

    function fShowLowDiskSpaceDialog(isMoment) {
        if(pLowDiskSpacePopupWindow != null)
            return

        pLowDiskSpacePopupWindow = iLowDiskSpacePrompt.createObject(iAppwin, {
                                                                        "transientParent": iAppwin,
                                                                        "isMoment": isMoment
                                                                    })
        pLowDiskSpacePopupWindow.show()
    }

    function fShowSignOutDialog() { return }

    function fShowSignOutConfirmationDialog() { return }

    function fShowAdsInfoPrompt(showBootAdsInfo) {
        return
    }

    function fShowAirplaneSettingChangedToast(airplaneModeEnabled) {
        var message = airplaneModeEnabled ? qsTranslate("QObject", "Airplane Mode On") :  qsTranslate("QObject", "Airplane Mode Off")
        var toast = iToastComponent.createObject(iAppwin, { "pToastMessage": message,
                                                     "pBackground.border.color" : UiTheme.colors.primary50,
                                                     "pBackground.color" : UiTheme.colors.overlayPrimary,
                                                     "pBackground.radius" : 0,
                                                     "pBackground.opacity" : 0.85,
                                                     "pBackground.leftPadding": 40,
                                                     "pBackground.rightPadding": 40,
                                                     "pBackground.topPadding": 12,
                                                     "pBackground.bottomPadding": 12})

        toast.fShowMessage({verticalOffsetRatio:0.65})
    }

    function fShowTroubleSigningInBtn(isVisible) {
        if(pTroubleSigningInBtn != null)
            pTroubleSigningInBtn.close()

        if(!isVisible)
            return

        pTroubleSigningInBtn = iFeedbackPillComponent.createObject(iAppwin)
        pTroubleSigningInBtn.show()

        if(!pIsTroubleSigningInBtnShown) {
            pIsTroubleSigningInBtnShown = true
            plrBackend.sendTroubleSigningInBtnStats("trouble_signing_in_shown")
        }
    }

    function fShowSignInScrollBtn(isVisible) {
        if(pSignInScrollBtn != null)
            pSignInScrollBtn.close()

        if(!isVisible)
            return

        pSignInScrollBtn = iSignInScrollBtnComponent.createObject(iAppwin)
        pSignInScrollBtn.show()
        plrBackend.bringChatOnTop()
    }

    function fShowExitFullScreenPopup() {
        if(iAppwin.visibility != ApplicationWindow.FullScreen)
            return

        if (pFullScreenPopupControl != null)
            pFullScreenPopupControl.fClosePopup()
        if(pExitFullScreenControl == null) {
            pExitFullScreenControl = iExitFullScreenPopupControlComponent.createObject(iAppwin)
            pExitFullScreenControl.fShowPopup()
        }
    }

    function fOpenMediaGalleryWindow() { return }

    function fShowMomentsNotificationWindow(contentText) { return }

    function fCloseMomentsNotificationWindow() { return }

    function fCloseMediaGalleryWindow() { return }

    function fOpenBlueStacksStoreWindow(url) { return }

    function fShowInterstitialAdsInfo(enable) { return }

    function fShowSplitScreenOverlay(enable) {
        if (enable) {
            if(pSplitScreenOverlayWindow == null)
                pSplitScreenOverlayWindow = iSplitScreenOverlayComponent.createObject(iAppwin)

            pSplitScreenOverlayWindow.show()
        } else {
            if (pSplitScreenOverlayWindow != null)
                pSplitScreenOverlayWindow.hide()
        }
    }

    function fShowNowbuxRedeemGiftCardDialog(success, errorMsg) { return }

    function fShowLiveStreamingUrlPrompt(shareUrl) { return }

    function fShowStreamingOnboardingMsg() { return }

    function fShowGameRoomInfoWindow() { return }

    function fCloseCreateRoomLoadingWindow() { return }

    function fGameRoomChatPublish(sender, eventType, eventValue, shareUrl) { return }

    function fCloseGameRoomChatWindow() { return }

    function fShowGameRoomCloseWarningMsg() { return }

    function fCloseStreamingPopups() { return }

    function fShowChatRoomWindow() { return }

    function fGameRoomViewerPublish(eventType, name) { return }

    function fShowSchemeChangedToast(schemeName) {
        var toast = iToastComponent.createObject(iAppwin, { pToastMessage: qsTranslate("QObject", "Control scheme switched to : %1").arg(schemeName) } )
        toast.fShowMessage({verticalOffsetRatio:0.15})
    }
}
