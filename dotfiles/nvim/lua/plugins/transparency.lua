local function clear_backgrounds()
  local groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "LineNr",
    "LineNrAbove",
    "LineNrBelow",
    "SignColumn",
    "EndOfBuffer",
    "NeoTreeNormal",
    "NeoTreeNormalNC",
    "NeoTreeEndOfBuffer",
    "SnacksNormal",
    "SnacksDashboardNormal",
    "SnacksPickerNormal",
    "SnacksPickerBorder",
    "WhichKeyFloat",
  }
  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, { bg = "none" })
  end
end

return {
  { "ellisonleao/gruvbox.nvim" },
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
          "NormalFloat",
          "NeoTreeNormal",
          "NeoTreeNormalNC",
          "NeoTreeEndOfBuffer",
          "BufferLineFill",
          "BufferLineBackground",
          "BufferLineBufferSelected",
          "BufferLineBufferVisible",
          "StatusLine",
          "StatusLineNC",
        },
        exclude_groups = {},
      })
      require("transparent").clear_prefix("lualine")
      require("transparent").clear_prefix("BufferLine")

      clear_backgrounds()
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
          vim.schedule(clear_backgrounds)
        end,
      })
    end,
  },
}
