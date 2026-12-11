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
    width: iOptimizationSettingsLayout.width
    height: iOptimizationSettingsLayout.implicitHeight
    visible: true
    modality: Qt.ApplicationModal
    flags: Qt.Window | Qt.FramelessWindowHint
    color: "transparent"
    screen: transientParent.screen

    property bool pCompLoaded: false
    property string  pInstanceArrangementLayout: ""
    property string pInstancePerRow: "3"
    property int iBatchStartInterval : 2000

    Component.onCompleted: {
        if (!pCompLoaded) {
            iDisableAudioChkbx.checked = uiBackend.confGetBoolDefaultWhenEmpty("bst.mute_all_instances", false)
            pInstancePerRow = uiBackend.confGetI32("bst.mim.instances_per_row")
            pInstanceArrangementLayout = uiBackend.confGetString("bst.mim.instance_arrangement_layout")
            iBatchStartInterval =uiBackend.confGetI32("bst.mim.batch_operation_interval")
            iFrameRateSlider.value = uiBackend.confGetI32("bst.mim.max_fps")
            iFrameRateSlider.enabled = mimBackend.checkIfAnyInstanceRunning() ? false : true
        }
        pCompLoaded = true
    }

    function fSaveOptimizationSettings() {
        if(iGridLayoutBtn.checked === true){
            pInstanceArrangementLayout = "grid"
        }
        else {
            pInstanceArrangementLayout = "diagonal"
        }
        mimBackend.saveOptimizationSettings(iFrameRateSlider.value,iDisableAudioChkbx.checked,pInstanceArrangementLayout,pInstancePerRow,iBatchStartInterval)
        fCloseOptimizationSettings()
    }

    function fCloseOptimizationSettings() {
        close()
        iAppwin.pIsOverlayVisible =  false;
    }

    ButtonGroup {
        id: iLayoutBtnGrp
    }

    UiColumnLayout {
        id: iOptimizationSettingsLayout
        width: 462
        color: UiTheme.colors.subWindowBg
        spacing: 20
        border.color:UiTheme.colors.primary60
        border.width:1
        padding: 1

        UiRowLayout {
            color:UiTheme.colors.subWindowHeader
            Layout.preferredHeight: 32
            Layout.fillWidth: true
            leftPadding: 12
            rightPadding: 4
            Text {
                text: qsTranslate("QObject", "Instance manager settings")
                color: UiTheme.colors.primary10
                font : UiTheme.fonts.titleExtraSmall
            }
            UiImageButton {
                asset: "TitlebarClose"
                UiToolTip.text: qsTranslate("QObject", "Close")
                pImageWidth: 32
                pImageHeight: 32
                Layout.alignment: Qt.AlignRight
                onClicked: fCloseOptimizationSettings()
            }
        }

        UiColumnLayout {
            Layout.fillWidth:  true
            padding: 12
            spacing: 12
            UiRowLayout {
                Layout.fillWidth: true
                spacing: 4
                Text {
                    Layout.preferredWidth: 120
                    Layout.alignment: Qt.AlignTop
                    horizontalAlignment: Text.AlignLeft
                    text: qsTranslate("QObject", "Instance options")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    wrapMode: Text.Wrap
                }
                UiColumnLayout {
                    Layout.preferredWidth: 280
                    spacing: 8
                    UiColumnLayout{
                        Layout.fillWidth: true
                        UiSlider {
                            id: iFrameRateSlider
                            Layout.fillWidth: true
                            pSize: UiTheme.sliders.sizes.small
                            from: 1
                            to: 60
                            stepSize: 1
                            value: 100
                            pSelectedValueText: qsTranslate("QObject","FPS: ") + value
                            pRecommendedValueText: qsTranslate("QObject","Recommended: 30")
                            pRangeValueVisibility: true
                        }
                        Text {
                            Layout.fillWidth: true
                            text: qsTranslate("QObject", "Lower FPS will allow more instances to run.")
                            color: UiTheme.colors.primary30
                            font: UiTheme.fonts.bodySmall
                            wrapMode: Text.Wrap
                        }
                    }
                    UiColumnLayout {
                        Layout.fillWidth: true
                        UiCheckBox {
                            id: iDisableAudioChkbx
                            Layout.fillWidth: true
                            pSize: UiTheme.checkBoxes.sizes.small
                            text: qsTranslate("QObject", "Disable audio for all instances")
                        }
                        Text {
                            Layout.leftMargin: 20
                            Layout.fillWidth: true
                            text: "(" + qsTranslate("QObject", "Reduces CPU usage") + ")"
                            color: UiTheme.colors.primary30
                            font: UiTheme.fonts.bodySmall
                            wrapMode: Text.Wrap
                        }
                    }
                }
            }

            UiRowLayout {
                Layout.fillWidth: true
                spacing: 4
                Text {
                    Layout.preferredWidth: 120
                    Layout.alignment: Qt.AlignTop
                    horizontalAlignment: Text.AlignLeft
                    text: qsTranslate("QObject", "Instance arrangement")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    wrapMode: Text.Wrap
                }
                UiColumnLayout {
                    Layout.preferredWidth: 280
                    spacing: 4
                    UiRowLayout {
                        Layout.fillWidth: true
                        spacing: 4
                        UiRadioButton {
                            id: iGridLayoutBtn
                            checked: pInstanceArrangementLayout === "grid"
                            Layout.fillWidth: true
                            pSize: UiTheme.radioButtons.sizes.small
                            text: qsTranslate("QObject", "Grid layout")
                            ButtonGroup.group: iLayoutBtnGrp
                            Layout.alignment: Qt.AlignTop
                        }
                        UiRadioButton {
                            checked: pInstanceArrangementLayout === "diagonal"
                            Layout.fillWidth: true
                            pSize: UiTheme.radioButtons.sizes.small
                            text: qsTranslate("QObject", "Diagonal layout")
                            ButtonGroup.group: iLayoutBtnGrp
                            Layout.alignment: Qt.AlignTop
                        }
                    }
                    UiRowLayout{
                        Layout.maximumWidth: parent.width
                        spacing: 4
                        Text {
                            Layout.fillWidth: true
                            text: qsTranslate("QObject", "Instances per row")
                            color: UiTheme.colors.primary20
                            font: UiTheme.fonts.bodySmall
                            elide: Text.ElideRight
                        }
                        UiTextField {
                            id: iInstancePerRowText
                            pSize: UiTheme.textFields.sizes.small
                            Layout.preferredWidth: 30
                            text: pInstancePerRow
                            validator: IntValidator {bottom: 1; top: 99}
                            inputMethodHints: Qt.ImhDigitsOnly
                            maximumLength: 2
                            pInputValidationState: acceptableInput ? UiTextField.InputValidation.Valid : UiTextField.InputValidation.Error
                            onTextChanged: {
                                if(pCompLoaded && acceptableInput) {
                                    pInstancePerRow = text
                                }
                            }
                        }
                    }
                    Text {
                        Layout.fillWidth: true
                        text: qsTranslate("QObject", "Instances will be aligned on the monitor where the multi-instance manager is placed.")
                        font: UiTheme.fonts.bodySmall
                        color: UiTheme.colors.warning
                        wrapMode: Text.Wrap
                    }
                }
            }

            UiRowLayout {
                Layout.fillWidth: true
                spacing: 4
                Text {
                    Layout.preferredWidth: 120
                    Layout.preferredHeight: 36
                    Layout.alignment: Qt.AlignTop
                    horizontalAlignment: Text.AlignLeft
                    text: qsTranslate("QObject", "Batch operation defaults")
                    color: UiTheme.colors.primary10
                    font: UiTheme.fonts.bodySmall
                    wrapMode: Text.Wrap
                }
                UiRowLayout{
                    Layout.preferredWidth: 280
                    Layout.alignment: Qt.AlignTop
                    UiRowLayout{
                        Layout.maximumWidth: parent.width
                        spacing: 4
                        Text {
                            Layout.fillWidth: true
                            text: qsTranslate("QObject", "Start interval")
                            color: UiTheme.colors.primary20
                            font: UiTheme.fonts.bodySmall
                            elide: Text.ElideRight
                        }
                        UiTextField {
                            pSize: UiTheme.textFields.sizes.small
                            Layout.preferredWidth: 30
                            text: (iBatchStartInterval / 1000)
                            validator: IntValidator {bottom: 1; top: 99}
                            inputMethodHints: Qt.ImhDigitsOnly
                            maximumLength: 2
                            pInputValidationState: acceptableInput ? UiTextField.InputValidation.Valid : UiTextField.InputValidation.Error
                            onTextChanged: {
                                if(pCompLoaded && acceptableInput) {
                                    iBatchStartInterval = (parseInt(text) * 1000)
                                }
                            }
                        }
                        Text {
                            Layout.fillWidth: true
                            text: qsTranslate("QObject", "seconds")
                            color: UiTheme.colors.primary20
                            font: UiTheme.fonts.bodySmall
                            horizontalAlignment: Text.AlignLeft
                            verticalAlignment: Text.AlignVCenter
                        }
                    }
                }
            }

            UiRowLayout{
                Layout.alignment: Qt.AlignRight
                spacing: 12
                UiButton {
                    pSize: UiTheme.buttons.sizes.small
                    pColor: UiTheme.buttons.colors.secondary
                    text: qsTranslate("QObject", "Cancel")
                    Layout.minimumWidth: 80
                    onClicked: fCloseOptimizationSettings()
                }
                UiButton {
                    pSize: UiTheme.buttons.sizes.small
                    pColor: UiTheme.buttons.colors.accent
                    text: qsTranslate("QObject", "Save")
                    Layout.minimumWidth: 80
                    onClicked: fSaveOptimizationSettings()
                }
            }
        }
    }
}
