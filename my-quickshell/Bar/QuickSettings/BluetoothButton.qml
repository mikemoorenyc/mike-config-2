import qs.util
import Quickshell
import Quickshell.Io 
SettingsButton {
    iconS:"bluetooth"

    borderColor: Bluetooth.isConnected?Theme.colorBlue:Theme.colorBorder
    
    toolTipText : {
        if(!Bluetooth.isConnected) return "Bluetooth"
        let onlineDevices = []
        
        for (var i = 0; i < Bluetooth.connectedDevices.length; i++)
            if(Bluetooth.connectedDevices[i].state === 1) {
                onlineDevices.push(Bluetooth.connectedDevices[i])
            } 
        if(onlineDevices.length>1) {
            return `${onlineDevices.length} devices`
        }
        if(onlineDevices.length<1) {
            return "Bluetooth"
        }
        return onlineDevices[0].name
    }

    onClicked: () => {
         ShellContext.openWindow=""
        ShellContext.trayButton=null
       Quickshell.execDetached(["sh", "-c", "exec setsid uwsm-app -- alacritty --title 'Bluetooth settings' --class org.mike.tui.bluetui -e bluetui"])
      // ShellContext.openWindow = "LAUNCHER_MENU"
      //  ShellContext.launcherMenuSlug="bluetooth"
       
    }
}