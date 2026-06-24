import Quickshell 
import qs.util
import QtQuick 
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell.Io
import "./menuData.js" as MenuData
import Qt5Compat.GraphicalEffects
import "sortLogic.js" as Fuzzy

Item {
    id:root
    anchors.centerIn:parent
    property string menuSlug
    property string title
    z:2
    property int current: 0

    onVisibleChanged :{
        current=0
        textField.text =""
        appList.currentIndex=0 
    }
    width:500
    implicitHeight:menu.implicitHeight
    onMenuSlugChanged :{
        menuText.reload()
    }
    property int activeIndex: 0
    property list<string> pinned:[]
    property int pn : pinned.length
    property string searchT : textField.text
    property var filterApps: {
        if(searchT.length>1) {
       
            return Fuzzy.go(textField.text,[...DesktopEntries.applications.values],{key:"name"}).map(a=>a.obj).sort((a,b)=>a.name.localeCompare(b.name))
        }
        const pinnedApps = [...DesktopEntries.applications.values].filter(a=>pinned.includes(a.id)).sort((a,b)=>a.name.localeCompare(b.name))
        const unPinnedApps = [...DesktopEntries.applications.values].filter(a=>!pinned.includes(a.id)).sort((a,b)=>a.name.localeCompare(b.name))
        return [...pinnedApps,...unPinnedApps]
    }   
    property var emojiList: []
    property var filterEmojis: {
        if(searchT.length > 1) {
            
        }
    }
    
    
    FileView {
        id:pinCheck
        path:"/home/admin/.config/my-quickshell/node_modules/@emoji-mart/data/sets/15/apple.json"
        blockLoading: true
        watchChanges: false
        onLoaded: {
            const parsed = JSON.parse(this.text())

           const emojis = []
           parsed.categories.forEach(c => {
            const e = c.emojis
            e.forEach(e => {
                emojis.push({
                    id:e,
                    name: parsed.emojis[e].name,
                    keywords: parsed.emojis[e].keywords.join(" "),
                    icon: parsed.emojis[e].skins[0].native
                })
            })
           })
           emojiList = emojis

        }
    }
 
    
    
    
    Rectangle {
        anchors.fill:parent
        color: Theme.colorShell
        border {
            width:2
            color:Theme.colorBorder
        }
        radius:Theme.buttonRadius   
    }
    
    ColumnLayout{
        id:menu
        anchors.left:parent.left
        anchors.right:parent.right
        spacing:0
        width:620
        Header{
            title:"Emojis"
        }
        Item {
            id:searchContainer 
            implicitHeight:48
            Layout.fillWidth:true
            Layout.bottomMargin:8
            Layout.leftMargin:14
            Layout.rightMargin:14
            Rectangle {
                anchors.fill:parent 
                color:Theme.colorBG
                radius:2
                border {
                    width: textField.focus?2:0
                    color:Theme.colorFG
                }
                Rectangle {
                    visible:textField.focus?false:true
                    color:Theme.colorBorder
                    height:1
                    anchors {
                        left:parent.left
                        bottom:parent.bottom
                        right:parent.right
                    }
                }
            }
            
            Button {
                id:searchButton
                implicitWidth:48
                implicitHeight:48
                background: Rectangle{color:"transparent"}
                
                SVGIcon {
                    iconName:"search"
                    anchors.centerIn:parent
                    iconColor:m.hovered?Theme.colorFG:Theme.colorFGDim
                }
                HH{id:m}
            }
            TextField {
                id:textField
                focus:true 
                background: Rectangle {
                    color:"transparent"
                }
                placeholderText: "Search for an emoji"
                placeholderTextColor:Theme.colorShellHoverLight
                font {
                    family:Theme.fontSans
                    pixelSize:16
                }
                color:Theme.colorFG
                anchors {
                    left:searchButton.right
                    top:parent.top
                    right:clearButton.left
                    bottom:parent.bottom
                }
                onTextChanged: {
                    appList.currentIndex = 0
                }
                Keys.onPressed: (event) => {
                 //   appList.currentIndex = 0
                    if (event.key === Qt.Key_Escape) {
                        if(MenuLogic.backMenu) {
                            buttonExec.exec(["sh", "-c","qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu "+MenuLogic.backMenu.slug])
                            ShellContext.launcherMenuBackSlug=""
                        }
                        ShellContext.openWindow=""
                        ShellContext.trayButton = null
                        event.accepted = true
                    }
                    if(event.key === Qt.Key_Up) {
                        event.accepted = true
                        if(appList.currentIndex === 0) {
                            return 
                        }
                        appList.currentIndex = appList.currentIndex - 1  
                    }
                    if(event.key == Qt.Key_Down) {
                        event.accepted = true
                        if(appList.currentIndex == appList.count-1) {
                  
                            return 
                        }
                        appList.currentIndex = appList.currentIndex + 1
                    } 
                    if(event.key == Qt.Key_Return) {
            
                       Quickshell.execDetached(["sh","-c",`wtype ${appList.currentItem.iconString}`])
                       ShellContext.openWindow=""
                       ShellContext.launcherMenuSlug=""
                    
                    }
                }
            }
            Button {
                implicitWidth:48
                implicitHeight:48
                visible: textField.text.length > 1
                background:Rectangle{color:"transparent"}
                anchors {
                    right:parent.right
                    top:parent.top
                }
                SVGIcon {
                    anchors.centerIn:parent
                    iconName:"close"
                    iconColor:m2.hovered?Theme.colorFG:Theme.colorFGDim
                }
                id:clearButton
                onClicked: {
                    textField.text = ""
                    textField.focus=true
                }
                HH{id:m2}
            }
        }
        StyledText{
            text:"Right click to copy to clipboard"
            color:Theme.colorFGDim
            Layout.leftMargin:16
            Layout.rightMargin:16
            Layout.bottomMargin:8
        }
      
        ListView {
            id:appList
            Layout.fillWidth:true
            Layout.margins:14
            Layout.topMargin:0;
           implicitHeight:400
           ScrollBar.vertical: ScrollBar { }
           keyNavigationEnabled:true
           boundsMovement: Flickable.StopAtBounds
           Timer {
            id:setter
            onTriggered: {
                appList.currentIndex=0
            }
            running:false
            interval:100
           }
           Component.onCompleted: {
            setter.running = true 
           }
           
           
          
            
            
            
            model:ScriptModel {
                values: {
                    if(searchT.length < 2) {
                        return emojiList
                    } 
                    return Fuzzy.go(textField.text,[...emojiList],{threshold:.60,keys:["name","icon","keywords","id"]}).map(a=>a.obj)
                    
                }
            }
            clip:true
            delegate : Rectangle{
                
                    required property var modelData
                    required property int index
                    width:appList.width
                    implicitHeight:48
                    property string iconString: modelData.icon
   
                    
                    radius:2
                    color:index ===appList.currentIndex?Theme.colorFG:"transparent"
                    Text{
                        id:icon
                        text:modelData.icon
                        font.pixelSize:32
                        anchors {
                            left:parent.left
                            verticalCenter:parent.verticalCenter
                            leftMargin:16
                        }
                    }
                    StyledText {
                        text:modelData.name
                        font.pixelSize:16
                        color:index ===appList.currentIndex?Theme.colorBG:Theme.colorFG
                        elide:Text.ElideRight
                        anchors {
                 
                            leftMargin:8
                            rightMargin:8
                            left:icon.right
                            verticalCenter:parent.verticalCenter
                            right:parent.right
                        }
                    }
                    
                    MouseArea {
                        hoverEnabled:true
                        anchors.fill:parent
                        cursorShape: Theme.mouseHand
                        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                        id:m
                        onHoveredChanged: {
                
                            if(m.containsMouse) {
                                appList.currentIndex=index
                            }
                        }
                        onPressed: (mouse) => {
                   
                            if (mouse.button === Qt.LeftButton) {
                                Quickshell.execDetached(["sh","-c", `wtype ${modelData.icon}`])
                            }
                            if (mouse.button === Qt.RightButton) {
                                Quickshell.execDetached(["sh","-c", `wl-copy ${modelData.icon}`])
                                Quickshell.execDetached(["sh","-c", `notify-send '${modelData.icon} added to clipboard'`])
                            }     
                            ShellContext.openWindow = ""
                            ShellContext.launcherMenuSlug=""    
                        }      
                    }
                   
                    
                    
                
            
        
        }
        }

        
   
    }
    
    
    
    
 
}