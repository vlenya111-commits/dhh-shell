import QtQuick
import QtQuick.Layouts

Rectangle {
    id: bar

    required property var settings
    required property var hypr
    signal openSettings()

    readonly property bool isIslands: settings.barStyle === "islands"
    readonly property bool isFloating: settings.barStyle === "floating"
    readonly property bool isSolid: settings.barStyle === "solid"

    color: isSolid ? "#1b1c22" : Qt.rgba(0.11, 0.12, 0.15, settings.panelOpacity)

    anchors.leftMargin: isSolid ? 0 : settings.barMargin
    anchors.rightMargin: isSolid ? 0 : settings.barMargin
    anchors.topMargin: 0
    anchors.bottomMargin: 0
    radius: isSolid ? 0 : settings.barRadius
    border: isSolid ? { width: 1; color: "#3a3f4a" } : { width: 0; color: "transparent" }
    clip: true

    Behavior on anchors.leftMargin { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
    Behavior on anchors.rightMargin { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
    Behavior on radius { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
    Behavior on color { ColorAnimation { duration: 150; easing.type: Easing.OutCubic } }

    function buildWorkspaces() {
        return [
            Qt.createQmlObject('import QtQuick; import QtQuick.Layouts; Row { spacing: 6; Layout.alignment: Qt.AlignVCenter; Repeater { model: bar.hypr.workspaces; delegate: Rectangle { required property var modelData; readonly property bool active: modelData.id === bar.hypr.activeWorkspaceId; readonly property bool busy: modelData.windows > 0; readonly property bool showNumbers: settings.showWorkspaceNumbers; width: showNumbers ? 28 : (active ? 24 : (busy ? 8 : 6)); height: showNumbers ? 24 : 8; radius: showNumbers ? 7 : 4; color: active ? settings.accentColor : (showNumbers ? "#2b2f3a" : (busy ? "#55555588" : "#33333388")); Behavior on width { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } } Behavior on color { ColorAnimation { duration: 150; easing.type: Easing.OutCubic } } Text { visible: showNumbers; anchors.centerIn: parent; text: modelData.id; color: active ? "#111111" : "#d8d8d8"; font.pixelSize: 12; font.bold: active } MouseArea { anchors.fill: parent; onClicked: bar.hypr.goToWorkspace(modelData.id) } } }; Text { visible: bar.hypr.workspaces.length === 0; text: "workspaces: —"; color: "#888888"; font.pixelSize: 12 } }', bar)
        ];
    }

    RowLayout {
        id: singleLayout
        visible: !isIslands
        anchors.fill: parent
        anchors.leftMargin: isSolid ? 0 : settings.barMargin
        anchors.rightMargin: isSolid ? 0 : settings.barMargin
        spacing: 8

        Row {
            spacing: 6
            Layout.alignment: Qt.AlignVCenter

            Repeater {
                model: bar.hypr.workspaces
                delegate: Rectangle {
                    required property var modelData
                    readonly property bool active: modelData.id === bar.hypr.activeWorkspaceId
                    readonly property bool busy: modelData.windows > 0
                    readonly property bool showNumbers: settings.showWorkspaceNumbers

                    width: showNumbers ? 28 : (active ? 24 : (busy ? 8 : 6))
                    height: showNumbers ? 24 : 8
                    radius: showNumbers ? 7 : 4
                    color: active ? settings.accentColor : (showNumbers ? "#2b2f3a" : (busy ? "#55555588" : "#33333388"))

                    Behavior on width { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
                    Behavior on color { ColorAnimation { duration: 150; easing.type: Easing.OutCubic } }

                    Text {
                        visible: showNumbers
                        anchors.centerIn: parent
                        text: modelData.id
                        color: active ? "#111111" : "#d8d8d8"
                        font.pixelSize: 12
                        font.bold: active
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: bar.hypr.goToWorkspace(modelData.id)
                    }
                }
            }

            Text {
                visible: bar.hypr.workspaces.length === 0
                text: "workspaces: —"
                color: "#888888"
                font.pixelSize: 12
            }
        }

        Item { Layout.fillWidth: true }

        Text {
            id: clockText
            color: "#e6e6e6"
            font.pixelSize: 13
            font.bold: true

            Timer {
                interval: 1000
                running: true
                repeat: true
                triggeredOnStart: true
                onTriggered: clockText.text = Qt.formatDateTime(new Date(), "ddd dd MMM  HH:mm")
            }
        }

        Item { Layout.fillWidth: true }

        Rectangle {
            width: 84
            height: 26
            radius: 7
            color: settingsBtn.containsMouse ? bar.settings.accentColor : "#2b2f3a"

            Text {
                anchors.centerIn: parent
                text: "Настройки"
                color: settingsBtn.containsMouse ? "#111111" : "#e6e6e6"
                font.pixelSize: 12
            }

            MouseArea {
                id: settingsBtn
                anchors.fill: parent
                hoverEnabled: true
                onClicked: bar.openSettings()
            }
        }
    }

    RowLayout {
        id: islandsLayout
        visible: isIslands
        anchors.fill: parent
        spacing: settings.islandSpacing

        Rectangle {
            radius: settings.barRadius
            color: "#2b2f3a"
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 8
                anchors.topMargin: 8
                anchors.bottomMargin: 8
                spacing: 8

                Row {
                    spacing: 6
                    Layout.alignment: Qt.AlignVCenter

                    Repeater {
                        model: bar.hypr.workspaces
                        delegate: Rectangle {
                            required property var modelData
                            readonly property bool active: modelData.id === bar.hypr.activeWorkspaceId
                            readonly property bool busy: modelData.windows > 0
                            readonly property bool showNumbers: settings.showWorkspaceNumbers

                            width: showNumbers ? 28 : (active ? 24 : (busy ? 8 : 6))
                            height: showNumbers ? 24 : 8
                            radius: showNumbers ? 7 : 4
                            color: active ? settings.accentColor : (showNumbers ? "#2b2f3a" : (busy ? "#55555588" : "#33333388"))

                            Behavior on width { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
                            Behavior on color { ColorAnimation { duration: 150; easing.type: Easing.OutCubic } }

                            Text {
                                visible: showNumbers
                                anchors.centerIn: parent
                                text: modelData.id
                                color: active ? "#111111" : "#d8d8d8"
                                font.pixelSize: 12
                                font.bold: active
                            }

                            MouseArea {
                                anchors.fill: parent
                                onClicked: bar.hypr.goToWorkspace(modelData.id)
                            }
                        }
                    }

                    Text {
                        visible: bar.hypr.workspaces.length === 0
                        text: "workspaces: —"
                        color: "#888888"
                        font.pixelSize: 12
                    }
                }

                Item { Layout.fillWidth: true }

                Text {
                    color: "#e6e6e6"
                    font.pixelSize: 13
                    font.bold: true

                    Timer {
                        interval: 1000
                        running: true
                        repeat: true
                        triggeredOnStart: true
                        onTriggered: text = Qt.formatDateTime(new Date(), "ddd dd MMM  HH:mm")
                    }
                }
            }
        }

        Item { Layout.fillWidth: true }

        Rectangle {
            width: 84
            radius: settings.barRadius
            color: "#2b2f3a"
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 8
                anchors.topMargin: 8
                anchors.bottomMargin: 8

                Rectangle {
                    width: 68
                    height: 26
                    radius: 6
                    color: settingsBtn.containsMouse ? bar.settings.accentColor : "#3a3f4a"

                    Text {
                        anchors.centerIn: parent
                        text: "Настройки"
                        color: settingsBtn.containsMouse ? "#111111" : "#e6e6e6"
                        font.pixelSize: 11
                    }

                    MouseArea {
                        id: settingsBtn
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: bar.openSettings()
                    }
                }
            }
        }
    }
}
