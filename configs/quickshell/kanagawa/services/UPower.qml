pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.UPower

Singleton {
  readonly property UPowerDevice dev: UPower.displayDevice

  readonly property real percentage: dev.percentage
  readonly property string state: UPowerDeviceState.toString(dev.state)
}
