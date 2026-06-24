import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs.util
import QtQuick.Controls
import Quickshell

BarButtonContainer {
    property list<HyprlandWorkspace> currentWorkspaces:{
        return Hyprland.workspaces.values.filter(w => w)
    }
    visible:currentWorkspaces.length>1 && Hyprland.focusedWorkspace
    RowLayout {
        id:container 
        anchors.centerIn:parent
        SVGIcon {
            iconName:"workspace"
        }
        StyledText {
            text:Hyprland.focusedWorkspace?Hyprland.focusedWorkspace.id:""
        }
    }
    onClicked: () => {
        Quickshell.execDetached(['sh','-c',`hyprctl dispatch 'hl.dsp.focus({workspace = "e+1"})'`])
    }
}

//'hyprctl dispatch workspace e+1