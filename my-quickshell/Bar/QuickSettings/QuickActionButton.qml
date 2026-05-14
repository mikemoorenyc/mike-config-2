import qs.util
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick

 import Quickshell

Button {
    id:quickActionButton
    hoverEnabled:true
    property string execAction
    property string iName
    property string toolTipText
    property string tt: toolTipText
    implicitWidth:24
    implicitHeight:24
    background: Rectangle {
        color:"transparent"
    }

    SVGIcon {
        iconName:iName
        anchors.centerIn:parent
        iconColor: quickActionButton.hovered ?Theme.colorFG :Theme.colorFGDim
        
    }
    onClicked: () => {
         ShellContext.openWindow=""
        ShellContext.trayButton=null
            Quickshell.execDetached(["sh", "-c",execAction]) 
        }
    HH{
       
    }
    TooltipHandler {
        toolTipAnchor:quickActionButton
        toolTipText:tt
        currentToolTipPanel:"QUICKSETTINGS_WINDOW"
    }
  
    
}