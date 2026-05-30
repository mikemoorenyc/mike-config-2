import qs.util
import QtQuick.Layouts
import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Controls
import Quickshell.Wayland

Rectangle {
    property string recurring:""
    property string gMapAPI:""
    property var latlng:null
    id:detailContainer
    Component.onCompleted: {
        if(Calendar.openItem.recurringEventId) {
    
            grabRecurring.running = true 
        }
        if(Calendar.openItem.location) {
            grabLatLng.running = true 
        }
    
        
    }
    function openFirefox(url) {
        let openF=null; 
       
        ToplevelManager.toplevels.values.forEach(l => {
            if(l.appId!=="firefox") return 
            if(l.activated == true) {
                openF = l
                return false 
            }
        })
        if(!openF) {
            openF = ToplevelManager.toplevels.values.find(l => l.appId == "firefox");
        }
        if(openF) {
            openF.activate()
        }
        Quickshell.execDetached(["sh","-c", `firefox --new-tab "${url}"`])
        ShellContext.openWindow=""

    }
    
    FileView {
        id:getApiKey
        path: "/home/admin/.config/secrets/gmapapikey"
        onLoaded: {
           gMapAPI=this.text()
        }
    }

    Process {
        id:grabRecurring
        running:false
        command:['sh','-c',`node /home/admin/.config/my-quickshell/scripts/google-calendar/index.mjs --recurringId ${Calendar.openItem.recurringEventId} --recurringCal ${Calendar.openItem.calendar.calId}`]
   
        stdout: StdioCollector {
            onStreamFinished: {
               const r = JSON.parse(this.text);
               if(r.error && r.error== "Not found") {
                return 
               }
               recurring = r.recurrence[0].split("=")[1].toLowerCase()
            }
        }
    }
    Process {
        id:grabLatLng
        running:false
        command:['sh','-c',`/home/admin/.config/my-quickshell/scripts/getGeocode.sh "${Calendar.openItem.location}"`]
   
        stdout: StdioCollector {
            onStreamFinished: {
               const r = JSON.parse(this.text);
               latlng = r.features[0].geometry.coordinates
              
            }
        }
    }
    color:Theme.colorShell
    anchors.fill:parent
    anchors.margins:0
    Button {
        id:closeButton
        onClicked: {
            Calendar.openItem = null
        }
        anchors {
            right:parent.right
            top:parent.top
            rightMargin: 16
            topMargin:16
        }
        background: Rectangle {
            color:closeHover.hovered ?Theme.colorRedBGHover:"transparent"
            radius:Theme.buttonRadius
        }
        
        width:36
        height:36

        SVGIcon {
            size:24
            anchors.centerIn:parent
            iconName:"close"
        }
        HH{id:closeHover}
    }
    ScrollView {
        clip:true
        anchors {
       
            top:closeButton.bottom
            left:parent.left
            bottom:parent.bottom
        }
        width:detailContainer.width
        
        ColumnLayout {
            width:520
            anchors {
                left:parent.left
               // right:parent.right
                margins:20
                
            }
            id:col
            clip:true
            spacing:16
            StyledText {
                text: Calendar.openItem.title 
                font.pixelSize:28
                font.weight:600
            }
            RowLayout {
                spacing:8
                StyledText {
                    font.pixelSize:18
                    text: {
                    
                        
                        const start = Calendar.openItem.start
                        const end = Calendar.openItem.end
            
                        const formatter = (d) => {
                            return Qt.formatDateTime(d, "ddd MMMM d, h:mmAP")
                        }
                        //One day event
                        if(start.dateTime) {
                            const s = new Date(start.dateTime) 
                            const e = new Date(end.dateTime)
                            const sameDay = Qt.formatDateTime(s,"Mdyyt") == Qt.formatDateTime(e,"Mdyyt")
                            const sameTz = start.timeZone == end.timeZone
                            return `${formatter(s)}${!sameTz?Qt.formatDateTime(s," t"):""} - ${!sameDay?formatter(e):Qt.formatDateTime(e,"h:mmAP")} ${Qt.formatDateTime(e,"t")}`
                        }
            
                        const s = new Date(start.date) 
                        const e = new Date(end.date)
                        let timeDifference = e - s;
                        let daysDifference = Math.ceil(timeDifference / (1000 * 3600 * 24));
                
                        if(daysDifference<2) {
                            return Qt.formatDateTime(s,"ddd MMM d")
                        }
                        e.setDate(e.getDate()-1)
                        return Qt.formatDateTime(s,"ddd MMM d")+" - "+Qt.formatDateTime(e,"ddd MMM d")
                        
                    }
                }
                StyledText {
                    color:Theme.colorFGDim
                    font.pixelSize:14
                    visible:detailContainer.recurring.length > 1
                    text: "Repeats "+recurring
                }   
            }
            
            RowLayout {
                spacing:10
                Rectangle {
                    color:Calendar.openItem.calendar.color
                    width:16
                    height:16
                    radius:16
                }
                StyledText {
                    text:Calendar.openItem.calendar.title
                    font.pixelSize:14
                }
            }
            Rectangle {
                Layout.fillWidth:true
                height:1
                color:Theme.colorBorder
                visible:Calendar.openItem.description!==undefined&&Calendar.openItem.description.length>0
            }
            StyledText {
                visible:Calendar.openItem.description!==undefined&&Calendar.openItem.description.length>0
                text:Calendar.openItem.description||""
                Layout.fillWidth:true 
                wrapMode:Text.WordWrap
                width:col.implicitWidth
                font.pixelSize:14
            }
            Rectangle {
                Layout.fillWidth:true
                height:1
                color:Theme.colorBorder
                visible:Calendar.openItem.location!==undefined&&Calendar.openItem.location.length>0
            }
            RowLayout {
                spacing:10
                visible:Calendar.openItem.location!==undefined&&Calendar.openItem.location.length>0
                SVGIcon {
                    iconName:"location"
                    size:20
                    Layout.alignment:Qt.AlignTop
                    Layout.topMargin:5
                }
                StyledText {
                    visible:Calendar.openItem.location!==undefined&&Calendar.openItem.location.length>0
                    text:Calendar.openItem.location||""
                    Layout.fillWidth:true 
                    wrapMode:Text.WordWrap
                    width:col.implicitWidth
                    font.pixelSize:16
                    color:Theme.colorBlue
                    font.underline: mOver.containsMouse?true:false 
                    MouseArea {
                        id:mOver
                        anchors.fill:parent
                        cursorShape:Qt.PointingHandCursor
                        hoverEnabled:true 
                        onClicked: {
                            const url = `https://www.google.com/maps/search/${Calendar.openItem.location}`
                            openFirefox(url)
                            
                        }
                    }
                    
                    
                }
                
            }
            Loader {
                sourceComponent:Calendar.openItem.location!==undefined&&Calendar.openItem.location.length>0 && latlng!==null?mapImg:undefined
            }
            Component {
                id:mapImg
                Image {
                    visible:Calendar.openItem.location!==undefined&&Calendar.openItem.location.length>0 && latlng!==null
                    property int w : 500
                    width:w
                    height:w * .67
                    source: {
                        const u = `https://maps.googleapis.com/maps/api/staticmap?size=${w}x${Math.floor(w*.67)}&key=${gMapAPI}&markers=${latlng[1]},${latlng[0]}`
             
                        return u
                    }
                    MouseArea {
                        anchors.fill:parent
                        cursorShape:Qt.PointingHandCursor
                        hoverEnabled:true 
                        onClicked: {
                            const url = `https://www.google.com/maps/search/${Calendar.openItem.location}`
                            openFirefox(url)
                        }
                    }
                }
            }
            
            
            
            
        }

    }


}