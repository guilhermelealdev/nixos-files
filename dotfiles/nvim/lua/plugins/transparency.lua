

return {
  { "ellisonleao/gruvbox.nvim" },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat", "NeoTreeNormal", "NeoTreeNormalNC", "NeoTreeEndOfBuffer",
          "BufferLineFill", "BufferLineBackground", "BufferLineBufferSelected", "BufferLineBufferVisible",
          "StatusLine", "StatusLineNC",
        },
        exclude_groups = {},
      })
      require('transparent').clear_prefix('lualine')
      require('transparent').clear_prefix('BufferLine')
    end,
  },
}
