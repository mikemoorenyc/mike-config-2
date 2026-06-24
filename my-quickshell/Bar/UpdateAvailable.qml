import QtQuick // for Text
import QtQuick.Controls
import qs.util
import Quickshell.Io
import QtQuick.Layouts
import Quickshell

///home/admin/.cache/arch-updates
RowLayout {
    implicitHeight:updateButton.implicitHeight
    property bool isVisible:false
    visible:isVisible
    Rectangle {
        color:Theme.colorBorder
        width: 1
        height:24
        Layout.rightMargin:4
    }
    FileView {
        id:updatesAvail
        path:"/home/admin/.cache/arch-updates"
        blockLoading: true
        watchChanges: true
        onFileChanged: this.reload()
        onLoaded: {
      
            if(parseInt(updatesAvail.text()) > 50) {
            isVisible = true
        } else {
            isVisible = false
        } 
        }
    }
    StyledButtonContainer {
        id:updateButton
        borderColor:Theme.colorYellow
        toolTipText:"Updates are available"
        currentPanel: "BAR_WINDOW"
        SVGIcon {
            anchors.centerIn:parent
            iconName:"renew"
            iconColor: Theme.colorYellow
        }
        onClicked: {
            Quickshell.execDetached(["sh", "-c", "exec alacritty --title 'Install updates' --class org.mike.tui.updater -e sudo pacman -Syu"])
            ShellContext.openWindow =""
        }
    }
    /*
    BarButton {
        id:updateButton
        toolTipText:"Updates are available"
        backgroundColor:Theme.colorYellowBG
        backgroundColorHover:Theme.colorYellowBGHover
        borderColor:Theme.colorYellowBG
        borderColorHover:Theme.colorYellowBGHover
        SVGIcon {
            anchors.centerIn:parent
            iconName:"renew"
            iconColor: Theme.colorTextDark
        }
        onClicked: {
            Quickshell.execDetached(["sh", "-c", "exec alacritty --title 'Install updates' --class org.mike.tui.updater -e sudo pacman -Syu"])
            ShellContext.openWindow =""
        }
    }
    */
}