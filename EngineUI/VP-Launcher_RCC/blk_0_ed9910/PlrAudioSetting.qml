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
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0
import UiToolTipControl 1.0
import UiFolderDialog 1.0

Item {
    objectName: "audioSetting"

    property bool pCompLoaded: false
    property bool pEnableSave: false
    property var pSpeakerModel
    property var pMicrophoneModel
    property bool pErrorVisible: false
    property string pParentWindow: ""

    ButtonGroup {
        id: iCameraRotateAngleBtnGrp
        onCheckedButtonChanged: {
                if (pCompLoaded) {
                    fUpdateCameraAngleInConf(checkedButton)
                }
        }
    }

    function fOnQmlLoaded() {
        if (!pCompLoaded) {
            fInitUi()
        }
        pCompLoaded = true
    }

    Component {
        id: iDiscardChangesPrompt
        UiMessageDialog {
            title: qsTranslate("QObject", "Discard Changes")
            pDescription: qsTranslate("QObject", "Are you sure you want to discard changes and leave this tab?")
            pDialogType: UiDialogWindow.SimpleNarrow
            pButtonsList: DialogButtonModelList {
                pButtons: [
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.danger
                        pText: qsTranslate("QObject",  "Discard Changes")
                        onClicked: {
                            fDiscardChanges()
                            close()
                        }
                    },
                    DialogButtonModel {
                        pColor: UiTheme.buttons.colors.secondary
                        pText: qsTranslate("QObject", "No")
                        onClicked: {
                            close()
                        }
                    }
                ]
            }
        }
    }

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
                width: 520
                Layout.alignment: Qt.AlignTop
                spacing: 16
                UiColumnLayout {
                    spacing: 8
                    Layout.fillWidth: true

                    Text {
                        text: qsTranslate("QObject", "Audio Devices")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary10
                        Layout.bottomMargin: 8
                    }

                    Text {
                        text: qsTranslate("QObject", "Output Device")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary20
                    }

                    UiComboBox {
                        id: iAvailableSpeakersCombobox
                        pSize: UiTheme.comboBoxes.sizes.medium
                        Layout.preferredWidth: 360
                        model: plrOutputDevicesModel
                        textRole: "audio"
                        currentIndex: plrOutputDevicesModel.selectedIndex
                        onActivated: {
                            if (pCompLoaded) {
                                uiBackend.confSetString("bst.speaker_device", currentIndex === 0 ? "" : currentText)
                                fMonitorChange()
                            }
                        }
                    }

                    Text {
                        text: qsTranslate("QObject", "Input Device")
                        font: UiTheme.fonts.bodyLarge
                        color: UiTheme.colors.primary20
                        Layout.topMargin: 8
                    }

                    UiComboBox {
                        id: iAvailableMicrophonesCombobox
                        pSize: UiTheme.comboBoxes.sizes.medium
                        Layout.preferredWidth: 360
                        model: plrInputDevicesModel
                        textRole: "audio"
                        currentIndex: plrInputDevicesModel.selectedIndex
                        onActivated: {
                            if (pCompLoaded) {
                                uiBackend.confSetString("bst.microphone_device", currentIndex === 0 ? "" : currentText)
                                fMonitorChange()
                            }
                        }
                    }
                }
            }
        }
        UiRowLayout {
            id: iBottomRow
            spacing: 4
            Layout.fillWidth: true
            Layout.preferredHeight: 36

            UiButton{
                Layout.alignment: Qt.AlignRight
                pSize: UiTheme.buttons.sizes.medium
                pColor: UiTheme.buttons.colors.accent
                text: qsTranslate("QObject", "Save changes")
                opacity: pEnableSave ? 1 : 0.4
                enabled: pEnableSave
                onClicked: {
                    fSaveChanges()
                }
            }
        }
    }

    function fInitUi()
    {
        plrBackend.setDeviceModelIndices()
        pEnableSave = false
        pErrorVisible = false
    }

    function fSaveChanges() {
        if (uiBackend.confIsPropModified("bst.speaker_device"))
            plrBackend.setSpeakerDevice(iAvailableSpeakersCombobox.currentIndex)
        if (uiBackend.confIsPropModified("bst.microphone_device"))
            plrBackend.setMicrophoneDevice(iAvailableMicrophonesCombobox.currentIndex)

        uiBackend.confCommit()
        pEnableSave = false
        iSettingsWindow.fShowToast(qsTranslate("QObject", "Changes saved"))
    }

    function fDiscardChanges() {
        uiBackend.confDiscard()
        fInitUi()
        iSettingsWindow.fSwitchSettingPanel()
    }

    function fMonitorChange() {
        if (uiBackend.confIsModified() && !pErrorVisible) {
            pEnableSave = true
        } else {
            pEnableSave = false
        }
    }

    function fRefreshAudioSettingModels(refreshOutputModel) {
        if (refreshOutputModel !== "camera") {
            var refreshModel = refreshOutputModel === "speaker" ? true : false
            if (refreshModel) {
                iAvailableSpeakersCombobox.model = []
                iAvailableSpeakersCombobox.model = plrOutputDevicesModel
            } else {
                iAvailableMicrophonesCombobox.model = []
                iAvailableMicrophonesCombobox.model = plrInputDevicesModel
            }
        }
        uiBackend.confDiscard()
        pEnableSave = false
    }

    function fAssignCameraRotationAngleIdx() {}

    function fUpdateCameraAngleInConf(selectedAngleBtn) {}
}
