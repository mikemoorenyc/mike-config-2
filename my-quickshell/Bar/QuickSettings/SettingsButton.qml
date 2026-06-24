import qs.util
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick
StyledButtonContainer {
    id:settingsButton
    currentPanel:"QUICKSETTINGS_WINDOW"
    implicitHeight:52
   // implicitWidth:parent.implicitWidth/4
    property string iconS
    Layout.fillWidth:true
    SVGIcon {
        anchors.centerIn:parent 
        size:24
        iconName:iconS
        iconColor:settingsButton.borderColor
    }
}
/*
ColumnLayout {
    id:settingsButton
    width:parent.implicitWidth/3
    property string iconS:"apps"
    property string nText: "Filler Text"
    property var click
    property string buttonColor
    property string buttonColorHover
    property string borderColor
    property bool backgroundFill:false
    property string iconC:""
    signal clicked 
    

    readonly property string inBtnColor: buttonColor||"transparent"
    readonly property string inBtnColorHover: buttonColorHover||Theme.colorShellHoverLight
    readonly property string inBorderColor: borderColor || Theme.colorBorder
    property string inIconColor: iconC||Theme.colorFG
    

    Button {
       
        Layout.fillWidth:true
        implicitHeight:52
        id:bigButton
     
        SVGIcon {
            anchors.centerIn:parent 
            size:24
            iconName:iconS
            iconColor:inIconColor
        }

        background: Rectangle {
            radius:Theme.buttonRadius
            color:inBtnColor
            border {
                width:bigButton.hovered?2:1
                color:inBorderColor
            }
        }
        onClicked: {
            settingsButton.clicked()
        }
        hoverEnabled:true
        HH{}
        TooltipHandler {
            toolTipText:nText
            toolTipAnchor:bigButton
            currentToolTipPanel:"QUICKSETTINGS_WINDOW"
        }
        
        
    }

}
*/
