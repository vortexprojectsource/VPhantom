import QtQuick 2.15
import QtQuick.Layouts 1.15
import "KmmUtils.js" as Utils

Item {
    id: root
    property string pKeyText
    property string pKeyUpText
    property string pKeyLeftText
    property string pKeyRightText
    property string pKeyDownText
    property real controlOpacity: 1.0
    property real pScreenWidth: 1920
    property real pScalingFactor: 1.0
    property real pUnitSize: Math.max(24, (27 * pScreenWidth) / (pScalingFactor * 1920))

    width: Math.round(((pKeyText === "" ? 96 : 34) * pScreenWidth) / (pScalingFactor * 1920))
    height: width

    component FreeKeyCap: Rectangle {
        property string keyText: ""
        property string fallbackArrow: ""
        readonly property bool isArrow: keyText === "Up" || keyText === "Down" || keyText === "Left" || keyText === "Right"
        readonly property string resolvedText: isArrow ? fallbackArrow
            : (Utils.keysTranslationMap[keyText] !== undefined ? Utils.keysTranslationMap[keyText] : keyText)

        width: resolvedText.length <= 1 ? root.pUnitSize : Math.max(root.pUnitSize, iKeyLabel.implicitWidth + 14)
        height: root.pUnitSize
        radius: 6
        color: "#E30B0814"
        opacity: root.controlOpacity
        visible: keyText !== ""
        border.width: 1.5
        border.color: "#8B5CF6"

        Text {
            id: iKeyLabel
            anchors.centerIn: parent
            text: parent.resolvedText
            font.family: UiTheme.fonts.buttonSmall.family
            font.pixelSize: Math.round(root.pUnitSize * (parent.resolvedText.length <= 1 ? 0.45 : 0.35))
            font.weight: Font.DemiBold
            color: parent.isArrow ? "#C4B5FD" : "#F5F3FF"
        }
    }

    // Center Free-Look badge (either single eye hotkey or eye compass cluster)
    Rectangle {
        id: iCenterBadge
        anchors.centerIn: parent
        width: pKeyText === "" ? Math.round(root.width * 0.66) : Math.max(root.pUnitSize, iCenterTxt.implicitWidth + 14)
        height: pKeyText === "" ? width : root.pUnitSize
        radius: pKeyText === "" ? width * 0.5 : 6
        color: pKeyText === "" ? "#440B0814" : "#E30B0814"
        border.width: 1.5
        border.color: pKeyText === "" ? "#778B5CF6" : "#8B5CF6"
        opacity: root.controlOpacity

        // Free-look eye glyph when using 4-key cluster
        Item {
            visible: root.pKeyText === ""
            anchors.centerIn: parent
            width: Math.round(root.pUnitSize * 0.72)
            height: Math.round(root.pUnitSize * 0.44)
            Rectangle {
                anchors.fill: parent
                radius: height * 0.5
                color: "transparent"
                border.width: 1.5
                border.color: "#C4B5FD"
            }
            Rectangle {
                anchors.centerIn: parent
                width: Math.max(6, Math.round(parent.height * 0.46))
                height: width
                radius: width * 0.5
                color: "#8B5CF6"
            }
        }

        Text {
            id: iCenterTxt
            visible: root.pKeyText !== ""
            anchors.centerIn: parent
            text: Utils.keysTranslationMap[root.pKeyText] !== undefined ? Utils.keysTranslationMap[root.pKeyText] : root.pKeyText
            font.family: UiTheme.fonts.buttonSmall.family
            font.pixelSize: Math.round(root.pUnitSize * 0.44)
            font.weight: Font.DemiBold
            color: "#F5F3FF"
        }
    }

    Item {
        anchors.fill: parent
        visible: root.pKeyText === ""

        FreeKeyCap {
            keyText: root.pKeyUpText
            fallbackArrow: "\u25B2"
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
        }
        FreeKeyCap {
            keyText: root.pKeyLeftText
            fallbackArrow: "\u25C4"
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
        }
        FreeKeyCap {
            keyText: root.pKeyRightText
            fallbackArrow: "\u25BA"
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
        }
        FreeKeyCap {
            keyText: root.pKeyDownText
            fallbackArrow: "\u25BC"
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}
