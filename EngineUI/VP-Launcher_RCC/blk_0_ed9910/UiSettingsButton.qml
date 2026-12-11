/*
 * Copyright (C) 2020-2021 BlueStack Systems, Inc.
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF BLUESTACK SYSTEMS, INC.
 * The copyright notice above does not evidence any actual or intended
 * publication of such source code.
 */

import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: iRoot
    visible: true
    property alias pSettingBtnText: iSettingsText.text
    property alias pSettingBtnColor: iSettingsText.color
    property bool pSelected: false
    property bool pHovered: iTabMouse.containsMouse
    property int pSettingIdx: 0
    property bool pShowRedDot: false
    property string pSettingAsset: ""

    signal settingClicked()

    focus: true
    width: Math.max(66, Math.round(iSettingsBtnLayout.implicitWidth))
    height: 30
    radius: 6
    color: pSelected ? "#1D192B" : pHovered ? "#171422" : "transparent"
    Behavior on color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }

    UiRowLayout {
        id: iSettingsBtnLayout
        anchors.centerIn: parent
        leftPadding: 8
        rightPadding: 8
        spacing: 5
        UiImage {
            visible: iRoot.pSettingAsset !== ""
            asset: iRoot.pSettingAsset
            pImageWidth: 14
            pImageHeight: 14
            opacity: iRoot.pSelected ? 1.0 : iRoot.pHovered ? 0.90 : 0.65
            Layout.alignment: Qt.AlignVCenter
            Behavior on opacity { NumberAnimation { duration: 130; easing.type: Easing.OutCubic } }
        }
        Text {
            id: iSettingsText
            text: "Display"
            color: pSelected ? "#F5F3FF" : pHovered ? "#E2DCF5" : "#9E97B3"
            Behavior on color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }
            font: UiTheme.fonts.bodySmall
            Layout.alignment: Qt.AlignVCenter
        }
        Rectangle {
            visible: pShowRedDot
            Layout.preferredWidth: 6
            Layout.preferredHeight: 6
            radius: 3
            color: UiTheme.colors.dangerNormal
            Layout.alignment: Qt.AlignVCenter
        }
    }

    // Bottom active tab indicator bar
    Rectangle {
        id: iHighlighter
        width: pSelected ? Math.max(20, iRoot.width - 22) : 0
        height: 2
        radius: 1
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        color: "#8B5CF6"
        opacity: pSelected ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }
        Behavior on width { NumberAnimation { duration: 170; easing.type: Easing.OutCubic } }
    }

    MouseArea {
        id: iTabMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            settingClicked()
            iRoot.forceActiveFocus()
        }
    }
}
