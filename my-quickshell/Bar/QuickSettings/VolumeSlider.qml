import qs.util
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick
import qs.Bar
 import Quickshell.Io 
 import Quickshell

ColumnLayout {
      Layout.fillWidth:true
    Layout.leftMargin:16
    Layout.rightMargin:16
    Layout.topMargin:20

     Process {
            id:clickProcess
        }

    RowLayout {
    Layout.fillWidth:true
    component SoundControl: StyledButtonContainer{
        implicitHeight:28
        implicitWidth:28
        property string i
        currentPanel:"QUICKSETTINGS_WINDOW"
        
        id:soundButton

        SVGIcon{
            
            iconName:i
            anchors {
                centerIn:parent
            }
        }
    
    }

  
        SoundControl {
            i:Sound.speakerIcon
           // click:"wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
            toolTipText: Sound.speakerMuted?"Unmute":"Mute"
            onClicked: {
                Quickshell.execDetached(["sh","-c","wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"])
            }
        }
        Slider {
            Layout.fillWidth:true
            Layout.leftMargin:8
            Layout.rightMargin:8
            from:0
            to:1
            stepSize:.05
            value:Sound.defaultAudio?Sound.defaultAudio.volume:0
            onValueChanged: {
                if(Sound.defaultAudio) {
                    Sound.defaultAudio.volume = this.value
                }
               
            }
            id: slider
            hoverEnabled:true
            background:Rectangle {
            
                implicitHeight:6
                height:6
                y: slider.topPadding + slider.availableHeight / 2 - height / 2
                radius:Theme.buttonRadius
                color:"transparent"
                border {
                    width: 1
                    color:Theme.colorBorder
                }
                Rectangle {
                    width: slider.visualPosition * parent.width
                    height: parent.height
                    color: slider.pressed?Theme.colorBlueBG:Theme.colorFG
                    radius: Theme.buttonRadius
                }
            }
            handle: Rectangle {
                
                x: slider.leftPadding + slider.visualPosition * (slider.availableWidth - width)
                y: slider.topPadding + slider.availableHeight / 2 - height / 2
                implicitWidth: sliderHandle.hovered?20:  16
                implicitHeight: sliderHandle.hovered?20:16
                radius: 13
                color: slider.pressed?Theme.colorBlueBG:Theme.colorFG
                border{
                    color:slider.pressed?Theme.colorFG:"transparent"
                    width:2
                }   
                
                
                HH {
                    id:sliderHandle
         
                  
                }
            }
        }
        SoundControl {
            i:"audio-mixer"
            onClicked: {

                Quickshell.execDetached(["sh","-c","alacritty --title 'Wiremix' --class org.mike.tui.wiremix -e wiremix"])
                ShellContext.openWindow=""
                ShellContext.trayButton=null
            }
            
            toolTipText: "Audio settings"
        }

    }
    SettingsText {
        visible: Sound.defaultSpeaker?true:false
        topPadding:0
        text:Sound.defaultSpeaker?Sound.defaultSpeaker.description:""
    }
 
}


