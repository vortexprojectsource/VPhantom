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

Window {
    property string pToastMessage: ""
    property alias pToastTimer: iToastPopupTimer

    width: iToastContentRow.implicitWidth
    height: iToastContentRow.implicitHeight
    color: "transparent"
    flags: Qt.Tool | Qt.FramelessWindowHint | Qt.WindowDoesNotAcceptFocus
    screen: transientParent.screen

    property alias pBackground: iToastContentRow

    UiRowLayout {
        id: iToastContentRow
        color: "#120E1C"
        border.width: 1
        border.color: "#27203B"
        radius: 8
        spacing: 12
        leftPadding: 18
        rightPadding: 18
        topPadding: 9
        bottomPadding: 9

        Text {
            id: iToastText
            text: pToastMessage
            color: UiTheme.colors.primary10
            font: UiTheme.fonts.bodyLarge
        }

        UiImageButton {
            visible: false
            asset: "CloseIcon"
            pImageWidth: 14
            pImageHeight: 14
            onClicked: fClosePopup()
        }
    }

    Timer {
        id:iToastPopupTimer
        repeat: false
        interval: 2000
        running: false
        onTriggered: fClosePopup()
    }

    function fShowMessage({widthOffset = (iAppwin.pSidebarWidth - adsBackend.pExtendedBannerAdWidth)/2, verticalOffsetRatio = 0.85} = {}) {
        this.x = this.transientParent.x + (this.transientParent.width - this.width)/2 - widthOffset
        this.y = this.transientParent.y + this.transientParent.height * verticalOffsetRatio
        this.show()
        iToastPopupTimer.start()
    }

    function fClosePopup() {
        iToastPopupTimer.stop()
        this.close()
        this.destroy()
    }
}
