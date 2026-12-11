import QtQuick 2.15
import QtQuick.Layouts 1.15
import "KmmUtils.js" as Utils

Item {
    id: root
    property string pKeyText
    property real controlOpacity: 1.0
    property real pScreenWidth: 1920
    property real pScalingFactor: 1.0
    property real pUnitSize: Math.max(24, (28 * pScreenWidth) / (pScalingFactor * 1920))

    readonly property bool isMouseKey: pKeyText === "MouseLButton" || pKeyText === "MouseRButton" || pKeyText === "MouseMButton"
    readonly property bool isArrowKey: pKeyText === "Up" || pKeyText === "Down" || pKeyText === "Left" || pKeyText === "Right"
    readonly property string arrowGlyph: pKeyText === "Up" ? "\u25B2"
                                     : pKeyText === "Down" ? "\u25BC"
                                     : pKeyText === "Left" ? "\u25C4"
                                     : pKeyText === "Right" ? "\u25BA" : ""
    readonly property string displayLabel: Utils.keysTranslationMap[pKeyText] !== undefined
                                           ? Utils.keysTranslationMap[pKeyText]
                                           : (pKeyText === "Space" ? "SPC"
                                           : (pKeyText === "Tab" ? "TAB"
                                           : (pKeyText === "Shift" ? "SHF"
                                           : (pKeyText === "Ctrl" ? "CTL"
                                           : pKeyText))))

    width: iBadge.width
    height: iBadge.height

    Rectangle {
        id: iBadge
        width: isMouseKey ? Math.round(pUnitSize * 1.1)
             : (isArrowKey ? pUnitSize
             : (displayLabel.length <= 1 ? pUnitSize : Math.max(pUnitSize, iKeyTxt.implicitWidth + 14)))
        height: pUnitSize
        radius: isMouseKey ? 8 : 6
        color: "#E00B0814"
        opacity: controlOpacity
        border.width: 1.5
        border.color: "#8B5CF6"

        // Top keycap specular edge
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.leftMargin: 4
            anchors.rightMargin: 4
            anchors.topMargin: 2
            height: 1
            radius: 0.5
            color: "#55DDD6FE"
        }

        // Vector miniature mouse icon when MouseL/R/MButton
        Item {
            visible: root.isMouseKey
            anchors.centerIn: parent
            width: Math.round(root.pUnitSize * 0.52)
            height: Math.round(root.pUnitSize * 0.68)

            Rectangle {
                anchors.fill: parent
                radius: width * 0.45
                color: "#1B152B"
                border.width: 1.2
                border.color: "#C4B5FD"
            }
            // Left click sector
            Rectangle {
                visible: root.pKeyText === "MouseLButton"
                x: 1
                y: 1
                width: parent.width * 0.5 - 1
                height: parent.height * 0.48
                radius: 3
                color: "#8B5CF6"
            }
            // Right click sector
            Rectangle {
                visible: root.pKeyText === "MouseRButton"
                x: parent.width * 0.5
                y: 1
                width: parent.width * 0.5 - 1
                height: parent.height * 0.48
                radius: 3
                color: "#8B5CF6"
            }
            // Middle wheel accent
            Rectangle {
                anchors.horizontalCenter: parent.horizontalCenter
                y: Math.round(parent.height * 0.16)
                width: 2.5
                height: Math.round(parent.height * 0.22)
                radius: 1.2
                color: root.pKeyText === "MouseMButton" ? "#A78BFA" : "#DDD6FE"
            }
            // Horizontal divider
            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                y: Math.round(parent.height * 0.48)
                height: 1
                color: "#66C4B5FD"
            }
        }

        // Vector directional glyph OR crisp keycap text
        Text {
            id: iKeyTxt
            visible: !root.isMouseKey
            anchors.centerIn: parent
            text: root.isArrowKey ? root.arrowGlyph : root.displayLabel
            font.family: UiTheme.fonts.buttonSmall.family
            font.pixelSize: Math.round(root.pUnitSize * (root.isArrowKey ? 0.42 : (root.displayLabel.length <= 2 ? 0.46 : 0.36)))
            font.weight: Font.DemiBold
            color: root.isArrowKey ? "#C4B5FD" : "#F5F3FF"
        }
    }
}
