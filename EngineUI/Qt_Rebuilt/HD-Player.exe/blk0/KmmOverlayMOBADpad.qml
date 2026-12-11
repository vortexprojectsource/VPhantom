import QtQuick 2.15

Item {
    id: root
    property real controlOpacity: 1.0
    property real pScreenWidth: 1920
    property real pScalingFactor: 1.0

    width: (65 * pScreenWidth) / (pScalingFactor * 1920)
    height: width
    opacity: controlOpacity

    Rectangle {
        anchors.centerIn: parent
        width: parent.width
        height: width
        radius: width * 0.5
        color: "#440B0814"
        border.width: 2
        border.color: "#8B5CF6"

        Rectangle {
            anchors.centerIn: parent
            width: parent.width * 0.62
            height: width
            radius: width * 0.5
            color: "transparent"
            border.width: 1
            border.color: "#66C4B5FD"
        }

        Rectangle {
            anchors.centerIn: parent
            width: Math.max(10, Math.round(parent.width * 0.24))
            height: width
            radius: width * 0.5
            color: "#AA8B5CF6"
            border.width: 1.5
            border.color: "#EDE9FE"
        }
    }
}
