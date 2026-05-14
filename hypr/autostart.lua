hl.on("hyprland.start", function () 
  hl.exec_cmd("xsettingsd")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprpm reload")
  hl.exec_cmd("qs -c /home/admin/.config/my-quickshell")
 
 end)

