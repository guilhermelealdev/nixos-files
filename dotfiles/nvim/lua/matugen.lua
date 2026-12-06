 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#14140e',
    base01 = '#202019',
    base02 = '#2b2a23',
    base03 = '#939180',
    base04 = '#c9c7b4',
    base05 = '#e6e2d8',
    base06 = '#e6e2d8',
    base07 = '#e6e2d8',
    base08 = '#ffb4ab',
    base09 = '#9dd497',
    base0A = '#cac99d',
    base0B = '#cbcb6f',
    base0C = '#9dd497',
    base0D = '#cbcb6f',
    base0E = '#cac99d',
    base0F = '#e6e5b7',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e6e2d8',          bg = '#14140e' })
  hi('TelescopeBorder',         { fg = '#939180',             bg = '#14140e' })
  hi('TelescopePromptNormal',   { fg = '#e6e2d8',          bg = '#14140e' })
  hi('TelescopePromptBorder',   { fg = '#939180',             bg = '#14140e' })
  hi('TelescopePromptPrefix',   { fg = '#cbcb6f',             bg = '#14140e' })
  hi('TelescopePromptCounter',  { fg = '#c9c7b4',  bg = '#14140e' })
  hi('TelescopePromptTitle',    { fg = '#14140e',             bg = '#cbcb6f' })
  hi('TelescopePreviewTitle',   { fg = '#14140e',             bg = '#cac99d' })
  hi('TelescopeResultsTitle',   { fg = '#14140e',             bg = '#9dd497' })
  hi('TelescopeSelection',      { fg = '#e6e2d8',          bg = '#2b2a23' })
  hi('TelescopeSelectionCaret', { fg = '#cbcb6f',             bg = '#2b2a23' })
  hi('TelescopeMatching',       { fg = '#cbcb6f',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e6e2d8',          bg = '#14140e' })
  hi('MiniPickBorder',         { fg = '#939180',             bg = '#14140e' })
  hi('MiniPickPrompt',   { fg = '#e6e2d8',          bg = '#14140e' })
  hi('MiniPickPromptPrefix',   { fg = '#cbcb6f',             bg = '#14140e' })
  hi('MiniPickBorderText',    { fg = '#14140e',             bg = '#cbcb6f' })
  hi('MiniPickMatchCurrent',      { fg = '#e6e2d8',          bg = '#2b2a23' })
  hi('MiniPickPromptCaret', { fg = '#cbcb6f',             bg = '#2b2a23' })
  hi('MiniPickMatchRanges',       { fg = '#cbcb6f',             bold = true })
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
