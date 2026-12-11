import QtQuick 2.15
import QtQuick.Layouts 1.15
import "KmmUtils.js" as Utils

Item {
    id: root
    property string pKeyClockwiseText
    property string pKeyCounterClockwiseText
    property real pRadius: 6
    property real pScreenWidth: 1920
    property real pScalingFactor: 1.0
    property real pUnitSize: Math.max(24, (27 * pScreenWidth) / (pScalingFactor * 1920))
    property real controlOpacity: 1.0

    width: pUnitSize + pRadius * (plrBackend.glWinRect[2] / 100)
    height: Math.max(pUnitSize + 8, width / 2)

    component RotateKeyCap: Rectangle {
        property string keyText: ""
        property string subGlyph: ""
        readonly property string label: Utils.keysTranslationMap[keyText] !== undefined ? Utils.keysTranslationMap[keyText] : keyText
        width: label.length <= 1 ? root.pUnitSize : Math.max(root.pUnitSize, iKey.implicitWidth + 14)
        height: root.pUnitSize
        radius: 6
        color: "#E30B0814"
        opacity: root.controlOpacity
        visible: keyText !== ""
        border.width: 1.5
        border.color: "#8B5CF6"
        Text {
            id: iKey
            anchors.centerIn: parent
            text: parent.label
            font.family: UiTheme.fonts.buttonSmall.family
            font.pixelSize: Math.round(root.pUnitSize * (parent.label.length <= 1 ? 0.45 : 0.35))
            font.weight: Font.DemiBold
            color: "#F5F3FF"
        }
    }

    Rectangle {
        anchors.centerIn: parent
        width: Math.max(20, root.width - root.pUnitSize)
        height: 2
        radius: 1
        color: "#558B5CF6"
        opacity: root.controlOpacity
    }

    RotateKeyCap {
        keyText: root.pKeyCounterClockwiseText
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
    }
    RotateKeyCap {
        keyText: root.pKeyClockwiseText
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
    }
}
