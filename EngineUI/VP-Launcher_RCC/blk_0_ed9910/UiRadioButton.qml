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

RadioButton {
    id: iControl

    property QtObject pSize: UiTheme.radioButtons.sizes.medium
    property bool pHovered: hovered

    padding: 0
    spacing: pSize.spacing

    indicator: Rectangle {
        id: iRadioBox
        x: iControl.text ? iControl.leftPadding : iControl.leftPadding + (iControl.availableWidth - width) / 2
        y: iControl.topPadding + (iControl.availableHeight/iContent.lineCount - height) / 2
        width: iControl.pSize.iconWidth + 1
        height: iControl.pSize.iconHeight + 1
        radius: 4
        color: iControl.checked ? "#1D172B" : "#12101A"
        border.width: 1.4
        border.color: iControl.checked ? "#8B5CF6" : (iControl.pHovered ? "#6E658C" : "#3E3852")
        Behavior on color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }
        Behavior on border.color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }

        Rectangle {
            anchors.centerIn: parent
            width: 7
            height: 7
            radius: 1.5
            color: "#8B5CF6"
            scale: iControl.checked ? 1.0 : 0.2
            opacity: iControl.checked ? 1.0 : 0.0
            Behavior on scale { NumberAnimation { duration: 140; easing.type: Easing.OutBack } }
            Behavior on opacity { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
        }
    }

    contentItem: Text {
        id: iContent
        text: iControl.text
        leftPadding: iControl.indicator.width + iControl.spacing
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignLeft
        font: iControl.pSize.textFont
        color: (parent != null && parent.enabled) ? UiTheme.colors.primary20 : UiTheme.colors.primary40
        wrapMode: Text.Wrap
    }
}
