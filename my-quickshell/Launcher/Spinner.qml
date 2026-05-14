import QtQuick 
import qs.util
Rectangle {
        
        border {
            width:3
            color:Theme.colorBlueBG
        }
        RotationAnimation on rotation {
            from: 0
            to: 360
            duration: 2000   // 2 seconds per full spin
            loops: Animation.Infinite
        }           
        color:"transparent"
        width:20
        height:20
        radius:20
        Rectangle {
            width: 8
            height:8
            anchors {
                left:parent.left
                verticalCenter:parent.verticalCenter
            }
            color:Theme.colorShell
        }
    }