import QtQuick
import Quickshell.Io
import "./ThemeDefaults.js" as Theme

QtObject {
    id: root

    property string settingsPath: "/home/dhh/.config/quickshell/dhh-shell/settings.json"
    property bool loaded: false

    property int gapsIn: Theme.defaults.gaps_in
    property int gapsOut: Theme.defaults.gaps_out
    property int borderSize: Theme.defaults.border_size
    property int rounding: Theme.defaults.rounding
    property bool blurEnabled: Theme.defaults.blur_enabled
    property real panelOpacity: Theme.defaults.panel_opacity
    property string accentColor: Theme.defaults.accent_color
    property int panelHeight: Theme.defaults.panel_height
    property bool showWorkspaceNumbers: Theme.defaults.show_workspace_numbers
    property string barStyle: Theme.defaults.bar_style
    property int barMargin: Theme.defaults.bar_margin
    property int barRadius: Theme.defaults.bar_radius
    property int islandSpacing: Theme.defaults.island_spacing

    signal changed()

    function toObject() {
        return {
            gaps_in: gapsIn,
            gaps_out: gapsOut,
            border_size: borderSize,
            rounding: rounding,
            blur_enabled: blurEnabled,
            panel_opacity: panelOpacity,
            accent_color: accentColor,
            panel_height: panelHeight,
            show_workspace_numbers: showWorkspaceNumbers,
            bar_style: barStyle,
            bar_margin: barMargin,
            bar_radius: barRadius,
            island_spacing: islandSpacing
        };
    }

    function loadFromText(text) {
        try {
            const obj = JSON.parse(text);
            gapsIn = obj.gaps_in ?? Theme.defaults.gaps_in;
            gapsOut = obj.gaps_out ?? Theme.defaults.gaps_out;
            borderSize = obj.border_size ?? Theme.defaults.border_size;
            rounding = obj.rounding ?? Theme.defaults.rounding;
            blurEnabled = obj.blur_enabled ?? Theme.defaults.blur_enabled;
            panelOpacity = obj.panel_opacity ?? Theme.defaults.panel_opacity;
            accentColor = obj.accent_color ?? Theme.defaults.accent_color;
            panelHeight = obj.panel_height ?? Theme.defaults.panel_height;
            showWorkspaceNumbers = obj.show_workspace_numbers ?? Theme.defaults.show_workspace_numbers;
            barStyle = obj.bar_style ?? Theme.defaults.bar_style;
            barMargin = obj.bar_margin ?? Theme.defaults.bar_margin;
            barRadius = obj.bar_radius ?? Theme.defaults.bar_radius;
            islandSpacing = obj.island_spacing ?? Theme.defaults.island_spacing;
        } catch (e) {
            console.log("SettingsService: не удалось прочитать settings.json, используются дефолты:", e);
        }
        loaded = true;
        changed();
    }

    function resetToDefaults() {
        gapsIn = Theme.defaults.gaps_in;
        gapsOut = Theme.defaults.gaps_out;
        borderSize = Theme.defaults.border_size;
        rounding = Theme.defaults.rounding;
        blurEnabled = Theme.defaults.blur_enabled;
        panelOpacity = Theme.defaults.panel_opacity;
        accentColor = Theme.defaults.accent_color;
        panelHeight = Theme.defaults.panel_height;
        showWorkspaceNumbers = Theme.defaults.show_workspace_numbers;
        barStyle = Theme.defaults.bar_style;
        barMargin = Theme.defaults.bar_margin;
        barRadius = Theme.defaults.bar_radius;
        islandSpacing = Theme.defaults.island_spacing;
        changed();
        save();
    }

    function save() {
        writer.command = ["sh", "-c", "printf '%s' \"$1\" > \"$2\"", "sh",
                          JSON.stringify(toObject(), null, 2) + "\n", settingsPath];
        writer.running = true;
    }

    property Process reader: Process {
        command: ["sh", "-c", "cat \"$1\"", "sh", root.settingsPath]
        stdout: StdioCollector {
            id: out
            onStreamFinished: root.loadFromText(out.text)
        }
        onExited: (code) => {
            if (code !== 0) {
                console.log("SettingsService: settings.json не найден, создаю дефолтный");
                root.loaded = true;
                root.changed();
                root.save();
            }
        }
    }

    property Process writer: Process {}

    Component.onCompleted: reader.running = true
}
