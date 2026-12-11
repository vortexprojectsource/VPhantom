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
import UiAndroidImageTrait 1.0
import UiToolTipControl 1.0

Item {
    property var pInstanceModel: null

    property var pVmName: ""
    signal deleteMasterInstanceWindowClosed()

    Window {
        id: iDeleteMasterInstance
        width: iDeleteMasterInstanceLayout.width
        height: iDeleteMasterInstanceLayout.implicitHeight
        visible: true
        modality: Qt.ApplicationModal
        flags: Qt.Window | Qt.FramelessWindowHint
        color: "transparent"
        screen: transientParent.screen

        UiColumnLayout {
            id: iDeleteMasterInstanceLayout
            width: 380
            color: "#0E0B16"
            radius: 10
            border.color: "#241E35"
            border.width: 1
            padding: 20
            spacing: 12
            UiRowLayout {
                Layout.preferredHeight: 32
                Layout.fillWidth: true
                UiRowLayout {
                    Text {
                        text: qsTranslate("QObject", "Confirm")
                        color: UiTheme.colors.primary10
                        font : UiTheme.fonts.titleMedium
                    }
                }
                UiImageButton {
                    asset: "TitlebarClose"
                    UiToolTip.text: qsTranslate("QObject", "Close")
                    pImageWidth: 32
                    pImageHeight: 32
                    Layout.alignment: Qt.AlignRight
                    onClicked: fCloseCurrentWindow()
                }
            }

            Text {
                Layout.fillWidth: true
                text: qsTranslate("QObject", "Are you sure you want to delete the master instance?")
                font: UiTheme.fonts.bodyLarge
                color: UiTheme.colors.primary20
                wrapMode: Text.Wrap
            }

            Text {
                Layout.fillWidth: true
                visible: pInstanceModel.length > 0 ? true : false
                text: qsTranslate("QObject", "The following instances will also be deleted")
                font: UiTheme.fonts.bodyLarge
                color: UiTheme.colors.dangerNormal
                wrapMode: Text.Wrap
            }

            UiColumnLayout {
                Layout.fillWidth: true
                Layout.maximumHeight: 110
                visible: pInstanceModel.length > 0 ? true : false
                color: UiTheme.colors.dangerTransparent
                border.width: 1
                border.color: UiTheme.colors.dangerNormal
                padding: 8
                ListView {
                    id: iListView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    implicitHeight: contentHeight
                    spacing: 8
                    clip: true
                    model: pInstanceModel
                    ScrollBar.vertical: UiScrollBar {
                        pColor: UiTheme.scrollBars.colors.secondary
                        policy: iListView.contentHeight > iListView.height ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
                    }
                    delegate:
                        UiRowLayout {
                        anchors.left: parent.left
                        anchors.right: parent.right
                        rightPadding: 8
                        spacing: 2
                        UiImage {
                            asset: "Bullet"
                            pImageWidth: 18
                            pImageHeight: 18
                        }

                        Text {
                            Layout.fillWidth: true
                            text: modelData
                            color: UiTheme.colors.primary10
                            font: UiTheme.fonts.bodyLarge
                            wrapMode: Text.Wrap
                        }
                    }

                }
            }

            UiRowLayout {
                Layout.alignment: Qt.AlignRight
                spacing: 20
                UiButton {
                    id: iCancelBtn
                    pSize: UiTheme.buttons.sizes.medium
                    pColor: UiTheme.buttons.colors.secondary
                    text: qsTranslate("QObject", "Cancel")
                    onClicked: {
                        iDeleteMasterInstance.close()
                        fCloseCurrentWindow()
                    }
                }
                UiButton {
                    id: iDeleteBtn
                    pSize: UiTheme.buttons.sizes.medium
                    pColor: UiTheme.buttons.colors.danger
                    text: qsTranslate("QObject", "Delete")
                    onClicked: {
                        uiBackend.confReload()
                        if(uiBackend.confGetString("bst.instance."+ pVmName +".refresh_token") !== "" && mimBackend.getInstalledImages()[0] === pVmName)
                        {
                            iDeleteMasterInstanceAccount.visible = true
                            iDeleteMasterInstance.close()
                        }
                        else
                        {
                            mimBackend.deleteMasterInstance(pVmName, false)
                            iDeleteMasterInstance.close()
                            fCloseCurrentWindow()
                        }
                    }
                }
            }

        }
    }

    Window {
        id: iDeleteMasterInstanceAccount
        width: iDeleteMasterInstanceAccountLayout.width
        height: iDeleteMasterInstanceAccountLayout.implicitHeight
        visible: false
        modality: Qt.ApplicationModal
        flags: Qt.Window | Qt.FramelessWindowHint
        color: "transparent"
        screen: transientParent.screen

        UiColumnLayout {
            id: iDeleteMasterInstanceAccountLayout
            width: 380
            color: "#0E0B16"
            radius: 10
            border.color: "#241E35"
            border.width: 1
            padding: 20
            spacing: 12
            UiRowLayout {
                Layout.preferredHeight: 32
                Layout.fillWidth: true
                UiRowLayout {
                    Text {
                        text: qsTranslate("QObject", "Confirm")
                        color: UiTheme.colors.primary10
                        font : UiTheme.fonts.titleMedium
                    }
                }
                UiImageButton {
                    asset: "TitlebarClose"
                    UiToolTip.text: qsTranslate("QObject", "Close")
                    pImageWidth: 28
                    pImageHeight: 28
                    Layout.alignment: Qt.AlignRight
                    onClicked: {
                        iDeleteMasterInstanceAccount.close()
                        fCloseCurrentWindow()
                    }
                }
            }

            Text {
                Layout.fillWidth: true
                text: qsTranslate("QObject", "Deleting this instance will remove its local data and linked clones. Do you want to proceed?")
                font: UiTheme.fonts.bodyLarge
                color: UiTheme.colors.primary20
                wrapMode: Text.Wrap
            }

            UiRowLayout {
                Layout.alignment: Qt.AlignRight
                spacing: 20
                UiButton {
                    pSize: UiTheme.buttons.sizes.medium
                    pColor: UiTheme.buttons.colors.secondary
                    text: qsTranslate("QObject", "Cancel")
                    onClicked: {
                        iDeleteMasterInstanceAccount.close()
                        fCloseCurrentWindow()
                    }
                }
                UiButton {
                    pSize: UiTheme.buttons.sizes.medium
                    pColor: UiTheme.buttons.colors.danger
                    text: qsTranslate("QObject", "Delete Instance")
                    onClicked: {
                        mimBackend.deleteMasterInstance(pVmName, false)
                        iDeleteMasterInstanceAccount.close()
                        fCloseCurrentWindow()
                    }
                }
            }
        }

    }


    function fCloseCurrentWindow(){
        deleteMasterInstanceWindowClosed()
    }
}



