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
      size = 16,
      passes = 4,
      noise = 0.02,
      ignore_opacity = true,
      vibrancy = 0.26,
      vibrancy_darkness = 0.25,
    },
    -- Glow tried twice now and rejected both times — reverted to last
    -- known-good: no shadow/glow at all. Focus is the border + rounding
    -- rules below only, zero spread.
    shadow = {
      enabled = false,
    },
  },
})

o.window({ tag = "default-opacity" }, { opacity = "0.94 0.65" })

-- Contrast highlight: the focused window gets a visibly thicker border and
-- slightly larger rounding. Unfocused stays at the base 2px / 10px rounding.
o.window({ focus = true }, { border_size = 3, rounding = 13 })

-- Snappier focus feedback: border reacts faster than the rest of the UI so
-- switching focus reads as an instant snap, not a decorative fade.
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "quick" })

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
