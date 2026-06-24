import QtQuick // for Text
import QtQuick.Controls
import qs.util
import QtQuick.Layouts


StyledButtonContainer {
    readonly property var theme: Theme 
    implicitWidth:container.implicitWidth + (theme.marginButton * 2)
    currentPanel:"BAR_WINDOW"
 
    hoverEnabled:true
    property var click
    property bool isActive:false
    property string toolTipText
    id:barContainerButton
    borderWidth:isActive?2:1

    onClicked: ()=> {
        ShellContext.toolTipText=""
        ShellContext.toolTipState="idle"
       // click(); 
    }
    HH{
        onHoveredChanged: {
            
            if(toolTipText.length < 1) {
                ShellContext.toolTipState="idle"
                return 
            }
            if(this.hovered) {
                if(ShellContext.openWindow.length > 1) return 
                ShellContext.toolTipState = "hovering"
                ShellContext.toolTipText = toolTipText
                ShellContext.toolTipAnchor = barContainerButton
                ShellContext.currentToolTipPanel="BAR_WINDOW"

            } else {
                ShellContext.toolTipState = "idle"

            }
        }
    }
   
    
    
    Rectangle {
        id:overflowSpacer
        color:Theme.colorShell
        implicitHeight:16
        visible:isActive
        anchors {
            top:parent.top
            left:parent.left
            right:parent.right
            leftMargin:0
            rightMargin:0
            topMargin:-10
        }
    }
    Rectangle {
        id:leftBorder
        visible:isActive
        anchors{
            top:parent.top
            left:parent.left
            topMargin:-10
        }
        color:Theme.colorBorder
        implicitWidth:2
        implicitHeight:16
    }
    Rectangle {
        id:rightBorder
        visible:isActive
        anchors{
            top:parent.top
            right:parent.right
            topMargin:-10
        }
        color:Theme.colorBorder
        implicitWidth:2
        implicitHeight:16
    }

 
        
    
}