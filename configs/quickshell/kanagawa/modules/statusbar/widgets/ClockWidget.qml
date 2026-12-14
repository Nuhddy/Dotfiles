import QtQuick
import qs.modules.statusbar.components
import qs.services

WidgetWrapper {
  Text {
    id: child

    anchors.centerIn: parent
    color: root.colFg
    font: root.fontSans
    text: DateTime.format("dddd  /  d MMMM  /  hh mm").toUpperCase()
  }
}
