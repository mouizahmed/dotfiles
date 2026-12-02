return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local languages = {"lua", "javascript", "typescript", "tsx", "python", "go", "rust", "markdown", "markdown_inline", "json", "toml", "bash"}
    require("nvim-treesitter").install(languages)
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        if pcall(vim.treesitter.start) then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
