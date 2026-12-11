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

    property var pOptimizationSpaceRequiredinMB
    property var pDrive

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
                asset: "Optimize"
                pImageWidth: 20
                pImageHeight: 20
            }
            Text {
                text: qsTranslate("QObject","Disk format check")
                color:  UiTheme.colors.primary10
                font : UiTheme.fonts.titleMedium
                Layout.fillWidth: true
                wrapMode: Text.Wrap
                horizontalAlignment: Qt.AlignLeft
            }
            UiImageButton {
                asset: "TitlebarMinimize"
                enabled: true
                pImageWidth: 32
                pImageHeight: 32
                Layout.alignment: Qt.AlignRight
                onClicked: showMinimized()
            }
        }
        UiRowLayout{
            Layout.fillWidth: true
            UiImage {
                id: iLoader
                Layout.fillWidth: true
                asset: "Loader_bright"
                pImageWidth: 20
                pImageHeight: 20
                cache: false
                visible: true
                RotationAnimation on rotation {
                    loops: Animation.Infinite
                    duration: 2000
                    from: 0
                    to: 360
                    direction: RotationAnimation.Clockwise
                    running: iLoader.visible
                }
            }
        }

        UiRowLayout {
            Layout.fillWidth: true
            Text {
                text: qsTranslate("QObject","Checking your disk")
                wrapMode: Text.Wrap
                color: UiTheme.colors.primary20
                font: UiTheme.fonts.bodyLarge
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }

    Component {
        id: iOptimizationSuccessPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Disk format check complete")
            pDescription: qsTranslate("QObject", "Launch %1 and continue playing.").arg(dotBackend.productName)
            pDialogType: UiDialogWindow.SimpleNarrow
            pDialogImageSource: "SuccessIcon"
            pCloseBtnVisible: false
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            close()
                            dotBackend.quitApp()
                        }
                    }
                ]
            }
            onCloseClicked: dotBackend.quitApp()
        }
    }

    Component {
        id: iOptimizationFailurePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Disk format check unsuccessful")
            pDescription: qsTranslate("QObject", "An error occurred during Disk format check.") + "<a href=\"http:\\support.vphantom.local\">" +qsTranslate("QObject", " Contact our Support Team") + "</a>" + qsTranslate("QObject", " for assistance")
            pDialogType: UiDialogWindow.SimpleNarrow
            onHyperlinkClicked: Qt.openUrlExternally("mailto:?to=support@vphantom.local")
            pDialogImageSource: "ErrorLarge"
            pCloseBtnVisible: false
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            close()
                            dotBackend.quitApp()
                        }
                    }
                ]
            }
            onCloseClicked: dotBackend.quitApp()
        }
    }

    Component {
        id: iInsufficientSpacePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Low disk space")
            pDescription: qsTranslate("QObject", "Cannot start disk format check. Please free up at least %1 GB in %2 drive and try again.").arg(String(Math.ceil(pOptimizationSpaceRequiredinMB / 1024))).arg(pDrive)
            pDialogImageSource: "ErrorLarge"
            pDialogHeaderImageSource: "Optimize"
            pDialogType: UiDialogWindow.DescriptiveNarrow
            pCloseBtnVisible: false
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            close()
                            dotBackend.quitApp()
                        }
                    }
                ]
            }
            onCloseClicked: dotBackend.quitApp()
        }
    }

    function fShowSuccessPrompt()
    {
        iMainLayout.visible = false
        iLoader.visible = false
        iOptimizationSuccessPrompt.createObject(iRoot).show()
    }

    function fShowFailurePrompt()
    {
        iMainLayout.visible = false
        iLoader.visible = false
        iOptimizationFailurePrompt.createObject(iRoot).show()
    }

    function fShowInsufficientDiskSpacePopup(sizeRequired, dataDrive)
    {
        iMainLayout.visible = false
        iLoader.visible = false
        pOptimizationSpaceRequiredinMB = sizeRequired
        pDrive = dataDrive
        iInsufficientSpacePrompt.createObject(iRoot).show()
    }
}
