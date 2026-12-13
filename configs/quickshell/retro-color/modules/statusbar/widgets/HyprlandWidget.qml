import QtQuick
import QtQuick.Layouts
import qs.modules.statusbar.components
import qs.services

WidgetWrapper {
  RowLayout {
    id: child

    anchors.centerIn: parent
    spacing: 4

    Repeater {
      model: 5

      Rectangle {
        required property int modelData

        readonly property var workspaceId: modelData + 1
        readonly property var workspace: HyprlandEvents.workspaces.values.find(ws => ws.id === workspaceId)

        implicitWidth: 40
        implicitHeight: 3

        color: {
          if (workspace)
            if (workspace.urgent)
              if (root.colAccent === root.colRed)
                return root.colYellow;
              else
                return root.colRed;
            else if (workspace.focused)
              return root.colAccent;
            else
              return root.colSubtext;
          else
            return root.colOverlay;
        }
      }
    }
  }
}
