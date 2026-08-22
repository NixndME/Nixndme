-- Change the default Omarchy look'n'feel.

-- Frosted dark surfaces for the Nixndme theme. Compositor opacity + blur is
-- the single transparency layer; app-level configs don't add their own, so
-- alpha never stacks. Browsers keep Omarchy's near-opaque defaults (color
-- accuracy on real web content), everything else — including terminals —
-- takes the frosted opacity below.
hl.config({
  general = {
    gaps_in = 3,
    gaps_out = 5,
  },
  decoration = {
    rounding = 10,
    -- KDE-style focus cue: inactive windows noticeably dim so the active
    -- one is unambiguous at a glance.
    dim_inactive = true,
    dim_strength = 0.35,
    blur = {
      enabled = true,
      size = 14,
      passes = 4,
      noise = 0.02,
      ignore_opacity = true,
      vibrancy = 0.22,
      vibrancy_darkness = 0.25,
    },
    -- No glow/shadow bleed — focus is a crisp border highlight instead
    -- (see hyprland_active_border in colors.toml), zero spread.
    shadow = {
      enabled = false,
    },
  },
})

o.window({ tag = "default-opacity" }, { opacity = "0.85 0.78" })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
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
