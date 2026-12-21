-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- ================ 
--  MES TRUCS A MOI
-- ================
-- unmap an action
-- hl.unbind("SUPER + SHIFT + M")
-- remap an action 
-- o.rebind("SUPER + SHIFT + M","Brave Browser","brave")

hl.unbind("SUPER + SHIFT + M")
-- o.rebind("SUPER + SHIFT + M","Brave Browser","brave")

-- Super + Tab (remplace « espace de travail suivant ») : sous-menu Windows, ajouté par omarchy-switcher.
o.rebind("SUPER + TAB", "Windows", { menu = "omarchy-switcher" })

-- Super + Alt + Espace : Apps dans le menu, pas la grille du dock, qui est désactivé.
o.rebind("SUPER + ALT + SPACE", "Apps", { menu = "apps" })

-- Inutiles : Super + chiffre suffit pour changer d'espace de travail.
hl.unbind("SUPER + SHIFT + TAB")
hl.unbind("SUPER + CTRL + TAB")

-- Pas de console Quake (qconsole) : elle lançait l'agent IA caché à l'ouverture.
hl.unbind("SUPER + code:49")
hl.unbind("SUPER + SHIFT + code:49")

-- Pas de scratchpad : omarchy-switcher réduit et restaure les fenêtres à la place.
hl.unbind("SUPER + S")
hl.unbind("SUPER + ALT + S")

-- Ni tmux ni Herdr (désinstallés) : pas d'aide-mémoire pour eux.
hl.unbind("SUPER + ALT + K")
hl.unbind("SUPER + CTRL + K")

-- Super + molette : zoom centré sur le pointeur, comme Cmd + molette sur macOS.
-- Remplace le défilement des espaces de travail (Super + chiffre suffit) et les
-- raccourcis clavier de zoom d'Omarchy (Super + Ctrl + Z, Super + Ctrl + Alt + Z).
local function zoom_by(factor)
  local zoom = hl.get_config("cursor.zoom_factor") or 1
  hl.config({ cursor = { zoom_factor = math.max(1, zoom * factor) } })
end

-- Un cran de molette = ×1.1. Sans délai entre deux crans : avec le délai par
-- défaut (300 ms), les crans en trop étaient perdus pour le zoom et faisaient
-- défiler la fenêtre sous le pointeur.
local zoom_step = 1.1
hl.unbind("SUPER + CTRL + Z")
hl.unbind("SUPER + CTRL + ALT + Z")
hl.config({ binds = { scroll_event_delay = 0 } })
o.rebind("SUPER + mouse_up", "Zoom in", function() zoom_by(zoom_step) end)
o.rebind("SUPER + mouse_down", "Zoom out", function() zoom_by(1 / zoom_step) end)

-- Pavé tactile : Super + 2 doigts vers le haut = zoom avant, vers le bas = zoom
-- arrière. Hyprland ne réserve les raccourcis molette qu'à une vraie molette :
-- le plugin touchpad-zoom (~/Sources/hyprland-touchpad-zoom) s'en charge. Après une
-- mise à jour de Hyprland, il faut le recompiler (make -C ~/Sources/hyprland-touchpad-zoom),
-- puis rouvrir la session.
local touchpad_zoom = os.getenv("HOME") .. "/Sources/hyprland-touchpad-zoom/touchpad-zoom.so"
local plugin_file = io.open(touchpad_zoom, "r")
if plugin_file then
  plugin_file:close()
  hl.plugin.load(touchpad_zoom)
end

-- Retailler la fenêtre : Super + Alt + flèches, touche maintenue pour continuer.
-- Remplace les groupes de fenêtres (onglets), dont tous les raccourcis sont retirés.
for _, keys in ipairs({
  "SUPER + G",
  "SUPER + ALT + G",
  "SUPER + ALT + TAB",
  "SUPER + ALT + SHIFT + TAB",
  "SUPER + CTRL + LEFT",
  "SUPER + CTRL + RIGHT",
  "SUPER + ALT + mouse_down",
  "SUPER + ALT + mouse_up",
}) do
  hl.unbind(keys)
end
for code = 10, 14 do -- touches 1 à 5
  hl.unbind("SUPER + ALT + code:" .. code)
end

-- Remplace aussi les raccourcis d'Omarchy pour retailler, sur les touches ) et =.
-- L'ordre des touches doit être le même que chez Omarchy.
for _, modifiers in ipairs({
  "SUPER", "SUPER + SHIFT",
  "SUPER + ALT", "SUPER + SHIFT + ALT",
  "SUPER + CTRL", "SUPER + CTRL + SHIFT",
}) do
  hl.unbind(modifiers .. " + code:20")
  hl.unbind(modifiers .. " + code:21")
end

-- Pas en pixels.
local resize_step = 50
local function bind_resize(key, description, x, y)
  local resize = hl.dsp.window.resize({ x = x * resize_step, y = y * resize_step, relative = true })
  o.rebind("SUPER + ALT + " .. key, description, resize, { repeating = true })
end
bind_resize("LEFT", "Resize window left", -1, 0)
bind_resize("RIGHT", "Resize window right", 1, 0)
bind_resize("UP", "Resize window up", 0, -1)
bind_resize("DOWN", "Resize window down", 0, 1)
