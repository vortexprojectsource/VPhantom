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
    width: 42
    height: 42
    z: 1

    property QtObject pKmmControl: null
    property var pStartingMouse
    property bool pSettingsWindowVisible: false
    property bool pEditorWindowGamepadTabSelected: false

    signal settingsBtnClicked(var x, var y)
    signal deleteClicked()

    UiImage {
        id: iBaseImg
        asset: "EditorFreeLookMouse"
        pImageWidth: iRoot.width
        pImageHeight: iRoot.width
        anchors.centerIn: parent

        property var globalPos

        MouseArea {
            id: iBaseImgMA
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
                if(pStartingMouse !== undefined)
                    fMoveItem(pStartingMouse, mouse)
            }
            onReleased: function(mouse) {
                pStartingMouse = undefined
                if ((mouse.button & Qt.LeftButton) &&
                        iBaseImg.mapToGlobal(0,0).x === iBaseImg.globalPos.x &&
                        iBaseImg.mapToGlobal(0,0).y === iBaseImg.globalPos.y) {
                    iTextEditField.fInEditableMode()
                }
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
            cursorShape: containsMouse ? iBaseImgMA.pressed ? Qt.ClosedHandCursor : Qt.PointingHandCursor : Qt.ArrowCursor
            onPressed: mouse.accepted = false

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

    KmmEditorTextEditBox {
        id: iTextEditField
        anchors.centerIn: parent
        onUpdateKey: function(key) {
            if(pEditorWindowGamepadTabSelected) pKmmControl.keyLookAround[1] = key
            else pKmmControl.keyLookAround[0] = key
        }
        onPEditFieldActiveFocusChanged: if(pEditFieldActiveFocus) kmmBackend.setFocusedVisualItem(iRoot)
    }

    function fMoveItem(startingMouse, currentMouse) {
        var newX = iRoot.x + currentMouse.x - startingMouse.x
        var newY = iRoot.y + currentMouse.y - startingMouse.y
        var res = Utils.clampCenterPercent(newX + iRoot.width / 2, newY + iRoot.height / 2, iRoot.width, iRoot.height)
        pKmmControl.lookAroundX = res.xPct
        pKmmControl.lookAroundY = res.yPct
    }

    function fLoadControlProp(gamepadTabSelected) {
        iRoot.x = Qt.binding(function() {
            var val = pKmmControl == null ? 0: pKmmControl.lookAroundX
            return Utils.clampVisualX(Utils.glX() + (val * Utils.glW()) / 100 - (iRoot.width / 2), iRoot.width)
        })
        iRoot.y = Qt.binding(function() {
            var val = pKmmControl == null ? 0: pKmmControl.lookAroundY
            return Utils.clampVisualY(Utils.glY() + (val * Utils.glH()) / 100 - (iRoot.height / 2), iRoot.height)
        })
        iTextEditField.fSetText(kmmBackend.getKeyList(gamepadTabSelected ? pKmmControl.keyLookAround[1] : pKmmControl.keyLookAround[0]))
        pEditorWindowGamepadTabSelected = gamepadTabSelected
    }

    function fInEditableMode() {
        iTextEditField.fInEditableMode()
    }

    function fSetLookAroundKey(key) {
        iTextEditField.fSetText(kmmBackend.getKeyList(key))
    }

    function fAssignGamepadKey(key) {
        if(!pEditorWindowGamepadTabSelected || !iTextEditField.pEditFieldActiveFocus)
            return

        pKmmControl.keyLookAround[1] = key
        fSetLookAroundKey(key)
    }
}
