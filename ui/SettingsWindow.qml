import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import "../services/ThemeDefaults.js" as Theme

FloatingWindow {
    id: win

    required property var settings
    signal closeRequested()
    signal settingEdited()
    signal resetRequested()

    title: "Настройки оболочки"
    visible: true
    implicitWidth: 480
    implicitHeight: 560
    color: "#1e2030"
    onClosed: win.closeRequested()

    ScrollView {
        anchors.fill: parent
        anchors.margins: 20
        contentWidth: availableWidth

        ColumnLayout {
            width: parent.width
            spacing: 12

            Text {
                text: "Внешний вид"
                color: "#e8e8e8"
                font.pixelSize: 20
                font.bold: true
            }

            Text { text: "Внутренние отступы (gaps_in): " + settings.gapsIn; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.gaps_in.min; to: Theme.limits.gaps_in.max
                stepSize: Theme.limits.gaps_in.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.gapsIn
                onValueChanged: settings.gapsIn = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            Text { text: "Внешние отступы (gaps_out): " + settings.gapsOut; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.gaps_out.min; to: Theme.limits.gaps_out.max
                stepSize: Theme.limits.gaps_out.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.gapsOut
                onValueChanged: settings.gapsOut = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            Text { text: "Толщина рамок (border_size): " + settings.borderSize; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.border_size.min; to: Theme.limits.border_size.max
                stepSize: Theme.limits.border_size.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.borderSize
                onValueChanged: settings.borderSize = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            Text { text: "Скругление углов: " + settings.rounding; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.rounding.min; to: Theme.limits.rounding.max
                stepSize: Theme.limits.rounding.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.rounding
                onValueChanged: settings.rounding = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            RowLayout {
                Layout.fillWidth: true
                Text { text: "Размытие (blur)"; color: "#d0d0d0"; Layout.fillWidth: true }
                Switch {
                    checked: settings.blurEnabled
                    onToggled: { settings.blurEnabled = checked; win.settingEdited(); }
                }
            }

            Text { text: "Прозрачность панели: " + settings.panelOpacity.toFixed(2); color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.panel_opacity.min; to: Theme.limits.panel_opacity.max
                stepSize: Theme.limits.panel_opacity.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.panelOpacity
                onValueChanged: settings.panelOpacity = Math.round(value * 100) / 100
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            RowLayout {
                Layout.fillWidth: true
                Text { text: "Показывать номера рабочих столов"; color: "#d0d0d0"; Layout.fillWidth: true }
                Switch {
                    checked: settings.showWorkspaceNumbers
                    onToggled: { settings.showWorkspaceNumbers = checked; win.settingEdited(); }
                }
            }

            Text { text: "Панель"; color: "#e8e8e8"; font.pixelSize: 20; font.bold: true }

            Text { text: "Стиль панели"; color: "#d0d0d0" }
            RowLayout {
                Layout.fillWidth: true
                spacing: 4

                Rectangle {
                    Layout.fillWidth: true
                    height: 30
                    radius: 6
                    color: settings.barStyle === "islands" ? settings.accentColor : "#3a3f4a"
                    Text {
                        anchors.centerIn: parent
                        text: "Островки"
                        color: settings.barStyle === "islands" ? "#111111" : "#e6e6e6"
                        font.pixelSize: 11
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: settings.barStyle = "islands"
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 30
                    radius: 6
                    color: settings.barStyle === "floating" ? settings.accentColor : "#3a3f4a"
                    Text {
                        anchors.centerIn: parent
                        text: "Парящая"
                        color: settings.barStyle === "floating" ? "#111111" : "#e6e6e6"
                        font.pixelSize: 11
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: settings.barStyle = "floating"
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    height: 30
                    radius: 6
                    color: settings.barStyle === "solid" ? settings.accentColor : "#3a3f4a"
                    Text {
                        anchors.centerIn: parent
                        text: "Вплотную"
                        color: settings.barStyle === "solid" ? "#111111" : "#e6e6e6"
                        font.pixelSize: 11
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: settings.barStyle = "solid"
                    }
                }
            }

            Text { text: "Отступ от краев: " + settings.barMargin; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.bar_margin.min; to: Theme.limits.bar_margin.max
                stepSize: Theme.limits.bar_margin.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.barMargin
                onValueChanged: settings.barMargin = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            Text { text: "Скругление панели: " + settings.barRadius; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.bar_radius.min; to: Theme.limits.bar_radius.max
                stepSize: Theme.limits.bar_radius.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.barRadius
                onValueChanged: settings.barRadius = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
            }

            Text { text: "Зазор островков: " + settings.islandSpacing; color: "#d0d0d0" }
            Slider {
                Layout.fillWidth: true
                from: Theme.limits.island_spacing.min; to: Theme.limits.island_spacing.max
                stepSize: Theme.limits.island_spacing.step; snapMode: Slider.SnapAlways
                Component.onCompleted: value = settings.islandSpacing
                onValueChanged: settings.islandSpacing = Math.round(value)
                onPressedChanged: if (!pressed) win.settingEdited()
                enabled: settings.barStyle === "islands"
                opacity: settings.barStyle === "islands" ? 1 : 0.5
            }

            Text { text: "Акцентный цвет (hex)"; color: "#d0d0d0" }
            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                Rectangle {
                    width: 30; height: 30; radius: 6
                    color: settings.accentColor
                    border.color: "#555555"
                }
                TextField {
                    Layout.fillWidth: true
                    text: settings.accentColor
                    placeholderText: "#7aa2f7"
                    onEditingFinished: {
                        const v = text.trim();
                        if (/^#[0-9A-Fa-f]{6}$/.test(v)) {
                            settings.accentColor = v;
                            win.settingEdited();
                        }
                    }
                }
            }

            Item { Layout.preferredHeight: 6 }

            Button {
                text: "Сбросить тему по умолчанию"
                Layout.fillWidth: true
                onClicked: win.resetRequested()
            }

            Text {
                text: "Изменения применяются сразу и сохраняются в settings.json."
                color: "#8a8a8a"
                font.pixelSize: 11
                wrapMode: Text.Wrap
                Layout.fillWidth: true
            }
        }
    }
}
