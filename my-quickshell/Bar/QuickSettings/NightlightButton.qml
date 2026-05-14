import qs.util
import Quickshell
 import Quickshell.Io 
 import QtQuick
SettingsButton {
    property bool on: false
    readonly property int normalTemp: 6000
    readonly property int nightTemp : 4000
    iconS:"weather-clear-night"
    iconC: on? Theme.colorTextDark:""
    backgroundFill:Network.vpn || !Network.connected
    buttonColor:on? Theme.colorYellowBG:""
    buttonColorHover: {
        if(on) {
            return Theme.colorYellowBGHover
        }
      
        return ""
    }
    borderColor: {
        if(on) {
            return Theme.colorYellowBGHover
        }
      
        return ""
    }
    Timer {
        interval:100
        onTriggered: {
            checkTemp.running = true 
        }
        running:true 
    }

    nText : `Nightlight ${on?"on":"off"}`
    Process {
        id:checkTemp
        command: ["sh", "-c","hyprctl hyprsunset temperature"]
        running:false 
        stdout: StdioCollector {
            onStreamFinished: {
            
                const temp = parseInt(this.text.trim())
              
                on = temp < 5000
            }
        }
    }
  
    onClicked: () => {
        Quickshell.execDetached(["sh", "-c","hyprctl hyprsunset temperature "+(on?6000:4000)])
   
        on = !on
        
       // openBlueTooth.exec(["sh", "-c","omarchy-launch-wifi"])
       // ShellContext.openWindow=""
      //  ShellContext.trayButton=null
    }
}