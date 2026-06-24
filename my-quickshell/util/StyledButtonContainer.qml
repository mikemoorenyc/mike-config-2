import QtQuick.Layouts
import QtQuick.Controls
import QtQuick


Button {
    id:styledButton
    property string toolTipText: ""
    property string backgroundColor:"transparent"
    property string borderColor: Theme.colorBorder
    property int cornerRadius: Theme.buttonRadius
    property int borderWidth: 1
    property string currentPanel: ""
    hoverEnabled:true 
    implicitHeight:Theme.heightButton - (Theme.marginButton * 2)
    implicitWidth:Theme.heightButton - (Theme.marginButton * 2)


    background: Rectangle {
        anchors.fill:parent
        border {
            color:borderColor
            width: {
                if(borderWidth!==1) {
                    return borderWidth
                }
                if(styledButton.hovered) {
                    return 2
                }
                return 1
            }
        }
        radius:cornerRadius
        color:backgroundColor
  
    }

    TooltipHandler {
        enabled:styledButton.toolTipText.length>0&&currentPanel.length>0
        toolTipText:styledButton.toolTipText
        currentToolTipPanel:styledButton.currentPanel
        toolTipAnchor:styledButton
    }

    HH{}
}