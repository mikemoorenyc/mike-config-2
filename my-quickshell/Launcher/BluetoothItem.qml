import QtQuick.Layouts
import Quickshell.Bluetooth
import Quickshell 
import qs.util
import QtQuick 
import QtQuick.Controls

Rectangle {
 
    property bool isPairing: modelData.pairing
    property bool isPaired
    
    property bool interacting : {
        if(isPairing) return true
        if(modelData.state == BluetoothDeviceState.Disconnecting) return true
        if(modelData.state == BluetoothDeviceState.Connencting) return true 
        return false 
    }
    Layout.fillWidth:true
    height: 48
    color:wholeOver.hovered?Theme.colorBlueBGHover:"transparent"
    ColumnLayout {
        id:iconContainer
        anchors {
            left:parent.left
            verticalCenter:parent.verticalCenter
            leftMargin:16
        }
        SVGIcon {
            id:icon
            size:20
            iconName: getIcon(modelData.icon)
        }

    }
    ColumnLayout {
        id:textContainer 
        spacing:-2
        anchors {
            left:iconContainer.right
            leftMargin:8
            right:!isPaired?pairButton.left:flyoutMenu.left
            verticalCenter:parent.verticalCenter
        }
        StyledText {
            id:deviceName
            text:modelData.deviceName
            font.pixelSize:16
            elide:Text.ElideRight
            Layout.fillWidth:true 
        }
        RowLayout {
            visible:isPaired
            Rectangle {
                width:8
                height:8
                radius:14
                color:Theme.colorGreenBG
                visible:modelData.connected
            }
            StyledText {
                color:Theme.colorFGDim
                font.pixelSize:14
                text:modelData.connected?"Connected":"Not connected"
            }
        }
            
        
    }
    Button {
        id:flyoutMenu
        width:24
        height:24
        visible:isPaired
        background:Rectangle{color:"transparent"}
        anchors {
            right:parent.right
            top:parent.top
            topMargin:8
            rightMargin:8
        }
        SVGIcon {
            iconName:"overflow-menu-horizontal"
        }
        HH{}
    }
    
    
    Button {
        id: pairButton
        hoverEnabled:!interacting
        enabled:!interacting
        visible: !isPaired
        anchors {
            right:parent.right
            rightMargin:16
            verticalCenter:parent.verticalCenter
        }
        onClicked: {

            modelData.pair()
     
    
        }
        width: btnText.implicitWidth
        height:32
        background: Rectangle {
            color:{
                if(isPairing || !pairButton.hovered) return "transparent"
                return Theme.colorFG
            }
            border {
                width:1
                color:isPairing?Theme.colorBorder:Theme.colorFG
            }
            radius:2
        }
        RowLayout {
            id:btnText
            anchors.verticalCenter:parent.verticalCenter
            spacing:0;
            StyledText {
            color:{
            
                return pairButton.hovered?Theme.colorTextDark:Theme.colorFG
            }
            Layout.leftMargin:8
            Layout.rightMargin:8
            
            text: {
                if(!isPaired) {
                    return isPairing? "Pairing" : "Pair"
                } else {
                    return modelData.state == BluetoothDeviceState.Connecting ? "Connecting":"Connect"
                }
            }
            font.pixelSize:14
            }
            Spinner{
                visible:isPairing
                border.width: 2
                border.color: Theme.colorFG
                width:16
                height:16
                Layout.rightMargin:8
            }
        }
        HH{}
    }
    HoverHandler {
        id:wholeOver
    }
}

