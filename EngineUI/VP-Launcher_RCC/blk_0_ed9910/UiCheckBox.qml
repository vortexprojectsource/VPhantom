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

CheckBox {
    id: iControl

    property QtObject pSize

    padding: 0
    spacing :pSize.spacing
    opacity: enabled ? 1 : 0.4

    indicator: Rectangle {
        id: iCheckBoxRect
        x: iControl.text ? iControl.leftPadding : iControl.leftPadding + (iControl.availableWidth - width) / 2
        y: iControl.topPadding + (iControl.availableHeight / iContent.lineCount - height) / 2
        width: iControl.pSize.iconWidth + 1
        height: iControl.pSize.iconHeight + 1
        radius: 3
        color: iControl.checked ? "#7C3AED" : "#12101A"
        border.width: 1.3
        border.color: iControl.checked ? "#8B5CF6" : (iControl.hovered ? "#6E658C" : "#3E3852")
        Behavior on color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }
        Behavior on border.color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }

        Item {
            anchors.fill: parent
            opacity: iControl.checked ? 1.0 : 0.0
            scale: iControl.checked ? 1.0 : 0.5
            Behavior on opacity { NumberAnimation { duration: 110 } }
            Behavior on scale { NumberAnimation { duration: 140; easing.type: Easing.OutBack } }
            Rectangle {
                width: 4
                height: 1.8
                x: 2.5
                y: 7.5
                rotation: 42
                antialiasing: true
                color: "#FFFFFF"
            }
            Rectangle {
                width: 7.5
                height: 1.8
                x: 4.5
                y: 6.2
                rotation: -48
                antialiasing: true
                color: "#FFFFFF"
            }
        }
    }

    contentItem: Text {
        id:iContent
        text: iControl.text
        leftPadding: iControl.indicator.width + iControl.spacing
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignLeft
        font: iControl.pSize.textFont
        color: UiTheme.colors.primary20
        wrapMode: Text.Wrap
    }
}
