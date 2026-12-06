import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.services

PanelWindow {
  readonly property int pillHeight: 30
  readonly property int gaps: 6
  readonly property int dotSize: 5
  readonly property int dotSpacing: 5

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

    anchors.centerIn: parent
    implicitWidth: 200
    implicitHeight: pillHeight
    radius: height / 2
    color: root.colBg

    RowLayout {
      anchors.centerIn: parent
      spacing: parent.radius

      // Workspace indicator
      RowLayout {
        spacing: dotSpacing

        Repeater {
          model: 5

          Rectangle {
            required property int modelData

            readonly property var workspaceId: modelData + 1
            readonly property var workspace: HyprlandEvents.workspaces.values.find(ws => ws.id === workspaceId)

            implicitWidth: dotSize
            implicitHeight: dotSize
            radius: height / 2

            color: {
              if (workspace) {
                if (workspace.urgent) {
                  return root.colRed;
                } else if (workspace.focused) {
                  return root.colFg;
                } else {
                  return Qt.alpha(root.colFg, 0.7);
                }
              } else {
                return Qt.alpha(root.colFg, 0.4);
              }
            }

            MouseArea {
              anchors.fill: parent
              acceptedButtons: Qt.LeftButton | Qt.RightButton
              cursorShape: Qt.PointingHandCursor
              onClicked: e => {
                if (e.button == Qt.RightButton) {
                  Hyprland.dispatch(`hl.dsp.window.move({workspace = ${workspaceId}})`);
                } else {
                  Hyprland.dispatch(`hl.dsp.focus({workspace = ${workspaceId}})`);
                }
              }
            }
          }
        }
      }

      // Clock
      Text {
        color: root.colFg
        font: root.fontSans
        text: DateTime.format("HH:mm")
      }

      // TODO: customizable/event-aware dynamic module

      // Battery status
      Rectangle {
        implicitWidth: dotSize * 5 + dotSpacing * 4
        implicitHeight: dotSize / 2
        radius: height / 2
        color: Qt.alpha(root.colFg, 0.4)

        Rectangle {
          anchors {
            verticalCenter: parent.verticalCenter
            left: parent.left
          }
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
  }
}
