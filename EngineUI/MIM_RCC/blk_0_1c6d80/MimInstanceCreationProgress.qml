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

Window {
    id: iAppInstanceCreationProgressWin
    height: iMainColumnLayout.implicitHeight
    width: iMainColumnLayout.width
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"
    screen: transientParent.screen

    property var pProgressValue: 0
    property var pInstanceCount: ""
    signal instanceCreationProgressClosed()
    property bool pIsFresh: true

    UiColumnLayout{
        id: iMainColumnLayout
        width: 360
        color: "#0E0B16"
        radius: 10
        border.width: 1
        border.color: "#241E35"
        padding: 20
        spacing: 16
        UiRowLayout{
            Layout.fillWidth: true
            Text {
                id: heading
                text: pIsFresh ? qsTranslate("QObject","Creating Instance") : qsTranslate("QObject","Cloning Instance")
                color:  UiTheme.colors.primary10
                font : UiTheme.fonts.titleMedium
            }
        }

        UiColumnLayout{
            Layout.fillWidth: true
            spacing: 20
            UiColumnLayout{
                Layout.fillWidth: true
                spacing: 4
                UiRowLayout{
                    Layout.fillWidth: true
                    spacing: 4
                    Text {
                        id: iCloneInstanceCount
                        text: (pIsFresh ? qsTranslate("QObject","Creating") : qsTranslate("QObject","Cloning")) + " " + pInstanceCount
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignLeft
                        color: UiTheme.colors.primary20
                        font: UiTheme.fonts.bodyMedium
                    }
                    Text {
                        id: iProgressPercent
                        Layout.alignment: Qt.AlignRight
                        text: iProgressBar.value + "%"
                        color: UiTheme.colors.primary20
                        font: UiTheme.fonts.bodyMedium
                    }
                }

                UiProgressBar {
                    id:iProgressBar
                    visible: true
                    from:0
                    to:99
                    Layout.preferredHeight: 8
                    Layout.fillWidth: true
                    value: 0
                }
            }
            UiRowLayout{
                Layout.alignment: Qt.AlignRight
                spacing: 10
                UiButton {
                    id: iCancelBtn
                    pSize: UiTheme.buttons.sizes.medium
                    pColor: UiTheme.buttons.colors.danger
                    text: qsTranslate("QObject", "Cancel")
                    onClicked: fCancelButtonHanling()
                }
            }
        }
    }

    function fCancelButtonHanling()
    {
        mimBackend.cancelInstanceCreation()
        instanceCreationProgressClosed()
    }


    function fUpdateProgressValue(val, currentInstanceCount, totalInstanceCount)
    {
        iProgressBar.value = val
        pInstanceCount = currentInstanceCount + "/" + totalInstanceCount
    }

}


