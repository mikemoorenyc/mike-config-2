import QtQuick.Controls
import QtQuick
import qs.util

HoverHandler {
    required property string toolTipText
    required property var toolTipAnchor
    required property string currentToolTipPanel
    onHoveredChanged: {
            if(this.hovered) {
                ShellContext.toolTipState = "hovering"
                ShellContext.toolTipText = toolTipText
                ShellContext.toolTipAnchor = toolTipAnchor
                ShellContext.currentToolTipPanel=currentToolTipPanel

            } else {
                ShellContext.toolTipState = "idle"

            }
        }
}