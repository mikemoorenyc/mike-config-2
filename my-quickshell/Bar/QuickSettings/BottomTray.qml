import qs.util
import QtQuick.Layouts
import QtQuick

RowLayout {

    height: 36
    spacing:0;
    Layout.fillWidth:true
    Layout.leftMargin:Theme.marginButton
    Layout.rightMargin:Theme.marginButton
    Layout.bottomMargin:8
    Layout.minimumHeight:30
    Layout.topMargin:8
  
    RowLayout {
        height: 36
        spacing:4
        QuickActionButton {
            toolTipText:"Shutdown options"
            iName:"power"
            execAction: 'qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu state'
        }
    }
    Rectangle {
        Layout.fillWidth:true
    }
    RowLayout {
        height: 36
        spacing:4
        QuickActionButton {
            toolTipText:"System settings"
            iName:"settings"
            execAction: 'qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu settings'
        }
        QuickActionButton {
            toolTipText:"Task manager"
            iName:"monitoring"
            execAction: "exec setsid uwsm-app -- alacritty --title 'System monitor' --class org.mike.tui.bluetui -e btop"
        }
    }
}