import Quickshell 
import qs.util
import QtQuick 
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell.Bluetooth
import Quickshell.Io

Item {
    id:root
    anchors.centerIn:parent
    property int menuW: 400
    property var menuData : MenuLogic.currentMenu
    property var adapter : Bluetooth.defaultAdapter
    property bool isDiscovering: adapter?Bluetooth.defaultAdapter.discovering:false
    property var pairingDevice:""
   

    onAdapterChanged: {
        if(!adapter) return ;
        
      
        
        if(!adapter.discovering) {
           adapter.discovering = true
        }
    }
    onIsDiscoveringChanged : {
        if(!adapter.discovering) {
            adapter.discovering = true 
        }
    }

    property var pairedDevices: {
        if(!adapter) return []
        return adapter.devices.values.filter(d => d.paired === true)
    }
    Component.onCompleted: {
        Quickshell.execDetached(["sh", "-c",'alacritty --title HIDDEN -e bluetoothctl'])
    }
    onVisibleChanged: {
        console.log(this.visible)
        if(!this.visible) {
            adapter.discovering = false 
            Quickshell.execDetached(["sh", "-c",'pkill bluetooth'])
        }
    }
    Component.onDestruction : {
        adapter.discovering = false 
        Quickshell.execDetached(["sh", "-c",'pkill bluetooth'])
        
    }
    function getIcon(icon) {
        if(["audio-card","audio-headphones",
"audio-headset",
"camera-photo",
"camera-video",
"computer",
"input-gaming",
"input-keyboard",
"input-tablet",
"modem",
"multimedia-player",
"network-wireless",
"phone",
"printer",
"video-display"].includes(icon)) {
            return "bluetooth-"+icon
        }
        return "default"
    }
    
    width: menuW + 4
    implicitHeight:menu.implicitHeight + 4
    focus:true
    Keys.onPressed: (event) => {
        if (event.key === Qt.Key_Escape) {
            if(MenuLogic.backMenu) {
                
                
                buttonExec.exec(["sh", "-c","qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu "+MenuLogic.backMenu.slug])
                ShellContext.launcherMenuBackSlug=""
            }
            adapter.discovering = false 
            ShellContext.openWindow=""
            ShellContext.trayButton = null
            event.accepted = true
        }
    }
    Rectangle {
        anchors.fill:parent
        color: Theme.colorShell
        border {
            width:2
            color:Theme.colorBorder
        }
        radius:Theme.buttonRadius
     
        
    }

    ColumnLayout {
        id:menu
        anchors.centerIn:parent
        spacing:0
        width:menuW
        
        Header{
            menuData:menuData
            title:"Bluetooth settings"
            width:menuW
        }
        StyledText {
            text: "Your devices"
            font.pixelSize:18
            Layout.leftMargin:16
            Layout.rightMargin:16
            Layout.bottomMargin:8
            font.weight:500
        }
        Loader {
       
            sourceComponent:pairedDevices.length > 0 ?deviceList:noDevices
        }
        Component {
            id:deviceList
            
            ColumnLayout {
                spacing:0;
                width:menuW
                Repeater {
                    model:pairedDevices
                    BluetoothItem{isPaired:true }
           
                }
            }
        }
        Component {
            id:noDevices
            StyledText {
                text: "No paired devices"
                Layout.rightMargin:16
                Layout.leftMargin:16 
                color:Theme.colorFGDim
            }
        }
        RowLayout {
            spacing: 0;
            Layout.leftMargin:16
            Layout.rightMargin:16
            Layout.topMargin: 16
            StyledText {
                text: "Other devices"
                font.pixelSize:18
                font.weight:500
                Layout.bottomMargin:8
            }
            Spinner {
                visible:Bluetooth.defaultAdapter?Bluetooth.defaultAdapter.discovering:false
                Layout.leftMargin: 8
                border.width:3
            }
            
        }
        ScrollView {
            implicitHeight:400
            width:menuW
            
            ColumnLayout {
                width:menuW
                spacing:0;
                Repeater {
            model:ScriptModel {
                values: {
                    if(!Bluetooth.defaultAdapter) {
                        return []
                    }

                    return Bluetooth.defaultAdapter.devices.values.filter(m => m.deviceName.length > 1 && !m.paired  )
                }
            }
            BluetoothItem {
                isPaired:false 
            }
        }
            }
        }
        
        Rectangle {
            color:"transparent"
            height:24
        }
        
    }
}