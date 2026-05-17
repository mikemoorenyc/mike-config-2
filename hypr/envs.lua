
hl.env("XCURSOR_SIZE",24)
hl.env("HYPRCURSOR_SIZE",24)
hl.env("GTK_THEME","adw-gtk3-dark")
hl.env("GTK_ICON_THEME","Tela-dark")
hl.env("NVD_BACKEND","direct")
hl.env("LIBVA_DRIVER_NAME","nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME","nvidia")
hl.env("XDG_CURRENT_DESKTOP","Hyprland")
hl.env("XDG_SESSION_DESKTOP","Hyprland")
hl.env("NVD_BACKEND","direct")
hl.env("LIBVA_DRIVER_NAME","nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME","nvidia")
hl.env("XDG_CURRENT_DESKTOP","Hyprland")
hl.env("XDG_SESSION_DESKTOP","Hyprland")



hl.env("GDK_BACKEND","wayland,x11,*")
hl.env("QT_QPA_PLATFORM","wayland;xcb")
hl.env("QT_STYLE_OVERRIDE","kvantum")
hl.env("SDL_VIDEODRIVER","wayland,x11")
hl.env("MOZ_ENABLE_WAYLAND",1)
hl.env("ELECTRON_OZONE_PLATFORM_HINT","wayland")
hl.env("OZONE_PLATFORM","wayland")
hl.env("XDG_SESSION_TYPE","wayland")
hl.env("XCOMPOSEFILE","~/.XCompose")
hl.env("QT_QPA_PLATFORMTHEME","qt6ct")

hl.config({
    xwayland = {
        force_zero_scaling=true 
    },
    ecosystem = {
        no_update_news=true 
    }
})

