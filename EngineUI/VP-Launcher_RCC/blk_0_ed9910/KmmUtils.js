var keyImages = [
            "MouseLButton",
            "MouseRButton",
            "MouseMButton",
            "Left",
            "Up",
            "Right",
            "Down",
            "GamepadDpadUp",
            "GamepadDpadDown",
            "GamepadDpadLeft",
            "GamepadDpadRight"
        ]

var keyTextMap = {
    "32": "Space",
    "16777217": "Tab",
    "16777220": "Enter",
    "16777223": "Delete",
    "16777234": "Left",
    "16777235": "Up",
    "16777236": "Right",
    "16777237": "Down",
    "16777252": "CapsLock",
    "16777264": "F1",
    "16777265": "F2",
    "16777266": "F3",
    "16777267": "F4",
    "16777268": "F5",
    "16777269": "F6",
    "16777270": "F7",
    "16777271": "F8",
    "16777272": "F9",
    "16777273": "F10",
    "16777274": "F11",
    "16777275": "F12",
    "34":"Oem7",
    "39": "Oem7",
    "43": "OemPlus",
    "44": "OemComma",
    "45": "OemMinus",
    "46": "OemPeriod",
    "47": "Oem2",
    "58": "Oem1",
    "59": "Oem1",
    "60": "OemComma",
    "61": "OemPlus",
    "62": "OemPeriod",
    "63": "Oem2",
    "91": "Oem4",
    "92": "Oem5",
    "93": "Oem6",
    "95": "OemMinus",
    "96": "Oem3",
    "123": "Oem4",
    "124": "Oem5",
    "125": "Oem6",
    "126": "Oem3",
    "48": "0",
    "49": "1",
    "50": "2",
    "51": "3",
    "52": "4",
    "53": "5",
    "54": "6",
    "55": "7",
    "56": "8",
    "57": "9",
    "65":"A",
    "66":"B",
    "67":"C",
    "68":"D",
    "69":"E",
    "70":"F",
    "71":"G",
    "72":"H",
    "73":"I",
    "74":"J",
    "75":"K",
    "76":"L",
    "77":"M",
    "78":"N",
    "79":"O",
    "80":"P",
    "81":"Q",
    "82":"R",
    "83":"S",
    "84":"T",
    "85":"U",
    "86":"V",
    "87":"W",
    "88":"X",
    "89":"Y",
    "90":"Z",
    "41": "0",
    "33": "1",
    "64": "2",
    "35": "3",
    "36": "4",
    "37": "5",
    "94": "6",
    "38": "7",
    "42": "8",
    "40": "9"
}

var keysTranslationMap = {
    "Space": qsTranslate("QObject", "Space"),
    "MouseXButton1": qsTranslate("QObject", "X button1"),
    "MouseXButton2": qsTranslate("QObject", "X button2"),
    "MouseWheelUp": qsTranslate("QObject", "MouseWheelUp"),
    "MouseWheelDown": qsTranslate("QObject", "MouseWheelDown")
}

function getGlRect() {
    var gx = plrBackend.glWinRect[0]
    var gw = Math.max(1, plrBackend.glWinRect[2])
    var gh = Math.max(1, plrBackend.glWinRect[3])
    var appH = 0
    var topOff = 0
    var botOff = 39
    var hasSource = false

    if (typeof iAppwin !== "undefined" && iAppwin && typeof iAppwin.pGlTopOffset === "number") {
        hasSource = true
        topOff = iAppwin.pGlTopOffset
        botOff = (typeof iAppwin.pGlBottomOffset === "number") ? iAppwin.pGlBottomOffset : 39
        appH = iAppwin.height
    } else if (typeof iKmmEditorWin !== "undefined" && iKmmEditorWin && typeof iKmmEditorWin.pGlTopOffset === "number") {
        hasSource = true
        topOff = iKmmEditorWin.pGlTopOffset
        botOff = iKmmEditorWin.pGlBottomOffset
        appH = iKmmEditorWin.pAppHeight
    } else if (typeof iRoot !== "undefined" && iRoot && iRoot.Window && iRoot.Window.window && typeof iRoot.Window.window.pGlTopOffset === "number") {
        hasSource = true
        topOff = iRoot.Window.window.pGlTopOffset
        botOff = iRoot.Window.window.pGlBottomOffset
        appH = iRoot.Window.window.pAppHeight
    }

    var gy = (hasSource && topOff === 0) ? plrBackend.glWinRect[1] : Math.max(plrBackend.glWinRect[1], hasSource ? topOff : (plrBackend.glWinRect[1] <= 2 ? 37 : 0))
    if (hasSource && topOff > 0 && appH > 0) {
        gh = Math.min(gh, Math.max(1, appH - gy - botOff))
    }
    return [gx, gy, gw, gh]
}

function glX() { return getGlRect()[0] }
function glY() { return getGlRect()[1] }
function glW() { return getGlRect()[2] }
function glH() { return getGlRect()[3] }

function clampCenterPercent(centerX, centerY, width, height) {
    var r = getGlRect()
    var gx = r[0]
    var gy = r[1]
    var gw = Math.max(1, r[2])
    var gh = Math.max(1, r[3])
    var halfW = Math.min(Math.max(0, width) / 2, gw / 2)
    var halfH = Math.min(Math.max(0, height) / 2, gh / 2)
    var cx = Math.max(gx + halfW, Math.min(gx + gw - halfW, centerX))
    var cy = Math.max(gy + halfH, Math.min(gy + gh - halfH, centerY))
    return {
        xPct: (((cx - gx) * 100) / gw).toFixed(2),
        yPct: (((cy - gy) * 100) / gh).toFixed(2),
        cx: cx,
        cy: cy
    }
}

function clampVisualX(rawX, width) {
    var r = getGlRect()
    var gx = r[0]
    var gw = Math.max(1, r[2])
    return Math.max(gx, Math.min(gx + Math.max(0, gw - Math.max(0, width)), rawX))
}

function clampVisualY(rawY, height) {
    var r = getGlRect()
    var gy = r[1]
    var gh = Math.max(1, r[3])
    return Math.max(gy, Math.min(gy + Math.max(0, gh - Math.max(0, height)), rawY))
}

function moveItem(control, x, y, width, height, startingMouse, currentMouse, type = undefined) {
    var newX = x + currentMouse.x - startingMouse.x
    var newY = y + currentMouse.y - startingMouse.y
    var res = clampCenterPercent(newX + width / 2, newY + height / 2, width, height)
    if (type === "Swipe") {
        control.x1 = res.xPct
        control.y1 = res.yPct
    } else {
        control.x = res.xPct
        control.y = res.yPct
    }
}

function keyPressed(event, rootItem) {
    // If we cant identify what key came
    if (event.key === 0)
        return

    // Empty the text field
    if (event.key === Qt.Key_Backspace) {
        if (pComposedKey === "")
            rootItem.pComposedKey = ""
        return
    }

    // Dont do anything
    if(event.key === Qt.Key_Escape) {
        return
    }

    if (event.isAutoRepeat)
        return

    event.accepted = true
    rootItem.pComposedKey = kmmBackend.getCurrentCombo()
}


var itemComponent = null;
var draggedItem = null;
var startingMouse;
var posnInWindow;
//var i = 0;
function startDrag(mouse, type)
{
    posnInWindow = iControlRect.mapToItem(iCanvasRect, 0, 0);
    startingMouse = { x: mouse.x, y: mouse.y }
    loadComponent(type);
}

//Creation is split into two functions due to an asynchronous wait while
//possible external files are loaded.

function loadComponent(type) {
    // console.log("creating componenet" + i)
    //i = i+1
    if (itemComponent !== null) { // component has been previously loaded
        createItem(type);
        return;
    }

    itemComponent = Qt.createComponent(iControlRect.componentFile);
    if (itemComponent.status === Component.Loading)  //Depending on the content, it can be ready or error immediately
        component.statusChanged.connect(createItem);
    else
        createItem(type);
}

function createItem() {
    console.log(iControlRect.dragImage)
    if (itemComponent.status === Component.Ready && draggedItem === null) {
        draggedItem = itemComponent.createObject(iKmmEditorWin, {x: posnInWindow.x, y: posnInWindow.y});
        draggedItem.fCreateNewControl()
        if (type === "Swipe") {
            draggedItem.pKmmControl.x1 = posnInWindow.x
            draggedItem.pKmmControl.y1 = posnInWindow.y
        }
        else {
            draggedItem.pKmmControl.x = posnInWindow.x
            draggedItem.pKmmControl.y = posnInWindow.y
        }

        // make sure created item is above the ground layer
    } else if (itemComponent.status === Component.Error) {
        draggedItem = null;
        console.log("error creating component");
        console.log(itemComponent.errorString());
    }
}

function continueDrag(mouse, type)
{
    if (draggedItem === null)
        return;

    var w = draggedItem.width > 0 ? draggedItem.width : 36
    var h = draggedItem.height > 0 ? draggedItem.height : 36
    moveItem(draggedItem.pKmmControl, posnInWindow.x, posnInWindow.y, w, h, startingMouse, mouse, type)
}

function endDrag(mouse, type)
{
    if (draggedItem === null)
        return;

    var dropX = posnInWindow.x + mouse.x
    var dropY = posnInWindow.y + mouse.y
    var overPanel = (typeof iEditorControlsRect !== "undefined" && iEditorControlsRect !== null
                     && dropX >= iEditorControlsRect.x && dropX <= (iEditorControlsRect.x + iEditorControlsRect.width)
                     && dropY >= iEditorControlsRect.y && dropY <= (iEditorControlsRect.y + iEditorControlsRect.height))
    if (overPanel || draggedItem.x > iKmmEditorWin.width) { //Don't drop it in the toolbox
        if (type === "Swipe") {
            draggedItem.fDeleteSwipeControls()
        }
        else
            kmmBackend.kmmEditorDeleteControl(draggedItem.pKmmControl)
        draggedItem = null;
    } else {
        if (type === "Swipe")
            draggedItem.fSetControlsPosition()
        else if(type === "Zoom" || type === "MouseZoom")
            draggedItem.fAssignCoordinates()

        draggedItem.fInEditableMode()
        draggedItem = null;
    }
}

function getPercentValue(val)
{
    var valF = parseFloat(val)
    if (isNaN(valF) || valF < 0)
        return 0
    return valF <= 100 ? valF : 100
}

function deleteControl(visualItem, control)
{
    visualItem.visible = false
    kmmBackend.kmmEditorDeleteControl(control)
}

function openControlMenu(anchorItem, localX, localY, onAdditional, onDelete, winRef)
{
    var win = null
    if (typeof iKmmEditorWin !== "undefined" && iKmmEditorWin !== null && typeof iKmmEditorWin.fOpenControlMenu === "function") {
        win = iKmmEditorWin
    } else if (winRef && typeof winRef.fOpenControlMenu === "function") {
        win = winRef
    } else {
        var p = anchorItem ? anchorItem.parent : null
        while (p) {
            if (typeof p.fOpenControlMenu === "function") {
                win = p
                break
            }
            p = p.parent
        }
    }
    if (win) {
        win.fOpenControlMenu(anchorItem, localX, localY, onAdditional, onDelete)
    }
}
