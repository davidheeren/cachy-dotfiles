---------------------------
---- WINDOW MANAGEMENT ----
---------------------------

-- Window manipulation
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating window" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(), { description = "Toggle fullscreen window" })
-- hl.bind(mainMod .. " + D",           hl.dsp.window.fullscreen({ mode = 1 }))
-- hl.bind(mainMod .. " + J",           hl.dsp.layout("togglesplit"))

-- Change focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { description = "Focus window left" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { description = "Focus window right" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { description = "Focus window up" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { description = "Focus window down" })
hl.bind("ALT + Tab", hl.dsp.window.cycle_next(), { description = "Cycle to next window" })
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(noctCall .. "window-switcher"), { description = "Open window switcher" })

-- Move active window around workspaces & monitors
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Change workspace to " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end
hl.bind(mainMod .. " + " .. "G", hl.dsp.focus({ workspace = gamingWorkspace }), { description = "Change workspace to gaming" })
hl.bind(mainMod .. " + SHIFT + " .. "G", hl.dsp.window.move({ workspace = gamingWorkspace }), { description = "Move window to gaming workspace " })
hl.bind(mainMod .. " + Up", hl.dsp.window.move({ direction = "u" }), { description = "Move window up" })
hl.bind(mainMod .. " + Right", hl.dsp.window.move({ direction = "r" }), { description = "Move window right" })
hl.bind(mainMod .. " + Left", hl.dsp.window.move({ direction = "l" }), { description = "Move window left" })
hl.bind(mainMod .. " + Down", hl.dsp.window.move({ direction = "d" }), { description = "Move window down" })

-- Special workspaces
-- hl.bind(mainMod .. " + DELETE", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle magic workspace" })
-- hl.bind(mainMod .. " + SHIFT + DELETE", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Move window to magic workspace" })
-- Minimize
hl.bind(mainMod .. " + SHIFT + Delete", hl.dsp.exec_cmd(noctCall .. "plugin fr4j4/hyprland-minimize:service all minimize"), { description = "Minimize current window" })
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd(noctCall .. "panel-toggle fr4j4/hyprland-minimize:list"), { description = "List minimzed windows" })
-- Move & Resize with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { description = "Move window position with mouse" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { description = "Resize window with mouse" })

-- Zoom
local function zoomfunction(value)
    local zoomvalue = hl.get_config("cursor:zoom_factor")
    if (zoomvalue + value) > 3.0 then
        hl.config({ cursor = { zoom_factor = 3.0 } })
    elseif (zoomvalue + value) < 1.0 then
        hl.config({ cursor = { zoom_factor = 1.0 } })
    else
        hl.config({ cursor = { zoom_factor = zoomvalue + value } })
    end
end
hl.bind(mainMod .. " + Minus", function() zoomfunction(-0.3) end, { repeating = true, description = "Zoom out" })
hl.bind(mainMod .. " + Plus", function() zoomfunction(0.3) end, { repeating = true, description = "Zoom in" })

--# Zoom with keypad
hl.bind(mainMod .. " + code:82", function() zoomfunction(-0.3) end, { repeating = true, description = "Zoom out" })
hl.bind(mainMod .. " + code:86", function() zoomfunction(0.3) end, { repeating = true, description = "Zoom in" })


------------------
---- LAUNCHER ----
------------------

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(launchPrefix .. TERMINAL), { description = "Open terminal" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER), { description = "Open file manager" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(launchPrefix .. BROWSER), { description = "Open browser" })
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(launchPrefix .. MUSIC), { description = "Open music player" })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(launchPrefix .. EMAIL), { description = "Open email" })
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(launchPrefix .. EDITOR), { description = "Open gui code editor" })
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("~/.local/bin/bookmark-open"), { description = "Open bookmark url" })
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.local/bin/repo-open"), { description = "Open github repo url" })
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { description = "Toggle mute microphone" })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd(noctCall .. "panel-toggle kenn/keybind-cheatsheet:cheatsheet"), { description = "Show keybinds" })
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"), { description = "Open system monitor" })
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd(noctCall .. "settings-toggle"), { description = "Toggle settings" })
hl.bind(mainMod .. " + Comma", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"), { description = "Toggle control center" })
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"), { description = "Open app" })
hl.bind(mainMod .. " + Period", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"), { description = "Open emoji picker" })
hl.bind(mainMod .. " + Backspace", hl.dsp.exec_cmd(noctCall .. "panel-toggle session"), { description = "Open session menu" })

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"), { locked = true, repeating = true, description = "Raise volume" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true, description = "Lower volume" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true, description = "Toggle mute audio output" })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(noctCall .. "mic-mute"), { locked = true, description = "Toggle mute microphone" })

-- Media
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Play/Pause media" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Play/Pause media" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true, description = "Play media next" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true, description = "Play media previous" })

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(noctCall .. "brightness-up"), { locked = true, repeating = true, description = "Raise screen brightness" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true, description = "Lower screen brightness" })

-------------------
---- UTILITIES ----
-------------------

-- Screen Capture
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a -n"), { description = "Pick color from screen" })
hl.bind("Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"), { description = "Take screenshot" })
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-region"), { description = "Take selection screenshot" })
hl.bind("ALT + Print", hl.dsp.exec_cmd(noctCall .. "screenshot-region --no-save-to-file --pipe-to-command --pipe-command 'tesseract stdin stdout | wl-copy'"), { description = "Screen selection to copy text" })

-- Theming and Wallpaper
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"), { description = "Choose wallpaper" })

-- Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"), { description = "Open clipboard history" })

-- Notifications
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"), { description = "Show notification history" })

-------------------------------
---- WORKSPACES & MONITORS ----
-------------------------------
