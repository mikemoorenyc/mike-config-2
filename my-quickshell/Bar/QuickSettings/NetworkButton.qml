import qs.util
import Quickshell
 import Quickshell.Io 
SettingsButton {
    iconS:Network.iconName
    iconC: Network.vpn ? Theme.colorTextDark:""
    backgroundFill:Network.vpn || !Network.connected
    buttonColor: {
        if(Network.vpn) {
            return Theme.colorYellow
        }
        if(!Network.connected) {
            return Theme.colorRedBG
        }
        return ""
    }
    buttonColorHover: {
        if(Network.vpn) {
            return Theme.colorYellowBGHover
        }
        if(!Network.connected) {
            return Theme.colorRedBGHover
        }
        return ""
    }
    borderColor: {
        if(Network.vpn) {
            return Theme.colorYellowBGHover
        }
        if(!Network.connected) {
            return Theme.colorRedBG
        }
        return ""
    }
    nText : Network.ssid
    Process {
        id:openBlueTooth
    }
    onClicked: () => {
        
        ShellContext.openWindow=""
        ShellContext.trayButton=null
        Quickshell.execDetached(["sh", "-c", "exec setsid uwsm-app -- alacritty --title 'Wi-fi settings' --class org.mike.tui.bluetui -e impala"])
    }
}