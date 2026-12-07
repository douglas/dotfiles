-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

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

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Cmd+Space runs omacast directly (hypr/mackeys.lua); SUPER+ALT+SPACE opens it too.
-- Keep SUPER+SPACE on the default Omarchy launcher.
hl.unbind("SUPER + ALT + SPACE")
o.bind("SUPER + ALT + SPACE", "omacast launcher", hl.dsp.global("omacast:toggle"))

-- Cmd+Q (hypr/mackeys.lua) runs this SUPER+W bind. Close the Omarchy control center before
-- falling back to Omarchy's normal close-window behavior.
hl.unbind("SUPER + W")
o.bind("SUPER + W", "Close window or control center", "$HOME/.bin/omarchy-close-or-killactive")

-- Cmd+Ctrl+J (hypr/mackeys.lua) runs this settings-menu bind.
hl.unbind("SUPER + CTRL + J")
o.bind("SUPER + CTRL + J", "Settings menu", "omarchy-menu toggle settings")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Cmd+Tab (hypr/mackeys.lua) runs these SUPER+TAB binds. Cycle once through
-- each running application, including windows on other workspaces.
local function cycle_global_app(next)
  local applications = {}
  local seen_classes = {}

  for _, window in ipairs(hl.get_windows()) do
    if window.mapped
      and not window.hidden
      and window.workspace
      and window.workspace.id >= 0
      and window.class ~= ""
      and not seen_classes[window.class]
    then
      seen_classes[window.class] = true
      table.insert(applications, window)
    end
  end

  table.sort(applications, function(left, right)
    return left.focus_history_id < right.focus_history_id
  end)

  if #applications <= 1 then
    return
  end

  local active_index = 1
  for index, window in ipairs(applications) do
    if window.active then
      active_index = index
      break
    end
  end

  local target_index = next
    and active_index % #applications + 1
    or (active_index - 2) % #applications + 1
  local target = applications[target_index]

  hl.dispatch(hl.dsp.focus({ window = target }))
  hl.dispatch(hl.dsp.window.bring_to_top())
end

hl.unbind("SUPER + TAB")
hl.unbind("SUPER + SHIFT + TAB")
o.bind("SUPER + TAB", "Next global app", function() cycle_global_app(true) end)
o.bind("SUPER + SHIFT + TAB", "Previous global app", function() cycle_global_app(false) end)

-- Shelf (~/src/omarchy-shelf): thumbnails of minimized windows on CTRL+Cmd+M.
-- Cmd (Left Alt or the Keychron's F18) is MOD3; see ~/.config/xkb/symbols/mackeys.
o.bind("CTRL + MOD3 + M", "Minimized windows (Shelf)", { panel = "io.github.douglas.shelf" })

require("default.hypr.require_optional").module("hypr.spaces")

-- Desk plugin keys; only the desktop layer ships this file.
require("default.hypr.require_optional").module("hypr.desk")

-- Private machine preferences are an optional later layer. Keep the Omarchy
-- module loadable when that layer is absent.
require("default.hypr.require_optional").module("hypr.personal")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = 'flea --gui' })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
-- flea --default: end.

-- flea --picker: begin. Written by `flea --picker`; `flea --picker off` removes the block whole.
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
