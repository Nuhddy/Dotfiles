import QtQuick
import Quickshell
import Quickshell.Io
import qs.modules.statusbar

Scope {
  id: root

  property color colAccent: colRed

  readonly property color colBlack: "#181816"
  readonly property color colDarkGray: "#393836"
  readonly property color colWhite: "#F2ECBC"
  readonly property color colRed: "#E82424"
  readonly property color colYellow: "#FF9E3B"
  readonly property color colCyan: "#7AA89F"

  // INFO: kanagawa palette reference
  // samuraiRed = "#E82424",
  // roninYellow = "#FF9E3B",
  // waveAqua1 = "#6A9589",
  // dragonBlue = "#658594",
  // oniViolet = "#957FB8",
  // crystalBlue = "#7E9CD8",
  // springBlue = "#7FB4CA",
  // lightBlue = "#A3D4D5",
  // waveAqua2 = "#7AA89F",
  // springGreen = "#98BB6C",
  // sakuraPink = "#D27E99",
  // peachRed = "#FF5D62",

  readonly property color colBg: colBlack
  readonly property color colFg: colWhite
  readonly property color colOverlay: colDarkGray

  readonly property font fontMonospace: Qt.font({
    family: "monospace",
    pointSize: 10,
  })
  readonly property font fontSans: Qt.font({
    family: "sans",
    pointSize: 10,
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
      if (col === "red")
        colAccent = colRed;
      else if (col === "yellow")
        colAccent = colYellow;
      else if (col === "cyan")
        colAccent = colCyan;
      else if (col === "white")
        colAccent = colWhite;
      else
        return;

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
