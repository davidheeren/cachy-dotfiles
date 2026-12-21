hl.config({
    dwindle = {
        preserve_split = true,
        force_split = 2,
    },
    misc = {
        middle_click_paste      = false,
        -- enable_swallow          = true,
        -- swallow_regex           = "(kitty|Alacritty)",
        vrr                     = 3,
        focus_on_activate       = true,
        force_default_wallpaper = 1, -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },
    render = {
        direct_scanout = 2,
        -- Use the option below if you find games constantly black screening for a couple seconds whenever direct scanout enables/disables
        -- non_shader_cm = 0,
    },
    xwayland = {
        force_zero_scaling = true
    },
})

-- Warp cursor to new windows that took focus (refocusing triggers the same warp as focus keybinds)
-- hl.on("window.open", function(window)
--     if window.active then
--         hl.dispatch(hl.dsp.focus({ window = "address:" .. window.address }))
--     end
-- end)
