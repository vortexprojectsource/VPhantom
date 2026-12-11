import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15

import UiToolTipControl 1.0
import "KmmUtils.js" as Utils

UiRowLayout {
    id: palletteItem

    property string componentFile: "KmmEditor" + type + ".qml"
    property string dragImage: "qrcAssets/" + image + ".svg"

    leftPadding: 10
    rightPadding: 8
    topPadding: 0
    bottomPadding: 0
    spacing: 8
    radius: 8
    color: pMouseArea.containsMouse ? "#1B162B" : "#14101F"
    border.width: 1
    border.color: pMouseArea.containsMouse ? "#7C3AED" : "#241E35"
    Behavior on color { ColorAnimation { duration: 110; easing.type: Easing.OutCubic } }
    Behavior on border.color { ColorAnimation { duration: 110; easing.type: Easing.OutCubic } }

    UiImage {
        asset: image
        pImageWidth: 16
        pImageHeight: 16
        opacity: pMouseArea.containsMouse ? 1.0 : 0.85
        Layout.alignment: Qt.AlignVCenter
    }
    Text {
        id: iText
        text: label
        Layout.fillWidth: true
        Layout.alignment: Qt.AlignVCenter
        maximumLineCount: 1
        elide: Text.ElideRight
        horizontalAlignment: Text.AlignLeft
        font: UiTheme.fonts.bodyExtraSmall
        color: pMouseArea.containsMouse ? "#FFFFFF" : "#D5D0E4"
    }

    pMouseArea {
        enabled: true
        anchors.fill: palletteItem
        hoverEnabled: true
        cursorShape: Qt.OpenHandCursor
        preventStealing: true
        onPressed: function(mouse) {
            palletteItem.pMouseArea.cursorShape = Qt.ClosedHandCursor
            Utils.startDrag(mouse, type);
        }
        onPositionChanged: function(mouse) {
            Utils.continueDrag(mouse, type);
        }
        onReleased: function(mouse) {
            palletteItem.pMouseArea.cursorShape = Qt.OpenHandCursor
            Utils.endDrag(mouse, type);
        }
    }
}
