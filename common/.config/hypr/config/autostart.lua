-- Auto-start config
-- Running under UWSM: prefer XDG autostart (~/.config/autostart) for most programs.

hl.on("hyprland.start", function()
    hl.exec_cmd("uwsm app -- noctalia")
    hl.exec_cmd("ntfy sub links ~/.local/bin/ntfy-recieve-links")
end)
