local wezterm = require'wezterm'

local themes = require'themes'
local binds = require'binds'

-- +--------+
-- | events |
-- +--------+-------------------------------------------------------------------
wezterm.on('spawn-theme-selector', themes.select)

-- +--------+
-- | config |
-- +--------+-------------------------------------------------------------------
config = {}

config.prefer_egl = true
config.enable_tab_bar = false

config.font = wezterm.font_with_fallback({
  { family='IosevkaTermSlab Nerd Font', weight='Light' },
  'Cascadia Code',
})

config.color_scheme = themes.default

config.window_padding = {
  top     = 0,
  left    = 0,
  right   = 0,
  bottom  = 0,
}

config.set_environment_variables = {
    EDITOR='nvim',
    DEV_HOME              = '~/repos',
    SYSTEM_THEME          = themes.system,
}

config.keys = binds

if wezterm.target_triple == 'x86_64-pc-windows-msvc' then
  config.default_prog = { 'pwsh.exe' }
else
  config.default_prog = { 'bash' }
end

-- Load overrides module, used to mutate config for local only settings
-- HAS to define the apply funciton, that will add configs
-- Example:
-- local M = {}
-- 
-- function M.apply(config)
--   print('Disabling Wayland...')
--   config.enable_wayland = false
-- end
-- 
-- return M
local has_overrides, overrides = pcall(require, 'overrides')
if has_overrides then
  print('Applying local overrides')
  overrides.apply(config)
end

return config
