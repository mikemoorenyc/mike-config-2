require("default_bindings")

--MOVEMENT BINDINGS
hl.bind("SUPER + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + TAB",hl.dsp.exec_cmd('qs -c /home/admin/.config/my-quickshell ipc call keybinds cycleWindows next')) 
hl.bind("SUPER + SHIFT + TAB",hl.dsp.exec_cmd('qs -c /home/admin/.config/my-quickshell ipc call keybinds cycleWindows prev')) 



-- Application bindings.
hl.bind("SUPER + RETURN",hl.dsp.exec_cmd("alacritty"))
hl.bind("SUPER + SHIFT + B",hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + SHIFT + N",hl.dsp.exec_cmd("code"))
hl.bind("SUPER + SHIFT + F",hl.dsp.exec_cmd("nautilus"))
hl.bind("SUPER + W", hl.dsp.window.close(), { description = "Close window" })


--UTIL
hl.bind("PRINT",hl.dsp.exec_cmd('mike-screenshot'))

-- LAUNCHER
hl.bind("SUPER + PERIOD",hl.dsp.exec_cmd('qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu emoji'))
hl.bind("SUPER + SPACE",hl.dsp.exec_cmd('qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu apps'))
hl.bind("SUPER + ESCAPE",hl.dsp.exec_cmd('qs -c /home/admin/.config/my-quickshell ipc call launcherEnv setMenu state'))


