 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#121318',
    base01 = '#1e1f24',
    base02 = '#292a2f',
    base03 = '#8f909c',
    base04 = '#c5c6d2',
    base05 = '#e3e2e8',
    base06 = '#e3e2e8',
    base07 = '#e3e2e8',
    base08 = '#ffb4ab',
    base09 = '#f8aef3',
    base0A = '#bdc5e7',
    base0B = '#b4c4ff',
    base0C = '#f8aef3',
    base0D = '#b4c4ff',
    base0E = '#bdc5e7',
    base0F = '#dbe1ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e3e2e8',          bg = '#121318' })
  hi('TelescopeBorder',         { fg = '#8f909c',             bg = '#121318' })
  hi('TelescopePromptNormal',   { fg = '#e3e2e8',          bg = '#121318' })
  hi('TelescopePromptBorder',   { fg = '#8f909c',             bg = '#121318' })
  hi('TelescopePromptPrefix',   { fg = '#b4c4ff',             bg = '#121318' })
  hi('TelescopePromptCounter',  { fg = '#c5c6d2',  bg = '#121318' })
  hi('TelescopePromptTitle',    { fg = '#121318',             bg = '#b4c4ff' })
  hi('TelescopePreviewTitle',   { fg = '#121318',             bg = '#bdc5e7' })
  hi('TelescopeResultsTitle',   { fg = '#121318',             bg = '#f8aef3' })
  hi('TelescopeSelection',      { fg = '#e3e2e8',          bg = '#292a2f' })
  hi('TelescopeSelectionCaret', { fg = '#b4c4ff',             bg = '#292a2f' })
  hi('TelescopeMatching',       { fg = '#b4c4ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e3e2e8',          bg = '#121318' })
  hi('MiniPickBorder',         { fg = '#8f909c',             bg = '#121318' })
  hi('MiniPickPrompt',   { fg = '#e3e2e8',          bg = '#121318' })
  hi('MiniPickPromptPrefix',   { fg = '#b4c4ff',             bg = '#121318' })
  hi('MiniPickBorderText',    { fg = '#121318',             bg = '#b4c4ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e3e2e8',          bg = '#292a2f' })
  hi('MiniPickPromptCaret', { fg = '#b4c4ff',             bg = '#292a2f' })
  hi('MiniPickMatchRanges',       { fg = '#b4c4ff',             bold = true })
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
