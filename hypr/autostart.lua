hl.on("hyprland.start", function () 
  hl.exec_cmd("xsettingsd")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("hyprpm reload")
  hl.exec_cmd("qs -c /home/admin/.config/my-quickshell")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
 
 end)

