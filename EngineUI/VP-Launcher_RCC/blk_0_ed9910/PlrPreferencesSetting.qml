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
import UiToolTipControl 1.0
import Qt.labs.platform 1.1
import UiFolderDialog 1.0
import UiOverlayControl 1.0

Item {
    property bool pCompLoaded: false
    property bool pEnableSave: false
    property int pDefaultLangIdx: 0
    property string pOldLocale: uiBackend.confGetString("bst.locale")
    property bool pDefaultEnableProgrammaticAds: true
    property string pParentWindow: ""
    property var pLocaleList: [
        "en-US",
        "ar-EG",
        "de-DE",
        "es-ES",
        "fr-FR",
        "id-ID",
        "it-IT",
        "ja-JP",
        "ko-KR",
        "pl-PL",
        "pt-BR",
        "ru-RU",
        "th-TH",
        "tr-TR",
        "vi-VN",
        "zh-CN",
        "zh-TW"]

    ListModel {
        id: iLangModel
        ListElement {name: "English (United States)"}
        ListElement {name: "العربية (مصر)"}
        ListElement {name: "Deutsch (Deutschland)"}
        ListElement {name: "Español (España, alfabetización internacional)"}
        ListElement {name: "Français (France)"}
        ListElement {name: "Indonesian (Indonesia)"}
        ListElement {name: "Italiano (Italia)"}
        ListElement {name: "日本語 (日本)"}
        ListElement {name: "한국어(대한민국)"}
        ListElement {name: "Polski (Polska)"}
        ListElement {name: "Português (Brasil)"}
        ListElement {name: "Pусский (Россия)"}
        ListElement {name: "ไทย (ไทย)"}
        ListElement {name: "Türkçe (Türkiye)"}
        ListElement {name: "Tiếng Việt (Việt Nam)"}
        ListElement {name: "简体中文"}
        ListElement {name: "繁體中文"}
    }

    function fOnQmlLoaded() {
        if (!pCompLoaded) {
            fInitUi()
        }

        pCompLoaded = true
    }

    Component {
        id: iSaveChangesPrompt
        UiMessageDialog {
            title:qsTranslate("QObject", "Restart %1").arg("VPhantom")
            pDescription: qsTranslate("QObject", "Some of the changes need %1 to restart. Do you want to restart now?").arg("VPhantom")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Restart Now")
                        onClicked: {
                            iSettingsWindow.hide()
                            iSettingsWindow.showRestartLoader()
                            uiBackend.confCommit()
                            plrBackend.restartPlayer()
                            close()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Discard Changes")
                        onClicked: {
                            fDiscardChanges()
                            close()
                        }
                    }
                ]
            }
        }
    }

    UiFolderDialog {
        id: iSelectMediaFolderDialog
        visible: false
        onAccepted: {
            iSelectMediaFolderDialog.close()
            var currentPath = currentFolder.toString()
            console.info("folder path.."+currentPath)
            currentPath = currentPath.replace(
                        /^(file:\/{3})|(qrc:\/{2})|(http:\/{2})/, "")
            currentPath = currentPath.replace(/\//g, '\\')
            if (plrBackend.isDirWritable(currentPath) && !plrBackend.isDirInInstallationFolder(currentPath)) {
                uiBackend.confSetString("bst.media_folder", currentPath)
                iMediaFolderPath.text = currentPath
                fMonitorChange()
            } else {
                iSettingsWindow.fShowToast(qsTranslate("QObject", "%1 does not have the required permissions to store in the folder you have selected").arg("VPhantom"))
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
                            fDiscardChanges()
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

    Component {
        id: iAdsPreferencePrompt
        UiMessageDialog {
            id: iAdsPreference
            UiOverlay.overlayRect: Qt.rect(iSettingsWindow.x + iSettingsWindow.pShadowThickness,
                                           iSettingsWindow.y + iSettingsWindow.pShadowThickness,
                                           iSettingsWindow.width - (2 * iSettingsWindow.pShadowThickness),
                                           iSettingsWindow.height - (2 * iSettingsWindow.pShadowThickness))
            pDialogType: UiDialogWindow.Graphic
            title: qsTranslate("QObject", "Please keep ads enabled")
            pSubtitle: qsTranslate("QObject", "Ads help us keep %1 awesome and free.").arg("VPhantom")
            pDescription: qsTranslate("QObject", "Please support us by not disabling them.")
            pDialogImageSource: "AdsPopupWarningImage"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Sure")
                        onClicked: {
                            iEnableProgrammaticAdsBtn.checked = true
                            uiBackend.sendSettingStats("programmatic_ads_preference_popup", "allow_ads", "enable_btn_clicked")
                            iAdsPreference.close()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.tertiary
                        pText: qsTranslate("QObject", "Disable")
                        onClicked: {
                            uiBackend.confSetBool("bst.enable_programmatic_ads", false)
                            fMonitorChange()
                            uiBackend.sendSettingStats("programmatic_ads_preference_popup", "allow_ads", "disable_btn_clicked")
                            iAdsPreference.close()
                        }
                    }
                ]
            }
            onCloseClicked: {
                iEnableProgrammaticAdsBtn.checked = true
                uiBackend.sendSettingStats("programmatic_ads_preference_popup", "allow_ads", "close_btn_clicked")
            }
        }
    }

    UiColumnLayout {
        anchors.fill: parent
        spacing: 24
        UiScrollView {
            id: iScrollView
            Layout.fillHeight: true
            Layout.preferredWidth: parent.width
            clip: true
            contentWidth: iContentLayout.width
            contentHeight: iContentLayout.height + 20

            UiColumnLayout {
                id: iContentLayout
                width: 520
                Layout.alignment: Qt.AlignTop
                spacing: 16
                UiColumnLayout {
                    spacing: 8
                    Text {
                        text: qsTranslate("QObject", "Language")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary10
                    }

                    UiComboBox {
                        id: iLanguageCombobox
                        pSize: UiTheme.comboBoxes.sizes.medium
                        model: iLangModel
                        Layout.preferredWidth: 260
                        onActivated: {
                            if (pCompLoaded) {
                                uiBackend.confSetString("bst.locale", pLocaleList[currentIndex])
                                fMonitorChange()
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.preferredHeight: 1
                    color: UiTheme.colors.seperator
                    Layout.fillWidth: true
                }

                UiColumnLayout {
                    Layout.fillWidth: true
                    spacing: 12
                    Text {
                        text: qsTranslate("QObject", "Behavior")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary10
                        horizontalAlignment: Text.AlignLeft
                    }
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: qsTranslate("QObject", "Allow %1 to connect with Discord").arg("VPhantom")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iDiscordToggleBtn
                            onCheckedChanged: {
                                uiBackend.confSetBool("bst.enable_discord_integration", checked)
                                fMonitorChange()
                            }
                        }
                    }
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: qsTranslate("QObject", "Create desktop shortcuts for apps after installation")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iAppShortcutToggleBtn
                            onCheckedChanged: {
                                uiBackend.confSetBool("bst.create_desktop_shortcuts", checked)
                                fMonitorChange()
                            }
                        }
                    }
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: qsTranslate("QObject", "Ask for sign in with Google Play on launching a game")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iEnableGoogleSignInBtn
                            onCheckedChanged: {
                                uiBackend.confSetBool("bst.enable_sigin_gamelaunch", checked)
                                fMonitorChange()
                            }
                        }
                    }
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        UiRowLayout{
                            spacing: 8
                            Text {
                                text: qsTranslate("QObject", "Tap feedback sound")
                                font: UiTheme.fonts.bodyMedium
                                color: UiTheme.colors.primary20
                                horizontalAlignment: Text.AlignLeft
                            }
                        }


                        UiToggleButton {
                            id: iEnableAndroidSoundBtn
                            Layout.alignment: Qt.AlignRight
                            onCheckedChanged: {
                                uiBackend.confSetInstanceBool("android_sound_while_tapping", checked)
                                fMonitorChange()
                            }
                        }
                    }
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: qsTranslate("QObject", "Allow %1 to show Ads during gameplay").arg("VPhantom")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iEnableProgrammaticAdsBtn
                            onCheckedChanged: {
                                if (checked == false && checked != pDefaultEnableProgrammaticAds) {
                                    iAdsPreferencePrompt.createObject(iSettingsWindow, { "transientParent": iSettingsWindow }).show()
                                }
                                else {
                                    uiBackend.confSetBool("bst.enable_programmatic_ads", checked)
                                    fMonitorChange()
                                }
                            }
                        }
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: qsTranslate("QObject", "Show featured banner on start")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iEnableBluestacksBannerBtn
                            onCheckedChanged: {
                                uiBackend.confSetBool("bst.enable_boot_banner", checked)
                                fMonitorChange()
                            }
                        }
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: qsTranslate("QObject", "Open %1 on start").arg(uiBackend.bsxProductName)
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iEnableBluestacksStoreBtn
                            onCheckedChanged: {
                                uiBackend.confSetBool("bst.launch_store_on_boot", checked)
                                fMonitorChange()
                            }
                        }
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        visible: false
                        Text {
                            text: ""
                        }
                        UiToggleButton {
                            id: iEnableUploadRecBtn
                        }
                    }
                }

                Rectangle {
                    Layout.preferredHeight: 1
                    color: UiTheme.colors.seperator
                    Layout.fillWidth: true
                }

                UiColumnLayout {
                    Layout.fillWidth: true
                    spacing: 12
                    UiRowLayout {
                        spacing: 8
                        Text {
                            text: qsTranslate("QObject", "Escape Key")
                            font: UiTheme.fonts.bodyLarge
                            color: UiTheme.colors.primary10
                            horizontalAlignment: Text.AlignLeft
                        }
                    }
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        Text {
                            text: qsTranslate("QObject", "Exit fullscreen mode")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iEscFullScreenToggleBtn
                            onCheckedChanged: {
                                uiBackend.confSetBool("bst.enable_esc_fullscreen", checked)
                                fMonitorChange()
                            }
                        }
                    }

                    UiRowLayout {
                        visible: false
                        UiToggleButton { id: iEscMouseCursorToggleBtn }
                    }
                }

                Rectangle {
                    visible: false
                    Layout.preferredHeight: 1
                    color: UiTheme.colors.seperator
                    Layout.fillWidth: true
                }

                UiColumnLayout {
                    visible: false
                    UiToggleButton { id: iNotificationsToggleBtn }
                    UiToggleButton { id: iAutoHideNotificationsToggleBtn }
                }

                Rectangle {
                    visible: false
                }

                UiColumnLayout {
                    visible: false
                    UiRowLayout {
                        Layout.fillWidth: true
                        UiRowLayout {
                            spacing: 8
                            Text {
                                text: qsTranslate("QObject", "System Push Notifications")
                                font: UiTheme.fonts.bodyLarge
                                color: UiTheme.colors.primary10
                                horizontalAlignment: Text.AlignLeft
                            }
                        }
                        UiRowLayout {
                            id: iPushNotificationButton
                            spacing: 2
                            Layout.alignment: Qt.AlignRight
                            color: UiTheme.colors.accentNormal
                            leftPadding: 8
                            rightPadding: 8
                            topPadding: 5
                            bottomPadding: 5

                            Text {
                                Layout.fillWidth: true
                                horizontalAlignment: Text.AlignHCenter
                                text: qsTranslate("QObject", "Manage")
                                font: UiTheme.fonts.titleSmallest
                                color: UiTheme.colors.primary10
                                elide: Text.ElideRight
                            }
                            UiImage {
                                asset: "LinkBright"
                                pImageWidth: 12
                                pImageHeight: 12
                            }

                            pMouseArea {
                                anchors.fill: iPushNotificationButton
                                enabled: true
                                hoverEnabled: true

                                onEntered: iPushNotificationButton.color = UiTheme.colors.accentHover
                                onExited: iPushNotificationButton.color = UiTheme.colors.accentNormal
                                onClicked: {
                                    iPushNotificationButton.color = UiTheme.colors.accentClick
                                    if (false == plrBackend.runBlueStacksServicesNotificationManager())
                                        iSettingsWindow.fShowToast(qsTranslate("QObject", "Cannot manage notifications as VPhantom Services is not installed."))
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    visible: false
                    Layout.preferredHeight: 1
                    color: UiTheme.colors.seperator
                    Layout.fillWidth: true
                }

                UiColumnLayout {
                    visible: false
                    Layout.fillWidth: true
                    spacing: 12
                    Text {
                        text: qsTranslate("QObject", "Capture Directory")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary10
                        horizontalAlignment: Text.AlignLeft
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        Text {
                            id: iMediaFolderPath
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }

                        UiButton {
                            pSize: UiTheme.buttons.sizes.small
                            pColor: UiTheme.buttons.colors.tertiary
                            text: qsTranslate("QObject", "Change path")
                            onClicked: {
                                var currentPath = plrBackend.getMediaFolder()
                                currentPath = currentPath.replace(/\\/g, "/")
                                currentPath = "file:///"+currentPath
                                iSelectMediaFolderDialog.currentFolder = currentPath
                                iSelectMediaFolderDialog.open()
                            }
                        }
                    }

                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 8
                        Text {
                            text: qsTranslate("QObject", "Allow %1 to access Windows Pictures and Documents folders").arg("VPhantom")
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary20
                            horizontalAlignment: Text.AlignLeft
                            Layout.fillWidth: true
                            wrapMode: Text.Wrap
                        }
                        UiToggleButton {
                            id: iCanAccessWindowFolderCb
                            onCheckedChanged: {
                                plrBackend.setAccessWindowsFolder(checked)
                                fMonitorChange()
                            }
                        }
                    }
                }
            }
        }

        UiRowLayout {
            spacing: 4
            Layout.fillWidth: true
            Layout.preferredHeight: 36

            UiButton{
                Layout.alignment: Qt.AlignRight
                pSize: UiTheme.buttons.sizes.medium
                pColor: UiTheme.buttons.colors.accent
                text: qsTranslate("QObject", "Save changes")
                opacity: pEnableSave ? 1 : 0.4
                enabled: pEnableSave
                onClicked: {
                    if (!iEnableProgrammaticAdsBtn.checked) {
                        adsBackend.closeBannerAds()
                    }

                    if(uiBackend.confIsPropModified("bst.shared_folders"))
                    {
                        iSaveChangesPrompt.createObject(iSettingsWindow, { "transientParent": iSettingsWindow }).show()
                    }
                    else
                    {
                        if(uiBackend.confIsPropModified("bst.enable_programmatic_ads"))
                        {
                            plrBackend.enableAndroidAds(iEnableProgrammaticAdsBtn.checked)
                            uiBackend.sendSettingStats("preferences", "allow_programmatic_ads", iEnableProgrammaticAdsBtn.checked ? "enabled" : "disabled")
                        }

                        if(uiBackend.confIsPropModified("bst.launch_store_on_boot"))
                        {
                            uiBackend.sendSettingStats("preferences", "launch_store_on_boot", iEnableBluestacksStoreBtn.checked ? "enabled" : "disabled")
                        }

                        if(uiBackend.confIsPropModified("bst.enable_auto_upload_recording"))
                        {
                            uiBackend.sendSettingStats("preferences", "auto_upload_recording", iEnableUploadRecBtn.checked ? "enabled" : "disabled")
                        }

                        if(uiBackend.confIsPropModified("bst.enable_discord_integration"))
                            plrBackend.discordSettingToggle()

                        if(uiBackend.confIsPropModified("bst.enable_sigin_gamelaunch"))
                            plrBackend.toggleSignInOnGameLaunchPopup(iEnableGoogleSignInBtn.checked)

                        if(uiBackend.confIsInstancePropModified("android_sound_while_tapping")){
                            plrBackend.androidSoundWhileTappingToggle(iEnableAndroidSoundBtn.checked)
                        }

                        if (uiBackend.confIsPropModified("bst.locale")){
                            plrBackend.setPlayerLocale(pOldLocale, uiBackend.confGetString("bst.locale"))
                            uiBackend.confSetString("bst.locale", pOldLocale)
                            uiBackend.confCommit()
                        }
                        else
                        {
                            uiBackend.confCommit()
                            fInitUi()
                            iSettingsWindow.fShowToast(qsTranslate("QObject", "Changes saved"))
                        }

                    }
                }
            }
        }
    }

    function fInitUi() {
        var lang = uiBackend.confGetString("bst.locale")
        pDefaultLangIdx = pLocaleList.indexOf(lang)
        iLanguageCombobox.currentIndex = pDefaultLangIdx
        iEscFullScreenToggleBtn.checked = uiBackend.confGetBool("bst.enable_esc_fullscreen")
        iEscMouseCursorToggleBtn.checked = uiBackend.confGetBool("bst.enable_esc_mousecursor")
        iNotificationsToggleBtn.checked = uiBackend.confGetInstanceBool("enable_notifications")
        iAutoHideNotificationsToggleBtn.checked = uiBackend.confGetInstanceBool("autohide_notifications")
        iDiscordToggleBtn.checked = uiBackend.confGetBool("bst.enable_discord_integration")
        iAppShortcutToggleBtn.checked = uiBackend.confGetBool("bst.create_desktop_shortcuts")
        iEnableGoogleSignInBtn.checked = uiBackend.confGetBool("bst.enable_sigin_gamelaunch")
        iMediaFolderPath.text =   plrBackend.getMediaFolder()
        iCanAccessWindowFolderCb.checked = plrBackend.canAccessWindowsFolder()
        iEnableAndroidSoundBtn.checked = uiBackend.confGetInstanceBool("android_sound_while_tapping")
        iEnableProgrammaticAdsBtn.checked = uiBackend.confGetBool("bst.enable_programmatic_ads")
        pDefaultEnableProgrammaticAds = uiBackend.confGetBool("bst.enable_programmatic_ads")
        iEnableBluestacksStoreBtn.checked = uiBackend.confGetBool("bst.launch_store_on_boot")
        iEnableBluestacksBannerBtn.checked = uiBackend.confGetBool("bst.enable_boot_banner")
        iEnableUploadRecBtn.checked =  uiBackend.confGetBool("bst.enable_auto_upload_recording")

        pEnableSave = false
    }

    function fSetPreviousState() {
        fInitUi()
    }

    function fMonitorChange() {
        if (uiBackend.confIsModified()) {
            pEnableSave = true
        } else {
            pEnableSave = false
        }
    }

    function fLoadNewSettings() {
        fInitUi()
    }

    function fPreferenceSettingChangedClbk(status) {
        if (0 === status) {
            pOldLocale = uiBackend.confGetString("bst.locale")
            iSettingsWindow.fShowToast(qsTranslate("QObject", "Changes saved"))
        }
        else {
            iSettingsWindow.fShowToast(qsTranslate("QObject", "Failed to change language"))
        }
        fSetPreviousState()
    }

    function fShowDiscardChangesPrompt() {
        iDiscardChangesPrompt.createObject(iSettingsWindow, { "transientParent": iSettingsWindow }).show()
    }

    function fDiscardChanges() {
        uiBackend.confDiscard()
        fInitUi()
        iSettingsWindow.fSwitchSettingPanel()
    }
}
