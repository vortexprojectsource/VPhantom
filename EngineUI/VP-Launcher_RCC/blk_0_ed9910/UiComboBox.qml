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
import QtQuick.Controls 2.15

ComboBox {
    id: iControl

    property QtObject pSize
    property QtObject pColor: UiTheme.comboBoxes.colors.accent
    property QtObject pColorState: pErrorState ? pColor.error : hovered ? pColor.hover : pColor.normal

    property real pMaxDropDownHeight: iControl.pSize.maxDropDownHeight
    property string pVisibilityRole: ""
    property bool pErrorState: false
    property real pContentRightPadding: 0

    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: pSize.height

    leftPadding: 0
    rightPadding: pSize.indicatorWidth

    Connections {
        target: uiBackend
        function onFlickableMovingChanged() {
            if (uiBackend.pFlickableMoving && popup.opened)
                popup.close()
        }
    }

    indicator: Rectangle {
        implicitWidth: iControl.pSize.indicatorWidth
        height: parent.height - 2
        anchors.right: parent.right
        anchors.rightMargin: 1
        anchors.verticalCenter: parent.verticalCenter
        radius: 6
        color: "transparent"
        UiImage {
            anchors.centerIn: parent
            pImageWidth: iControl.pSize.indicatorImageWidth
            pImageHeight: iControl.pSize.indicatorImageHeight
            asset: iControl.pSize.indicatorAsset + (iControl.hovered ? "_hover" : "")
        }
    }

    contentItem: UiTextField {
        pSize: iControl.pSize.textField
        pColor: iControl.pColor.textField
        pColorState: iControl.hovered ? pColor.hover : pColor.normal
        rightPadding: pContentRightPadding
        text: iControl.editable ? iControl.editText : iControl.displayText
        enabled: iControl.editable
        autoScroll: iControl.editable
        readOnly: iControl.down
        inputMethodHints: iControl.inputMethodHints
        validator: iControl.validator
        selectByMouse: iControl.selectTextByMouse

        background: Rectangle {
            color: "transparent"
        }

        onEditingFinished: {
            iControl.accepted()
        }
    }

    background: Rectangle {
        color: iControl.pColorState.background
        radius: 6
        border.width: 1
        border.color: iControl.pColorState.border
        Behavior on border.color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }
        Behavior on color { ColorAnimation { duration: 130; easing.type: Easing.OutCubic } }
    }

    delegate: ItemDelegate {
        visible: true
        width: ListView.view.width
        height: (iControl.pVisibilityRole === "" || (Array.isArray(iControl.model) ? modelData[iControl.pVisibilityRole] : model[iControl.pVisibilityRole])) ? iControl.pSize.height : 0
        leftPadding: iControl.contentItem.leftPadding
        rightPadding: iControl.contentItem.rightPadding
        topPadding: iControl.contentItem.topPadding
        bottomPadding: iControl.contentItem.bottomPadding
        text: iControl.textRole ? (Array.isArray(iControl.model) ? modelData[iControl.textRole] : model[iControl.textRole]) : modelData
        palette.text: iControl.contentItem.pColor.normal.textColor
        palette.highlightedText: iControl.contentItem.pColor.active.textColor
        font: iControl.contentItem.font
        highlighted: iControl.highlightedIndex === index
        hoverEnabled: iControl.hoverEnabled

        background: Rectangle {
            radius: 4
            color: highlighted ? iControl.pColor.dropDownHighlight :
                                 iControl.currentIndex === index ? iControl.pColor.dropDownSelection : "transparent"
            Behavior on color { ColorAnimation { duration: 100; easing.type: Easing.OutCubic } }
        }
    }

    popup: Popup {
        y: iControl.height + 2
        width: iControl.width
        height: Math.min(contentItem.contentHeight, iControl.pMaxDropDownHeight, iControl.Window.height)
        padding: 1
        enter: Transition {
            NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; duration: 130; easing.type: Easing.OutCubic }
        }
        exit: Transition {
            NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; duration: 90; easing.type: Easing.OutCubic }
        }

        contentItem: ListView {
            clip: true
            model: iControl.delegateModel
            currentIndex: iControl.highlightedIndex
            highlightMoveDuration: 0
            onModelChanged: {
                if(model)
                    positionViewAtIndex(iControl.currentIndex, ListView.Center)
            }

            ScrollBar.vertical: UiScrollBar {
                policy: parent.contentHeight > parent.height ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
            }
        }

        background: Rectangle {
            color: iControl.pColor.normal.background
            radius: 7
            border.width: 1
            border.color: iControl.pColor.normal.border
        }
    }
}
