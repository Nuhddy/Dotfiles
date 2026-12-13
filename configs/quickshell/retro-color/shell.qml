import QtQuick
import Quickshell
import Quickshell.Io
import qs.modules.statusbar

Scope {
  id: root

  property bool lightMode: false
  property color colAccent: colRed

  readonly property color colBlack: "#1d1d16"
  readonly property color colDarkGray: "#4a4b44"
  readonly property color colLightGray: "#cdc4ab"
  readonly property color colWhite: "#eae3c7"
  readonly property color colRed: "#e86c45"
  readonly property color colYellow: "#f2ba33"
  readonly property color colCyan: "#54bcab"

  readonly property color colBg: lightMode ? colWhite : colBlack
  readonly property color colFg: lightMode ? colBlack : colWhite
  readonly property color colOverlay: lightMode ? colLightGray : colDarkGray
  readonly property color colSubtext: lightMode ? colDarkGray : colLightGray

  readonly property font fontSans: Qt.font({
    family: "sans",
    pointSize: 10,
    weight: Font.Medium
  })
  readonly property font fontSerif: Qt.font({
    family: "serif",
    pointSize: 11,
    weight: Font.Regular
  })

  function reloadNonQSTheme(): void {
    Quickshell.execDetached(["awww", "clear", colBg.toString().substring(1)]);
    Quickshell.execDetached(["hyprctl", "eval", "hl.config({ general = { col = { inactive_border = '%1' }}})".arg(colOverlay)]);
    Quickshell.execDetached(["hyprctl", "eval", "hl.config({ general = { col = { active_border = '%1' }}})".arg(colAccent)]);
  }

  IpcHandler {
    target: "theme"

    function lightmode(x: int): void {
      if (x === 1) {
        lightMode = true;
      } else if (x === 0)
        lightMode = false;
      else if (x === -1)
        lightMode = !lightMode;
      else
        return;

      reloadNonQSTheme();
    }

    function accent(col: string): void {
      if (col === "red")
        colAccent = colRed;
      else if (col === "yellow")
        colAccent = colYellow;
      else if (col === "cyan")
        colAccent = colCyan;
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
