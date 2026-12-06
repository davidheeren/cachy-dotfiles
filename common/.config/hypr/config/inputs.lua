-- Input configuration

hl.config({
    input = {
        -- sensitivity = 0,
        accel_profile      = "flat",
        repeat_rate        = 35,
        repeat_delay       = 200,
        numlock_by_default = true,
        touchpad = {
            natural_scroll = true,
        },
    },
    cursor = {
        -- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
        -- no_hardware_cursors = 1,
        inactive_timeout = 3

    },
})
