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
    id: iImageSelectorWindow
    width: iImageSelectorLayout.width
    height: iImageSelectorLayout.height
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"
    screen: transientParent.screen

    signal imageSelectorWindowClosed()
    property var pFreshInstanceWindow
    property ListModel pImageListModel : ListModel {}

    UiColumnLayout {
        id: iImageSelectorLayout
        width: 422
        height: 222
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
                text: qsTranslate("QObject", "Fresh instance")
                color: UiTheme.colors.primary10
                font : UiTheme.fonts.titleMedium
            }
            UiImageButton {
                asset: "TitlebarClose"
                UiToolTip.text: qsTranslate("QObject", "Close")
                pImageWidth: 28
                pImageHeight: 28
                Layout.alignment: Qt.AlignRight
                onClicked: imageSelectorWindowClosed()
            }
        }

        UiColumnLayout {
            color: "transparent"
            Layout.fillWidth: true
            Layout.fillHeight: true
            padding: 12
            UiColumnLayout {
                color: UiTheme.colors.subWindowBg
                Layout.fillWidth: true
                spacing: 8
                Layout.alignment: Qt.AlignTop
                UiRowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: qsTranslate("QObject", "Choose Android Version")
                        color: UiTheme.colors.primary10
                        font: UiTheme.fonts.bodySmall
                    }
                    UiTextUrl{
                        Layout.alignment: Qt.AlignRight
                        text:  "<a href=\"javascript:void(0)\">" + qsTranslate("QObject", "Need help?") + "</a>"
                        font: UiTheme.fonts.bodyMedium
                        color: UiTheme.colors.primary20
                        linkColor: UiTheme.colors.accentNormal
                        onLinkActivated: uiBackend.openHelpArticle("android_version_help")
                    }
                }
                UiMultiTextComboBox {
                    id: iImageCmbx
                    model: pImageListModel
                    Layout.fillWidth: true
                    pSize: UiTheme.comboBoxes.sizes.small
                    textRole: "androidImage"
                    currentIndex: -1
                    displayText: currentIndex === -1 ? "-" : currentText
                    pSubText: "imageInstalled"
                    Component.onCompleted: {
                        for (var i = 0; i < uiBackend.imageTraitList.length; i++)
                            pImageListModel.append({androidImage : uiBackend.imageTraitList[i].displayName, imageInstalled : fIsImageInstalled(uiBackend.imageTraitList[i].imageName) ? qsTranslate("QObject", "Installed") : ""})
                    }
                }
                UiTextUrl{
                    text: iImageCmbx.currentIndex != -1 ? fGetHelpMessageForImageTraitToDownload(uiBackend.imageTraitList[iImageCmbx.currentIndex]) : ""
                    color: iImageCmbx.currentIndex != -1 ? fGetColorForImageDownloadHelpMessage(uiBackend.imageTraitList[iImageCmbx.currentIndex]) : UiTheme.colors.warning
                    font: UiTheme.fonts.bodySmall
                    visible: iImageCmbx.currentIndex != -1 ? fIsHelpTextVisibleForImageDownload(uiBackend.imageTraitList[iImageCmbx.currentIndex]) : false
                    Layout.fillWidth: true
                    wrapMode: Text.Wrap
                    Layout.alignment: Qt.AlignLeft
                    linkColor: UiTheme.colors.accentNormal
                    onLinkActivated: uiBackend.openHelpArticle("hyperv_n32_help")
                }
            }
            UiRowLayout{
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignBottom
                UiButton {
                    pSize: UiTheme.buttons.sizes.small
                    pColor: UiTheme.buttons.colors.accent
                    Layout.alignment: Qt.AlignRight
                    enabled: iImageCmbx.currentIndex != -1 ? fAllowImageDownload(uiBackend.imageTraitList[iImageCmbx.currentIndex]) : false
                    opacity: enabled ? 1 : 0.4
                    text: qsTranslate("QObject", "Next")
                    onClicked: fDownloadOrCreateFreshInstance()
                }
            }
        }
    }

    function fAllowImageDownload(trait) {
        if (!mimBackend.isHypervisorSupportedByImage(trait.imageName))
            return false
        if (trait.is64Bit && !uiBackend.confGetBool("bst.status.sse4_available"))
            return false
        return trait.is64Bit ? uiBackend.is64BitOs() : true
    }

    function fIsHelpTextVisibleForImageDownload(trait) {
        if (!mimBackend.isHypervisorSupportedByImage(trait.imageName))
            return true
        if (trait.is64Bit && !uiBackend.confGetBool("bst.status.sse4_available"))
            return true
        return !mimBackend.getInstalledImages().includes(uiBackend.imageTraitList[iImageCmbx.currentIndex].imageName)
    }

    function fGetColorForImageDownloadHelpMessage(trait) {
        if (!mimBackend.isHypervisorSupportedByImage(trait.imageName) || (trait.is64Bit && !uiBackend.confGetBool("bst.status.sse4_available")))
            return UiTheme.colors.dangerNormal
        else
            return UiTheme.colors.warning
    }

    function fGetHelpMessageForImageTraitToDownload(trait) {
        //TODO: Copy to be finalized
        if (!mimBackend.isHypervisorSupportedByImage(trait.imageName)) {
            return qsTranslate("QObject", "%1 version is not supported by your Operating System. ").arg(trait.displayName) + "<a href=\"javascript:void(0)\">" + qsTranslate("QObject", "Read more.") + "</a>"
        }
        if (trait.is64Bit && !uiBackend.confGetBool("bst.status.sse4_available")) {
            return qsTranslate("QObject", "Your system does not meet the minimum requirements to create this instance.")
        }
        if (trait.is64Bit && !uiBackend.is64BitOs())
            return qsTranslate("QObject", "%1 cannot create a 64-bit version of Android since you are using Windows 32-bit.").arg("VPhantom")

        return qsTranslate("QObject", "To create this instance, a few additional files need to be downloaded.")
    }

    function fDownloadOrCreateFreshInstance(){
        var component = Qt.createComponent("MimCreateFreshInstanceWindow.qml",);
        pFreshInstanceWindow = component.createObject(iAppwin, {pImageTraits: uiBackend.imageTraitList[iImageCmbx.currentIndex]});
        if (pFreshInstanceWindow !== null) {
            iImageSelectorWindow.hide()
            pFreshInstanceWindow.freshInstanceWindowClosed.connect(fCloseFreshInstanceWindow);
            pFreshInstanceWindow.show();
        }
    }
    function fCloseFreshInstanceWindow(){
        if(pFreshInstanceWindow !== null){
            pFreshInstanceWindow.close()
        }
        fCloseCurrentWindow()
    }
    function fCloseCurrentWindow(){
        iAppInstancewin.close()
        imageSelectorWindowClosed()
    }

    function fIsImageInstalled(imageName) {
        return mimBackend.getInstalledImages().includes(imageName)
    }
}
