-- -- -- -- -- --   AUTOSTART -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- -- -- -- -- -- -- -- -- -- --  -- -- -- -- -- -- -- -- -- -- -- -- -- --

hl.on("hyprland:start", function()
    -- terminal
    hl.exec_cmd("kitty")

    -- network manager (icon tray)
    hl.exec_cmd("nm-applet")

    -- notifications
    hl.exec_cmd("dunst")

    -- wallpaper daemon
    hl.exec_cmd("swww init")

    -- bar
    hl.exec_cmd("waybar")

    -- (opcional) bluetooth tray
    hl.exec_cmd("blueman-applet")
end)
