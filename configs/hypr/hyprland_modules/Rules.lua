--------------------------------
-- WINDOWS AND WORKSPACES
--------------------------------

-----------------------------
-- SYSTEM RULES
-----------------------------

-- Evitar que apps intenten maximizarse solas
local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix para drag en XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

--------------------------------
-- APP RULES
--------------------------------

-- Launcher / runner
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

--------------------------------
-- WORKSPACE RULES (OPTIONAL)
--------------------------------

-- Ejemplo (actívalo si lo usas)
-- hl.window_rule({
--     name = "firefox-workspace",
--     match = { class = "firefox" },
--     workspace = "1",
-- })

--------------------------------
-- LAYER RULES (NOCTALIA / OVERLAYS)
--------------------------------

hl.layer_rule({
    name = "noctalia",
    match = {
        namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd)$",
    },
    no_anim = true,
    blur = true,
    blur_popups = true,
    ignore_alpha = 0.5,
})
