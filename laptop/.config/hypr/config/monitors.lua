hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto",
    scale    = "1.25",
})

-- All other monitors are disabled
hl.monitor({
    output   = "",
    disabled = true,
})
