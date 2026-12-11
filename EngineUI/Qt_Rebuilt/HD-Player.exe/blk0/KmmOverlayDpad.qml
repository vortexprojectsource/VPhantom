import QtQuick 2.15
import QtQuick.Layouts 1.15
import "KmmUtils.js" as Utils

Item {
    id: root
    property string pKeyUpText
    property string pKeyLeftText
    property string pKeyRightText
    property string pKeyDownText
    property real controlOpacity: 1.0
    property real pScreenWidth: 1920
    property real pScalingFactor: 1.0
    property real pUnitSize: Math.max(24, (27 * pScreenWidth) / (pScalingFactor * 1920))

    width: Math.round((102 * pScreenWidth) / (pScalingFactor * 1920))
    height: width

    component DpadKeyCap: Rectangle {
        property string keyText: ""
        property string fallbackArrow: ""
        readonly property bool isArrow: keyText === "Up" || keyText === "Down" || keyText === "Left" || keyText === "Right"
        readonly property string resolvedText: isArrow ? fallbackArrow
            : (Utils.keysTranslationMap[keyText] !== undefined ? Utils.keysTranslationMap[keyText] : keyText)

        width: resolvedText.length <= 1 ? root.pUnitSize : Math.max(root.pUnitSize, iTxt.implicitWidth + 14)
        height: root.pUnitSize
        radius: 6
        color: "#E30B0814"
        opacity: root.controlOpacity
        visible: keyText !== ""
        border.width: 1.5
        border.color: "#8B5CF6"

        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.leftMargin: 4
            anchors.rightMargin: 4
            anchors.topMargin: 2
            height: 1
            color: "#4CDDD6FE"
        }

        Text {
            id: iTxt
            anchors.centerIn: parent
            text: parent.resolvedText
            font.family: UiTheme.fonts.buttonSmall.family
            font.pixelSize: Math.round(root.pUnitSize * (parent.resolvedText.length <= 1 ? 0.46 : 0.36))
            font.weight: Font.DemiBold
            color: parent.isArrow ? "#C4B5FD" : "#F5F3FF"
        }
    }

    // Obsidian tactical movement compass ring
    Rectangle {
        id: dpadRing
        anchors.centerIn: parent
        width: Math.round(parent.width * 0.72)
        height: width
        radius: width * 0.5
        color: "#380B0814"
        border.width: 1.5
        border.color: "#668B5CF6"
        opacity: root.controlOpacity

        Rectangle {
            anchors.centerIn: parent
            width: Math.max(6, Math.round(root.pUnitSize * 0.26))
            height: width
            radius: width * 0.5
            color: "#888B5CF6"
            border.width: 1
            border.color: "#C4B5FD"
        }
    }

    DpadKeyCap {
        keyText: root.pKeyUpText
        fallbackArrow: "\u25B2"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
    }
    DpadKeyCap {
        keyText: root.pKeyLeftText
        fallbackArrow: "\u25C4"
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
    }
    DpadKeyCap {
        keyText: root.pKeyRightText
        fallbackArrow: "\u25BA"
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
    }
    DpadKeyCap {
        keyText: root.pKeyDownText
        fallbackArrow: "\u25BC"
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter
    }
}
