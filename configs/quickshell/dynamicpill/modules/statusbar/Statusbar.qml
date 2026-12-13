import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import qs.modules.statusbar.widgets

PanelWindow {
  id: statusbarWindow

  readonly property int pillHeight: 30
  readonly property int gaps: 6

  exclusionMode: ExclusionMode.Ignore
  WlrLayershell.layer: WlrLayer.Top

  anchors {
    top: true
    left: true
    right: true
  }
  implicitHeight: pillHeight + gaps * 2
  color: "transparent"

  mask: Region {
    item: pill
  }

  RectangularShadow {
    anchors.fill: pill
    radius: pill.radius
    blur: 4
    spread: 1
  }

  Rectangle {
    id: pill

    readonly property int padding: 8

    anchors.centerIn: parent
    implicitWidth: centerWidget.width + Math.max(leftWidget.width, rightWidget.width) * 2 + padding * 7
    implicitHeight: pillHeight
    radius: height / 2
    color: root.colBg

    HyprlandWidget {
      id: leftWidget
      anchors.right: centerWidget.left
      padding: parent.padding
    }

    ClockWidget {
      id: centerWidget
      anchors.centerIn: parent
      padding: parent.padding
    }

    BatteryWidget {
      id: rightWidget
      anchors.left: centerWidget.right
      padding: parent.padding
    }
  }
}
