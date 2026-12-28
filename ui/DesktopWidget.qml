import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

PanelWindow {
    id: widgetWindow

    required property var settings
    property var systemStatus: null
    property string widgetId: ""

    WlrLayershell.layer: WlrLayer.Bottom
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    readonly property var currentWidget: {
        if (!settings || !settings.widgets) return null;
        for (var i = 0; i < settings.widgets.length; i++) {
            if (settings.widgets[i].id === widgetId) return settings.widgets[i];
        }
        return null;
    }

    readonly property string widgetType: currentWidget ? (currentWidget.type || "clock") : "clock"
    property real widgetX: currentWidget ? (currentWidget.x !== undefined ? currentWidget.x : 0) : 0
    property real widgetY: currentWidget ? (currentWidget.y !== undefined ? currentWidget.y : 0) : 0
    readonly property string widgetText: currentWidget ? (currentWidget.text || "") : ""

    anchors { top: true; left: true }
    margins.top: widgetY
    margins.left: widgetX

    width: 220

    property var now: new Date()
    readonly property real wOpacity: settings.widgetOpacity !== undefined ? settings.widgetOpacity : (settings.panelOpacity !== undefined ? settings.panelOpacity : 0.85)
    readonly property int wRadius: settings.rounding !== undefined ? settings.rounding : 12

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: now = new Date()
    }

    function updateWidgetPosition(newX, newY) {
        if (!settings || !settings.widgets) return;
        var widgets = settings.widgets;
        for (var i = 0; i < widgets.length; i++) {
            if (widgets[i].id === widgetId) {
                widgets[i].x = newX;
                widgets[i].y = newY;
                break;
            }
        }
    }

    Rectangle {
        id: card
        anchors.fill: parent
        radius: wRadius
        color: Qt.rgba(0.11, 0.12, 0.15, wOpacity)
        border.width: 1
        border.color: Qt.rgba(1, 1, 1, 0.08)

        implicitHeight: contentCol.implicitHeight + 28
        height: implicitHeight

        ColumnLayout {
            id: contentCol
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.margins: 14
            spacing: 8

            // --- Header with drag handle ---
            RowLayout {
                Layout.fillWidth: true
                spacing: 6

                Rectangle {
                    width: 6
                    height: 6
                    radius: 3
                    color: settings.accentColor
                    Layout.alignment: Qt.AlignVCenter
                }

                Text {
                    text: widgetType === "clock" ? "ВРЕМЯ" : (widgetType === "notes" ? "ЗАМЕТКА" : (widgetType === "weather" ? "ПОГОДА" : "СИСТЕМА"))
                    color: "#8a8a8a"
                    font.pixelSize: 10
                    font.bold: true
                    font.letterSpacing: 1.2
                    Layout.fillWidth: true
                }

                Text {
                    visible: widgetType === "clock"
                    text: Math.round(((now.getHours() * 60 + now.getMinutes()) / 1440) * 100) + "%"
                    color: "#8a8a8a"
                    font.pixelSize: 10
                    font.features: ({ "tnum": 1 })
                }
            }

            // --- Clock ---
            ColumnLayout {
                visible: widgetType === "clock"
                Layout.fillWidth: true
                spacing: 4

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 4

                    Text {
                        text: Qt.formatTime(now, "HH:mm")
                        color: "#e8e8e8"
                        font.pixelSize: 32
                        font.bold: true
                        font.features: ({ "tnum": 1 })
                    }

                    Text {
                        Layout.alignment: Qt.AlignBottom
                        Layout.bottomMargin: 4
                        text: Qt.formatTime(now, "ss")
                        color: "#6a6a6a"
                        font.pixelSize: 14
                        font.features: ({ "tnum": 1 })
                    }
                }

                Text {
                    Layout.fillWidth: true
                    text: Qt.formatDate(now, "dddd, d MMMM", Qt.locale("ru_RU"))
                    color: "#b0b0b0"
                    font.pixelSize: 12
                    elide: Text.ElideRight
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 3
                    radius: 1.5
                    color: Qt.rgba(1, 1, 1, 0.06)

                    Rectangle {
                        width: parent.width * ((now.getHours() * 60 + now.getMinutes()) / 1440)
                        height: parent.height
                        radius: 1.5
                        color: settings.accentColor

                        Behavior on width { NumberAnimation { duration: 1000; easing.type: Easing.OutCubic } }
                    }
                }
            }

            // --- Notes ---
            TextEdit {
                visible: widgetType === "notes"
                Layout.fillWidth: true
                implicitHeight: 60
                text: widgetText
                color: "#d0d0d0"
                font.pixelSize: 13
                wrapMode: TextEdit.Wrap
                selectByMouse: true
                onTextChanged: {
                    if (!settings || !settings.widgets) return;
                    var widgets = settings.widgets;
                    for (var i = 0; i < widgets.length; i++) {
                        if (widgets[i].id === widgetId) {
                            widgets[i].text = text;
                            break;
                        }
                    }
                }
            }

            // --- Weather ---
            ColumnLayout {
                visible: widgetType === "weather"
                Layout.fillWidth: true
                spacing: 2

                Text {
                    text: (systemStatus && systemStatus.weatherTemp !== undefined) ? systemStatus.weatherTemp + "°" : "—°"
                    color: "#e8e8e8"
                    font.pixelSize: 32
                    font.bold: true
                    font.features: ({ "tnum": 1 })
                }

                Text {
                    Layout.fillWidth: true
                    text: (systemStatus && systemStatus.weatherCity) ? systemStatus.weatherCity : "Город"
                    color: "#b0b0b0"
                    font.pixelSize: 12
                    elide: Text.ElideRight
                }
            }

            // --- System (and any other type) ---
            ColumnLayout {
                visible: widgetType !== "clock" && widgetType !== "notes" && widgetType !== "weather"
                Layout.fillWidth: true
                spacing: 6

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Text {
                        text: "Громкость"
                        color: "#b0b0b0"
                        font.pixelSize: 11
                        Layout.preferredWidth: 70
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 4
                        radius: 2
                        color: Qt.rgba(1, 1, 1, 0.06)

                        Rectangle {
                            width: parent.width * ((systemStatus && systemStatus.volume !== undefined) ? systemStatus.volume / 100 : 0.5)
                            height: parent.height
                            radius: 2
                            color: settings.accentColor
                        }
                    }

                    Text {
                        text: (systemStatus && systemStatus.volume !== undefined) ? systemStatus.volume + "%" : "—"
                        color: "#e8e8e8"
                        font.pixelSize: 11
                        font.features: ({ "tnum": 1 })
                    }
                }

                RowLayout {
                    Layout.fillWidth: true
                    spacing: 8

                    Text {
                        text: "Сеть"
                        color: "#b0b0b0"
                        font.pixelSize: 11
                        Layout.preferredWidth: 70
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        height: 4
                        radius: 2
                        color: Qt.rgba(1, 1, 1, 0.06)

                        Rectangle {
                            width: parent.width * ((systemStatus && systemStatus.network !== undefined) ? systemStatus.network / 100 : 0.7)
                            height: parent.height
                            radius: 2
                            color: settings.accentColor
                        }
                    }

                    Text {
                        text: (systemStatus && systemStatus.network !== undefined) ? systemStatus.network + "%" : "—"
                        color: "#e8e8e8"
                        font.pixelSize: 11
                        font.features: ({ "tnum": 1 })
                    }
                }
            }
        }

        // Drag handle (transparent overlay at top)
        MouseArea {
            id: dragArea
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            height: 24
            cursorShape: pressed ? Qt.ClosedHandCursor : Qt.OpenHandCursor

            property real startX: 0
            property real startY: 0
            property real startWX: 0
            property real startWY: 0

            onPressed: function(mouse) {
                startX = mouse.x;
                startY = mouse.y;
                startWX = widgetX;
                startWY = widgetY;
            }

            onPositionChanged: function(mouse) {
                if (pressed) {
                    var newX = startWX + (mouse.x - startX);
                    var newY = startWY + (mouse.y - startY);
                    widgetX = newX;
                    widgetY = newY;
                    updateWidgetPosition(newX, newY);
                }
            }
        }
    }
}
