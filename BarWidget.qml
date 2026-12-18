import QtQuick
import Quickshell.Services.UPower
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Battery levels of connected mice and keyboards. Apple's Magic devices report
// their charge through the kernel HID driver, which UPower sees but BlueZ's
// Battery1 interface does not, so this reads UPower.
BarWidget {
  id: root
  moduleName: "raghuugare.peripheral-battery"
  implicitWidth: shown ? button.implicitWidth : 0
  implicitHeight: button.implicitHeight
  visible: shown

  readonly property int lowLevel: 15
  readonly property var devices: UPower.devices ? UPower.devices.values : []

  // Mice first, then keyboards.
  readonly property var peripherals: {
    var out = []
    for (var i = 0; i < devices.length; i++) {
      var d = devices[i]
      if (!d || !d.ready || !d.isPresent) continue
      var kind = d.type === UPowerDeviceType.Mouse ? "mouse"
               : d.type === UPowerDeviceType.Keyboard ? "keyboard" : ""
      if (!kind) continue
      out.push({ kind: kind, name: String(d.model || ""), level: Math.round(Number(d.percentage || 0) * 100) })
    }
    out.sort(function(a, b) { return a.kind === b.kind ? 0 : (a.kind === "mouse" ? -1 : 1) })
    return out
  }
  readonly property bool shown: peripherals.length > 0
  readonly property bool anyLow: {
    for (var i = 0; i < peripherals.length; i++) if (peripherals[i].level <= lowLevel) return true
    return false
  }

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    active: root.anyLow
    text: {
      var parts = []
      for (var i = 0; i < root.peripherals.length; i++) {
        var p = root.peripherals[i]
        var glyph = p.kind === "mouse" ? "\u{F037D}" : "\u{F030C}"
        parts.push(glyph + " " + Commons.I18n.formatNumber(p.level) + "%")
      }
      return parts.join("  ")
    }
    tooltipText: {
      var lines = []
      for (var i = 0; i < root.peripherals.length; i++) {
        var p = root.peripherals[i]
        var name = p.name.replace(/[<>&]/g, "")
        lines.push(strings.t(p.level <= root.lowLevel ? "tooltip.low" : "tooltip.line")
                   .arg(name).arg(Commons.I18n.formatNumber(p.level)))
      }
      return lines.join("\n")
    }
    onPressed: function(mouseButton) {
      root.bar.run("omarchy-shell -q shell toggle omarchy.bluetooth")
    }
  }
}
