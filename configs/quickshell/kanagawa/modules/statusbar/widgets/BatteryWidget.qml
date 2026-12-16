import QtQuick
import Quickshell
import qs.modules.statusbar.components
import qs.services

WidgetWrapper {
  Rectangle {
    id: child

    anchors.centerIn: parent
    implicitWidth: 40
    implicitHeight: 3
    color: root.colOverlay

    Rectangle {
      anchors.left: parent.left
      implicitWidth: parent.width * UPower.percentage
      implicitHeight: parent.height
      color: {
        if (UPower.state === "Charging") {
          return root.colCyan;
        } else if (UPower.state === "Discharging" && UPower.percentage < 0.20) {
          return root.colRed;
        } else {
          return root.colFg;
        }
      }
    }
  }

  TooltipWrapper {
    label: "%1\% remaining\n%2".arg(UPower.percentage * 100, UPower.state)
  }
}
