import QtQuick
import QtQuick.Layouts
import Quickshell

PopupWindow {
  visible: false

  property date currentDate: new Date()
  property date displayedMonth: new Date()

  readonly property int firstWeekday: (new Date(displayedMonth.getFullYear(), displayedMonth.getMonth(), 1).getDay() + 6) % 7
  readonly property int daysInMonth: new Date(displayedMonth.getFullYear(), displayedMonth.getMonth() + 1, 0).getDate()
  readonly property int visibleDateCells: Math.ceil((firstWeekday + daysInMonth) / 7) * 7

  anchor {
    item: parent
    edges: Edges.Bottom
    gravity: Edges.Bottom
    margins.bottom: -7
  }

  implicitWidth: child.width
  implicitHeight: child.height
  color: "transparent"

  Rectangle {
    id: child

    implicitWidth: content.width + 32
    implicitHeight: content.height + 32
    radius: 12
    color: root.colBg

    GridLayout {
      id: content

      anchors.centerIn: parent
      columns: 7

      Repeater {
        model: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

        Text {
          required property string modelData

          Layout.preferredWidth: 32
          Layout.preferredHeight: 32
          horizontalAlignment: Text.AlignHCenter
          verticalAlignment: Text.AlignVCenter
          color: root.colFg
          font: root.fontSans
          text: modelData
        }
      }

      Repeater {
        model: visibleDateCells

        Rectangle {
          required property int modelData

          readonly property int dayNumber: modelData - firstWeekday + 1
          readonly property date cellDate: new Date(displayedMonth.getFullYear(), displayedMonth.getMonth(), dayNumber)
          readonly property bool isInMonth: dayNumber > 0 && dayNumber <= daysInMonth
          readonly property bool isToday: currentDate.getFullYear() === cellDate.getFullYear() && currentDate.getMonth() === cellDate.getMonth() && currentDate.getDate() === cellDate.getDate()

          Layout.preferredWidth: 32
          Layout.preferredHeight: 32
          radius: height / 2
          color: isToday ? Qt.alpha(root.colFg, 0.2) : "transparent"

          Text {
            anchors.fill: parent
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            color: isInMonth ? root.colFg : Qt.alpha(root.colFg, 0.4)
            font: root.fontSans
            text: cellDate.getDate()
          }
        }
      }
    }
  }
}
