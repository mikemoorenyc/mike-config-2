pragma Singleton
import QtQuick
import Quickshell


Singleton {
    id:root
    property bool trayOpen: false
    property int trayPosition:259
    property var trayButton
    property int trayButtonX
    property int trayButtonW
    property var trayContentRef
    property string openWindow: ""
    property bool screenRecording:false

    //AllPanelRefs / TOOLTIP
    property var panelRefs : new Map()
    property string toolTipText:""
    property var toolTipAnchor
    property string currentToolTipPanel
    property string toolTipState:"idle"
    
    //PREVIEW WINDOW
    property string previewAppId
    property var previewAnchorX:0
    property var previewAnchorW
    property var appContainer
    property var appIcon
    property int leftAnchor : !appIcon?0:previewAnchorX + appIcon.x
    function recalculate() {
    
        leftAnchor = !appIcon?0:previewAnchorX + appIcon.x

    }
    property bool previewHovering:false
    property bool appIconHovering:false
    property var iconRefs : new Map()
    property var waylandRefs:new Map()
    property var hoveredAddress
    property var hoveredId:""
    property bool totalHovering: previewHovering||appIconHovering
    onTotalHoveringChanged: {
        if(totalHovering) {
            closePreviewTimeout.stop()
        } else {
            closePreviewTimeout.start() 
        }
    }
    Timer {
        id:closePreviewTimeout
        interval:750
        running:false
        onTriggered :{
      
            if(previewHovering || appIconHovering) {
         
                return 
            }
   
            root.openWindow=""
            root.hoveredId=""
        }
    }
    function startPreviewOpen(start) {
        openPreviewTimeout.running = start
        
    }
    function startPreviewClose(start) {

        closePreviewTimeout.running = start
    }

    //LAUNCHER
    property string launcherMenuSlug:""
    property string launcherMenuBackSlug:""
    function executeLauncherCommand(command) {
        launcherMenuSlug = ""
        launcherMenuBackSlug=""
        openWindow = ""
        Quickshell.execDetached(command)
    }

    function focusWindow(address) {

        let script = 'hyprctl --batch "dispatch '+([
            `hl.dsp.window.tag({tag='-minimized',window='address:0x${address}'})`,
            `hl.dsp.focus({window='address:0x${address}'})`,
            `hl.dsp.window.alter_zorder({mode='top',window='address:0x${address}'})`
        ].join("; dispatch "))+'"'
        Quickshell.execDetached(['sh','-c',script])
    }
    

    
    
}