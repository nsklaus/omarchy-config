-- Change the default Omarchy look'n'feel.

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })


-- crapola chocolat
--  hl.config({
--    decoration = {
--      blur = {
--        enabled = false,
--        size = 4,
--        passes = 2,
--        new_optimizations = true,
--        xray = false,
--        contrast = 1.0,
--        brightness = 0.95,
--        noise = 0.01,
--        vibrancy = 0.35,
--        vibrancy_darkness = 0.95,
--        popups = true,
--      },
--    },
--  })



-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })

-- Bord des fenêtres. Le menu a le même : section [menu] de omarchy/shell.toml.
hl.config({
  general = {
    border_size = 4,
    col = {
      active_border = "rgba(007affff)",      -- fenêtre sélectionnée
      -- inactive_border = "rgba(8e8e93aa)", -- les autres fenêtres
    },
  },
})

-- Omaview s'ouvre comme une fenêtre normale, pas flottante.
o.window("omaview", { float = false })
