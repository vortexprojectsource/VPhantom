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
import QtQuick.Controls 2.15

import UiToolTipControl 1.0

import "KmmUtils.js" as Utils

Item {
    id: iRoot
    width: 36
    height: 36
    z: 1

    property QtObject pKmmControl: null
    property var pStartingMouse
    property bool pSettingsWindowVisible: false

    signal settingsBtnClicked(var x, var y)
    signal deleteClicked()

    UiImage {
        id: iBaseImg
        asset: "EditorMobaHero"
        pImageWidth: iRoot.width - 6
        pImageHeight: iRoot.width - 6
        anchors.centerIn: parent
        property var globalPos

        MouseArea {
            id: iBaseRectMA
            anchors.fill: iBaseImg
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onPressed: function(mouse) {
                iBaseImg.globalPos = iBaseImg.mapToGlobal(0,0)
                if(mouse.button & Qt.RightButton) {
                    Utils.openControlMenu(parent, mouse.x, mouse.y, function() { settingsBtnClicked(iRoot.mapToGlobal(0, 0).x, iRoot.mapToGlobal(0, 0).y + iRoot.height) }, function() { deleteClicked() }, iRoot.Window ? iRoot.Window.window : null)
                    return
                }
                pStartingMouse = { x: mouse.x, y: mouse.y}
            }
            onPositionChanged: function(mouse) {
                if (pStartingMouse !== undefined)
                    fMoveItem(pStartingMouse, mouse)
            }
            onReleased: {
                pStartingMouse = undefined
                kmmBackend.setMOBASkillOriginCoordinates(pKmmControl.originX, pKmmControl.originY)
            }
        }
    }

    Rectangle {
        id: iBtnRect
        anchors.fill: parent
        color: "#00000000"

        MouseArea {
            id: iBtnMouseArea
            anchors.fill: iBtnRect
            hoverEnabled: true
            propagateComposedEvents: true
            onPressed: mouse.accepted = false
            cursorShape: (containsMouse && uiBackend.isTransparentClickAccepted(iBaseImg.source, iBaseImg.width, iBaseImg.height, mouseX, mouseY)) ?
                             iBaseImg.pControlPressed ? Qt.ClosedHandCursor : Qt.PointingHandCursor :
                             Qt.ArrowCursor

            UiImageButton {
                id: iDeleteBtn
                asset: "VerySmallClose"
                pImageWidth: 10
                pImageHeight: 10
                anchors.top: iBtnMouseArea.top
                anchors.right: iBtnMouseArea.right
                onClicked: deleteClicked()
                visible: false
                enabled: false
            }
            UiImageButton {
                id: iSettingsBtn
                asset: "VerySmallSettings"
                pImageWidth: 10
                pImageHeight: 10
                anchors.left: iBtnMouseArea.left
                anchors.bottom: iBtnMouseArea.bottom
                visible: false
                enabled: false
                UiToolTip.text: qsTranslate("QObject", "Settings")
                onClicked: settingsBtnClicked(iRoot.mapToGlobal(0, 0).x, iRoot.mapToGlobal(0, 0).y + iRoot.height)
            }
        }
    }

    function fMoveItem(startingMouse, currentMouse) {
        var newX = iRoot.x + currentMouse.x - startingMouse.x
        var newY = iRoot.y + currentMouse.y - startingMouse.y
        var res = Utils.clampCenterPercent(newX + iRoot.width / 2, newY + iRoot.height / 2, iRoot.width, iRoot.height)
        pKmmControl.originX = res.xPct
        pKmmControl.originY = res.yPct
    }

    function fLoadControlProp(gamepadTabSelected) {
        iRoot.x = Qt.binding(function() {
            var val = pKmmControl == null ? 0: pKmmControl.originX
            return Utils.clampVisualX(Utils.glX() + (val * Utils.glW()) / 100 - (iRoot.width / 2), iRoot.width)
        })
        iRoot.y = Qt.binding(function() {
            var val = pKmmControl == null ? 0: pKmmControl.originY
            return Utils.clampVisualY(Utils.glY() + (val * Utils.glH()) / 100 - (iRoot.height / 2), iRoot.height)
        })
    }
}
