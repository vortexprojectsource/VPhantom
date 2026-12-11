/*
 * Copyright (C) 2020-2021 BlueStack Systems, Inc.
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF BLUESTACK SYSTEMS, INC.
 * The copyright notice above does not evidence any actual or intended
 * publication of such source code.
 */

import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Layouts 1.15

Window {
    property QtObject pColor: UiTheme.tooltips.colors.accent

    property string toolTipText: ""
    property bool pDisableWrapping: false

    width: Math.min((pDisableWrapping ? Number.MAX_VALUE : 160), toolTipRect.implicitWidth + 2 * toolTipShadowContainer.shadowThickness)
    height: toolTipRect.implicitHeight + 2 * toolTipShadowContainer.shadowThickness
    color: "transparent"
    flags: Qt.ToolTip | Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint | Qt.NoFocus

    UiShadowContainer{
        id: toolTipShadowContainer
        glowRadius: 3
        cornerRadius: 7
        UiColumnLayout {
            id: toolTipRect
            anchors.fill: parent
            color: "#13101D"
            radius: 7
            border.width: 1
            border.color: "#2C2442"
            leftPadding: 9
            rightPadding: 9
            topPadding: 5
            bottomPadding: 5
            Text {
                Layout.fillWidth: true
                text: toolTipText
                color: "#F3F0FA"
                font: UiTheme.fonts.bodyExtraSmall
                wrapMode: Text.Wrap
            }
        }
    }
}
