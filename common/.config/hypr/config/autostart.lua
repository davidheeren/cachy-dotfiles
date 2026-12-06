-- Auto-start config
-- Running under UWSM: prefer XDG autostart (~/.config/autostart) for most programs.
-- https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("uwsm app -- noctalia")
    hl.exec_cmd("xhost +SI:localuser:root")
    hl.exec_cmd("ntfy sub links ~/.local/bin/ntfy-recieve-links")
end)
