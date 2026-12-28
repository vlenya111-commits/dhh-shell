import Quickshell
import Quickshell.Wayland
import QtQuick
import "ui"
import "services"

// ПРОВЕРИТЬ при первом запуске: API Quickshell (ShellRoot/FloatingWindow/StdioCollector)
// и имена опций Hyprland для 0.55.2 (см. services/HyprlandService.qml).
ShellRoot {
    id: root

    SettingsService { id: settingsSvc }
    HyprlandService { id: hyprSvc }

    property bool settingsOpen: false

    Connections {
        target: settingsSvc
        function onChanged() { hyprSvc.apply(settingsSvc); }
    }

    function updateAndApply() {
        hyprSvc.apply(settingsSvc);
        saveTimer.restart();
    }

    Timer {
        id: saveTimer
        interval: 300
        repeat: false
        onTriggered: settingsSvc.save()
    }

    Variants {
        model: Quickshell.screens
        delegate: PanelWindow {
            required property var modelData
            screen: modelData
            anchors { top: true; left: true; right: true }
            implicitHeight: settingsSvc.panelHeight
                exclusiveZone: settingsSvc.barStyle === "solid" ? settingsSvc.panelHeight : settingsSvc.panelHeight + settingsSvc.barMargin
            color: "transparent"

            Bar {
                anchors.fill: parent
                settings: settingsSvc
                hypr: hyprSvc
                onOpenSettings: root.settingsOpen = !root.settingsOpen
            }
        }
    }

    LazyLoader {
        active: root.settingsOpen
        component: SettingsWindow {
            settings: settingsSvc
            onCloseRequested: root.settingsOpen = false
            onSettingEdited: root.updateAndApply()
            onResetRequested: settingsSvc.resetToDefaults()
        }
    }

    Variants {
        model: Quickshell.screens
        delegate: PanelWindow {
            required property var modelData
            screen: modelData
            anchors { top: true; left: true }
            margins.top: 80
            margins.left: 20
            width: 220
            height: 200
            color: "transparent"
            exclusiveZone: 0

            DesktopWidget {
                anchors.fill: parent
                settings: settingsSvc
                widgetType: "clock"
            }
        }
    }
}
