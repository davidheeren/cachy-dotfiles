-- laptop
-- hl.bind(mainMod .. " + XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Play/Pause media" })
hl.bind(mainMod .. " + XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "media next"), { locked = true, description = "Play media next" })
hl.bind(mainMod .. " + XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true, description = "Play media previous" })
