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
import QtQuick.Controls.Basic.impl

ProgressBar {
    id: iControl

    property color backgroundColor: UiTheme.colors.overLayTint
    property color progressColor: UiTheme.colors.accentNormal

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: 6

    background: Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: iControl.backgroundColor
    }

    contentItem: Item {
        implicitHeight: iControl.height
        Rectangle {
            width: iControl.indeterminate ? parent.width * 0.35 : (iControl.visualPosition * parent.width)
            height: parent.height
            radius: height / 2
            color: iControl.progressColor
            Behavior on width { NumberAnimation { duration: 100; easing.type: Easing.OutCubic } }
        }
    }
}
