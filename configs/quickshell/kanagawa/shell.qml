import QtQuick
import Quickshell
import Quickshell.Io
import qs.modules.statusbar

Scope {
  id: root

  property color colAccent: colCyan

  readonly property color colBlack: "#181816"
  readonly property color colDarkGray: "#393836"
  readonly property color colWhite: "#F2ECBC"
  readonly property color colRed: "#FF5D62"
  readonly property color colYellow: "#FF9E3B"
  readonly property color colCyan: "#7AA89F"
  readonly property color colPink: "#D27E99"
  readonly property color colGreen: "#98BB6C"
  readonly property color colViolet: "#957FB8"
  readonly property color colBlue: "#658594"

  readonly property color colBg: colBlack
  readonly property color colFg: colWhite
  readonly property color colOverlay: colDarkGray

  readonly property font fontMonospace: Qt.font({
    family: "monospace",
    pointSize: 10
  })
  readonly property font fontSans: Qt.font({
    family: "sans",
    pointSize: 10
  })
  readonly property font fontSerif: Qt.font({
    family: "serif",
    pointSize: 10,
    italic: true
  })

  function reloadNonQSTheme(): void {
    Quickshell.execDetached(["hyprctl", "eval", "hl.config({ general = { col = { active_border = '%1' }}})".arg(colAccent)]);
  }

  IpcHandler {
    target: "theme"

    function accent(col: string): void {
      const val = root["col" + col.charAt(0).toUpperCase() + col.slice(1).toLowerCase()];
      if (val === undefined)
        return;

      colAccent = val;
      reloadNonQSTheme();
    }
  }

  Statusbar {}

  Connections {
    target: Quickshell
    function onReloadCompleted(): void {
      Quickshell.inhibitReloadPopup();
      reloadNonQSTheme();
    }
    function onReloadFailed(): void {
      Quickshell.inhibitReloadPopup();
    }
  }
}
