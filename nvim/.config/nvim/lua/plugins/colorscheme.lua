return {
  "rebelot/kanagawa.nvim",
  priority = 1000,
  config = function()
    require("kanagawa").setup({
      transparent = true,
      theme = "dragon",
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides = function()
        return {
          NormalFloat = { bg = "none" },
          FloatBorder = { fg = "#4ea86a", bg = "none" },
          FloatTitle = { fg = "#4ea86a", bg = "none", bold = true },
          WinSeparator = { fg = "#24382b" },
          TelescopeBorder = { fg = "#4ea86a", bg = "none" },
          TelescopeNormal = { bg = "none" },
          NeoTreeNormal = { bg = "none" },
          NeoTreeNormalNC = { bg = "none" },
          CursorLineNr = { fg = "#4ea86a", bold = true },
        }
      end,
    })
    vim.cmd.colorscheme("kanagawa-dragon")
  end,
}
