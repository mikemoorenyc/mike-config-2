pragma Singleton

import Quickshell
import QtQuick
// Yoink this from Caelestia
Singleton {
    //FONTS
    property string fontSans: "Noto Sans"
    property string fontMono: "IBM Plex Mono"
    property string fontIcon: "Roboto Mono"

    //COLORS
    property string colorBG:"#1c1c1e"
    property string colorShell: colorBG
    property string colorShellHover: Qt.lighter(colorShell,1.4)
    property string colorShellHoverLight: Qt.lighter(colorShellHover,1.2)
    property string colorFG: colorFGDim
    property string colorFGDim: colorLightBG
    property string colorLightBG: "#c7c7cc"
    property string colorTextDark: colorBG
    
    property string colorBorder: colorFGDim
    property string colorBorderBright: Qt.lighter(colorBorder,1.4)
    
    property string colorYellowBG: "#ffcc00"
    property string colorYellowBGHover: Qt.darker(colorYellowBG,1.15)
    property string colorYellow: "#fedf43"

    property string colorGreyBG: colorFGDim
    property string colorGreyBGHover: colorFGDim

    property string colorGreen: "#4ad968"
    property string colorGreenBG: "#008932"
    property string colorGreenBGHover:Qt.darker(colorGreenBG,1.15)
   
    property string colorRed: "#ff6165"
    property string colorRedBG: "#ff383c"
    property string colorRedBGHover: Qt.darker(colorRedBG,1.15)
 
    property string colorBlue: "#5cb8ff"
    property string colorBlueBG: "#1e6ef4"
    property string colorBlueBGHover: Qt.darker(colorBlueBG,1.15)

    property string colorMagenta: "#ea8dff"


    //RADIUS
    property int buttonRadius: 4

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