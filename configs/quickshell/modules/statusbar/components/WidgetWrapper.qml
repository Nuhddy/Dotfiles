import QtQuick
import Quickshell

Rectangle {
  required property int padding

  anchors.verticalCenter: parent.verticalCenter
  anchors.leftMargin: padding
  anchors.rightMargin: padding
  implicitWidth: child.width + padding * 2
  implicitHeight: 22
  radius: height / 2
  color: mouse.containsMouse ? Qt.alpha(root.colFg, 0.1) : "transparent"

  MouseArea {
    id: mouse
    anchors.fill: parent
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
  }

  Behavior on color {
    ColorAnimation {
      duration: 200
      easing.type: Easing.OutCubic
    }
  }
}
