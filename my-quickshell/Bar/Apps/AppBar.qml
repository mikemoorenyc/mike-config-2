import QtQuick
import Quickshell
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell.Hyprland
import qs.util
import Quickshell.Io
RowLayout {
    id:appRow
    spacing:4
    property var hiddenWorkspace: 5
    property int currentWorkspace: Hyprland.focusedWorkspace?.id || 1
    property string currentAppAddress: Hyprland.activeToplevel?(Hyprland.activeToplevel.address||""):""
    property var pinnedApps:[]
    property var windows: {
        const list = []
        Hyprland.workspaces.values.forEach(w => {
            w.toplevels.values.forEach(l => {
                list.push(l)
            })
        })

        return list
    }
    property var allApps : DesktopEntries.applications.values
    property string currentAppId: {
        if(!Hyprland.activeToplevel || !Hyprland.activeToplevel.wayland) return ""
        return Hyprland.activeToplevel.wayland.appId
    }
    

    FileView {
        id:pinnedAppIds
        path: "/home/admin/.config/my-quickshell/configs/pinnedApps.txt"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: {
            pinnedApps = this.text().split(",")
        }
    }
    Repeater {
        model:ScriptModel {
            values: {
                const list = []
                pinnedApps.forEach(p => {
                    list.push({
                        id:p,
                        items:[]
                    })
                })
                windows.forEach(w => {
                    if(!w.wayland) return 
                    const id = w.wayland.appId
                    const listEntry = list.find(l => l.id.toLowerCase() == id.toLowerCase())
                    if(listEntry) {
                        list[list.findIndex(l=>l.id.toLowerCase()==id.toLowerCase())].items.push(w)
                    } else {
                        list.push({
                            id:id,
                            items:[w]
                        })
                    }
                })
                
                

                return list
            }
        }
        required property var modelData
        Button {
            id:appButton
            background:Rectangle{color:"transparent"}
            property bool isOpen: modelData.items.length > 0
            property bool isActive :currentAppId == modelData.id
            implicitWidth:44
            implicitHeight:44
            Component.onCompleted: {
                ShellContext.iconRefs.set(modelData.id, appButton)
            }
            onClicked: {
                ShellContext.openWindow=""
                //NOT OPEN. Pinned APP
                if(!isOpen) {
          
                    const entriesParsed = DesktopEntries.applications.values.filter(a => {
                       
                        return a.id == modelData.id 
                    })
                    let app = undefined
                    if(entriesParsed.length > 0) {
                        app = entriesParsed[0]
                    }
                    
                    


                    if(app!== undefined) {
       
                       app.execute()
                    } else {
                        console.log("couldn't find app")
                    }
                    return 
                }
                //IF ONLY ONE IS OPEN MINIMIZE TOGGLING
                if(modelData.items.length ===1) {
                    ShellContext.openWindow=""
                    
                    const app = modelData.items[0]
                    if(!app.address) return 
              
                    if(currentAppId == modelData.id) {
                       Quickshell.execDetached(['sh','-c','qs -c /home/admin/.config/my-quickshell ipc call keybinds toggleMinimized true'])
                      // isActive = false 
                       return 
                    }
               
                    const returnInFocusScript = `hyprctl --batch "dispatch tagwindow -minimized address:0x${app.address}; dispatch focuswindow address:0x${app.address};dispatch alterzorder top"`
                    //IF APP IS NOT CURRENT APP, BRING BACK INTO FOCUS NO MATTER WHAT
                    if(currentAppAddress !== app.address) {
                        console.log("maximize it")
                        ShellContext.focusWindow(app.address)
                        return 
                    }
                    
                    //APP IS NOT ON HIDDENWORKSPACE. SEND IT THERE
                    //FIRST CHANGE FOCUS TO LAST WINDOW   
                    
         
            
                    return 
                } 
            }
            Rectangle {
                
                anchors {
                    fill:parent
                    margins:4
                }
                color:(buttonHoverer.hovered)?Theme.colorShell:"transparent"
                radius:Theme.buttonRadius
                border {
                    width:isActive?2:1
                    color: {
                        if(isActive) return Theme.colorBlueBG
                        if(isOpen) return Theme.colorBorder
                        return "transparent"
                    }
                }
            }
            
            Rectangle {
                anchors {
                    right:parent.right
                    top:parent.top
                    bottom:parent.bottom
                    topMargin:4
                    bottomMargin:4
                    rightMargin:-2
                }
                visible:modelData.items.length > 1
                color:"transparent"
                width:6
                radius:Theme.buttonRadius
                border {
                    width:isActive?2:1
                    color:isActive?Theme.colorBlueBG:Theme.colorBorder
                }
            }
            Rectangle {
                color:Theme.colorBG
                width:2
                anchors{
                    top:parent.top
                    bottom:parent.bottom
                    right:parent.right
                    rightMargin:2
                }
            }

            



            Image {
                anchors.centerIn:parent
                width:26
                height:26
                sourceSize {
                    width:32
                    height:32
                }
                source: {
                    return Quickshell.iconPath(modelData.id,true)||Quickshell.iconPath("application-x-executable")
                }
            }
            Timer {
                id: addHover 
                running : false 
                interval:200
                onTriggered :{
                    ShellContext.appIconHovering=true
                    ShellContext.hoveredId = modelData.id
                    ShellContext.openWindow="PREVIEW_WINDOW"
                }
            }
            HH{id:buttonHoverer
            onHoveredChanged: {
                if(!isOpen) return 
                if(buttonHoverer.hovered) {
                   // ShellContext.appIconHovering=true
                   // const prev = ShellContext.hoveredId
                    //ShellContext.hoveredId = modelData.id
                    //ShellContext.startPreviewClose(false)
                   
                    //ShellContext.openWindow="PREVIEW_WINDOW"
                    
                    addHover.start()
                    
                } else {
                    addHover.stop() 
                    ShellContext.appIconHovering=false 

                    //ShellContext.hoveredId = ""
                  //  ShellContext.startPreviewOpen(false)
                  //  ShellContext.startPreviewClose(true)
                }
            }
      
            
            }
        }

        
    }
    
  
    /*
    property var activeApps: {
        var apps = []
        ToplevelManager.toplevels.values.forEach((e)=> {
            if(!apps.includes(e.appId)) {
                apps.push(e.appId)
            }
        })

        return apps
    }
    spacing:0
    id:appRow
    Component.onCompleted: {
        ShellContext.appContainer = appRow
        ShellContext.previewAnchorX = appRow.mapToItem(null,0,0).x
    }
    onXChanged :{
     
        ShellContext.previewAnchorX = appRow.mapToItem(null,0,0).x
        ShellContext.recalculate()
    }
    Repeater {
        visible:activeApps.length
        model:activeApps
        AppIcon {
            required property var modelData
            appId:modelData
        }
        
     
           
                
    }
 

*/ 
}