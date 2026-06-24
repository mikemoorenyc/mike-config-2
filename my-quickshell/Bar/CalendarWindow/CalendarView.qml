import qs.util
import QtQuick.Layouts
import QtQuick
import QtQuick.Controls
import Quickshell.Io
import Quickshell
import "./colorCheck.js" as ColorCheck
ColumnLayout {
    Layout.fillWidth:true
    spacing:0
    id:calendarContainer
    property var calendarItems:[]
    
    property int dateChanges
    property string dates : {
        const firstDay = Qt.formatDateTime(Calendar.layout[0][0].date, "yyyy-MM-dd")
        const lastweek = Calendar.layout[Calendar.layout.length - 1]
        const lastDay = Qt.formatDateTime(lastweek[lastweek.length - 1].date, "yyyy-MM-dd")
        return `--start ${firstDay} --end ${lastDay}`
        
        
    }
    function updateCalItems(newItems) {
        newItems.forEach(i => {
           
            const inIndex = calendarItems.find(c => c.id == i.id)
            if(!inIndex) {
                calendarItems = [...calendarItems,...[i]]
            }
        })

    }
    FileView {
        id:gcalCache
        path: "/home/admin/.cache/gcal-cache"
    // when changes are made on disk, reload the file's content
   
        
        onLoaded: {

            updateCalItems(JSON.parse(this.text()))
   
        }
      
                
    }
    Process {
        id:grabItems
        command:['sh','-c',`node /home/admin/.config/my-quickshell/scripts/google-calendar/index.mjs ${dates}`]
   
        stdout: StdioCollector {
            onStreamFinished: {
               updateCalItems(JSON.parse(this.text))
                if(dateChanges < 2) {
                    console.log("add to cache")
                    gcalCache.setText(this.text)
                }
            }
        }
    }
    Timer {
        id:grabItemsTimer
        interval:2*1000
        running:false 
        onTriggered: {
           console.log("grab events")
            grabItems.running=true 
        }
    }
    Connections {
        
		target:Calendar
        ignoreUnknownSignals:true

		function onDateChanged() {
            dateChanges = dateChanges+1
            grabItemsTimer.restart()
		}
        
	}
    RowLayout {
        id:calendarHeader
        Layout.fillWidth:true
        Layout.leftMargin:16
        Layout.rightMargin:16
        Layout.topMargin:8
        Layout.bottomMargin:12
        StyledText {
            id:month
            font.pixelSize:18
            text:Qt.formatDateTime(Calendar.date, "MMMM yyyy")
        }
        Rectangle {
            Layout.fillWidth:true
            
        }
        component MonthChanger: Button {
            property string iName: "chevron-down"
            property int delta: 1
            hoverEnabled:true
            implicitWidth: 20
            implicitHeight:20
            background: Rectangle {
                anchors.fill:parent
                color:hovered?Theme.colorBG:"transparent"
                radius:Theme.buttonRadius
                border {
                    color:Theme.colorBorder
                }
            }
            onClicked: () => {
                    Calendar.shiftMonth(delta)
                }
            HH{}

            SVGIcon {
                anchors.centerIn:parent
                iconName:iName
            }
        }
        MonthChanger{
            visible:true
            iName:"chevron-up"
            delta: -1
        }
        MonthChanger{}
    }

    RowLayout {
        id:weekdayHeader
        Layout.fillWidth:true
        spacing:0
        Layout.bottomMargin:8
        Repeater {
            model:["S","M","T","W","T","F","S"]
            Layout.fillWidth:true
            Item{
                required property string modelData
                required property int index
                Layout.fillWidth:true
                width:weekdayHeader.implicitWidth/7
                height:textData.implicitHeight
               
                StyledText {
                id:textData
                text:modelData
                Layout.fillWidth:true
                anchors.horizontalCenter:parent.horizontalCenter
                color: {
     
                    if(modelData == "S") {
                        return Theme.colorFGDim
                    }
                    return Theme.colorFG
                }
               
                }
            }
        }
    }
    Column {
        Layout.fillWidth:true
        Repeater {
            Layout.fillWidth:true
            model:Calendar.layout
            Row {
                id:calRow
                required property var modelData
                Layout.fillWidth:true
                spacing:0
                Repeater {
                    Layout.fillWidth:true
                    model:modelData
                    Rectangle {
                        required property var modelData
                        required property var index
                        width:calendarContainer.width/7
                        id:dayBlock
                        height:120
                        color:"transparent"
                        property var events: {
                            const day = Qt.formatDateTime(modelData.date, "yyyy-MM-dd").split("-")
                            const events = calendarItems.filter(i => {
                                const s = i.start 
                                if(!s) {
                                    
                                    return false 
                                }
                                let sp ;
                                if(s.date) {
                                     let startTime = parseInt(i.start.date.split("-").join(""))
                                     let endTime = parseInt(i.end.date.split("-").join(""))
                                     let dayTime = parseInt(`${day[0]}${day[1]}${day[2]}`)
                                     return dayTime >=startTime && dayTime<endTime
                                }
                                if(s.dateTime) {
                                    sp = Qt.formatDateTime(s.dateTime, "yyyy-MM-dd").split("-")
                                    return sp[0] === day[0] && sp[1] === day[1] && sp[2] === day[2]
                                }
                                
                            })
                            return events
                        }
                        Rectangle {
                            color:Theme.colorBorder
                            anchors {
                                top:parent.top
                                left:parent.left
                                right:parent.right
                            }
                  
                            height:1
                        }
                        Rectangle {
                            color:Theme.colorBorder
                            width:1
                            anchors {
                                left:parent.left
                                top:parent.top
                                bottom:parent.bottom
                            }
                            visible:index !==0
                        }
                        Rectangle {
                            anchors {
                                top:parent.top
                                horizontalCenter:parent.horizontalCenter
                                topMargin:6
                            }
                            width:18
                            height:18
                            radius:30
                            color:modelData.isToday?Theme.colorFG:"transparent"
                            StyledText {
                                color: {
                                    if(modelData.isToday) return Theme.colorBG
                                    if(modelData.isOtherMonth) return Theme.colorFGDim
                                    return Theme.colorFG
                                }
                            
                                text:modelData.day
                                font.pixelSize:12
                                anchors.centerIn:parent
                            }
                        }
                        ColumnLayout {
                            anchors {
                                left:parent.left
                                right:parent.right
                                top:parent.top
                                topMargin:30
                            }
                            spacing:4
                            Repeater {
                                model:ScriptModel {
                                    values: {
                                        if(events.length < 5) return events
                                        return events.slice(0,3)
                                    }
                                }
                                Button {
                                    
                                    Layout.fillWidth:true
                                    Layout.leftMargin:4
                                    Layout.rightMargin:4
                                    implicitHeight:18
                                    onClicked: {
                            
                                        Calendar.openItem = modelData
                                    }
                                    background: Rectangle {
                                        radius:Theme.buttonRadius
                                        color:btnHover.hovered?Qt.darker(modelData.calendar.color,1.15):modelData.calendar.color
                                    }
                                    StyledText {
                                        color: ColorCheck.lightOrDark(modelData.calendar.color) == "light"?Theme.colorTextDark:Theme.colorFG
                                        text: modelData.title 
                                        elide:Text.ElideRight
                                        leftPadding:4
                                        rightPadding:4
                                        font.pixelSize:12
                                        anchors {
                                            left:parent.left
                                            right:parent.right
                                            verticalCenter:parent.verticalCenter
                                        }

                                    }
                                    HH{id:btnHover}
                                    
                                }
                            }
                            Rectangle {
                                color:Theme.colorBlueBG
                                Layout.fillWidth:true
                                Layout.leftMargin:4
                                Layout.rightMargin:4
                                height:18
                                radius:Theme.buttonRadius
                                visible:events.length >=5
                                StyledText {
                                    text: `${events.length - 3} more`
                                    elide:Text.ElideRight
                                    leftPadding:4
                                    rightPadding:4
                                    font.pixelSize:12
                                    anchors {
                                        left:parent.left
                                        right:parent.right
                                        verticalCenter:parent.verticalCenter
                                    }

                                }
                            }
                        }
                        
                    }
                }

            }
        }
    }
    /*
    Repeater {
        model:Calendar.layout
        Layout.fillWidth:true
     
         
            RowLayout {
                Layout.fillWidth:true
                id:calRow
                
                Repeater {
                    Layout.fillWidth:true
                    model:modelData
                 
                     
                    Rectangle {
                        implicitWidth:calRow.implicitWidth/7
                        implicitHeight:50
                        color:"red"
                    }
                    
                }

            }
        
    }
    */
}