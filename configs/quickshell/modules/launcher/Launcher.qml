import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
  visible: false

  WlrLayershell.layer: WlrLayer.Top

  anchors {
    top: true
    bottom: true
    left: true
    right: true
  }
  color: "transparent"

  mask: Region {
    item: launcher
  }

  IpcHandler {
    target: "launcher"
    function toggle() {
      visible = !visible;
    }
  }

  RectangularShadow {
    anchors.fill: launcher
    radius: launcher.radius
    blur: 4
    spread: 1
  }

  // TODO: launcher logic
  Rectangle {
    id: launcher

    anchors.centerIn: parent
    implicitWidth: 500
    implicitHeight: 400
    radius: 15
    color: root.colBg
  }
}
