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
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0

ApplicationWindow {
    id: iAppDataDiskCorruptionProgressWin
    height: iMainColumnLayout.implicitHeight
    width: iMainColumnLayout.width
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"

    property var pProgressValue: 0
    signal instanceCreationProgressClosed()

    UiColumnLayout{
        id: iMainColumnLayout
        width: 340
        padding: 24
        spacing: 16
        color: "#0E0B16"
        radius: 10
        border.width: 1
        border.color: "#241E35"
        UiImage {
            id: iLoader
            asset: "Loader_bright"
            pImageWidth: 20
            pImageHeight: 20
            cache: false
            Layout.alignment: Qt.AlignCenter
            RotationAnimation on rotation {
                loops: Animation.Infinite
                duration: 2000
                from: 0
                to: 360
                direction: RotationAnimation.Clockwise
                running: iLoader.visible
            }
        }

        UiColumnLayout{
            Layout.fillWidth: true
            spacing: 4
            Text {
                text: qsTranslate("QObject","Minor repair in progress")
                Layout.fillWidth: true
                color:  UiTheme.colors.primary10
                font : UiTheme.fonts.titleMedium
                wrapMode: Text.Wrap
                horizontalAlignment: Text.AlignHCenter
                Layout.alignment: Qt.AlignCenter
            }

            Text {
                text: qsTranslate("QObject","Repairing disk data...")
                Layout.fillWidth: true
                color: UiTheme.colors.primary20
                font: UiTheme.fonts.bodyLarge
                wrapMode: Text.Wrap
                Layout.alignment: Qt.AlignCenter
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }

    Component {
        id: iSuccessPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Repair successful")
            pDescription: qsTranslate("QObject", "You can now start VPhantom.")
            pDialogType: UiDialogWindow.Simple
            pDialogImageSource: "SuccessIcon"
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            close()
                            Qt.quit()
                        }
                    }
                ]
            }
        }
    }

    Component {
        id: iFailurePrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Repair Failed")
            pDescription: qsTranslate("QObject", "Unable to repair the disk image automatically. Try creating a fresh instance.")
            pDialogType: UiDialogWindow.Simple
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.accent
                        pText: qsTranslate("QObject", "Okay")
                        onClicked: {
                            close()
                            Qt.quit()
                        }
                    }
                ]
            }
        }
    }



    function fShowSuccessPrompt()
    {
        iAppDataDiskCorruptionProgressWin.hide()
        iSuccessPrompt.createObject(iAppDataDiskCorruptionProgressWin, { "transientParent": iAppDataDiskCorruptionProgressWin }).show()
    }

    function fShowFailurePrompt()
    {
        iAppDataDiskCorruptionProgressWin.hide()
        iFailurePrompt.createObject(iAppDataDiskCorruptionProgressWin, { "transientParent": iAppDataDiskCorruptionProgressWin }).show()
    }

}


