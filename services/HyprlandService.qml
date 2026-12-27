import QtQuick
import Quickshell.Io

QtObject {
    id: root

    property string themeConfPath: "/home/dhh/.config/quickshell/dhh-shell/theme.conf"
    property var workspaces: []
    property int activeWorkspaceId: 1

    // ПРОВЕРИТЬ при первом запуске (Hyprland 0.55.2): имена/формат опций.
    // Стандарт: general:gaps_in, general:gaps_out, general:border_size,
    // decoration:rounding, decoration:blur:enabled
    function apply(settings) {
        const cmds = [
            "hyprctl keyword general:gaps_in " + settings.gapsIn,
            "hyprctl keyword general:gaps_out " + settings.gapsOut,
            "hyprctl keyword general:border_size " + settings.borderSize,
            "hyprctl keyword decoration:rounding " + settings.rounding,
            "hyprctl keyword decoration:blur:enabled " + (settings.blurEnabled ? "true" : "false")
        ].join(" && ");
        applyProc.command = ["sh", "-c", cmds];
        applyProc.running = true;
        writeThemeConf(settings);
    }

    function writeThemeConf(settings) {
        const conf =
            "# Generated from settings.json - do not hand-edit\n" +
            "# Source this from ~/.config/hypr/hyprland.conf:\n" +
            "# source = ~/.config/quickshell/dhh-shell/theme.conf\n\n" +
            "general {\n" +
            "    gaps_in = " + settings.gapsIn + "\n" +
            "    gaps_out = " + settings.gapsOut + "\n" +
            "    border_size = " + settings.borderSize + "\n" +
            "}\n\n" +
            "decoration {\n" +
            "    rounding = " + settings.rounding + "\n" +
            "    blur {\n" +
            "        enabled = " + (settings.blurEnabled ? "true" : "false") + "\n" +
            "    }\n" +
            "}\n";
        confWriter.command = ["sh", "-c", "printf '%s' \"$1\" > \"$2\"", "sh", conf, themeConfPath];
        confWriter.running = true;
    }

    function refreshWorkspaces() {
        wsProc.running = true;
        activeProc.running = true;
    }

    function goToWorkspace(id) {
        goProc.command = ["hyprctl", "dispatch", "workspace", String(id)];
        goProc.running = true;
    }

    property Process applyProc: Process {}
    property Process confWriter: Process {}
    property Process goProc: Process {}

    property Process wsProc: Process {
        command: ["hyprctl", "workspaces", "-j"]
        stdout: StdioCollector {
            id: wsOut
            onStreamFinished: {
                try {
                    const list = JSON.parse(wsOut.text);
                    list.sort((a, b) => a.id - b.id);
                    root.workspaces = list;
                } catch (e) {
                    // hyprctl может быть недоступен вне сессии Hyprland
                }
            }
        }
    }

    property Process activeProc: Process {
        command: ["hyprctl", "activeworkspace", "-j"]
        stdout: StdioCollector {
            id: activeOut
            onStreamFinished: {
                try { root.activeWorkspaceId = JSON.parse(activeOut.text).id; } catch (e) {}
            }
        }
    }

    property Timer poll: Timer {
        interval: 1500
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: root.refreshWorkspaces()
    }
}
