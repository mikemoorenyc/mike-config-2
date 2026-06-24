import Quickshell 
import qs.util
import QtQuick 
import QtQuick.Controls
import QtQuick.Layouts

PanelWindow {
   
    focusable:true
    onVisibleChanged: {
        if (visible) {
            
           updateTrayPos()
           evaluator.running = true 
        } else {
            evaluator.running = false 
        }
    }
 
    color:Theme.colorShell
    aboveWindows:true
    property var anchorPos
    property int trayW:0
    property int trayX:0
    id:panelContainer
    function updateTrayPos() {
        trayW = ShellContext.trayButton.implicitWidth
        trayX = ShellContext.trayButton.mapToItem(null,0,0).x
    }
    Timer {
        id:evaluator 
        running:false
        interval:500
        repeat:true
        onTriggered: updateTrayPos() 
    }
   
    
    Item {
        id:contentContainer
        focus:true
        Keys.onPressed: (event) => {
     
            if (event.key === Qt.Key_Escape) {
                ShellContext.openWindow=""
                ShellContext.trayButton = null
                event.accepted = true
            }
        }
        
        

        anchors.fill:parent
        Rectangle {
        id:fillRectangle
        border {
            width: 2
            color:Theme.colorBorder
            
        }
        topLeftRadius:Theme.buttonRadius
        topRightRadius:Theme.buttonRadius
        anchors.fill:parent
        color:Theme.colorShell

 
    
        }
        
        

 
        Rectangle {
        id:buttonMask
        color:Theme.colorShell
        width:trayW - 4
        height:20
        anchors {
         
            bottom:parent.bottom
            left:parent.left
            leftMargin: {
                let screenW = Quickshell.screens[0].width 
                let panelX=0
                if(panelContainer.anchors.left) {
                    panelX = panelContainer.margins.left||0
                }
                if(panelContainer.anchors.right) {
                    panelX = screenW - (panelContainer.margins.right||0) - panelContainer.implicitWidth
                }

                return trayX - panelX + 2
            }
        }
    
           
        
    }
    
      
    
    Rectangle {
        id:fullMask
        color:Theme.colorShell
        height:1
        
        anchors {
            left:parent.left
            right:parent.right
            bottom:parent.bottom
            bottomMargin:1
            leftMargin:2
            rightMargin:2
        }
    }
    MouseArea {
            anchors.fill: parent
            onClicked: {
                parent.forceActiveFocus()
                // Consume click, don't close
            }
        }

    }

   
   
   
  

}