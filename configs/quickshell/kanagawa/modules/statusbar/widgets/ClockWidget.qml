import QtQuick
import qs.modules.statusbar.components
import qs.modules.statusbar.popups
import qs.services

WidgetWrapper {
  Text {
    id: child

    anchors.centerIn: parent
    color: root.colFg
    font: root.fontSans
    text: DateTime.format("dddd  /  d MMMM  /  hh mm").toUpperCase()
  }

  MouseArea {
    anchors.fill: child
    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton
    onClicked: e => {
      if (e.button === Qt.LeftButton) {
        calendarPopup.visible = !calendarPopup.visible;
        calendarPopup.currentDate = new Date();
      }
    }
  }

  CalendarPopup {
    id: calendarPopup
  }
}
