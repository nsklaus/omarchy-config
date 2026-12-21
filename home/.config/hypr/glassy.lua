-- Force de l'effet glassy. Ne s'applique que tant que le mode glassy est
-- choisi (omarchy hyprland window transparency glassy). Chargé après les
-- réglages d'Omarchy, depuis hyprland.lua. Enregistrer recharge Hyprland.
local paths = require("default.hypr.paths")

local glassy = io.open(paths.state_home .. "/omarchy/toggles/hypr/window-glassy.lua", "r")
if not glassy then
  return
end
glassy:close()

-- Opacité des fenêtres : active, puis inactives (1.0 = opaque, 0 = invisible).
-- Omarchy met 0.75 aux deux.
o.window(".*", { opacity = "0.8 0.8" })

-- Flou de ce qu'on voit à travers. Un seul flou dans Hyprland : il vaut aussi
-- pour la barre, les menus et les notifications. Sans accélération graphique,
-- Omarchy coupe le flou (trop coûteux pour le processeur) : on fait pareil.
if not o.software_rendering_defaults() then
  hl.config({
    decoration = {
      blur = {
        -- Rayon du flou : plus grand = ce qui est derrière est plus brouillé.
        -- Omarchy met 4.
        size = 4,
        -- Nombre de passes : plus = flou plus doux et plus fort, un peu plus
        -- coûteux pour la carte graphique ; 1 à 4 suffit. Omarchy met 2.
        passes = 2,
        -- Luminosité de ce qu'on voit à travers : plus bas = fond plus sombre,
        -- 1.0 = luminosité normale. Omarchy met 0.75.
        brightness = 0.5,
      },
    },
  })
end
