/*
 * Copyright (C) 2020-2021 BlueStack Systems, Inc.
 * All Rights Reserved
 *
 * THIS IS UNPUBLISHED PROPRIETARY SOURCE CODE OF BLUESTACK SYSTEMS, INC.
 * The copyright notice above does not evidence any actual or intended
 * publication of such source code.
 */

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15
import UiToolTipControl 1.0

Window {
    id: iAppInstancewin
    width: 422
    height: iNewInstanceSelectorLayout.implicitHeight
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"
    screen: transientParent.screen

    signal newInstanceWindowClosed()

    property var pCloneInstanceWindow
    property var pImageSelectorWindow
    function fCreateNewFreshInstance() {
        var component = Qt.createComponent("MimImageSelectorWindow.qml");
        pImageSelectorWindow = component.createObject(iAppwin);
        if (pImageSelectorWindow !== null) {
            pImageSelectorWindow.imageSelectorWindowClosed.connect(fCloseImageSelectorWindow);
            iAppInstancewin.hide();
            pImageSelectorWindow.show();
        }
    }

    function fCreateNewCloneInstance() {
        var component = Qt.createComponent("MimCreateCloneInstanceWindow.qml");
        pCloneInstanceWindow = component.createObject(iAppwin);
        if (pCloneInstanceWindow !== null) {
            iAppInstancewin.hide()
            pCloneInstanceWindow.cloneInstanceWindowClosed.connect(fCloseCloneInstanceWindow);
            pCloneInstanceWindow.show();
        }
    }
    function fCloseImageSelectorWindow(){
        if(pImageSelectorWindow !== null){
            pImageSelectorWindow.close()
        }
        fCloseCurrentWindow()
    }
    function fCloseCloneInstanceWindow(){
        if(pCloneInstanceWindow !== null){
            pCloneInstanceWindow.close()
        }
        fCloseCurrentWindow()
    }

    function fCloseCurrentWindow(){
        iAppInstancewin.close()
        newInstanceWindowClosed()
    }

    UiColumnLayout {
        id: iNewInstanceSelectorLayout
        anchors.left: parent.left
        anchors.right: parent.right
        color: "#0E0B16"
        radius: 10
        clip: true
        border.color: "#241E35"
        border.width: 1
        leftPadding: 14
        rightPadding: 14
        topPadding: 12
        bottomPadding: 14
        spacing: 8
        UiRowLayout {
            Layout.fillWidth: true
            color: "transparent"
            leftPadding: 4
            rightPadding: 2
            Text {
                text: qsTranslate("QObject", "New instance")
                color: UiTheme.colors.primary10
                font: UiTheme.fonts.titleMedium
            }
            UiImageButton {
                asset: "TitlebarClose"
                UiToolTip.text: qsTranslate("QObject", "Close")
                pImageWidth: 28
                pImageHeight: 28
                Layout.alignment: Qt.AlignRight
                onClicked: fCloseCurrentWindow()
            }
        }
        UiRowLayout {
            id: iFreshInstance
            Layout.fillWidth: true
            padding: 12
            radius: 8
            spacing: 14
            pMouseArea {
                enabled: true
                anchors.fill: iFreshInstance
                cursorShape: Qt.PointingHandCursor
                hoverEnabled: true
                onClicked: {
                    fCreateNewFreshInstance()
                }
            }
            color: pMouseArea.containsMouse ? "#191427" : "#130F1D"
            border.width: 1
            border.color: pMouseArea.containsMouse ? "#352B4F" : "#221C33"
            UiImage {
                asset: "FreshInstance"
                pImageWidth: 48
                pImageHeight: 48
            }
            UiColumnLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignLeft
                spacing: 4
                Text {
                    Layout.fillWidth: true
                    text: qsTranslate("QObject", "Fresh Instance")
                    font: UiTheme.fonts.bodyLarge
                    color: UiTheme.colors.primary10
                    wrapMode: Text.Wrap
                }
                Text {
                    Layout.fillWidth: true
                    text: qsTranslate("QObject", "You will have to login again and install everything.")
                    font:UiTheme.fonts.bodySmall
                    color: UiTheme.colors.primary20
                    wrapMode: Text.Wrap
                }
            }
            UiImage {
                asset: "RightArrow"
                pImageWidth: 16
                pImageHeight: 16
                Layout.alignment: Qt.AlignRight
            }
        }
        UiRowLayout {
            id: iCloneInstance
            Layout.fillWidth: true
            padding: 12
            radius: 8
            spacing: 14
            pMouseArea {
                enabled: true
                anchors.fill: iCloneInstance
                cursorShape: Qt.PointingHandCursor
                hoverEnabled: true
                onClicked: {
                    fCreateNewCloneInstance()
                }
            }
            color: pMouseArea.containsMouse ? "#191427" : "#130F1D"
            border.width: 1
            border.color: pMouseArea.containsMouse ? "#352B4F" : "#221C33"
            UiImage {
                asset: "ClonedInstance"
                pImageWidth: 48
                pImageHeight: 48
            }
            UiColumnLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignLeft
                spacing: 4
                Text {
                    Layout.fillWidth: true
                    text: qsTranslate("QObject", "Clone Instance")
                    font: UiTheme.fonts.bodyLarge
                    color: UiTheme.colors.primary10
                    wrapMode: Text.Wrap
                }
                Text {
                    Layout.fillWidth: true
                    text: qsTranslate("QObject", "The chosen instance will be duplicated")
                    font:UiTheme.fonts.bodySmall
                    color: UiTheme.colors.primary20
                    wrapMode: Text.Wrap
                }
            }
            UiImage {
                asset: "RightArrow"
                pImageWidth: 16
                pImageHeight: 16
                Layout.alignment: Qt.AlignRight
            }
        }
    }
}
