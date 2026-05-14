import QtQuick // for Text
import QtQuick.Controls
import qs.util


BarButton {
    id:launcherButton
    toolTipText:"Main menu"
    backgroundColor:Theme.colorGreyBG
    backgroundColorHover:Theme.colorGreyBGHover
    borderColor:Theme.colorGreyBG
    borderColorHover:Theme.colorGreyBGHover
    SVGIcon {
        anchors.centerIn:parent
        iconName:"apps"
  
    }
    onClicked: {
        ShellContext.openWindow = "LAUNCHER_MENU"
        ShellContext.launcherMenuSlug = "mainmenu"
    }


}
