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
import QtQuick.Shapes 1.12

Window {
    id: iGameControlsToogleHintPopup
    width: iPopupContentRow.implicitWidth
    height: iPopupContentRow.implicitHeight
    color: "transparent"
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.WindowDoesNotAcceptFocus
    screen: transientParent.screen

    onClosing: {
        iGameControlsToogleHintPopup.destroy()
    }

    UiRowLayout {
        id: iPopupContentRow
        anchors.left: parent.left
        anchors.right: parent.right
        color: "#120E1C"
        radius: 10
        border.color: "#27203B"
        border.width: 1
        leftPadding: 18
        rightPadding: 14
        topPadding: 12
        bottomPadding: 12
        spacing: 16
        UiImage {
            asset: "SidebarControls"
            extn: ".png"
            Layout.preferredWidth: 28
            Layout.preferredHeight: 28
            Layout.alignment: Qt.AlignVCenter
        }

        UiColumnLayout {
            Layout.fillWidth: true
            spacing: 4
            color: "transparent"
            Text {
                Layout.fillWidth: true
                text: qsTranslate("QObject", "Input overlay active")
                font: UiTheme.fonts.titleSmall
                color: UiTheme.colors.primary10
                wrapMode: Text.Wrap
            }
            UiRowLayout {
                Layout.fillWidth: true
                spacing: 6
                color: "transparent"
                Rectangle {
                    radius: 4
                    border.width: 1
                    border.color: "#362D50"
                    color: "#1E192D"
                    Layout.preferredWidth: iHintKeyTxt.implicitWidth + 12
                    Layout.preferredHeight: 22
                    Text {
                        id: iHintKeyTxt
                        anchors.centerIn: parent
                        font: UiTheme.fonts.titleSmallest
                        color: "#E3DCF8"
                        text: plrBackend.getDisplayComboFromNameCombo(uiBackend.confGetString("bst.shortcut.show_hide_on_screen_controls"))
                    }
                }
                Text {
                    Layout.fillWidth: true
                    font: UiTheme.fonts.bodyMedium
                    color: UiTheme.colors.primary20
                    text: qsTranslate("QObject", "to toggle HUD hints")
                }
            }
        }

        UiImageButton {
            asset: "TitlebarClose"
            pImageWidth: 16
            pImageHeight: 16
            onClicked: {
                iGameControlsToogleHintPopup.close()
            }
        }
    }
}
