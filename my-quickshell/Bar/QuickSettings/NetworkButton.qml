import qs.util
import Quickshell
 import Quickshell.Io 
SettingsButton {
    iconS:"vpn-connection"
  
  
    property string fillColor: {
        if(Network.vpn) {
            return Theme.colorYellow
        }
        
        return Theme.colorBorder
        
    }



    borderColor: fillColor
    toolTipText : Network.vpn?"VPN connected":"VPN Disconnected"
   
    onClicked: () => {
        let d = "connect"
        if(Network.vpn) {
            d = "disconnect"
        }

        Quickshell.execDetached(["sh", "-c", "nordvpn "+d])
        ShellContext.openWindow=""
        ShellContext.trayButton=null
        
    }
}