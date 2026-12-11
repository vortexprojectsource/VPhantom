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
    property string toolTipText: ""
    property var shortcutMap: {[]}

    width: Math.min(280, toolTipRect.implicitWidth + 2 * toolTipShadowContainer.shadowThickness)
    height: toolTipRect.implicitHeight + 2 * toolTipShadowContainer.shadowThickness
    color: "transparent"
    flags: Qt.ToolTip | Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint | Qt.NoFocus

    UiShadowContainer {
        id: toolTipShadowContainer
        glowRadius: 3
        cornerRadius: 7
        UiRowLayout {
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
            spacing: 7
            Text {
                visible: toolTipText !== ""
                text: toolTipText
                color: "#F3F0FA"
                font: UiTheme.fonts.bodyExtraSmall
            }
            Repeater {
                model: shortcutMap
                delegate: Component {
                    UiRowLayout {
                        visible: fGetCombo(modelData) !== "" || (modelData.text !== undefined && modelData.text !== "")
                        spacing: 5
                        color: "transparent"
                        Text {
                            visible: text !== ""
                            text: modelData.text !== undefined ? modelData.text : ""
                            color: "#D8D2E8"
                            font: UiTheme.fonts.bodyExtraSmall
                        }
                        Rectangle {
                            visible: fGetCombo(modelData) !== ""
                            implicitWidth: iShortcutKeyTxt.implicitWidth + 10
                            implicitHeight: 18
                            radius: 4
                            color: "#1E192D"
                            border.width: 1
                            border.color: "#362D50"
                            Text {
                                id: iShortcutKeyTxt
                                anchors.centerIn: parent
                                text: fGetCombo(modelData)
                                color: "#BEB5D8"
                                font.family: UiTheme.fonts.bodySmallest.family
                                font.pixelSize: 10
                                font.weight: Font.DemiBold
                            }
                        }
                    }
                }
            }
        }
    }

    function fGetCombo(modelData) {
        var val = modelData.value !== undefined ? modelData.value : ""
        if (val === "")
            return ""
        return plrBackend.getDisplayComboFromNameCombo(uiBackend.confGetString("bst.shortcut." + val))
    }

    function fGetText(modelData) {
        var finalText = (modelData.text !== undefined ? modelData.text : "")
        var shortcut = fGetCombo(modelData)
        if (shortcut === "")
            return finalText
        return finalText + (finalText !== "" ? " " : "") + "(" + shortcut + ")"
    }
}
