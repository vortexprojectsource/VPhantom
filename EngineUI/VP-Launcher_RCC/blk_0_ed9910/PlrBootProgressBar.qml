import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15

Item {
    id: iBootRoot
    clip: true

    property bool pBootImageButtonVisible: false
    property bool pBootAppDataVisible: false
    property bool pBootAppInfoVisible: false
    property bool pBootRectVisible: false

    // Normalized 0..1 boot progress read from plr.qml's iProgressBar
    property real pRawProgress: (typeof iProgressBar !== "undefined" && iProgressBar)
                                ? Math.max(0.0, Math.min(1.0, iProgressBar.value / 99.0))
                                : 0.0
    property real pSmoothProgress: pRawProgress

    Behavior on pSmoothProgress {
        NumberAnimation {
            duration: 180
            easing.type: Easing.OutCubic
        }
    }

    onPSmoothProgressChanged: {
        iWaveCanvas.requestPaint()
    }

    // Pure seamless obsidian canvas matching VPhantom theme
    Rectangle {
        anchors.fill: parent
        color: UiTheme.colors.primary100
    }

    // Kept hidden for external C++/QML property compatibility without cluttering the screen
    Image {
        id: iBootImage
        visible: false
        source: ""
        width: parent.width
        height: parent.height
    }

    Text {
        id: iBootLoadingText
        visible: false
        text: ""
    }

    Column {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -22
        spacing: 20

        Item {
            id: iLogoFrame
            anchors.horizontalCenter: parent.horizontalCenter
            width: Math.max(156, Math.min(220, iBootRoot.width * 0.23))
            height: Math.round(width * (148.0 / 240.0))

            // Instant fallback while Canvas decodes bundled PNGs
            Image {
                anchors.fill: parent
                source: "qrcAssets/VPhantomBootLogoDark.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
                mipmap: true
                visible: !iWaveCanvas.pImagesReady
            }

            Canvas {
                id: iWaveCanvas
                anchors.fill: parent
                antialiasing: true
                renderStrategy: Canvas.Cooperative

                readonly property string darkLogoUrl: Qt.resolvedUrl("qrcAssets/VPhantomBootLogoDark.png")
                readonly property string whiteLogoUrl: Qt.resolvedUrl("qrcAssets/VPhantomBootLogoWhite.png")
                property bool pImagesReady: isImageLoaded(darkLogoUrl) && isImageLoaded(whiteLogoUrl)
                property real phase: 0.0

                Component.onCompleted: {
                    loadImage(darkLogoUrl)
                    loadImage(whiteLogoUrl)
                }

                onImageLoaded: {
                    pImagesReady = isImageLoaded(darkLogoUrl) && isImageLoaded(whiteLogoUrl)
                    requestPaint()
                }

                Timer {
                    interval: 22
                    repeat: true
                    running: iBootRoot.visible
                    onTriggered: {
                        iWaveCanvas.phase = (iWaveCanvas.phase + 0.14) % (Math.PI * 200)
                        iWaveCanvas.requestPaint()
                    }
                }

                function buildWaveClipPath(ctx, w, h, baseLineY, waveAmp, wavePhase, freq1, freq2, altShift) {
                    ctx.beginPath()
                    ctx.moveTo(-2, h + 4)
                    var step = 3
                    for (var x = -2; x <= w + step; x += step) {
                        var y = baseLineY
                                + Math.sin(x * freq1 + wavePhase) * waveAmp
                                + Math.cos(x * freq2 - wavePhase * 1.25 + altShift) * (waveAmp * 0.34)
                        ctx.lineTo(x, y)
                    }
                    ctx.lineTo(w + 4, h + 4)
                    ctx.closePath()
                }

                onPaint: {
                    var ctx = getContext("2d")
                    var w = width
                    var h = height
                    if (w <= 0 || h <= 0)
                        return

                    ctx.clearRect(0, 0, w, h)
                    if (!isImageLoaded(darkLogoUrl) || !isImageLoaded(whiteLogoUrl))
                        return

                    var p = Math.max(0.0, Math.min(1.0, iBootRoot.pSmoothProgress))

                    // Layer 1: Monochrome dark charcoal silhouette
                    ctx.globalAlpha = 1.0
                    ctx.drawImage(darkLogoUrl, 0, 0, w, h)

                    if (p <= 0.002)
                        return

                    // Amplitude swells through mid-fill and flattens as the glass fills completely
                    var edgeTaper = Math.sin(Math.min(1.0, p) * Math.PI)
                    var amp = p >= 0.992 ? 0.0 : (2.6 + edgeTaper * 7.4)
                    var fillY = (h - 3) - p * (h + 3)

                    // Layer 2: Back translucent wave depth
                    ctx.save()
                    buildWaveClipPath(ctx, w, h, fillY - 2.2, amp * 0.85, -phase * 0.78 + 1.9, 0.052, 0.088, 1.1)
                    ctx.clip()
                    ctx.globalAlpha = 0.40
                    ctx.drawImage(whiteLogoUrl, 0, 0, w, h)
                    ctx.restore()

                    // Layer 3: Primary pure-white undulating liquid fill inside VP logo silhouette
                    ctx.save()
                    buildWaveClipPath(ctx, w, h, fillY, amp, phase, 0.045, 0.082, 0.4)
                    ctx.clip()
                    ctx.globalAlpha = 1.0
                    ctx.drawImage(whiteLogoUrl, 0, 0, w, h)
                    ctx.restore()
                }
            }
        }

        // App-launch branding shown cleanly only when launching directly into a specific app
        Column {
            visible: pBootAppInfoVisible && iBootAppTitle.text !== "" && iBootRoot.height > 320
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 4
            Image {
                id: iBootAppImage
                anchors.horizontalCenter: parent.horizontalCenter
                width: 52
                height: 52
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
            Text {
                id: iBootAppTitle
                anchors.horizontalCenter: parent.horizontalCenter
                font: UiTheme.fonts.titleMedium
                color: UiTheme.colors.primary10
            }
            Text {
                id: iBootAppDetails
                anchors.horizontalCenter: parent.horizontalCenter
                font: UiTheme.fonts.bodySmall
                color: UiTheme.colors.primary30
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            visible: !pBootAppInfoVisible
            text: Math.round(iBootRoot.pRawProgress * 100) + "%"
            font: Qt.font({
                "family": "Rubik",
                "pixelSize": 13,
                "weight": Font.Medium,
                "letterSpacing": 0.8
            })
            color: UiTheme.colors.primary30
        }
    }

    Rectangle {
        id: iPromotionInfoRect
        visible: false
        Text { id: iPromotionInfoText }
    }

    UiButton {
        id: iBootImageBtn
        visible: false
        pSize: UiTheme.buttons.sizes.medium
        pColor: UiTheme.buttons.colors.accent
    }

    function fPromotionClick() {
        plrBackend.bootPromotionButtonClicked()
    }

    function fSetBootPromotion(imagePath, buttonText, buttonClickMessage) {
        // Keep boot canvas clean and minimalist on VPhantom logo
    }

    function fSetDefaultAppSpecificBootBanner(fileName, title, appDetails) {
        if (fileName && title) {
            iBootAppImage.source = "file:///" + fileName
            iBootAppTitle.text = title
            iBootAppDetails.text = appDetails || ""
            pBootAppInfoVisible = true
        }
    }
}
