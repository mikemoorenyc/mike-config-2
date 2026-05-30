pragma ComponentBehavior: Bound
import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray
import qs.util
import Quickshell.Wayland
Scope {
  LazyLoader {
    active:ShellContext.openWindow == "SYSTEM_TRAY"
    PanelContainer {
    id:baseContainer
    Component.onCompleted: {
      ShellContext.panelRefs.set("SYSTEM_TRAY",baseContainer)
      updateMargin()
 
    }

    
    

    function updateMargin() {
      margins.left=ShellContext.trayButton.mapToItem(null,0,0).x - ((baseContainer.implicitWidth-ShellContext.trayButton.implicitWidth)/2)
    }
  anchors {
        left: true
      bottom: true
    }
    visible:ShellContext.openWindow == "SYSTEM_TRAY"
    implicitHeight:iconsContainer.implicitHeight + (Theme.marginButton * 2) + 4
    implicitWidth:iconsContainer.implicitWidth + (Theme.marginButton * 2) + 4
   

    margins {
        left:ShellContext.trayButton?Quickshell.screens[0].width - (ShellContext.trayButtonX + ShellContext.trayButtonW):0
        bottom:0
    }
    onVisibleChanged :{
      if(visible) {
        checker.running = true
      } else {
        checker.running=false 
      }
    }
    Timer {
      id:checker
      triggeredOnStart:true
      interval:500
      repeat:true
      running:false
      onTriggered:updateMargin()
    }
    
  
        
        
        RowLayout {
            id:iconsContainer
            anchors.centerIn:parent
            spacing:Theme.marginButton * 2;
              Repeater {
    model: SystemTray.items

    delegate: IconImage {
      id: iconImage

      required property SystemTrayItem modelData

      source: modelData ? modelData.icon : "application-x-executable"
      implicitSize: 16

      QsMenuOpener {
        id: trayMenuOpener
        menu: iconImage.modelData ? iconImage.modelData.menu : null
      }

      ContextMenu.menu: TrayMenu { model: trayMenuOpener.children 
      onVisibleChanged: {
        if(!this.visible) {
          ShellContext.openWindow =""
        }
      }
      }
      
      MouseArea {
        acceptedButtons: Qt.LeftButton | Qt.MiddleButton
        anchors.fill: parent
        id:mouseContainer
        hoverEnabled:true
        onClicked: mouse => {
          if (mouse.button === Qt.LeftButton)
            iconImage.modelData.activate();
          else if (mouse.button === Qt.MiddleButton)
            iconImage.modelData.secondaryActivate();
        }
      }

    }
  }
  
  component TrayMenu: Menu {
    id: trayMenu

    property alias model: iconImageMenuInstantiator.model

    popupType: Popup.Window
    padding:2
    cascade:true 

    background: Rectangle {
        implicitWidth: 250
        implicitHeight: 100
        radius:Theme.buttonRadius
        border {
          width:2
          color:Theme.colorBorder
        }
        color:Theme.colorShellHover
    }
    Instantiator {
      id: iconImageMenuInstantiator

      onObjectAdded: (index, object) => {
        if (object instanceof Menu)
          trayMenu.insertMenu(index, object);
        else
          trayMenu.insertItem(index, object);
      }

      onObjectRemoved: (index, object) => {
        if (object instanceof Menu)
          trayMenu.removeMenu(object);
        else
          trayMenu.removeItem(object);
      }

      delegate: DelegateChooser {
        role: "isSeparator"

        DelegateChoice {
          roleValue: false

          delegate: DelegateChooser {
            role: "hasChildren"

            DelegateChoice {
              roleValue: false

              delegate: MenuItem {
                id: menuItem
                hoverEnabled:modelData.enabled
                required property QsMenuEntry modelData
                implicitWidth: 246
                implicitHeight: 32
                onTriggered: modelData.triggered()
                padding: 0;
                background: Rectangle {
                  implicitHeight:32
                  implicitWidth:246
                  color:menuItem.highlighted&&menuItem.enabled?Theme.colorBlueBGHover:"transparent"
                }
               
                text:modelData.text + modelData.enabled
                contentItem: Item {
                  implicitWidth:246
                  implicitHeight:32
                  id:dataContent
                  property bool hasIcon : modelData.icon.name !== undefined
                  property bool hasLeftArea: {
                    if(modelData.icon.name == undefined && modelData.buttonType== QsMenuButtonType.None) {
                      return false 
                    }
                    return true 
      
                  }
                  Component {
                    id:sideIcon
                    Image{
                      width:20
                      height:20
                      source: Quickshell.iconPath(modelData.icon.name,true)||Quickshell.iconPath("application-x-executable")
                      smooth: true
                      Layout.alignment:Qt.AlignVCenter
                    }
             
                  }
                  Component {
                    id:checkBoxComponent
                    SVGIcon {
                      iconName:`${modelData.buttonType ==QsMenuButtonType.RadioButton?"radio-button":"checkbox" }${modelData.checkState === 2?'--checked':''}`
                    }
                
                  }
                  RowLayout {
                    id:leftArea
                    visible:dataContent.hasLeftArea
                    spacing:4
                    anchors {
                      left:parent.left
                      top:parent.top
                      bottom:parent.bottom
                      leftMargin:8
                    }
                    Loader {
                      Layout.alignment:Qt.AlignVCenter
                      sourceComponent:dataContent.hasIcon?sideIcon:undefined
                      visible:dataContent.hasIcon
                      
                    }
                    Loader {
                      Layout.alignment:Qt.AlignVCenter
                      sourceComponent: {
                        if(modelData.buttonType !== QsMenuButtonType.None) {
                          return checkBoxComponent
                        }
                      }
                    }
                 
                  }
                  StyledText {
                    text: modelData ? modelData.text: ""
                    font.pixelSize: 14
                    color:modelData.enabled?Theme.colorFG:Theme.colorFGDim
                    anchors {
                      top:parent.top
                      bottom:parent.bottom
                      left:dataContent.hasLeftArea?leftArea.right:parent.left
                      right:parent.right
                    }
                    leftPadding:8
                    rightPadding:8
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                  }
                  HoverHandler {
                    cursorShape: modelData.enabled?Qt.PointingHandCursor:undefined
                  }
                }
                /*font {
                  family:"IBM Plex Sans"
                  pixelSize:16
                }

                icon.source: modelData ? modelData.icon : ""
                text: modelData ? modelData.text : ""

                enabled: modelData ? modelData.enabled : false
                checkable: modelData ? modelData.buttonType !== QsMenuButtonType.None : false

                indicator: Loader {
                  x: menuItem.mirrored ? menuItem.width - width - menuItem.rightPadding : menuItem.leftPadding
                  y: menuItem.topPadding + (menuItem.availableHeight - height) / 2

                  sourceComponent: {
                    if (!menuItem.modelData) return null;
                    if (menuItem.modelData.buttonType === QsMenuButtonType.CheckBox)
                      return checkBoxComponent;
                    else if (menuItem.modelData.buttonType === QsMenuButtonType.RadioButton)
                      return radioButtonComponent;
                    else
                      return null;
                  }
                }
                onTriggered: modelData.triggered()

                Component {
                  id: checkBoxComponent
                  CheckBox { checkState: menuItem.modelData ? menuItem.modelData.checkState : Qt.Unchecked }
                }

                Component {
                  id: radioButtonComponent
                  RadioButton { checked: menuItem.modelData ? menuItem.modelData.checkState === Qt.Checked : false }
                }
                */

              }
            }

            DelegateChoice {
              roleValue: true

              delegate: trayMenuComponent
            }
          }
        }

        DelegateChoice {
          roleValue: true

          delegate: MenuSeparator {
            verticalPadding: 4;
            horizontalPadding:0
            contentItem: Rectangle {
              implicitHeight:1
              implicitWidth:250
            
              color:Theme.colorBorder
            }
          }
        }
      }
    }
  }

  Component {
    id: trayMenuComponent

    TrayMenu {
      id: trayMenu

      required property QsMenuEntry modelData

      model: menuEntryOpener.children

      enabled: modelData ? modelData.enabled : false
      title: modelData ? modelData.text : "" 
      
      

      QsMenuOpener {
        id: menuEntryOpener
        menu: trayMenu.modelData ? trayMenu.modelData : null
      }
    }
  }
        }
    
   
  

  
}
  }
}

/*

*/