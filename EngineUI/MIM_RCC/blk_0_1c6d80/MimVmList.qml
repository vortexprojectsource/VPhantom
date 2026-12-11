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
import QtQml.Models 2.15
import UiToolTipControl 1.0
import DialogButtonModel 1.0
import DialogButtonModelList 1.0
import UiDialogWindow 1.0
import SettingElementModel 1.0
import SettingElementModelList 1.0

ListView {
    id: iListView
    Layout.fillHeight: true
    Layout.fillWidth: true
    clip: true
    focus: true
    boundsMovement: Flickable.StopAtBounds
    boundsBehavior: Flickable.StopAtBounds

    signal deleteInstance(var vmName)
    signal instanceCheckedChanged(var isChecked)
    signal instanceListCountChanged(var isInstanceFound)
    signal deleteFolderAtIndex(var type, var index)

    property var pCloneInstanceWindow : null
    property UiSettingsWindow pSettingsWindow: null
    property var pInvalidChars : ['<', '>', '\\', '/', '|', '?','*',':','"'];
    property var pPreviousEditObj: null

    Connections {
        target: mimBackend.pVmItemsModel
        function onScrollToViewEnd() {
            Qt.callLater(iListView.positionViewAtEnd)
        }
        function onScrollToIndex(indexToShow) {
            iListView.forceLayout()
            iListView.positionViewAtIndex(indexToShow, ListView.Contain)
        }
    }

    onCountChanged: {
        if (iListView.count > 0)
            instanceListCountChanged(true)
        else
            instanceListCountChanged(false)
    }

    ScrollBar.vertical: UiScrollBar {
        policy: iListView.contentHeight > iListView.height ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
    }

    model: DelegateModel {
        model: mimBackend.pVmItemsModel
        delegate: Component {
            Item {
                id: iDragItem
                visible: model.isVisible
                anchors.left: parent != null ? parent.left : undefined
                anchors.right: parent != null ? parent.right : undefined
                height: visible ? iContainerRect.height : 0
                onYChanged: {
                    pMoveDown = pLastY < y;
                    pLastY = y;
                }
                opacity: enabled ? 1 : 0.4

                property bool pHeld: false
                property int pLastY: 0
                property bool pMoveDown: false

                DropArea {
                    anchors.fill: parent
                    anchors.margins: 10
                    onEntered: function(drag) {
                        mimBackend.pVmItemsModel.moveRow(drag.source.DelegateModel.itemsIndex, iDragItem.DelegateModel.itemsIndex)

                        var collapsedRowcount = mimBackend.pVmItemsModel.collapsedRows(iDragItem.DelegateModel.itemsIndex)
                        if (iDragItem.pMoveDown)
                            iListView.currentIndex = iDragItem.DelegateModel.itemsIndex + parseInt(collapsedRowcount) + 2
                        else
                            iListView.currentIndex = iDragItem.DelegateModel.itemsIndex - parseInt(collapsedRowcount) - 2
                    }
                    // onPositionChanged: {
                    //     iMoveIconMouseArea.pMoved += 1
                    // }
                }

                Rectangle {
                    id: iContainerRect
                    width: iListView.width
                    height: 44
                    color: iInstanceMouseArea.containsMouse ? UiTheme.colors.primary60 :
                                                                  (model.oddColor ? UiTheme.colors.primary70
                                                                                  : UiTheme.colors.primary80)
                    Drag.active: iDragItem.pHeld
                    Drag.source: iDragItem
                    Drag.hotSpot.x: width / 2
                    Drag.hotSpot.y: height / 2
                    states: State {
                        when: iDragItem.pHeld
                        ParentChange { target: iContainerRect; parent: iListView }
                        AnchorChanges { target: iContainerRect; anchors.left: undefined; anchors.right: undefined }
                        PropertyChanges { target: iContainerRect; color: UiTheme.colors.primary80 }
                    }

                    MouseArea {
                        id:iInstanceMouseArea
                        hoverEnabled: true
                        anchors.fill: parent
                        onClicked: forceActiveFocus()
                        onEntered: {
                            model.isNew = false
                        }

                        UiRowLayout {
                            anchors.fill: parent
                            leftPadding: 12
                            rightPadding: 12
                            spacing: 12
                            UiRowLayout {
                                Layout.preferredWidth: 230
                                spacing: 12
                                UiCheckBox {
                                    pSize: UiTheme.checkBoxes.sizes.medium
                                    checked: model.isInstanceSelected
                                    contentItem.visible: false
                                    spacing: 0
                                    Layout.leftMargin: model.nestingLevel * 28
                                    onCheckedChanged:{
                                        if (iAppwin.pSendToBackend) {
                                            mimBackend.pVmItemsModel.selectInstanceItem(iDragItem.DelegateModel.itemsIndex, checked)
                                        }
                                        instanceCheckedChanged(checked)
                                    }
                                }
                                UiRowLayout {
                                    Layout.fillWidth: true
                                    spacing: 4
                                    visible: iInstaceDisplayText.pReadOnly
                                    UiImageButton {
                                        id: iFolderIcon
                                        asset: model.isOpen && model.anyChild ? "OpenFolder" : "Folder"
                                        visible: model.isFolder && model.anyChild && !mimBackend.pVmItemsModel.isSearchMode
                                        pImageWidth: 16
                                        pImageHeight: 16
                                        Layout.rightMargin: 8
                                        UiToolTip.text: model.isOpen & model.anyChild ? qsTranslate("QObject", "Collapse folder") : qsTranslate("QObject", "Open folder")
                                        onClicked: {
                                            mimBackend.pVmItemsModel.collapseFolder(index, (asset === "Folder"))
                                        }
                                    }
                                    UiImage {
                                        asset: iFolderIcon.asset
                                        visible: model.isFolder && (!model.anyChild || mimBackend.pVmItemsModel.isSearchMode)
                                        pImageWidth: 16
                                        pImageHeight: 16
                                        Layout.rightMargin: 8
                                    }
                                    Text {
                                        text: model.isFolder ? uiBackend.translateFolderName(model.instanceDisplayName) : model.instanceDisplayName
                                        color: UiTheme.colors.primary10
                                        font: model.vmName.indexOf('_') > -1 ? UiTheme.fonts.bodyMedium : UiTheme.fonts.titleExtraSmall
                                        Layout.maximumWidth: 170 + (model.isNew ? 0 : 10) - (model.nestingLevel * 28)
                                        elide: Text.ElideRight
                                    }
                                    Rectangle {
                                        visible: model.isNew
                                        Layout.preferredWidth: 6
                                        Layout.preferredHeight: 6
                                        radius: 3
                                        color: UiTheme.colors.dangerNormal
                                    }
                                    Item {
                                        Layout.fillWidth: true
                                    }
                                    UiImageButton {
                                        Layout.alignment: Qt.AlignRight
                                        asset: "EditIcon"
                                        UiToolTip.text: qsTranslate("QObject", "Rename")
                                        pImageWidth: 12
                                        pImageHeight: 12
                                        visible: iInstanceMouseArea.containsMouse && iInstaceDisplayText.pReadOnly
                                        enabled: model.currentStatus !== "Downloading"
                                        onClicked:  {
                                            if(asset ==="EditIcon"){
                                                if (iListView.pPreviousEditObj !== null)
                                                    iListView.pPreviousEditObj.pReadOnly = true
                                                iListView.pPreviousEditObj = iInstaceDisplayText
                                                iInstaceDisplayText.pReadOnly = false
                                                iInstaceDisplayText.forceActiveFocus()
                                                iInstaceDisplayText.cursorPosition = iInstaceDisplayText.text.length
                                            }
                                        }
                                    }
                                }
                                UiTextImageField {
                                    visible: !pReadOnly
                                    id: iInstaceDisplayText
                                    Layout.fillWidth: true
                                    pAsset: "SaveSmall"
                                    pSize: UiTheme.textFields.sizes.small
                                    text: model.isFolder ? uiBackend.translateFolderName(model.instanceDisplayName) : model.instanceDisplayName
                                    pReadOnly: true
                                    pImageTooltip: qsTranslate("QObject", "Save")
                                    onEditingFinished: {
                                        iInstanceMouseArea.fRenameInstanceDisplayName()
                                        iListView.pPreviousEditObj = null
                                    }
                                    onClicked: {
                                        iInstanceMouseArea.fRenameInstanceDisplayName()
                                        iListView.pPreviousEditObj = null
                                    }
                                }
                            }

                            UiRowLayout {
                                Layout.fillWidth: true
                                Layout.fillHeight: true
                                spacing: 4
                                rightPadding: 4

                                Text {
                                    Layout.preferredWidth: iRawErrorImg.visible ? 110 : 132
                                    Layout.alignment: Qt.AlignLeft
                                    text: model.engineName
                                    color: UiTheme.colors.primary20
                                    font: UiTheme.fonts.bodyMedium
                                    elide: Text.ElideRight
                                    visible: !model.isFolder
                                    MouseArea {
                                        id: iEngineTextMouseArea
                                        anchors.fill: parent
                                        hoverEnabled: true
                                    }
                                }
                                UiImage {
                                    id: iRawErrorImg
                                    Layout.alignment: Qt.AlignCenter
                                    asset: "ErrorSmall"
                                    pImageHeight: 12
                                    pImageWidth: 12
                                    visible: mimBackend.checkForRawModeError(model.vmName) && model.currentStatus !== "Downloading" && model.currentStatus !== "Creating"
                                }

                            }

                            UiRowLayout{
                                visible: model.currentStatus !== "Downloading" && model.currentStatus !== "Creating"
                                Layout.preferredWidth: 240

                                spacing: 8
                                Layout.alignment: Qt.AlignRight
                                UiRowLayout{
                                    spacing: 16
                                    Layout.alignment: Qt.AlignRight


                                    UiRowLayout{
                                        Layout.preferredWidth: Math.max(iStartBtn.implicitWidth,iStopBtn.implicitWidth)
                                        Layout.maximumWidth: 60
                                        visible: !model.isFolder
                                        Layout.rightMargin: 50
                                        UiButton {
                                            id: iStartBtn
                                            pSize: UiTheme.buttons.sizes.small
                                            pColor: UiTheme.buttons.colors.accent
                                            onClicked: model.startButtonStatus = "Stop"
                                            text: qsTranslate("QObject", "Start")
                                            visible: model.startButtonVisible && model.currentStatus !== "Downloading" && model.currentStatus !== "Creating"
                                        }
                                        UiButton {
                                            id: iStopBtn
                                            pSize: UiTheme.buttons.sizes.small
                                            pColor: UiTheme.buttons.colors.secondary
                                            onClicked: iStopInstancePrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                                            text: qsTranslate("QObject", "Stop")
                                            visible: model.currentStatus !== "Downloading" && model.currentStatus !== "Creating" && model.startButtonVisible ? false : true
                                        }
                                    }

                                    Item {
                                        Layout.preferredWidth: 116
                                        visible: !iOpBtnsRow.visible
                                    }

                                    UiRowLayout {
                                        id: iOpBtnsRow
                                        Layout.preferredWidth: 72
                                        visible: model.currentStatus === "Stopped" ? 1 : 0
                                        spacing: 16
                                        UiImageButton {
                                            id: iSettingBtn
                                            asset: "SettingsSmall"
                                            pImageWidth: 12
                                            pImageHeight: 12
                                            visible: !model.isFolder
                                            onClicked: {
                                                uiBackend.confReload()
                                                uiBackend.confSetInstance(model.vmName)
                                                fOpenSettingsWindow(model.vmName)
                                            }
                                            UiToolTip.text: qsTranslate("QObject", "Instance settings")
                                        }
                                        UiImageButton {
                                            id: iShortcutBtn
                                            asset: "ShortcutSmall"
                                            pImageWidth: 12
                                            pImageHeight: 12
                                            visible: !model.isFolder
                                            onClicked: {
                                                mimBackend.createDesktopShortCut( model.vmName,model.instanceDisplayName)
                                            }
                                            UiToolTip.text: qsTranslate("QObject", "Create desktop shortcut")
                                        }
                                        UiImageButton {
                                            id: iDuplicateBtn
                                            asset: "DuplicateSmall"
                                            pImageWidth: 12
                                            pImageHeight: 12
                                            visible: !model.isFolder
                                            onClicked: {
                                                uiBackend.confReload()
                                                var component = Qt.createComponent("MimCreateCloneInstanceWindow.qml");
                                                pCloneInstanceWindow = component.createObject(iAppwin, {pCloneFromVm : model.instanceDisplayName});
                                                if (pCloneInstanceWindow !== null) {
                                                    iAppwin.pIsOverlayVisible = true
                                                    pCloneInstanceWindow.cloneInstanceWindowClosed.connect(fCloseCloneWindow);
                                                    pCloneInstanceWindow.show();
                                                }
                                            }
                                            UiToolTip.text: qsTranslate("QObject", "Clone instance")
                                        }
                                    }

                                    Rectangle {
                                        visible: model.currentStatus === "Stopped" && !model.isFolder
                                        width: 1
                                        height: 18
                                        color: UiTheme.colors.primary40
                                    }

                                    UiImageButton {
                                        asset: "DeleteSmall"
                                        UiToolTip.text: qsTranslate("QObject", "Delete")
                                        pImageWidth: 12
                                        pImageHeight: 12
                                        visible: model.currentStatus === "Stopped"
                                        onClicked: {
                                            if (model.isFolder) {
                                                if (mimBackend.pVmItemsModel.folderContainsMasterOrRunningInstance(iDragItem.DelegateModel.itemsIndex))
                                                {
                                                    if (uiBackend.confGetBool("bst.mim.delete_instance_in_folder_warning"))
                                                        deleteFolderAtIndex(1, iDragItem.DelegateModel.itemsIndex)
                                                    else
                                                        mimBackend.pVmItemsModel.deleteFolder(iDragItem.DelegateModel.itemsIndex)
                                                }
                                                else
                                                {
                                                    if (uiBackend.confGetBool("bst.mim.delete_folder_warning"))
                                                        deleteFolderAtIndex(0, iDragItem.DelegateModel.itemsIndex)
                                                    else
                                                        mimBackend.pVmItemsModel.deleteFolder(iDragItem.DelegateModel.itemsIndex)
                                                }
                                            }
                                            else {
                                                deleteInstance(model.vmName)
                                            }
                                        }
                                        Layout.alignment: Qt.AlignRight
                                    }
                                }
                            }

                            UiRowLayout{
                                visible: model.currentStatus === "Downloading" || model.currentStatus === "Creating"
                                Layout.preferredWidth: 240
                                spacing: 12
                                UiColumnLayout{
                                    spacing: 4
                                    Layout.fillWidth: true
                                    UiRowLayout{
                                        spacing: 8
                                        Layout.fillWidth: true
                                        UiImage {
                                            id: iLoader
                                            asset: "Loader_bright"
                                            pImageWidth: 12
                                            pImageHeight: 12
                                            visible: model.currentStatus === "Creating"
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
                                            Layout.fillWidth: true
                                            color: model.currentStatus === "Downloading" ? UiTheme.colors.primary10 : UiTheme.colors.primary20
                                            font: model.currentStatus === "Downloading" ? UiTheme.fonts.bodySmall : UiTheme.fonts.bodyMedium
                                            text: qsTranslate("QObject",model.currentStatus)
                                            elide: Text.ElideRight
                                        }
                                        Text {
                                            visible: model.currentStatus === "Downloading"
                                            color: UiTheme.colors.primary10
                                            font: UiTheme.fonts.bodySmall
                                            text: model.currentProgress + "%"
                                            Layout.alignment: Qt.AlignRight
                                        }
                                    }
                                    UiProgressBar {
                                        id:iProgressBar
                                        visible: model.currentStatus === "Downloading"
                                        from:0
                                        to:99
                                        Layout.fillWidth: true
                                        Layout.alignment: Qt.AlignBottom
                                        value: model.currentProgress
                                    }
                                }
                                UiImageButton {
                                    asset: "CloseIcon"
                                    pImageWidth: 12
                                    pImageHeight: 12
                                    visible: model.currentStatus === "Downloading"
                                    onClicked: iCancelDownloadPrompt.createObject(iAppwin, { "transientParent": iAppwin }).show()
                                    UiToolTip.text: qsTranslate("QObject", "Cancel Download")
                                }
                            }


                            UiImageButton {
                                id: iMoveIcon
                                asset: "MoveSmall"
                                Layout.alignment: Qt.AlignRight
                                UiToolTip.text: qsTranslate("QObject", "Rearrange")
                                pImageWidth: 12
                                pImageHeight: 12
                                UiToolTip.visible: iDragItem.pHeld ? false
                                                                   : iMoveIconMouseArea.containsMouse
                                enabled: !mimBackend.pVmItemsModel.isSearchMode
                                MouseArea {
                                    id: iMoveIconMouseArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    drag.target: iDragItem.pHeld ? iContainerRect : undefined
                                    drag.axis: Drag.YAxis
                                    property var pIndex
                                    property var pWasOpen
                                    property var pMoved
                                    onPressed: {
                                        pIndex = index
                                        pWasOpen = model.isOpen & model.anyChild
                                        pMoved = -1
                                        if (model.isFolder) {
                                            mimBackend.pVmItemsModel.collapseFolder(pIndex, false)
                                        }

                                        iDragItem.pHeld = true
                                    }
                                    onReleased: {
                                        mimBackend.pVmItemsModel.dragComplete(pIndex, index, pWasOpen, pMoved > 0)
                                        iDragItem.pHeld = false
                                    }
                                    onPositionChanged: {
                                        pMoved += 1
                                    }
                                }
                            }
                        }

                        function fContains(e) {
                            var trimedDisplayName = iInstaceDisplayText.text.trim()
                            return trimedDisplayName.indexOf(e) > -1;
                        }

                        function fRenameInstanceDisplayName() {
                            model.isEditableInstance = false;
                            iInstaceDisplayText.pReadOnly= true;
                            var trimedDisplayName = iInstaceDisplayText.text.trim().replace("\n","")
                            if(trimedDisplayName.length > 0 &&
                                    trimedDisplayName !== model.instanceDisplayName){

                                // check if any invalid characters
                                if(pInvalidChars.some(fContains)) {
                                    iInstaceDisplayText.text = Qt.binding(function() { return model.instanceDisplayName })
                                    if (model.isFolder)
                                        iAppwin.fShowCanNotRenameToastMessage(qsTranslate("QObject","Sorry, folder name cannot contain following characters") + " \\ / : * ? \" < > |")
                                    else
                                        iAppwin.fShowCanNotRenameToastMessage(qsTranslate("QObject","Sorry, instance name cannot contain following characters") + " \\ / : * ? \" < > |")
                                }
                                else if (mimBackend.isValidDisplayName(trimedDisplayName)) {
                                    var index = -1
                                    if (model.isFolder)
                                    {
                                        index = mimBackend.pVmItemsModel.renameInstanceItem(-1, model.instanceDisplayName, trimedDisplayName, true)
                                    }
                                    else
                                    {
                                        index = mimBackend.renameInstanceDisplayName(model.vmName, model.instanceDisplayName, trimedDisplayName)
                                    }
                                     if (index !== -1)
                                        iListView.positionViewAtIndex(index, ListView.Contain)
                                }
                                else {
                                    iInstaceDisplayText.text = Qt.binding(function() { return model.instanceDisplayName })
                                    if (mimBackend.checkIfDisplayNameIsFolder(trimedDisplayName))
                                        iAppwin.fShowCanNotRenameToastMessage(qsTranslate("QObject","A folder with the same name already exists."))
                                    else
                                        iAppwin.fShowCanNotRenameToastMessage(qsTranslate("QObject","An instance with the same name already exists."))
                                }
                            } else {
                                if (trimedDisplayName.length == 0)
                                    iAppwin.fShowCanNotRenameToastMessage(qsTranslate("QObject", "Field cannot be left empty"))
                                iInstaceDisplayText.text = Qt.binding(function() { return model.instanceDisplayName })
                            }
                        }

                        Component {
                            id: iStopInstancePrompt
                            UiMessageDialog {
                                title: qsTranslate("QObject", "Stop Instance")
                                pDescription: qsTranslate("QObject", "Stop this running instance?")
                                pDialogType: UiDialogWindow.SimpleNarrow
                                pButtonsList: DialogButtonModelList {
                                    pButtons: [
                                        DialogButtonModel {
                                            pColor: UiTheme.buttons.colors.danger
                                            pText: qsTranslate("QObject", "Stop")
                                            onClicked: {
                                                model.stopButtonStatus = "Stopped"
                                                close()
                                            }
                                        },
                                        DialogButtonModel {
                                            pColor: UiTheme.buttons.colors.secondary
                                            pText: qsTranslate("QObject", "Cancel")
                                            onClicked: {
                                                close()
                                            }
                                        }
                                    ]
                                }
                            }
                        }

                        Component {
                            id: iCancelDownloadPrompt
                            UiMessageDialog {
                                title: qsTranslate("QObject", "Cancel Download")
                                pDescription: qsTranslate("QObject", "Are you sure you want to cancel the download?")
                                pDialogType: UiDialogWindow.SimpleNarrow
                                pButtonsList: DialogButtonModelList {
                                    pButtons: [
                                        DialogButtonModel {
                                            pColor: UiTheme.buttons.colors.danger
                                            pText: qsTranslate("QObject", "Yes")
                                            onClicked: {
                                                mimBackend.cancelDownloadImage();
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
                    }
                }
            }
        }
    }

    function fCloseCloneWindow(){
        pCloneInstanceWindow.close()
        iAppwin.pIsOverlayVisible =  false;
    }

    property string pVmName
    property SettingElementModelList pSettingsItems: SettingElementModelList {
        SettingElementModel {
            pButtonText: qsTranslate("QObject", "Engine");          pQmlSource: "UiPerformanceSetting.qml"
            pComponentArgs: { "pVmName": pVmName, "pParentWindow": "mim"}
        }
        SettingElementModel {
            pButtonText: qsTranslate("QObject", "Display");         pQmlSource:"UiDisplaySetting.qml"
            pComponentArgs:{ "pParentWindow": "mim"}
        }
        SettingElementModel {
            pButtonText: qsTranslate("QObject", "Renderer");        pQmlSource:"UiGraphicsSetting.qml"
            pComponentArgs:{ "pVmName": pVmName, "pParentWindow": "mim"}
        }
    }

    function fOpenSettingsWindow(vmName) {
        pVmName = vmName
        var component = Qt.createComponent("UiSettingsWindow.qml")
        if (component.status === Component.Ready) {
            pSettingsWindow = component.createObject(iAppwin,{ "pParentWindow" : "mim", "pSettingsItems": pSettingsItems})
            if (pSettingsWindow != null) {
                var shadowWidthDiff = 2 * pSettingsWindow.pShadowThickness
                var settingsWidth = Math.max(iAppwin.width + shadowWidthDiff, (800  + shadowWidthDiff))
                var settingsHeight = Math.max(iAppwin.height + shadowWidthDiff, (550 + shadowWidthDiff))
                var settingsX = iAppwin.x - ((settingsWidth / 2) - (iAppwin.width / 2))
                var settingsY = iAppwin.y - ((settingsHeight / 2) - (iAppwin.height / 2))

                if (settingsX < pSettingsWindow.screen.virtualX) {
                    if (iAppwin.x < pSettingsWindow.screen.virtualX)
                        settingsX = pSettingsWindow.screen.virtualX
                    else
                        settingsX = iAppwin.x - (shadowWidthDiff / 2)
                }
                if (settingsY < pSettingsWindow.screen.virtualY) {
                    if (iAppwin.y < pSettingsWindow.screen.virtualY)
                        settingsY = pSettingsWindow.screen.virtualY
                    else
                        settingsY = iAppwin.y - (shadowWidthDiff / 2)
                }

                if (((settingsX + settingsWidth) > pSettingsWindow.screen.virtualX + pSettingsWindow.screen.width))
                {
                    settingsX = pSettingsWindow.screen.virtualX
                            + pSettingsWindow.screen.width - settingsWidth
                }
                if (((settingsY + settingsHeight) > pSettingsWindow.screen.virtualY + pSettingsWindow.screen.height)) {
                    settingsY = pSettingsWindow.screen.virtualY
                            + pSettingsWindow.screen.height - settingsHeight
                }

                pSettingsWindow.width = settingsWidth
                pSettingsWindow.height = settingsHeight
                pSettingsWindow.x = settingsX
                pSettingsWindow.y = settingsY
                pSettingsWindow.show()
            }
        }
    }
}
