import QtQuick
import QtQuick.Layouts

Rectangle {
    id: widget

    required property var settings
    property string widgetType: "clock"

    property var now: new Date()
    readonly property real wOpacity: settings.widgetOpacity !== undefined ? settings.widgetOpacity : 0.85
    readonly property int wRadius: settings.rounding !== undefined ? settings.rounding : 12

    implicitWidth: 220
    implicitHeight: contentCol.implicitHeight + 32
    radius: wRadius
    color: Qt.rgba(0.11, 0.12, 0.15, wOpacity)
    border.width: 1
    border.color: Qt.rgba(1, 1, 1, 0.08)

    ColumnLayout {
        id: contentCol
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.margins: 16
        spacing: 8

        // --- Clock widget ---
        ColumnLayout {
            visible: widget.widgetType === "clock"
            Layout.fillWidth: true
            spacing: 4

            RowLayout {
                Layout.fillWidth: true
                spacing: 0

                Text {
                    text: Qt.formatTime(now, "HH:mm")
                    color: "#e8e8e8"
                    font.pixelSize: 36
                    font.bold: true
                    font.features: ({ "tnum": 1 })
                }

                Text {
                    Layout.alignment: Qt.AlignBottom
                    Layout.leftMargin: 4
                    Layout.bottomMargin: 4
                    text: Qt.formatTime(now, "ss")
                    color: "#8a8a8a"
                    font.pixelSize: 16
                    font.features: ({ "tnum": 1 })
                }
            }

            Text {
                Layout.fillWidth: true
                text: Qt.formatDate(now, "dddd, d MMMM")
                color: "#b0b0b0"
                font.pixelSize: 12
                elide: Text.ElideRight
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: Qt.rgba(1, 1, 1, 0.06)
            }

            Rectangle {
                Layout.fillWidth: true
                height: 4
                radius: 2
                color: Qt.rgba(1, 1, 1, 0.06)

                Rectangle {
                    width: parent.width * ((now.getHours() * 60 + now.getMinutes()) / 1440)
                    height: parent.height
                    radius: 2
                    color: settings.accentColor

                    Behavior on width { NumberAnimation { duration: 1000; easing.type: Easing.OutCubic } }
                }
            }

            Timer {
                interval: 1000
                running: true
                repeat: true
                triggeredOnStart: true
                onTriggered: now = new Date()
            }
        }

        // --- Weather widget ---
        ColumnLayout {
            visible: widget.widgetType === "weather"
            Layout.fillWidth: true
            spacing: 4

            Text {
                text: "−3°"
                color: "#e8e8e8"
                font.pixelSize: 32
                font.bold: true
                font.features: ({ "tnum": 1 })
            }

            Text {
                Layout.fillWidth: true
                text: "Москва · Облачно"
                color: "#b0b0b0"
                font.pixelSize: 12
                elide: Text.ElideRight
            }
        }

        // --- System widget ---
        ColumnLayout {
            visible: widget.widgetType === "system"
            Layout.fillWidth: true
            spacing: 6

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: "CPU"
                    color: "#b0b0b0"
                    font.pixelSize: 11
                    Layout.preferredWidth: 32
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 6
                    radius: 3
                    color: Qt.rgba(1, 1, 1, 0.06)

                    Rectangle {
                        width: parent.width * 0.42
                        height: parent.height
                        radius: 3
                        color: settings.accentColor
                    }
                }

                Text {
                    text: "42%"
                    color: "#e8e8e8"
                    font.pixelSize: 11
                    font.features: ({ "tnum": 1 })
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: "RAM"
                    color: "#b0b0b0"
                    font.pixelSize: 11
                    Layout.preferredWidth: 32
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 6
                    radius: 3
                    color: Qt.rgba(1, 1, 1, 0.06)

                    Rectangle {
                        width: parent.width * 0.67
                        height: parent.height
                        radius: 3
                        color: settings.accentColor
                    }
                }

                Text {
                    text: "67%"
                    color: "#e8e8e8"
                    font.pixelSize: 11
                    font.features: ({ "tnum": 1 })
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Text {
                    text: "Бат."
                    color: "#b0b0b0"
                    font.pixelSize: 11
                    Layout.preferredWidth: 32
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 6
                    radius: 3
                    color: Qt.rgba(1, 1, 1, 0.06)

                    Rectangle {
                        width: parent.width * 0.85
                        height: parent.height
                        radius: 3
                        color: settings.accentColor
                    }
                }

                Text {
                    text: "85%"
                    color: "#e8e8e8"
                    font.pixelSize: 11
                    font.features: ({ "tnum": 1 })
                }
            }
        }
    }
}
