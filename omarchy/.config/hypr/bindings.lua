-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable only the preinstalled app/webapp bindings, set this in the same
-- place in ~/.config/hypr/hyprland.lua:
--   omarchy_preinstalled_bindings = false

-- Add a new binding. xdg-terminal-exec opens the default terminal.
-- o.bind("SUPER + SHIFT + R", "SSH", "xdg-terminal-exec -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- ---------------------------------------------------------------------------
-- Ported from github.com/danielc2501/dotfiles (omarchy/.config/hypr/bindings.conf)
-- Bindings that Omarchy now ships by default with the same key and action
-- (ChatGPT, Grok, Calendar, Email, YouTube, WhatsApp, Signal, Obsidian, Docker,
-- Passwords, private browser, etc.) are not repeated here.
-- ---------------------------------------------------------------------------

-- Applications
o.bind("SUPER + B", "Browser", { omarchy = "browser" })
-- Nautilus conflicts with Folio (the default file manager), so it stays off.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "nautilus --new-window" })
o.bind("SUPER + N", "Typora", { launch = "typora --enable-wayland-ime" })

-- Menus
o.rebind("SUPER + SHIFT + S", "Omarchy menu", { menu = "root" })  -- was: Google Maps
o.bind("SUPER + D", "Apps", { ipc = "omarchy.dock.apps" })

-- Close with SUPER+X, terminal on SUPER+W
o.rebind("SUPER + X", "Close window", hl.dsp.window.close())     -- was: Universal cut
o.rebind("SUPER + W", "Terminal", o.launch_terminal())           -- was: Close window

-- Vim-style focus
o.bind("SUPER + H", "Move focus left", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + L", "Move focus right", hl.dsp.focus({ direction = "r" }))  -- was: Cycle workspace layout
o.rebind("SUPER + K", "Move focus up", hl.dsp.focus({ direction = "u" }))     -- was: Keybindings
o.rebind("SUPER + J", "Move focus down", hl.dsp.focus({ direction = "d" }))   -- was: Toggle window split

-- Toggle split moves to SUPER+SHIFT+T
o.rebind("SUPER + SHIFT + T", "Toggle window split", hl.dsp.layout("togglesplit"))  -- was: Activity (btop)

-- Vim-style swap
o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- App hotkeys
o.bind("SUPER + E", "File manager", { omarchy = "files" })
o.bind("SUPER + R", "Terminal", o.launch_terminal())
o.rebind("SUPER + O", "Obsidian", { launch = "obsidian -disable-gpu --enable-wayland-ime", focus = "^obsidian$" })  -- was: Pop window out (float & pin)
