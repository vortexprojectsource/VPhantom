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
import UiAndroidImageTrait 1.0

Window {
    id: iCloudInstanceSettings
    width: 540
    height: 400
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color:UiTheme.colors.primary90
    screen: transientParent.screen

    property bool pCompLoaded: false
    signal cloudInstanceWindowClosed()

    Component.onCompleted: {
        if (!pCompLoaded) {
        }
        pCompLoaded = true
    }

    function fUpdateCloudSettings(map)
    {
        iCpuText.text = map["cpu_heading"]
        iCpuSubText.text = map["cpu_subheading"]
        iCpuValue.text = map["cpu_value"]

        iRamText.text = map["ram_heading"]
        iRamSubText.text = map["ram_subheading"]
        iRamValue.text = map["ram_value"]

        iGpuText.text = map["gpu_heading"]
        iGpuSubText.text = map["gpu_subheading"]
        iGpuValue.text = map["gpu_value"]

        iServerText.text = map["server_heading"]
        iServerSubText.text = map["server_subheading"]
        iServerValue.text = map["server_value"]
    }

    UiImage {
        asset: "CloudSettingsBg"
        pImageWidth: parent.width
        pImageHeight: parent.height
        extn :".jpg"
    }

    UiColumnLayout {
        id: iCloudSettingsLayout
        anchors.fill: parent
        spacing: 32
        leftPadding: 46
        rightPadding: 46
        topPadding: 40
        bottomPadding: 40
        border.color: "#33000000"
        border.width:1
        UiRowLayout {
            Layout.preferredHeight: 35
            Layout.fillWidth: true
                Text {
                    text: qsTranslate("QObject", "Settings")
                    color: UiTheme.colors.primary10
                    font : UiTheme.fonts.titleExtraLarge
                }
            UiImageButton {
                asset: "CloseIcon"
                UiToolTip.text: qsTranslate("QObject", "Close")
                pImageWidth: 16
                pImageHeight: 16
                Layout.alignment: Qt.AlignRight
                onClicked: {
                    close()
                    cloudInstanceWindowClosed()
                    destroy()
                }
            }
        }
        UiColumnLayout{
            spacing: 16
            Layout.fillWidth: true
            UiRowLayout{
                Layout.fillWidth: true
                UiRowLayout{
                    spacing: 24
                    UiImage{
                        asset: "CloudCpu"
                        pImageWidth: 36
                        pImageHeight: 36
                    }
                    UiColumnLayout{
                        Text {
                            id: iCpuText
                            color: UiTheme.colors.white
                            font: UiTheme.fonts.titleSmall
                        }
                        Text {
                            id: iCpuSubText
                            color: UiTheme.colors.primary10
                            font: UiTheme.fonts.bodySmall
                        }
                    }
                }
                UiRowLayout{
                    Layout.alignment: Qt.AlignRight
                    Text {
                        id: iCpuValue
                        color: UiTheme.colors.primary10
                        font: UiTheme.fonts.buttonMedium
                    }
                }

            }
            Rectangle {
                height: 1
                color: UiTheme.colors.white
                Layout.fillWidth: true
                opacity: 0.1
            }
            UiRowLayout{
                Layout.fillWidth: true
                UiRowLayout{
                    spacing: 24
                    UiImage{
                        asset: "CloudRam"
                        pImageWidth: 36
                        pImageHeight: 36
                    }
                    UiColumnLayout{
                        Text {
                            id: iRamText
                            color: UiTheme.colors.white
                            font: UiTheme.fonts.titleSmall
                        }
                        Text {
                            id: iRamSubText
                            color: UiTheme.colors.primary10
                            font: UiTheme.fonts.bodySmall
                        }
                    }
                }
                UiRowLayout{
                    Layout.alignment: Qt.AlignRight
                    Text {
                        id: iRamValue
                        color: UiTheme.colors.primary10
                        font: UiTheme.fonts.buttonMedium
                    }
                }

            }
            Rectangle {
                height: 1
                color: UiTheme.colors.white
                Layout.fillWidth: true
                opacity: 0.1
            }
            UiRowLayout{
                Layout.fillWidth: true
                UiRowLayout{
                    spacing: 24
                    UiImage{
                        asset: "CloudGpu"
                        pImageWidth: 36
                        pImageHeight: 36
                    }
                    UiColumnLayout{
                        Text {
                            id: iGpuText
                            color: UiTheme.colors.white
                            font: UiTheme.fonts.titleSmall
                        }
                        Text {
                            id: iGpuSubText
                            color: UiTheme.colors.primary10
                            font: UiTheme.fonts.bodySmall
                        }
                    }
                }
                UiRowLayout{
                    Layout.alignment: Qt.AlignRight
                    Text {
                        id: iGpuValue
                        color: UiTheme.colors.primary10
                        font: UiTheme.fonts.buttonMedium
                    }
                }

            }
            Rectangle {
                height: 1
                color: UiTheme.colors.white
                Layout.fillWidth: true
                opacity: 0.1
            }
            UiRowLayout{
                Layout.fillWidth: true
                UiRowLayout{
                    spacing: 24
                    UiImage{
                        asset: "CloudServer"
                        pImageWidth: 36
                        pImageHeight: 36
                    }
                    UiColumnLayout{
                        Text {
                            id: iServerText
                            color: UiTheme.colors.white
                            font: UiTheme.fonts.titleSmall
                        }
                        Text {
                            id: iServerSubText
                            color: UiTheme.colors.primary10
                            font: UiTheme.fonts.bodySmall
                        }
                    }
                }
                UiRowLayout{
                    Layout.alignment: Qt.AlignRight
                    Text {
                        id: iServerValue
                        color: UiTheme.colors.primary10
                        font: UiTheme.fonts.buttonMedium
                    }
                }

            }
        }
    }
}
