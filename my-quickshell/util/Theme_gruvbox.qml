pragma Singleton

import Quickshell
import QtQuick
// Yoink this from Caelestia
Singleton {
    //FONTS
    property string fontSans: "IBM Plex Sans"
    property string fontMono: "IBM Plex Mono"
    property string fontIcon: "Roboto Mono"

    //COLORS
    property string colorBG:"#282828"
    property string colorShell: Qt.lighter(colorBG,1.4)
    property string colorShellHover: Qt.lighter(colorShell,1.4)
    property string colorShellHoverLight: Qt.lighter(colorShellHover,1.2)
    property string colorFG: "#ebdbb2"
    property string colorFGDim: "#a89984"
    property string colorLightBG: "#a89984"
    property string colorTextDark: "#282828"
    
    property string colorBorder: '#928374'
    property string colorBorderBright: Qt.lighter(colorBorder,1.4)
    
    property string colorYellowBG: "#d79921"
    property string colorYellowBGHover: Qt.darker(colorYellowBG,1.15)
    property string colorYellow: "#fabd2f"

    property string colorGreyBG: "#928374"
    property string colorGreyBGHover: Qt.darker(colorGreyBG,1.15)

    property string colorGreen: "#b8bb26"
    property string colorGreenBG: "#98971a"
    property string colorGreenBGHover:Qt.darker(colorGreenBG,1.15)
   
    property string colorRed: "#fb4934"
    property string colorRedBG: "#c4231c"
    property string colorRedBGHover: Qt.darker(colorRedBG,1.15)
 
    property string colorBlue: "#83a598"
    property string colorBlueBG: Qt.darker("#458588",1)
    property string colorBlueBGHover: Qt.darker(colorBlueBG,1.15)


    //RADIUS
    property int buttonRadius: 2

    //SPACING
    property int marginButton: 8
    property int widthButton: 32
    property int heightButton:48

    property var mouseHand: Qt.PointingHandCursor


    function toggleTheme() {
        colorFG = "red"
        colorBorder = "yellow"
    }
    



}