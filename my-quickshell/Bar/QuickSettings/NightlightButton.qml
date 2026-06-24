import qs.util
import Quickshell
 import Quickshell.Io 
 import QtQuick
SettingsButton {
    property bool on: false
    readonly property int normalTemp: 6000
    readonly property int nightTemp : 4000
    iconS:"weather-clear-night"
   

  
    borderColor: on ?Theme.colorMagenta:Theme.colorBorder
    Timer {
        interval:100
        onTriggered: {
            checkTemp.running = true 
        }
        running:true 
    }

    toolTipText : `Nightlight ${on?"on":"off"}`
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
        let cmd = `hyprctl hyprsunset temperature ${on?6000:4000} && notify-send 'Nighlight ${on?"off":"on"}'`
        Quickshell.execDetached(["sh", "-c",cmd])
   
        on = !on
        
       // openBlueTooth.exec(["sh", "-c","omarchy-launch-wifi"])
       // ShellContext.openWindow=""
      //  ShellContext.trayButton=null
    }
}