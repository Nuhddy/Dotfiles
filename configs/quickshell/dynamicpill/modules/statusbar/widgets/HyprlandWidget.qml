import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs.modules.statusbar.components
import qs.services

WidgetWrapper {
  RowLayout {
    id: child

    anchors.centerIn: parent
    spacing: 6

    Repeater {
      model: 5

      Rectangle {
        required property int modelData

        readonly property var workspaceId: modelData + 1
        readonly property var workspace: HyprlandEvents.workspaces.values.find(ws => ws.id === workspaceId)

        implicitWidth: 6
        implicitHeight: 6
        radius: height / 2

        color: {
          if (workspace) {
            if (workspace.urgent) {
              return root.colRed;
            } else if (workspace.focused) {
              return root.colFg;
            } else {
              return Qt.alpha(root.colFg, 0.6);
            }
          } else {
            return Qt.alpha(root.colFg, 0.25);
          }
        }
      }
    }
  }

  WheelHandler {
    readonly property bool naturalScrolling: true
    readonly property int thres: 1000
    property int acc: 0

    function switchWs(offset: int): void {
      const current = Hyprland.focusedWorkspace.id;
      const target = Math.max(1, Math.min(5, current + offset));
      if (target != current)
        Hyprland.dispatch(`hl.dsp.focus({workspace = ${target}})`);
    }

    acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
    orientation: Qt.Vertical

    onWheel: e => {
      acc += naturalScrolling ? -e.angleDelta.y : e.angleDelta.y;

      const steps = Math.trunc(acc / thres);
      if (steps != 0) {
        acc -= steps * thres;
        switchWs(steps);
      }
    }
  }
}
