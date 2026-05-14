//@ pragma IconTheme Tela-dark

import Quickshell // for PanelWindow
import "Bar"
import qs.Bar.Tray
import qs.util
import qs.OSD
import qs.Bar.QuickSettings
import qs.Bar.CalendarWindow
import qs.Bar.Weather
import qs.Notifications
import qs.Bar.Apps
import qs.Tooltip
import qs.Launcher
ShellRoot {
  

      LauncherWindow{}
  NotificationWindow{}
  PreviewWindow{}
  Bar{}
  TrayWindow{}
 
  Osd{}
  QuickSettingsWindow{}
  CalendarWindow{}
  WeatherWindow{}

  ToolTipWindow{}
   ClickMask{}
   

  KeyBinds{}
}