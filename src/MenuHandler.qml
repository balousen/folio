import QtQuick

// Opens a context menu: on a right-click, or by holding a finger on a
// touchscreen. Touches have no buttons, so `acceptedButtons` alone would let
// every quick tap through as well.
TapHandler {
    id: handler
    signal opened(var point)
    acceptedButtons: Qt.RightButton
    onTapped: (point, button) => { if (button === Qt.RightButton) opened(point) }
    onLongPressed: {
        if (handler.point.device.type === PointerDevice.TouchScreen)
            opened(handler.point)
    }
}
