import QtQuick
import qs.modules.statusbar.components
import qs.services

WidgetWrapper {
  Rectangle {
    id: child

    anchors.centerIn: parent
    implicitWidth: 54
    implicitHeight: 4
    radius: height / 2
    color: Qt.alpha(root.colFg, 0.25)

    Rectangle {
      anchors.verticalCenter: parent.verticalCenter
      anchors.left: parent.left
      implicitWidth: UPower.percentage * parent.width
      implicitHeight: parent.height
      radius: parent.radius

      color: {
        if (UPower.state === "Charging") {
          return root.colGreen;
        } else if (UPower.state === "Discharging" && UPower.percentage < 0.20) {
          return root.colRed;
        } else {
          return root.colFg;
        }
      }
    }
  }
}
