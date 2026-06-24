import QtQuick // for Text
import QtQuick.Controls
import qs.util


BarButtonContainer {
    id:launcherButton
    toolTipText:"Main menu"
    backgroundColor:Theme.colorGreyBG
    implicitWidth:Theme.widthButton
    SVGIcon {
        anchors.centerIn:parent
        iconName:"apps"
        iconColor:Theme.colorBG
  
    }
    onClicked: {
        ShellContext.openWindow = "LAUNCHER_MENU"
        ShellContext.launcherMenuSlug = "mainmenu"
    }
    


}
