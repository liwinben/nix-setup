hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    blur = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    blur = true,
    ignore_alpha = 0.2,
})

-- vesktop window sizing fix
hl.window_rule({
    name = "vesktop-fix",
    match = {
        class = "^(vesktop|Vesktop)$",
    },
    tile = true,
    fullscreen_state = "0 0",
    suppress_event = "fullscreen maximize",
})

-- satty floating window
hl.window_rule({
    match = { class = "com.gabm.satty" },
    float = true,
    center = true,
    no_blur = false,
    opacity = "1.0 override 1.0 override",
})

-- move and resize window
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
