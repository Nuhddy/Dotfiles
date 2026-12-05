import QtQuick
import Quickshell
import qs.modules.launcher
import qs.modules.statusbar

ShellRoot {
  id: root

  readonly property color colBg: "#181825"
  readonly property color colFg: "#eae3e6"
  readonly property color colRed: "#e81b33"
  readonly property color colGreen: "#18ce3a"

  readonly property font fontSans: Qt.font({
    family: "sans",
    pointSize: 11,
    weight: Font.Medium
  })

  Connections {
    target: Quickshell
    function onReloadCompleted() {
      Quickshell.inhibitReloadPopup();
    }
    function onReloadFailed() {
      Quickshell.inhibitReloadPopup();
    }
  }

  Statusbar {}

  Launcher {}
}
