--------------------------------
-- WINDOWS AND WORKSPACES
--------------------------------
hl.config({
  windowrulev2 = {
    -- Kitty: strong glass effect
    "opacity 0.40 0.40,class:^(kitty)$",

    -- Dolphin: strong glass effect
"opacity 0.40 0.40,class:^(org.kde.dolphin)$",
"opaque false,class:^(org.kde.dolphin)$",
"no_blur false,class:^(org.kde.dolphin)$",
    -- Rofi: glass-style launcher
    "opacity 0.85 0.85,class:^(Rofi)$",

    -- Extra terminals (if you use another one)
    "opacity 0.45 0.45,class:^(Alacritty)$",
    "opacity 0.45 0.45,class:^(foot)$",

    -- Keep browsers fully opaque
    "opacity 1.00 1.00,class:^(firefox)$",
    "opacity 1.00 1.00,class:^(brave-browser)$",

    -- Keep editors and work apps fully opaque
    "opacity 1.00 1.00,class:^(code)$",
    "opacity 1.00 1.00,class:^(Code)$",
  },
})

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
