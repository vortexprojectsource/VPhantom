/*
 * Copyright (C) 2020-2021 VPhantom Systems
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF VPHANTOM SYSTEMS, INC.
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

ApplicationWindow {
    id: iRoot
    height: iMainLayout.implicitHeight
    width: 360
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"

    UiColumnLayout {
        id: iMainLayout
        anchors.left: parent.left
        anchors.right: parent.right
        color: UiTheme.colors.primary70
        padding: 16
        spacing: 16
        pMouseArea {
            anchors.fill: iMainLayout
            enabled: true
            onPressed: iRoot.startSystemMove()
        }
        UiRowLayout {
            Layout.fillWidth: true
            spacing: 8
            UiImage {
                asset: "Clean"
                pImageWidth: 20
                pImageHeight: 20
            }
            Text {
                text: qsTranslate("QObject","Disk cleanup in progress")
                color:  UiTheme.colors.primary10
                font : UiTheme.fonts.titleMedium
                Layout.fillWidth: true
                elide: Text.ElideRight
            }
            UiImageButton {
                asset: "TitlebarMinimize"
                enabled: true
                pImageWidth: 32
                pImageHeight: 32
                Layout.alignment: Qt.AlignRight
                onClicked: showMinimized()
            }
            UiImageButton {
                asset: "CloseIcon"
                enabled: false
                pImageWidth: 16
                pImageHeight: 16
                Layout.alignment: Qt.AlignRight
            }
        }

        UiColumnLayout {
            Layout.fillWidth: true
            spacing: 8
            Text {
                text: qsTranslate("QObject","Please do not launch %1 until this process is complete.").arg(dctBackend.productName)
                Layout.fillWidth: true
                wrapMode: Text.Wrap
                color: UiTheme.colors.error
                font: UiTheme.fonts.bodyLarge
            }
            UiColumnLayout {
                Layout.fillWidth: true
                spacing: 4
                Text {
                    text: iProgressBar.value + "%"
                    Layout.alignment: Qt.AlignRight
                    color: UiTheme.colors.primary20
                    font: UiTheme.fonts.bodyMedium
                }
                UiProgressBar {
                    id: iProgressBar
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    height: 8
                    value: 0
                }
            }
        }
    }

    function fUpdateProgressValue(val, isLaunchedFromMim, instance)
    {
        iProgressBar.value = val
        if(val === 100) {
            iMainLayout.visible = false
            if(isLaunchedFromMim)
                iDiskCleanupSuccessPrompt.createObject(iRoot).show()
            else
                dctBackend.runPlrProcess(instance)
        }
        else if(val === -1) {
            iMainLayout.visible = false
            iDiskCleanupFailurePrompt.createObject(iRoot).show()
        }
    }

    function fCannotStartProcessPrompt()
    {
        iMainLayout.visible = false
        iCannotRunCompactionPrompt.createObject(iRoot).show()
    }

    Component {
        id: iDiskCleanupSuccessPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Disk cleanup successful")
            pDescription: qsTranslate("QObject", "You can continue using %1 now.").arg(dctBackend.productName)
            pDialogType: UiDialogWindow.SimpleNarrow
            pDialogImageSource: "Clean"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Ok")
                        onClicked: {
                            close()
                            dctBackend.quitApp()
                        }
                    }
                ]
            }
            onCloseClicked: dctBackend.quitApp()
        }
    }

    Component {
        id: iDiskCleanupFailurePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Disk cleanup failed")
            pDescription: qsTranslate("QObject", "We are sorry but the disk cleanup process encountered an error and could not be completed. You may try again by restarting %1 or your PC").arg(dctBackend.productName)
            pDialogType: UiDialogWindow.SimpleNarrow
            pDialogImageSource: "Clean"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Ok")
                        onClicked: {
                            close()
                            dctBackend.quitApp()
                        }
                    }
                ]
            }
            onCloseClicked: dctBackend.quitApp()
        }
    }

    Component {
        id: iCannotRunCompactionPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Disk Compaction could not be started")
            pDescription: qsTranslate("QObject", "Please wait for the other process to complete before launching")
            pDialogType: UiDialogWindow.SimpleNarrow
            pDialogImageSource: "Clean"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Ok")
                        onClicked: {
                            close()
                            dctBackend.quitApp()
                        }
                    }
                ]
            }
            onCloseClicked: dctBackend.quitApp()
        }
    }
}
