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

Item {
    objectName: "aboutSettings"
    property bool pUpdateAvailable: false
    property string pUpdateVersion: ""
    property string pMoreInfoURL: ""
    property string pDownloadURL: ""
    property bool pIsInCompatibleUpdateVersion : false
    property string pParentWindow: ""
    UiColumnLayout {
        anchors.fill: parent
        spacing: 24
        UiScrollView {
            id: iScrollView
            Layout.fillHeight: true
            Layout.preferredWidth: parent.width
            clip: true
            contentWidth: iContentLayout.width
            contentHeight: iContentLayout.height + 10

            UiColumnLayout {
                id: iContentLayout
                width: 548
                Layout.alignment: Qt.AlignTop
                spacing: 16
                UiRowLayout {
                    Layout.fillWidth: true
                    spacing: 6
                    UiImage {
                        asset: "BlueStacksLogo"
                        pImageWidth: 42
                        pImageHeight: 42
                        Layout.alignment: Qt.AlignVCenter
                    }
                    Rectangle {
                        Layout.preferredWidth: 1
                        color: UiTheme.colors.primary50
                        Layout.fillHeight: true
                    }
                    UiColumnLayout {
                        spacing: 2
                        UiRowLayout {
                            Text {
                                text: "VPhantom"
                                font: UiTheme.fonts.bodyLarge
                                color: UiTheme.colors.primary10
                                visible: true
                            }
                            Text {
                                text: ""
                                visible: false
                            }
                        }


                        Text {
                            id: iAndroidText
                            text: "64-bit Virtual Engine"
                            font: UiTheme.fonts.bodyMedium
                            color: UiTheme.colors.primary30
                        }
                    }
                    UiColumnLayout {
                        Layout.fillWidth: true
                        visible: false
                        spacing: 2
                        UiTextUrl {
                            id: iIncompatibleVersionInfo
                            visible: pIsInCompatibleUpdateVersion
                            text: qsTranslate("QObject", "A new update is available but it is not compatible with your machine.") + " <a href=\"javascript:void(0)\">"+qsTranslate("QObject", "More info.")+"</a>"
                            font:  UiTheme.fonts.bodySmall
                            color: UiTheme.colors.primary30
                            linkColor: UiTheme.colors.accentNormal
                            wrapMode: Text.Wrap
                            Layout.alignment: Qt.AlignRight
                            Layout.preferredWidth: parent.width
                            Layout.maximumWidth: 229
                            onLinkActivated: uiBackend.openHelpArticle("incompatible_update_version")
                        }
                        Text {
                            id: iOnLatestVersion
                            Layout.alignment: Qt.AlignRight
                            text: qsTranslate("QObject", "You are on the latest version")
                            font: UiTheme.fonts.bodySmall
                            color: UiTheme.colors.primary20
                            visible: false
                        }
                        UiTextUrl {
                            Layout.alignment: Qt.AlignRight
                            text: pUpdateVersion+" "+ qsTranslate("QObject", "available") + " . <a href=\"javascript:void(0)\">"+qsTranslate("QObject", "More info")+"</a>"
                            font: UiTheme.fonts.bodyExtraSmall
                            color: UiTheme.colors.primary20
                            visible: pUpdateAvailable && !pIsInCompatibleUpdateVersion
                            linkColor: UiTheme.colors.accentNormal
                            onLinkActivated: Qt.openUrlExternally(pMoreInfoURL)
                        }
                        UiButton{
                            Layout.preferredWidth: 124
                            Layout.alignment: Qt.AlignRight
                            pSize: UiTheme.buttons.sizes.small
                            pColor: UiTheme.buttons.colors.accent
                            text: pUpdateAvailable ? qsTranslate("QObject", "Download Update"): qsTranslate("QObject", "Check for updates")
                            visible: !iLoader.visible && !iOnLatestVersion.visible && !iIncompatibleVersionInfo.visible
                            onClicked: {
                                if(pUpdateAvailable)
                                {
                                    Qt.openUrlExternally(pDownloadURL)
                                }
                                else
                                {
                                    iLoader.visible = true;
                                    plrBackend.checkForUpdate();
                                }
                            }
                        }
                        UiRowLayout {
                            spacing: 7
                            Layout.alignment: Qt.AlignRight
                            UiImage {
                                id: iLoader
                                asset: "Loader_bright"
                                pImageWidth: 12
                                pImageHeight: 12
                                visible: false
                                cache: false
                                RotationAnimation on rotation {
                                    loops: Animation.Infinite
                                    duration: 2000
                                    from: 0
                                    to: 360
                                    direction: RotationAnimation.Clockwise
                                    running: iLoader.visible
                                }
                            }
                            Text {
                                text: qsTranslate("QObject", "Checking")
                                font: UiTheme.fonts.bodySmall
                                color: UiTheme.colors.primary20
                                visible: iLoader.visible
                            }
                        }
                    }
                }

                Rectangle {
                    Layout.preferredHeight: 1
                    color: UiTheme.colors.seperator
                    Layout.fillWidth: true
                }

                UiColumnLayout {
                    Layout.fillWidth: true
                    spacing: 8
                    Text {
                        text: qsTranslate("QObject", "About")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary10
                    }
                    Text {
                        id: iTermsOfUseText
                        Layout.fillWidth: true
                        text: "© 2025-2026 VPhantom Project"
                        font: UiTheme.fonts.bodyMedium
                        color: UiTheme.colors.primary20
                        wrapMode: Text.Wrap
                    }
                }

                Item {
                    visible: false
                    UiTextUrl { id: iSupportEmailText; text: "" }
                    UiTextUrl { id: iSupportText; text: "" }
                    UiTextUrl { id: iWebsiteText; text: "" }
                }
            }
        }
    }

    function fCheckForUpdateCallback(apiCallStatus,jsonData) {
        if(apiCallStatus == 0) {
            var jsonObj= JSON.parse(jsonData)
            pUpdateAvailable = (jsonObj.update_available.toLowerCase()  == 'true')
            pIsInCompatibleUpdateVersion = false
            iLoader.visible = false
            if (pUpdateAvailable) {
                pUpdateVersion = jsonObj.update_details.client_version;
                pMoreInfoURL = jsonObj.update_details.detailed_changelogs_url;
                pDownloadURL = jsonObj.update_details.download_url;
                pIsInCompatibleUpdateVersion = !(jsonObj.update_details.is_build_compatible.toLowerCase() === 'true')
            }
            else {
                iOnLatestVersion.visible = true;
            }

        } else {
            pUpdateAvailable = false;
            iLoader.visible = false
            pIsInCompatibleUpdateVersion = false
        }
    }

    function fUpdateShortDisplayName(displayName) {
        iAndroidText.text = "64-bit Virtual Engine"
    }
}

