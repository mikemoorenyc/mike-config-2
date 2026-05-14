import Quickshell // for PanelWindow
import qs.util
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick.Controls

Scope {
    LazyLoader {
        active:ShellContext.openWindow == "PREVIEW_WINDOW" && ShellContext.hoveredId.length > 0
        PanelWindow {
            id: winder
            visible: ShellContext.openWindow == "PREVIEW_WINDOW"
            anchors {
                bottom:true
                left:true
                right:true
                top:true
            }
            property var openApps : {
                const apps =[]
                Hyprland.workspaces.values.forEach(w => {
                    w.toplevels.values.forEach(t => {
                        if(!t.wayland|| t.wayland.appId !== ShellContext.hoveredId) return 
                        apps.push(t)
                    })
                })
                return apps
            }
            property bool hovering: false
            property string appId: ShellContext.hoveredId||""
            property int leftPos: 0
            
            onHoveringChanged: {
                if(!hovering) {
                    ShellContext.startPreviewClose(true)
                } else {
                    ShellContext.startPreviewClose(false)
                }
            }
            function openApp(address) {
                const returnInFocusScript = `hyprctl --batch "dispatch tagwindow -minimized address:0x${address}; dispatch focuswindow address:0x${address};dispatch alterzorder top"`
                Quickshell.execDetached(['sh','-c',returnInFocusScript])
                ShellContext.openWindow=""
            }
    
            function setLeftPos() {
                const icon = ShellContext.iconRefs.get(ShellContext.hoveredId)
              
                if(!icon) return 
                leftPos = icon.mapToItem(null,0,0).x 
            }
            onAppIdChanged: {
                
                setLeftPos()
            }
            color:"transparent"
            RowLayout {
                id:previewWrapper
                spacing:4
                visible:leftPos>0
                anchors {
                    left:parent.left
                    bottom:parent.bottom
                    bottomMargin:4
                    leftMargin:{
                        const icon = ShellContext.iconRefs.get(ShellContext.hoveredId)
                        if(!icon) return 0
                        const btnW = icon.width || icon.implicitWidth
                        return leftPos + (btnW/2) - (this.implicitWidth/2)
                    }
                }
                Repeater {
                    model: openApps
                    property var modelData
                    Item {
                        implicitHeight:previewContainer.implicitHeight + 12
                        implicitWidth:previewContainer.width+12
                        Rectangle {
                            anchors.fill:parent
                            border {
                                width:1
                               
                                color:Theme.colorBorder
                            }
                             radius:Theme.buttonRadius
                            color:thumbHovered.hovered?Theme.colorShellHover:Theme.colorShell
                        }
                        ColumnLayout {
                            id:previewContainer
                            spacing:0
                            anchors.centerIn:parent
                            Rectangle {
                                height:40
                                Layout.fillWidth:true 
                                color:'transparent'
                                Button {
                                    id:headerButton
                                    background:Item{}
                                    height:40
                                    anchors {
                                        left:parent.left
                                        top:parent.top
                                        right:hovering?closeButton.left:parent.right
                                    }
                                    Image {
                                        source: Quickshell.iconPath(modelData.wayland.appId,true)||Quickshell.iconPath("application-x-executable")
                                        width:18
                                        height:18
                                        smooth:true 
                                        id:icon
                                        anchors {
                                            left:parent.left
                                            verticalCenter:parent.verticalCenter
                                            leftMargin:8
                                        }
                                    }
                                    StyledText {
                                        text:modelData.wayland.title
                                        elide:Text.ElideRight
                                        anchors {
                                            left:icon.right
                                            verticalCenter:parent.verticalCenter
                                            right:parent.right
                                        }
                                        leftPadding:8
                                        rightPadding:8
                                        verticalAlignment:Text.AlignVCenter
                                    }   
                                    onClicked: {
                                        openApp(modelData.address)
                                    }
                                } 
                                Button {
                                    id: closeButton 
                                    width:34
                                    height:34
                                    visible:thumbHovered.hovered
                                    background:Rectangle {
                                        color:hh.hovered?Theme.colorRedBGHover:"transparent"
                                        radius:Theme.buttonRadius
                                    }
                                    anchors {
                                        right:parent.right
                                        top:parent.top
                                    }
                                    SVGIcon {
                                        iconName:"close"
                                        size:20
                                        anchors.centerIn:parent
                                    }
                                    HH{
                                        id:hh
                                    }
                                    onClicked: {
                                        modelData.wayland.close()
                                        setLeftPos()
                                    }
                                }

                            }
                            Button {
                                id:imgContainer
                                implicitHeight:140
                                implicitWidth: img.imgW>110?img.imgW:180
                                background:Rectangle{color:"transparent"}
                                ScreencopyView {
                                    id:img
                                    captureSource:modelData.wayland
                                    anchors.centerIn:parent
                                    property real imgW: (140/img.sourceSize.height) * img.sourceSize.width 
                                    constraintSize {
                                        width: imgW
                                        height:140
                                    }
                                }
                                HH{}
                                onClicked: {
                                    openApp(modelData.address)
                                }
                            }

                        }
                        HH{
                            id:thumbHovered
                            onHoveredChanged: {
                                if(thumbHovered.hovered) {
                                  //ShellContext.startPreviewClose(false)
                                  hovering=true
                                //  ShellContext.previewHovering = true
                                } else {
                                    hovering=false 
                                //    ShellContext.previewHovering = false 
                                 //   ShellContext.startPreviewClose(true)
                                }
                            }
                        }
                    }
                    
                }
                HH{
                    onHoveredChanged: {
               
                        if(this.hovered) {
                            ShellContext.previewHovering = true
                        } else {
                            ShellContext.previewHovering = false 
                        }
                    }
                }
            }
            
            
   
        }
    
    }
    
}

