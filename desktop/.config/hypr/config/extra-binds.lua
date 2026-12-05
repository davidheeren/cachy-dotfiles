-- desktop
hl.bind(mainMod .. " + XF86AudioNext", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Play/Pause media" })
hl.bind(mainMod .. " + XF86AudioPrev", hl.dsp.exec_cmd(noctCall .. "media toggle"), { locked = true, description = "Play/Pause media" })
