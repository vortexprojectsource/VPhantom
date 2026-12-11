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
    width: 54
    height: 54
    z: 1

    property QtObject pKmmControl: null
    property var pStartingMouse
    property bool pSettingsWindowVisible: false
    property bool pGamepadTabSelected: false
    property bool pEditorWindowGamepadTabSelected: false

    signal settingsBtnClicked(var x, var y)
    signal deleteClicked()

    UiImage {
        id: iBaseRect
        pImageWidth: iRoot.width - 6
        pImageHeight: iRoot.width - 6
        asset: "EditorCancelSkill"
        anchors.centerIn: parent
        property var globalPos

        MouseArea {
            id: iBaseRectMA
            anchors.fill: iBaseRect
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onPressed: function(mouse) {
                iBaseRect.globalPos = iBaseRect.mapToGlobal(0,0)
                if(mouse.button & Qt.RightButton) {
                    Utils.openControlMenu(parent, mouse.x, mouse.y, function() { settingsBtnClicked(iRoot.mapToGlobal(0, 0).x, iRoot.mapToGlobal(0, 0).y + iRoot.height) }, function() { deleteClicked() }, iRoot.Window ? iRoot.Window.window : null)
                    return
                }
                pStartingMouse = { x: mouse.x, y: mouse.y}
            }
            onPositionChanged: function(mouse) {
                if (pStartingMouse !== undefined)
                    fMoveItem(pKmmControl, iRoot.x, iRoot.y, iRoot.width, iRoot.height, pStartingMouse, mouse)
            }
            onReleased: function(mouse) {
                pStartingMouse = undefined

                if ((mouse.button & Qt.LeftButton) &&
                        iBaseRect.mapToGlobal(0,0).x === iBaseRect.globalPos.x &&
                        iBaseRect.mapToGlobal(0,0).y === iBaseRect.globalPos.y) {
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
            cursorShape: containsMouse ? iBaseRectMA.pressed ? Qt.ClosedHandCursor : Qt.PointingHandCursor : Qt.ArrowCursor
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
            if(pEditorWindowGamepadTabSelected) pKmmControl.keyCancel[1] = key
            else pKmmControl.keyCancel[0] = key
        }
        onPEditFieldActiveFocusChanged: {
            if(pEditFieldActiveFocus) {
                kmmBackend.setFocusedVisualItem(iRoot)
            }
        }
    }

    function fLoadControlProp(gamepadTabSelected) {
        iRoot.x = Qt.binding(function() {
            var val = pKmmControl == null ? 0: pKmmControl.cancelX
            return Utils.clampVisualX(Utils.glX() + (val * Utils.glW()) / 100 - (iRoot.width / 2), iRoot.width)
        })
        iRoot.y = Qt.binding(function() {
            var val = pKmmControl == null ? 0: pKmmControl.cancelY
            return Utils.clampVisualY(Utils.glY() + (val * Utils.glH()) / 100 - (iRoot.height / 2), iRoot.height)
        })
        iTextEditField.fSetText(kmmBackend.getKeyList(gamepadTabSelected ? pKmmControl.keyCancel[1] : pKmmControl.keyCancel[0]))
        pEditorWindowGamepadTabSelected = gamepadTabSelected
    }

    function fMoveItem(control, x, y, width, height, startingMouse, currentMouse) {
        var newX = x + currentMouse.x - startingMouse.x
        var newY = y + currentMouse.y - startingMouse.y
        var res = Utils.clampCenterPercent(newX + width / 2, newY + height / 2, width, height)
        control.cancelX = res.xPct
        control.cancelY = res.yPct
    }

    function fInEditableMode() {
        iTextEditField.fInEditableMode()
    }

    function fSetCancelKey(key) {
        iTextEditField.fSetText(kmmBackend.getKeyList(key))
    }

    function fAssignGamepadKey(key) {
        if(!pEditorWindowGamepadTabSelected || !iTextEditField.pEditFieldActiveFocus)
            return

        pKmmControl.keyCancel[1] = key
        fSetCancelKey(key)
    }
}
