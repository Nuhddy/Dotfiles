import QtQuick
import Quickshell

Item {
  required property string label

  anchors.fill: parent

  PopupWindow {
    id: popup

    readonly property int padding: 10

    visible: false

    anchor {
      item: child
      edges: Edges.Bottom
      gravity: Edges.Bottom
      margins.bottom: -(parent.height + child.height) / 2
    }
    implicitWidth: popupLabel.contentWidth + padding * 2
    implicitHeight: popupLabel.contentHeight + padding * 2
    color: "transparent"

    Rectangle {
      anchors.fill: parent

      border {
        color: root.colOverlay
        width: 1
      }
      antialiasing: true
      color: root.colBg

      Text {
        id: popupLabel

        anchors.centerIn: parent
        color: root.colFg
        font: root.fontMonospace

        text: label
      }
    }
  }

  HoverHandler {
    target: child
    onHoveredChanged: {
      if (hovered) {
        timer.start();
      } else {
        timer.stop();
        popup.visible = false;
      }
    }
  }

  Timer {
    id: timer
    interval: 500
    onTriggered: popup.visible = true
  }
}
