import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.modules.statusbar.widgets

PanelWindow {
  readonly property int padding: 3

  exclusionMode: ExclusionMode.Ignore
  WlrLayershell.layer: WlrLayer.Top

  anchors {
    top: true
    left: true
    right: true
  }

  implicitHeight: 29
  color: root.colBg

  Rectangle {
    id: statusbar

    anchors.centerIn: parent
    implicitWidth: parent.width - padding * 2
    implicitHeight: parent.height - padding * 2
    color: "transparent"

    HyprlandWidget {
      anchors.left: parent.left
      anchors.verticalCenter: parent.verticalCenter
    }

    ClockWidget {
      anchors.centerIn: parent
    }

    BatteryWidget {
      anchors.right: parent.right
      anchors.verticalCenter: parent.verticalCenter
    }
  }
}
