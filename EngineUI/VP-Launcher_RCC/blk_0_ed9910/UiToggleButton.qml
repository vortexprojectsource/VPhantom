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
import UiToolTipControl 1.0
import UiShortcutToolTip 1.0
import QtQuick.Templates 2.12
import QtQuick.Controls 2.12
import QtQuick.Controls.impl 2.12

Switch  {
    id: iControl
    property QtObject pSize: UiTheme.toggleButtons.sizes.medium
    property var pMouseCursor
    property bool pUseShortcutTooltip: false

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)

    Component.onCompleted: {
        if (iControl.pUseShortcutTooltip)
            UiShortcutToolTip.visible = Qt.binding(function() { return (iIndicatorMouseArea.containsMouse && !iIndicatorMouseArea.pressed) })
        else
            UiToolTip.visible = Qt.binding(function() { return (iIndicatorMouseArea.containsMouse && !iIndicatorMouseArea.pressed) })
    }

    padding: 0
    spacing: pSize.spacing
    opacity: enabled ? 1 : 0.4
    indicator: Rectangle {
        id: iSwitchTrack
        x: iControl.text ? iControl.leftPadding : iControl.leftPadding + (iControl.availableWidth - width) / 2
        y: iControl.topPadding + (iControl.availableHeight - height) / 2
        width: iControl.pSize.iconWidth + 6
        height: iControl.pSize.iconHeight + 4
        radius: 4
        color: iControl.checked
               ? (iControl.hovered ? "#8B5CF6" : "#7C3AED")
               : (iControl.hovered ? "#1E1A2A" : "#13111B")
        border.width: 1
        border.color: iControl.checked ? "#9F7AEA" : "#342F46"
        Behavior on color { ColorAnimation { duration: 140; easing.type: Easing.OutCubic } }
        Behavior on border.color { ColorAnimation { duration: 140; easing.type: Easing.OutCubic } }

        Rectangle {
            id: iSwitchThumb
            width: 11
            height: Math.max(8, parent.height - 6)
            radius: 2
            anchors.verticalCenter: parent.verticalCenter
            x: iControl.checked ? (parent.width - width - 3) : 3
            color: iControl.checked ? "#F5F3FF" : "#8F88A6"
            Behavior on x { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
            Rectangle {
                width: 1
                height: 6
                anchors.centerIn: parent
                color: iControl.checked ? "#6D28D9" : "#1B1726"
                opacity: 0.55
            }
        }

        MouseArea {
            id: iIndicatorMouseArea
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: iControl.pMouseCursor
            onPressed: function(mouse) {
                mouse.accepted = false
            }
        }
    }

    contentItem: CheckLabel {
        text: iControl.text
        leftPadding: iControl.indicator.width + iControl.spacing
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignLeft
        font: iControl.pSize.textFont
        color: UiTheme.colors.primary20
        elide: Text.ElideRight
    }
}
