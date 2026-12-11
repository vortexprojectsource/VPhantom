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
import QtQuick.Shapes 1.12
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0

ApplicationWindow {
    id: iAppwin
    title: "VPhantom Instance Studio"
    width: 662 + 2 * iAppwinShadowContainer.shadowThickness
    minimumHeight: 482 + 2 * iAppwinShadowContainer.shadowThickness
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"

    property var pMenuPopup;
    property var pInstanceSelectorWindow;
    property var pInstanceCreationProgressWindow;
    property var pDeleteMasterInstanceWindow
    property var pOptSettingsWindow;
    property var pCloudInstanceSettingsWindow;
    property bool pIsOverlayVisible: false
    property string  pVmInstanceName: ""
    property bool pSendToBackend: true
    property bool pSupressSelectAllCheckChanged: false
    property bool pCompLoaded: false
    property bool pEnableEcoModeBtn: false
    property bool pAnyInstanceMatch: true
    property int pFolderIndex: -1
    property var pCloudInstanceSettings;
    property UiHelpPopup pArrangeMenuPopup: null;

    Component.onCompleted: {
        if(!pCompLoaded) {
            var sortOpt =  uiBackend.confGetString("bst.mim.instance_sort_option")
            if(sortOpt === "name"){
                iSortByCombobox.currentIndex = "0"
            }
            else{
                iSortByCombobox.currentIndex = "1"
            }
        }
        pCompLoaded = true
    }

    onClosing: {
        mimBackend.mimSaveGeometry()
    }

    onVisibilityChanged: {
        //Frameless window on Windows has a returning titlebar after restoring from minimized state, hence this fix
        //https://forum.qt.io/topic/150959/frameless-window-on-windows-has-a-returning-titlebar-after-restoring-from-minimized-state
        mimBackend.resetFramelessWindowFlag(iAppwin.visibility == ApplicationWindow.Minimized)
    }

    MouseArea {
        anchors.fill: parent
        onClicked: forceActiveFocus()
    }

    Connections {
        target: mimBackend
        function onStopAllInstancesVisible(isVisible) {
            iStopAllInstanceBtn.visible = isVisible
        }
    }

    Component {
        id: iInstanceCreationGenericErrorPopup
        UiMessageDialog {
            id: iDownloadFailDialog
            title: qsTranslate("QObject", "Instance creation error")
            pDescription: qsTranslate("QObject", "An unexpected error has occurred. We recommend you to retry creating the instance.")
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
        id: iRestrictInstanceCreationPopup
        UiMessageDialog {
            id: iDownloadFailDialog
            title: qsTranslate("QObject", "Instance creation in progress")
            pDescription: qsTranslate("QObject", "Before creating a new instance, please wait until the download and creation of an instance is completed.")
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
        id: iImageCreationInProgressExitPopup
        UiMessageDialog {
            id: iDownloadFailDialog
            title: qsTranslate("QObject", "Instance creation in progress")
            pDescription: qsTranslate("QObject", "Please wait until the instance has been created.")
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
        id: iDownloadInProgressExitPopup
        UiMessageDialog {
            id: iDownloadFailDialog
            title: qsTranslate("QObject", "Exit While Downloading?")
            pDescription: qsTranslate("QObject", "Closing Instance Studio now cancels active downloads.")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Exit")
                        onClicked: {
                            mimBackend.cancelDownloadImage();
                            close()
                            fCloseMim()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "Continue")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iDownloadFailPopup
        UiMessageDialog {

            id: iDownloadFailDialog
            property string imageName: ""
            title: qsTranslate("QObject", "Download error")
            pDescription: qsTranslate("QObject", "An unexpected error has occurred. Would you like to retry the download?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Retry")
                        onClicked: {
                            mimBackend.downloadImage(imageName)
                            close()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iDiskCleanupPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Compact Storage")
            pDescription: qsTranslate("QObject", "All running instances will close before reclaiming unused disk space.\n\nProceed with disk cleanup?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pDialogImageSource: "Clean"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Continue")
                        onClicked: {
                            uiBackend.launchDiskCleanup("", "mim")
                            close()
                            fCloseMim()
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
        id: iCannotDeleteMasterInstancePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Could not delete instance")
            pDescription: qsTranslate("QObject", "Master instance cannot be deleted")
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
        id: iCloseRunningInstancesPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Close running instances")
            pDescription: qsTranslate("QObject", "Instances that are currently running cannot be deleted. Please stop such instances and try again.")
            pDialogType: UiDialogWindow.Descriptive
            pDialogImageSource: "WarningIcon"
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
        id: iCreateInstanceErrPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Create instance error")
            pDescription: qsTranslate("QObject", "Unfortunately, %1 could not create an instance.").arg("VPhantom")
            pDialogType: UiDialogWindow.SimpleNarrow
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
        id: iLowDiskSpacePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Low disk space")
            pDescription: qsTranslate("QObject", "Your PC is out of disk space. Please free up some space to create a new instance.")
            pDialogType: UiDialogWindow.Descriptive
            pDialogImageSource : "ErrorBanner"
            pHyperlink : qsTranslate("QObject", "Learn more")
            onHyperlinkClicked: uiBackend.openHelpArticle("low_disk_space")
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
        id: iShortcutCreatedPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Shortcut created")
            pDescription: qsTranslate("QObject", "The shortcut has been added to the desktop successfully")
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
        id: iDeleteInstancePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Delete instance")
            pDescription: qsTranslate("QObject", "Are you sure you want to delete the selected instance?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Delete")
                        onClicked: {
                            if (pVmInstanceName !== "") {
                                mimBackend.deleteInstance(pVmInstanceName)
                            }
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
        id: iStopSelectedInstancePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Close instances")
            pDescription: qsTranslate("QObject", "Would you like to close the selected instances?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Close selected")
                        onClicked: {
                            pSendToBackend = false
                            mimBackend.stopSelectedInstance()
                            iSelectAllChkBx.checked = false
                            pSendToBackend = true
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
        id: iStopAllInstancePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Close instances")
            pDescription: qsTranslate("QObject", "Would you like to close all the running instances?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Close all")
                        onClicked: {
                            pSendToBackend = false
                            mimBackend.stopAllInstances()
                            iSelectAllChkBx.checked = false
                            mimBackend.selectAllInstance(false)
                            iStopAllInstanceBtn.visible = false
                            pSendToBackend = true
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
        id: iDeleteSelectedInstancesPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Delete instances")
            pDescription: qsTranslate("QObject", "This will delete all instances except the master and running instances.")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Delete")
                        onClicked: {
                            pSendToBackend = false
                            mimBackend.deleteSelectedInstance()
                            iSelectAllChkBx.checked = false
                            pSendToBackend = true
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
        id: iDeleteMimFolderPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Delete folder")
            pDescription: qsTranslate("QObject", "Are you sure you want to delete this folder?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Delete")
                        onClicked: {
                            if (pFolderIndex !== -1) {
                                mimBackend.pVmItemsModel.deleteFolder(pFolderIndex)
                                pFolderIndex = -1
                            }
                            else {
                                pSendToBackend = false
                                mimBackend.deleteSelectedInstance()
                                iSelectAllChkBx.checked = false
                                pSendToBackend = true
                            }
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
            pCheckBoxText: qsTranslate("QObject", "Do not show again")
            onCheckBoxClicked: {
                uiBackend.confSetBool("bst.mim.delete_folder_warning", !checked)
                uiBackend.confCommit()
            }
        }
    }

    Component {
        id: iDeleteMimFolderSpecialPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Delete folder")
            pDescription: qsTranslate("QObject", "Are you sure you want to delete this folder? All instances except the master instance and running instances will be deleted.")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject", "Delete")
                        onClicked: {
                            if (pFolderIndex !== -1) {
                                mimBackend.pVmItemsModel.deleteFolder(pFolderIndex)
                                pFolderIndex = -1
                            }
                            else {
                                pSendToBackend = false
                                mimBackend.deleteSelectedInstance()
                                iSelectAllChkBx.checked = false
                                pSendToBackend = true
                            }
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
            pCheckBoxText: qsTranslate("QObject", "Do not show again")
            onCheckBoxClicked: {
                uiBackend.confSetBool("bst.mim.delete_instance_in_folder_warning", !checked)
                uiBackend.confCommit()
            }
        }
    }

    Component {
        id: iInsufficientSpacePrompt
        UiMessageDialog {
            property string imageName: ""
            property string driveName: ""
            title: qsTranslate("QObject", "Insufficient disk space")
            pDescription: qsTranslate("QObject", "%1 requires at least 6 GB of free disk space in %2 drive to create the instance. Please free up the required disk space and retry.").arg("VPhantom").arg(driveName)
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Retry")
                        onClicked: {
                            close()
                            mimBackend.downloadImage(imageName)
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iInsufficientRequirementsPrompt
        UiMessageDialog {
            property string imageName: ""
            title: qsTranslate("QObject", "Cannot install %1 %2").arg("VPhantom").arg(imageName)
            pDescription: qsTranslate("QObject", "Your system does not meet the minimum requirements to run %1").arg(imageName)
            pDialogType: UiDialogWindow.Descriptive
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

    UiShadowContainer {
        id: iAppwinShadowContainer
        UiColumnLayout {
            id: iAllElementContainer
            anchors.fill: parent
            color: uiBackend.oem === "msi5" ? "#131621" : UiTheme.colors.primary80
            border.color:UiTheme.colors.primary60
            border.width:1
            padding: 1

            UiRowLayout {
                id: iAppwinTitleBar
                Layout.fillWidth: true
                Layout.preferredHeight: 44
                focus: true
                pMouseArea {
                    enabled: true
                    anchors.fill: iAppwinTitleBar
                    property var startingPosition
                    property bool isPressed: false

                    onPressed: function(mouse) {
                        iAppwinTitleBar.forceActiveFocus()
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
                        if (isPressed) {
                            var delta = Qt.point(mouse.x - startingPosition.x, mouse.y - startingPosition.y)
                            iAppwin.x += delta.x
                            iAppwin.y += delta.y
                        }
                    }
                }
                leftPadding: 14
                rightPadding: 8
                topPadding: 6
                bottomPadding: 6
                color: "#0D0B12"

                UiRowLayout {
                    Layout.preferredHeight: 28
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 8
                    UiImage {
                        asset: "BlueStacksMIMTitlebar"
                        Layout.alignment: Qt.AlignVCenter
                        pImageWidth: 18
                        pImageHeight: 18
                    }
                    Text {
                        text: qsTranslate("QObject", "%1 Instance Studio").arg("VPhantom")
                        color: UiTheme.colors.primary10
                        font: Qt.font({ "family": "Rubik", "pixelSize": 13, "weight": Font.Medium })
                    }
                }

                Item { Layout.fillWidth: true }

                UiRowLayout {
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 6

                    UiImageButton {
                        visible: false
                        asset: "TitlebarHelp"
                        pImageWidth: 24
                        pImageHeight: 24
                        UiToolTip.text: qsTranslate("QObject", "Help")
                        onClicked: uiBackend.openHelpArticle("MIM_help")
                    }
                    UiImageButton {
                        id: iMenuBtn
                        visible: false
                        enabled: false
                        asset: "TitlebarMenu"
                        pImageWidth: 0
                        pImageHeight: 0
                        UiToolTip.text: qsTranslate("QObject", "Menu")
                        onClicked: fOpenHamburgerPopup()
                    }

                    Rectangle {
                        Layout.preferredWidth: 1
                        Layout.preferredHeight: 16
                        Layout.leftMargin: 4
                        Layout.rightMargin: 2
                        color: "#252033"
                    }

                    UiImageButton {
                        asset: "TitlebarMinimize"
                        pImageWidth: 24
                        pImageHeight: 24
                        UiToolTip.text: qsTranslate("QObject", "Minimize")
                        onClicked: showMinimized()
                    }
                    UiImageButton {
                        asset: "TitlebarClose"
                        pImageWidth: 24
                        pImageHeight: 24
                        UiToolTip.text: qsTranslate("QObject", "Close")
                        onClicked: {
                            if (mimBackend.getImageInstallProgressState() === "Downloading")
                            {
                                fOpenDownloadInProgressExitPopup()
                            }
                            else if (mimBackend.getImageInstallProgressState() === "Creating")
                            {
                                fOpenImageCreationInProgressExitPopup()
                            }
                            else
                            {
                                fCloseMim()
                            }
                        }
                    }
                }
            }

            UiRowLayout {
                id: iCloudInstanceLayout
                Layout.leftMargin: 16
                Layout.rightMargin: 16
                Layout.topMargin: 14
                visible: false
                Layout.fillWidth: true
                color: UiTheme.colors.cloudGradientSecondary
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0; color: UiTheme.colors.cloudGradientPrimary }
                    GradientStop { position: 1; color: UiTheme.colors.cloudGradientSecondary }
                }
                UiRowLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignLeft
                    leftPadding: 16
                    rightPadding: 16
                    topPadding: 12
                    bottomPadding: 12
                    UiRowLayout{
                        spacing: 6
                        UiImage {
                            asset: "CloudInstance"
                            pImageWidth: 20
                            pImageHeight: 20
                        }
                        Text{
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary10
                            text: qsTranslate("QObject", "Cloud Instance")
                            Layout.alignment: Qt.AlignLeft
                        }
                    }

                    UiRowLayout {
                        Layout.alignment: Qt.AlignRight
                        spacing: 16
                        UiButton {
                            id: iSaveBtn
                            pSize: UiTheme.buttons.sizes.small
                            pColor: UiTheme.buttons.colors.cloudButton
                            text: qsTranslate("QObject", "Explore")
                            onClicked: uiBackend.openHelpArticle("cloud_instance")
                        }
                        UiImageButton {
                            extn: ".svg"
                            asset: "MenuSettings"
                            UiToolTip.text: qsTranslate("QObject", "Settings")
                            pImageWidth: 12
                            pImageHeight: 12
                            onClicked: fOpenCloudInstanceSettings()
                        }
                    }
                }
            }

            UiRowLayout {
                id: iLocalInstancesTextLayout
                height: 47
                visible: false
                Text {
                    Layout.alignment: Qt.AlignLeft | Qt.AlignBottom
                    leftPadding: 12
                    topPadding: 20
                    text: qsTranslate("QObject", "Local Instances")
                    font: UiTheme.fonts.titleSmall
                    color: UiTheme.colors.primary10
                }
            }

            UiRowLayout {
                Layout.fillWidth: true
                Layout.preferredHeight: 42
                leftPadding: 12
                rightPadding: 12
                UiRowLayout {
                    Layout.fillHeight: true
                    spacing: 16
                    UiCheckBox {
                        id:iSelectAllChkBx
                        pSize: UiTheme.checkBoxes.sizes.medium
                        contentItem.visible: false
                        spacing: 0
                        onCheckStateChanged: fSelectAllInstanceChecked(checked)
                    }
                    Text {
                        Layout.maximumWidth: 90
                        text: qsTranslate("QObject", "Select all")
                        color: UiTheme.colors.primary20
                        font: UiTheme.fonts.bodySmall
                        elide: Text.ElideRight
                    }
                    Rectangle {
                        color: UiTheme.colors.primary60
                        Layout.preferredHeight: 20
                        Layout.preferredWidth: 1
                        visible: iStartSelectedInstanceBtn.visible ===true
                                 ? true : (iStopSelectedInstanceBtn.visible ==true
                                           ? true : (iDeleteSelectedInstanceBtn.visible==true ? true : false))
                    }
                    UiRowLayout {
                        spacing: 8
                        UiButton {
                            id: iStartSelectedInstanceBtn
                            Layout.maximumWidth: 60
                            pSize: UiTheme.buttons.sizes.small
                            pColor: UiTheme.buttons.colors.accent
                            text: qsTranslate("QObject", "Start")
                            visible: false
                            onClicked: {
                                pSendToBackend = false
                                mimBackend.startSelectedInstance()
                                iSelectAllChkBx.checked = false
                                pSendToBackend = true
                            }
                        }

                        UiButton {
                            id: iStopSelectedInstanceBtn
                            Layout.maximumWidth: 60
                            pSize: UiTheme.buttons.sizes.small
                            pColor: UiTheme.buttons.colors.secondary
                            text: qsTranslate("QObject", "Stop")
                            visible: false
                            onClicked:{
                                iStopSelectedInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                            }
                        }

                        UiButton {
                            id: iDeleteSelectedInstanceBtn
                            Layout.maximumWidth: 60
                            pSize: UiTheme.buttons.sizes.small
                            pColor: UiTheme.buttons.colors.danger
                            text: qsTranslate("QObject", "Delete")
                            visible: false
                            onClicked: {
                                var type = mimBackend.getSelectionType()
                                if (type === 1)
                                    iDeleteSelectedInstancesPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                                else if (type === 2){
                                    if(uiBackend.confGetBool("bst.mim.delete_folder_warning"))
                                        iDeleteMimFolderPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                                    else
                                        mimBackend.deleteSelectedInstance()
                                }
                                else{
                                    if(uiBackend.confGetBool("bst.mim.delete_instance_in_folder_warning"))
                                        iDeleteMimFolderSpecialPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                                    else
                                        mimBackend.deleteSelectedInstance()
                                }
                            }
                        }
                    }
                }

                UiRowLayout{
                    Layout.alignment: Qt.AlignRight
                    spacing: 8
                    UiComboBox {
                        id: iSortByCombobox
                        pSize: UiTheme.comboBoxes.sizes.small
                        model: [
                            qsTranslate("QObject","Name"),
                            qsTranslate("QObject","Engine")
                        ]
                        Layout.preferredHeight: 26
                        Layout.preferredWidth: 120
                        onActivated: {
                            if (pCompLoaded){
                                if (currentIndex === 0) {
                                    mimBackend.pVmItemsModel.sortInstanceItems("name")
                                }
                                else {
                                    mimBackend.pVmItemsModel.sortInstanceItems("engine")
                                }
                            }
                        }
                        onCurrentIndexChanged: {
                            if(currentIndex ==0)
                                displayText = qsTranslate("QObject","Sort By: Name")
                            else
                                displayText = qsTranslate("QObject","Sort By: Engine")
                        }

                    }
                    UiTextImageField {
                        id: iSearchTextField
                        Layout.preferredHeight: 26
                        Layout.preferredWidth: 140
                        pAsset: "Search"
                        pSize: UiTheme.textFields.sizes.small
                        color: UiTheme.colors.primary10
                        pReadOnly: false
                        placeholderText: qsTranslate("QObject", "Search")
                        placeholderTextColor: UiTheme.colors.primary20
                        horizontalAlignment: Text.AlignLeft
                        onTextChanged: fSearchString()
                        Keys.onReturnPressed: fSearchString()
                        onClicked: {
                            fSearchString()
                            pReadOnly = false
                        }

                        function fSearchString() {
                            iSelectAllChkBx.checked = false
                            if (!mimBackend.pVmItemsModel.searchString(text)) {
                                pInputValidationState = UiTextField.InputValidation.Error
                                pAnyInstanceMatch = false
                            }
                            else {
                                pInputValidationState = UiTextField.InputValidation.Valid
                                pAnyInstanceMatch = true
                            }
                        }
                    }
                }
            }

            UiColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: uiBackend.oem === "msi5" ? "#131621" : UiTheme.colors.primary80
                UiColumnLayout{
                    Layout.fillHeight: true
                    Layout.fillWidth: true
                    spacing: 4

                    MimVmList {
                        id: iInstanceList
                        visible: pAnyInstanceMatch
                        onDeleteInstance: function(vmName) {
                            pVmInstanceName = vmName
                            if (mimBackend.getInstalledImages().includes(vmName) === false) {
                                iDeleteInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                            }
                            else if (mimBackend.getInstalledImages().includes(vmName) === true
                                     && mimBackend.getInstalledImages().length > 1) {
                                mimBackend.deleteMasterInstance(vmName, true)
                            }
                            else {
                                iCannotDeleteMasterInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                            }
                        }
                        onInstanceCheckedChanged: {
                            pSendToBackend = false
                            if(mimBackend.getAllInstanceSelected())
                            {
                                fCheckSelectAll()
                            }
                            else
                            {
                                fUncheckSelectAll()
                            }
                            iStartSelectedInstanceBtn.visible = mimBackend.startSelectedInstanceVisible()
                            iStopSelectedInstanceBtn.visible = mimBackend.stopSelectedInstanceVisible()
                            iDeleteSelectedInstanceBtn.visible = mimBackend.deleteSelectedInstanceVisible()
                            pSendToBackend = true
                        }
                        onInstanceListCountChanged: function(isInstanceFound) {
                            fInstanceListChanged(isInstanceFound)
                        }
                        onDeleteFolderAtIndex: {
                            pFolderIndex = index
                            if (type === 0)
                                iDeleteMimFolderPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                            else
                                iDeleteMimFolderSpecialPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                        }
                    }
                }
                UiColumnLayout{
                    id: iInstanceText
                    spacing: 20
                    visible: !pAnyInstanceMatch
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    Item {
                        Layout.fillHeight: true
                    }
                    UiImage {
                        asset: "Warning"
                        pImageWidth: 64
                        pImageHeight: 64
                        Layout.alignment: Qt.AlignCenter
                    }
                    Text {
                        text: qsTranslate("QObject", "No %1 instances found").arg("VPhantom")
                        color:  UiTheme.colors.primary20
                        font: UiTheme.fonts.bodyMedium
                        Layout.alignment: Qt.AlignCenter
                    }
                    Item {
                        Layout.fillHeight: true
                    }
                }
            }

            Rectangle {
                height: 1
                color: UiTheme.colors.primary60
                Layout.fillWidth: true
            }

            UiRowLayout {
                color: UiTheme.colors.subWindowBg
                Layout.fillWidth: true
                Layout.preferredHeight: 48
                leftPadding: 12
                rightPadding: 12
                spacing: 8
                UiRowLayout {
                    spacing: 12
                    UiButton {
                        asset: "NewInstance"
                        Layout.fillWidth:true
                        Layout.maximumWidth: implicitWidth
                        pSize: UiTheme.buttons.sizes.small
                        pColor: UiTheme.buttons.colors.accent
                        onClicked: fOpenNewInstanceSelectorWindow()
                        text: qsTranslate("QObject", "Instance")
                    }
                    UiButton {
                        asset: "NewFolderSmall"
                        Layout.fillWidth:true
                        Layout.maximumWidth: implicitWidth
                        pSize: UiTheme.buttons.sizes.small
                        pColor: UiTheme.buttons.colors.outline
                        onClicked: mimBackend.addNewFolder()
                        text: qsTranslate("QObject", "Folder")
                        UiToolTip.text: qsTranslate("QObject", "Create Folder")
                    }
                    UiButton {
                        id:iStopAllInstanceBtn
                        visible: false
                        Layout.fillWidth:true
                        Layout.maximumWidth: implicitWidth
                        pSize: UiTheme.buttons.sizes.small
                        pColor: UiTheme.buttons.colors.danger
                        onClicked: iStopAllInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                        text: qsTranslate("QObject", "Stop all")
                    }
                }

                UiRowLayout {
                    spacing: 12
                    Layout.fillWidth:true
                    Item {
                        Layout.fillWidth: true
                    }
                    UiRowLayout
                    {
                        enabled: pEnableEcoModeBtn
                        visible: false
                        spacing: 8
                        UiToggleButton {
                            id: iEcoModeToggleBtn
                            checked: false
                            Layout.alignment: Qt.AlignVCenter
                            onCheckedChanged: {
                                mimBackend.enableEcoModeForRunningInstances(checked)
                            }
                        }
                        Text {
                            id: iEcoModeText
                            text: ""
                        }
                    }
                    UiImageButton {
                        asset: "Arrange"
                        id: iArrange
                        pImageWidth: 16
                        pImageHeight: 16
                        Layout.alignment: Qt.AlignVCenter
                        onHoveredChanged: {
                            if (hovered) {
                                if(pArrangeMenuPopup == null) {
                                    pArrangeMenuPopup = iArrangeComponent.createObject(iAppwin)
                                    pArrangeMenuPopup.show()
                                }
                            }
                        }
                    }
                    Rectangle {
                        color: UiTheme.colors.primary50
                        Layout.preferredHeight: 20
                        Layout.preferredWidth: 1
                    }
                    UiImageButton {
                        asset: "Cleanup"
                        UiToolTip.text: qsTranslate("QObject", "Disk cleanup")
                        pImageWidth: 16
                        pImageHeight: 16
                        Layout.alignment: Qt.AlignVCenter
                        onClicked: {
                            iDiskCleanupPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                        }
                    }
                    Rectangle {
                        color: UiTheme.colors.primary50
                        Layout.preferredHeight: 20
                        Layout.preferredWidth: 1
                    }
                    UiImageButton {
                        asset: "MenuSettings"
                        UiToolTip.text: qsTranslate("QObject", "Settings")
                        pImageWidth: 16
                        pImageHeight: 16
                        Layout.alignment: Qt.AlignVCenter
                        onClicked: {
                            var cmp = Qt.createComponent("MimOptimizationSetting.qml")
                            pOptSettingsWindow = cmp.createObject(iAppwin);
                            if (pOptSettingsWindow !== null) {
                                iAppwin.pIsOverlayVisible =  true;
                                pOptSettingsWindow.show();
                            }
                        }
                    }
                }
            }
        }

        Rectangle { // the overlay
            anchors.fill: iAllElementContainer
            color: UiTheme.colors.overlayPrimary
            visible: pIsOverlayVisible
        }

        UiToast {
            id: iToast
            pMaximumWidth: parent.width
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 40
            color: pErrorToast ? UiTheme.colors.dangerTranslucent : UiTheme.colors.overlayPrimary
            border.color: pErrorToast ? UiTheme.colors.dangerNormal : UiTheme.colors.primary50
            pShowCross: false
            property bool pErrorToast: true
        }
    }

    function fOpenInstanceCreationGenericErrorPopup() {
        var instanceCreationGenericErrorPopup = iInstanceCreationGenericErrorPopup.createObject(iAppwin, { "transientParent": iAppwin })
        instanceCreationGenericErrorPopup.show()
    }

    function fShowMasterInstanceDeletePopup(displayNames) {
        var component = Qt.createComponent("MimDeleteMasterInstanceWindow.qml",);
        pDeleteMasterInstanceWindow = component.createObject(iAppwin, {pInstanceModel: displayNames, pVmName: pVmInstanceName});
        if (pDeleteMasterInstanceWindow !== null) {
            pDeleteMasterInstanceWindow.deleteMasterInstanceWindowClosed.connect(fDeleteMasterInstanceWindowClosed)
        }
    }

    function fDeleteMasterInstanceWindowClosed() {
        pDeleteMasterInstanceWindow.destroy()
         pDeleteMasterInstanceWindow = null
    }

    function fShowCloseRunningInstancePopup() {
        fDeleteMasterInstanceWindowClosed()
        var messageDialog = iCloseRunningInstancesPrompt.createObject(iAppwin, { "transientParent": iAppwin })
        messageDialog.show()
    }

    function fShowLowDiskSpace() {
        var messageDialog = iLowDiskSpacePrompt.createObject(iAppwin, { "transientParent": iAppwin })
        messageDialog.show()
    }

    function fUncheckSelectAll() {
        pSupressSelectAllCheckChanged = true
        iSelectAllChkBx.checked = false;
        pSupressSelectAllCheckChanged = false
    }
    function fCheckSelectAll() {
        pSupressSelectAllCheckChanged = true
        iSelectAllChkBx.checked = true;
        pSupressSelectAllCheckChanged = false
    }
    function fSelectAllInstanceChecked(checked) {
        if(!pSupressSelectAllCheckChanged) {
            if(pSendToBackend) {
                mimBackend.selectAllInstance(iSelectAllChkBx.checked)
            }
            if(checked) {
                iStartSelectedInstanceBtn.visible = mimBackend.startSelectedInstanceVisible()
                iStopSelectedInstanceBtn.visible = mimBackend.stopSelectedInstanceVisible()
                iDeleteSelectedInstanceBtn.visible = mimBackend.deleteSelectedInstanceVisible()
            } else {
                iStartSelectedInstanceBtn.visible = false
                iStopSelectedInstanceBtn.visible = false
                iDeleteSelectedInstanceBtn.visible = false
            }
        }
        pSupressSelectAllCheckChanged = false
    }

    function fInstanceWindowClosed() {
        iAppwin.pIsOverlayVisible =  false;
        pInstanceSelectorWindow.close()
    }

    function fCloudInstanceWindowClosed()
    {
        iAppwin.pIsOverlayVisible = false
        pCloudInstanceSettingsWindow.destroy()
        pCloudInstanceSettingsWindow = null
    }

    function fUpdateInstanceCreationProgress(progressValue, currentInstanceCount, totalInstanceCount) {
        if(pInstanceCreationProgressWindow === undefined) {
            var component = Qt.createComponent("MimInstanceCreationProgress.qml");
            pInstanceCreationProgressWindow = component.createObject(iAppwin);
            pInstanceCreationProgressWindow.pIsFresh = true
            pInstanceCreationProgressWindow.show();
        }
        pInstanceCreationProgressWindow.fUpdateProgressValue(progressValue, currentInstanceCount, totalInstanceCount)
    }

    function fCloseInstanceCreationProgressWindow() {
        if(pInstanceCreationProgressWindow !== undefined) {
            iAppwin.pIsOverlayVisible = false
            pInstanceCreationProgressWindow.close()
        }
    }

    function fOpenNewInstanceSelectorWindow() {

        if (mimBackend.getImageInstallProgressState() === "Downloading" || mimBackend.getImageInstallProgressState() === "Creating")
        {
            var restrictInstanceCreationPopup = iRestrictInstanceCreationPopup.createObject(iAppwin, { "transientParent": iAppwin })
            restrictInstanceCreationPopup.show()
        }
        else
        {
            var component = Qt.createComponent("MimNewInstanceSelectorWindow.qml")
            pInstanceSelectorWindow = component.createObject(iAppwin);
            if (pInstanceSelectorWindow !== null) {
                iAppwin.pIsOverlayVisible =  true
                pInstanceSelectorWindow.newInstanceWindowClosed.connect(fInstanceWindowClosed);
                pInstanceSelectorWindow.show();
            }
        }

    }

    function fShowShortcutCreatedMsg() {
        iShortcutCreatedPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
    }

    function fShowCreateInstanceErrPrompt(warningText) {
        var messageWindow = iCreateInstanceErrPrompt.createObject(iAppwin, { "transientParent": iAppwin })
        messageWindow.pNotice = warningText
        messageWindow.show()
    }

    function fUpdateEcoModeBtnState(count) {
        pEnableEcoModeBtn = count > 0 ? true : false
        if(!pEnableEcoModeBtn) { iEcoModeToggleBtn.checked = false }
    }

    function fShowCanNotRenameToastMessage(toastMsg) {
        iToast.fShow(toastMsg, 2000)
    }

    function fOpenHamburgerPopup() {
        var hamburgerWin = iHamburgerMenuComponent.createObject(iAppwin)
        var point = iMenuBtn.mapToGlobal(0, 0)
        hamburgerWin.x = point.x - hamburgerWin.width + iMenuBtn.width + hamburgerWin.shadowThickness
        hamburgerWin.y = point.y + iMenuBtn.height - + hamburgerWin.shadowThickness
        hamburgerWin.show()
    }

    function fShowInsufficientSpacePopup(imageName, driveName)
    {
        var messageDialog = iInsufficientSpacePrompt.createObject(iAppwin, { "transientParent": iAppwin })
        messageDialog.imageName = imageName
        messageDialog.driveName = driveName
        messageDialog.show()
    }

    function fCloseMim()
    {
        iAppwin.close()
    }

    function fOpenImageCreationInProgressExitPopup() {
        var imageCreationInProgressExitPopup = iImageCreationInProgressExitPopup.createObject(iAppwin, { "transientParent": iAppwin })
        imageCreationInProgressExitPopup.show()
    }

    function fOpenDownloadInProgressExitPopup() {
        var downloadInProgressExitPopup = iDownloadInProgressExitPopup.createObject(iAppwin, { "transientParent": iAppwin })
        downloadInProgressExitPopup.show()
    }

    function fInstanceListChanged(anyInstanceVisible) {
        if (!mimBackend.pVmItemsModel.isSearchMode)
            pAnyInstanceMatch = anyInstanceVisible

        if (mimBackend.getAllInstanceSelected())
        {
            fCheckSelectAll()
        }
        else
        {
            fUncheckSelectAll()
        }
        iStartSelectedInstanceBtn.visible = mimBackend.startSelectedInstanceVisible()
        iStopSelectedInstanceBtn.visible = mimBackend.stopSelectedInstanceVisible()
        iDeleteSelectedInstanceBtn.visible = mimBackend.deleteSelectedInstanceVisible()
    }

    function fTriggerSearch() {
        iSearchTextField.fSearchString()
    }

    function fOpenDownloadFailPopup(retryImageName) {
        var downloadFailPopup = iDownloadFailPopup.createObject(iAppwin, { "transientParent": iAppwin })
        downloadFailPopup.imageName = retryImageName;
        downloadFailPopup.show()
    }

    function fOpenDeleteInstancePrompt() {
        pVmInstanceName = ""
        iDeleteInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
    }

    function fOpenCannotDeleteMasterInstancePrompt() {
        iCannotDeleteMasterInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
    }

    function fOpenCloudInstanceSettings()
    {
        var component = Qt.createComponent("MimCloudInstanceSettings.qml")
        pCloudInstanceSettingsWindow = component.createObject(iAppwin);
        if (pCloudInstanceSettingsWindow !== null) {
            pCloudInstanceSettingsWindow.fUpdateCloudSettings(pCloudInstanceSettings)
            var cloudSettingsWidth = 540
            var cloudSettingsHeight = 400
            var cloudSettingsX = iAppwin.x - ((cloudSettingsWidth / 2) - (iAppwin.width / 2))
            var cloudSettingsY = iAppwin.y - ((cloudSettingsHeight / 2) - (iAppwin.height / 2))

            if (cloudSettingsX < pCloudInstanceSettingsWindow.screen.virtualX) {
                if (iAppwin.x < pCloudInstanceSettingsWindow.screen.virtualX)
                    cloudSettingsX = pCloudInstanceSettingsWindow.screen.virtualX
                else
                    cloudSettingsX = iAppwin.x
            }
            if (cloudSettingsY < pCloudInstanceSettingsWindow.screen.virtualY) {
                if (iAppwin.y < pCloudInstanceSettingsWindow.screen.virtualY)
                    cloudSettingsY = pCloudInstanceSettingsWindow.screen.virtualY
                else
                    cloudSettingsY = iAppwin.y
            }

            if (((cloudSettingsX + cloudSettingsWidth) > pCloudInstanceSettingsWindow.screen.virtualX + pCloudInstanceSettingsWindow.screen.width))
            {
                cloudSettingsX = pCloudInstanceSettingsWindow.screen.virtualX
                        + pCloudInstanceSettingsWindow.screen.width - cloudSettingsWidth
            }
            if (((cloudSettingsY + cloudSettingsHeight) > pCloudInstanceSettingsWindow.screen.virtualY + pCloudInstanceSettingsWindow.screen.height)) {
                cloudSettingsY = pCloudInstanceSettingsWindow.screen.virtualY
                        + pCloudInstanceSettingsWindow.screen.height - cloudSettingsHeight
            }

            pCloudInstanceSettingsWindow.x = cloudSettingsX
            pCloudInstanceSettingsWindow.y = cloudSettingsY
            iAppwin.pIsOverlayVisible = true
            pCloudInstanceSettingsWindow.cloudInstanceWindowClosed.connect(fCloudInstanceWindowClosed);
            pCloudInstanceSettingsWindow.show();
        }
    }

    function fUpdateCloundInstanceSettings(map)
    {
        if(map["enabled"]){
            iCloudInstanceLayout.visible = true
            iLocalInstancesTextLayout.visible = true
        }
        pCloudInstanceSettings = map
    }

    function fShowInsufficientRequirementsPopup(imageName)
    {
        var messageDialog = iInsufficientRequirementsPrompt.createObject(iAppwin, {
                                                                             "transientParent": iAppwin,
                                                                             "imageName" : imageName
                                                                         })
        messageDialog.show()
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
                topPadding: 2
                bottomPadding: 2
                color: UiTheme.colors.primary80
                border.width: 1
                border.color: UiTheme.colors.primary60
                UiImageLabel {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 32
                    pText : qsTranslate("QObject", "Report a problem")
                    pImageAsset: "Error"
                    leftPadding: 12
                    rightPadding: 12
                    pBackgroundColor: pHovered ? UiTheme.colors.primary60 : "transparent"
                    onClicked:{
                        iHamburgerMenu.close()
                        uiBackend.runLogCollector("-source=MIM")
                    }
                }
            }
        }
    }

    Component {
        id: iEcoModeHelpComponent
        UiHelpPopup {
            id: iEcoModeHelpPopup
            contentWidth: 200
            x: iHelpImage.mapToGlobal(0, 0).x - (width - iHelpImage.width) / 2
            y: iHelpImage.mapToGlobal(0, 0).y - height
            pInnerLayout {
                border.width: 1
                border.color: UiTheme.colors.primary60
                color: UiTheme.colors.primary80
                spacing: 10
                padding: 10
            }

            Text {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignLeft
                text: qsTranslate("QObject", "Reduces the resources consumed by %1 so that you can multitask more.").arg("VPhantom")
                font: UiTheme.fonts.bodySmall
                color: UiTheme.colors.primary20
                wrapMode: Text.Wrap
            }
            Text {
                id:iReadMoreText
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignLeft
                text: qsTranslate("QObject", "Read more")
                font: UiTheme.fonts.bodySmall
                color: UiTheme.colors.accentNormal
                wrapMode: Text.Wrap
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered:  {
                        cursorShape = Qt.PointingHandCursor
                        iReadMoreText.font.underline = true
                    }
                    onExited:  {
                        cursorShape = Qt.ArrowCursor
                        iReadMoreText.font.underline = false
                    }
                    onClicked: {
                        iEcoModeHelpPopup.close()
                        uiBackend.openHelpArticle("EcoMode_help")
                    }
                }
            }
        }
    }

    Component {
        id: iArrangeComponent
        UiHelpPopup {
            id: iArrangePopup
            x: iArrange.mapToGlobal(0, 0).x - (width - iArrange.width) / 2
            y: iArrange.mapToGlobal(0, 0).y - height
            contentWidth: iArrangeLayout.implicitWidth
            contentHeight: iArrangeLayout.implicitHeight
            closeOnPressOutside: iArrange.hovered ? false : true
            pInnerLayout {
                border.width: 1
                border.color: UiTheme.colors.primary50
                color: UiTheme.colors.primary80
            }

            onActiveChanged: {
                if(!closeOnPressOutside)
                    iArrangePopup.requestActivate()
            }

            UiColumnLayout {
                id: iArrangeLayout

                Label {
                    id: iArrangeAll
                    Layout.minimumWidth: 150
                    Layout.preferredHeight: 32
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter
                    text : qsTranslate("QObject", "Arrange all")
                    font: UiTheme.fonts.bodyLarge
                    color: UiTheme.colors.primary20
                    leftPadding: 8
                    rightPadding: 8
                    background : Rectangle {
                        id: iArrangeAllBackground
                        color: "transparent"
                    }

                    MouseArea {
                        enabled: true
                        anchors.fill : iArrangeAll
                        hoverEnabled: true
                        onEntered:  {
                            cursorShape = Qt.PointingHandCursor
                            iArrangeAllBackground.color = UiTheme.colors.primary60
                            iArrangeAll.color = UiTheme.colors.primary10
                        }
                        onExited:  {
                            cursorShape = Qt.ArrowCursor
                            iArrangeAllBackground.color = "transparent"
                            iArrangeAll.color = UiTheme.colors.primary20

                        }
                        onClicked: {
                            iArrangePopup.close()
                            mimBackend.arrangeWindows(false)
                        }
                    }
                }

                Label {
                    id: iArrangeSelected
                    Layout.minimumWidth: 150
                    Layout.preferredHeight: 32
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter
                    text : qsTranslate("QObject", "Arrange selected")
                    font: UiTheme.fonts.bodyLarge
                    color: mimBackend.checkIfAnyInstanceSelected() ? UiTheme.colors.primary20 : UiTheme.colors.primary30
                    leftPadding: 8
                    rightPadding: 8

                    background : Rectangle {
                        id: iArrangeSelectedBackground
                        color: "transparent"
                    }

                    MouseArea {
                        enabled: mimBackend.checkIfAnyInstanceSelected() ? true : false
                        anchors.fill : iArrangeSelected
                        hoverEnabled: true
                        onEntered:  {
                            cursorShape = Qt.PointingHandCursor
                            iArrangeSelectedBackground.color = UiTheme.colors.primary60
                            iArrangeSelected.color = UiTheme.colors.primary10
                        }
                        onExited:  {
                            cursorShape = Qt.ArrowCursor
                            iArrangeSelectedBackground.color = "transparent"
                            iArrangeSelected.color = UiTheme.colors.primary20

                        }
                        onClicked: {
                            iArrangePopup.close()
                            mimBackend.arrangeWindows(true)
                        }
                    }
                }
            }
        }
    }
}
