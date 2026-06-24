import QtQuick // for Text
import QtQuick.Controls
import qs.util
import Quickshell
import Quickshell.Services.Pipewire

BarButtonContainer {
    id:micActive
    
    borderColor:!Sound.micMuted?Theme.colorBlue:Theme.colorRed
    implicitWidth:Theme.widthButton
    visible: activeTracker.linkGroups.length
    PwNodeLinkTracker {
        id:activeTracker
        node:Sound.defaultSource

    }
    toolTipText:Sound.micMuted?"Microphone muted":"Microphone on"
    
    
    SVGIcon {
        iconName:Sound.micMuted?"microphone-mute":"microphone"
        anchors.centerIn:parent
        iconColor:!Sound.micMuted?Theme.colorBlue:Theme.colorRed

    }

    onClicked: () => {
       
       Quickshell.execDetached(["sh", "-c","pamixer --default-source -t"]) 

    }
}
