import QtQuick

Rectangle {
  readonly property int padding: 8

  anchors.verticalCenter: parent.verticalCenter
  color: "transparent"
  border {
    color: hover.hovered ? root.colOverlay : "transparent"
    width: 1
  }
  antialiasing: true
  implicitWidth: child.width + padding * 2
  implicitHeight: parent.height

  HoverHandler {
    id: hover
  }
}
