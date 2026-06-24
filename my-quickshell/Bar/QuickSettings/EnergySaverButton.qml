import qs.util
import Quickshell
 import Quickshell.Io 
 import Quickshell.Services.UPower
SettingsButton {
    property bool on: PowerProfiles.profile===0

    iconS:"energy-saver"
    //buttonColor:on?Theme.colorGreenBG:""
    //buttonColorHover:on?Theme.colorGreenBGHover:""
    borderColor:on?Theme.colorGreen:Theme.colorBorder


    toolTipText : `Powersaver ${on ? "on":"off"}`
    
    onClicked: () => {
        if(on) {
            PowerProfiles.profile = PowerProfile.Balanced
            Quickshell.execDetached(['sh','-c',"notify-send 'Powersaver off'"])
        } else {
            PowerProfiles.profile = PowerProfile.PowerSaver
            Quickshell.execDetached(['sh','-c',"notify-send 'Powersaver on'"])
        }
        
        
       // openBlueTooth.exec(["sh", "-c","omarchy-launch-wifi"])
       // ShellContext.openWindow=""
      //  ShellContext.trayButton=null
    }
}