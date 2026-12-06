 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#14140c',
    base01 = '#202018',
    base02 = '#2b2a22',
    base03 = '#939182',
    base04 = '#c9c7b6',
    base05 = '#e6e3d5',
    base06 = '#e6e3d5',
    base07 = '#e6e3d5',
    base08 = '#ffb4ab',
    base09 = '#a4d0bd',
    base0A = '#cac8a5',
    base0B = '#cbcb77',
    base0C = '#a4d0bd',
    base0D = '#cbcb77',
    base0E = '#cac8a5',
    base0F = '#e6e4bf',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e6e3d5',          bg = '#14140c' })
  hi('TelescopeBorder',         { fg = '#939182',             bg = '#14140c' })
  hi('TelescopePromptNormal',   { fg = '#e6e3d5',          bg = '#14140c' })
  hi('TelescopePromptBorder',   { fg = '#939182',             bg = '#14140c' })
  hi('TelescopePromptPrefix',   { fg = '#cbcb77',             bg = '#14140c' })
  hi('TelescopePromptCounter',  { fg = '#c9c7b6',  bg = '#14140c' })
  hi('TelescopePromptTitle',    { fg = '#14140c',             bg = '#cbcb77' })
  hi('TelescopePreviewTitle',   { fg = '#14140c',             bg = '#cac8a5' })
  hi('TelescopeResultsTitle',   { fg = '#14140c',             bg = '#a4d0bd' })
  hi('TelescopeSelection',      { fg = '#e6e3d5',          bg = '#2b2a22' })
  hi('TelescopeSelectionCaret', { fg = '#cbcb77',             bg = '#2b2a22' })
  hi('TelescopeMatching',       { fg = '#cbcb77',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e6e3d5',          bg = '#14140c' })
  hi('MiniPickBorder',         { fg = '#939182',             bg = '#14140c' })
  hi('MiniPickPrompt',   { fg = '#e6e3d5',          bg = '#14140c' })
  hi('MiniPickPromptPrefix',   { fg = '#cbcb77',             bg = '#14140c' })
  hi('MiniPickBorderText',    { fg = '#14140c',             bg = '#cbcb77' })
  hi('MiniPickMatchCurrent',      { fg = '#e6e3d5',          bg = '#2b2a22' })
  hi('MiniPickPromptCaret', { fg = '#cbcb77',             bg = '#2b2a22' })
  hi('MiniPickMatchRanges',       { fg = '#cbcb77',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
