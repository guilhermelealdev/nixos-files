 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#101418',
    base01 = '#1d2024',
    base02 = '#272a2f',
    base03 = '#8a919b',
    base04 = '#c0c7d2',
    base05 = '#e0e2e8',
    base06 = '#e0e2e8',
    base07 = '#e0e2e8',
    base08 = '#ffb4ab',
    base09 = '#edb1ff',
    base0A = '#afc9e8',
    base0B = '#9bcbff',
    base0C = '#edb1ff',
    base0D = '#9bcbff',
    base0E = '#afc9e8',
    base0F = '#d0e4ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e0e2e8',          bg = '#101418' })
  hi('TelescopeBorder',         { fg = '#8a919b',             bg = '#101418' })
  hi('TelescopePromptNormal',   { fg = '#e0e2e8',          bg = '#101418' })
  hi('TelescopePromptBorder',   { fg = '#8a919b',             bg = '#101418' })
  hi('TelescopePromptPrefix',   { fg = '#9bcbff',             bg = '#101418' })
  hi('TelescopePromptCounter',  { fg = '#c0c7d2',  bg = '#101418' })
  hi('TelescopePromptTitle',    { fg = '#101418',             bg = '#9bcbff' })
  hi('TelescopePreviewTitle',   { fg = '#101418',             bg = '#afc9e8' })
  hi('TelescopeResultsTitle',   { fg = '#101418',             bg = '#edb1ff' })
  hi('TelescopeSelection',      { fg = '#e0e2e8',          bg = '#272a2f' })
  hi('TelescopeSelectionCaret', { fg = '#9bcbff',             bg = '#272a2f' })
  hi('TelescopeMatching',       { fg = '#9bcbff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e0e2e8',          bg = '#101418' })
  hi('MiniPickBorder',         { fg = '#8a919b',             bg = '#101418' })
  hi('MiniPickPrompt',   { fg = '#e0e2e8',          bg = '#101418' })
  hi('MiniPickPromptPrefix',   { fg = '#9bcbff',             bg = '#101418' })
  hi('MiniPickBorderText',    { fg = '#101418',             bg = '#9bcbff' })
  hi('MiniPickMatchCurrent',      { fg = '#e0e2e8',          bg = '#272a2f' })
  hi('MiniPickPromptCaret', { fg = '#9bcbff',             bg = '#272a2f' })
  hi('MiniPickMatchRanges',       { fg = '#9bcbff',             bold = true })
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
