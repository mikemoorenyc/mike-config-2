import qs.util
import QtQuick.Layouts
import QtQuick

 import Quickshell
Scope {
    LazyLoader {
        active: ShellContext.openWindow == "QUICKSETTINGS_WINDOW"
        PanelContainer {

    id:quickSettingsContainer
    Component.onCompleted: {
        ShellContext.panelRefs.set("QUICKSETTINGS_WINDOW",quickSettingsContainer)
    }
    anchors {
        right: true
        bottom: true
    }
   
    margins {
        right: 12
        bottom: 0
    }
    implicitHeight:quickSettingsInner.implicitHeight  + 4
    implicitWidth:360 + 4
    visible: ShellContext.openWindow == "QUICKSETTINGS_WINDOW"
  
   
    ColumnLayout {
        id: quickSettingsInner
        width:360
        anchors.centerIn:parent
        spacing: 0;
        
         GridLayout {
            Layout.fillWidth:true
            Layout.leftMargin:20
            Layout.rightMargin:20
            Layout.topMargin:20
            columns:4
            uniformCellWidths:true
            rowSpacing:12
            columnSpacing:12
    
           
             
            BluetoothButton{}
            SettingsButton{
                iconS: {
                    if(!Network.connected) {
                        return Network.iconName
                    }
                    return "wifi-"+Network.strength
                }
                toolTipText:"Wi-fi settings"
               // nText:"Wi-fi settings"
                property string fillColor: {
                    if(!Network.connected) {
                        return Theme.colorRed
                    }
                    return Theme.colorBorder
                }
                //iconC: fillColor
                borderColor:fillColor
                onClicked: {
                    Quickshell.execDetached(["sh", "-c", "exec setsid uwsm-app -- alacritty --title 'Wi-fi settings' --class org.mike.tui.bluetui -e nmtui"])
                    
                    ShellContext.openWindow = ""
                   
                }
            }
            NetworkButton{}
            SettingsButton{
                iconS: "eyedropper"
                toolTipText:"Color picker"
                Timer {
                    id:waitToClose
                    onTriggered: {
                        ShellContext.openWindow=""
                        ShellContext.trayButton=null
                        interval:500
                        running:false
                    }
                }
                onClicked: {
                    Quickshell.execDetached(["sh", "-c","hyprpicker -a"])
                    
                    waitToClose.running = true
                   
                }
            }
             SettingsButton{
                iconS: "camera"
                toolTipText: "Screen capture"
                Timer {
                    id:waitToCap
                    onTriggered: {
                        
                        interval:0
                        running:false
                    }
                }
                onClicked: {
                    Quickshell.execDetached(["sh", "-c","mike-screenshot"])
                    ShellContext.openWindow=""
                    ShellContext.trayButton=null
                    waitToCap.running = true
                }
            }
            SettingsButton{
                iconS: "video"
                toolTipText: "Screen record"
                borderColor:ShellContext.screenRecording?Theme.colorRed:Theme.colorBorder
                Timer {
                    id:waitToRecord
                    onTriggered: {
                        
                        interval:0
                        running:false
                    }
                }
                onClicked: {
                    Quickshell.execDetached(["sh", "-c","mike-screenrecord"])
                    ShellContext.openWindow=""
                    ShellContext.trayButton=null
                    waitToRecord.running = true
                }
            }

            NightlightButton{}
            EnergySaverButton{}
            SettingsButton {
                iconS:"power"
                toolTipText:"Shutdown options"
                onClicked: {
                    Quickshell.execDetached(['sh','-c','qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu state'])
                    ShellContext.openWindow=""
                }
            }
            SettingsButton {
                iconS:"settings"
                toolTipText:"System settings"
                onClicked: {
                    Quickshell.execDetached(['sh','-c','qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu settings'])
                    ShellContext.openWindow=""
                }
            }
            SettingsButton {
                iconS:"monitoring"
                toolTipText:"BTop"
                onClicked: {
                    Quickshell.execDetached(['sh','-c',`exec setsid uwsm-app -- alacritty --title 'System monitor' --class org.mike.tui.bluetui -e btop`])
                    ShellContext.openWindow=""
                }
            }
            
        }
        VolumeSlider{}
        Rectangle {
            height:20
        }

        
  

    }

}
    }
}
