import QtQuick.Layouts
import QtQuick // for Text
import QtQuick.Controls
import qs.util
import Quickshell

   

    
    RowLayout {

        SystemClock {
            id: clock
            precision: SystemClock.Minutes
        }

         
  
      
        layoutDirection: Qt.RightToLeft
        spacing:theme.marginButton
        
        
       
        Rectangle {
            width:62
            height:34
            color:"transparent"
            Layout.alignment: Qt.AlignRight
             StyledText {
                
                text:Qt.formatDateTime(clock.date,"hh:mmAP")
                font.pixelSize:13       
      
                lineHeight:.5
                height:12
          

                anchors {
                    top:parent.top
                    right:parent.right
                }

                
            }
            StyledText {
     
                font.pixelSize:13
                lineHeight:1
               
             
           
          
                text:Qt.formatDateTime(clock.date,"MM/dd/yy")
                Layout.alignment: Qt.AlignRight
                 anchors {
                    bottom:parent.bottom
                    right:parent.right
                }
         
            }
        }
        Rectangle {
            color:theme.colorBorder
            width:1
            height:24
        }
 
   
        
}
