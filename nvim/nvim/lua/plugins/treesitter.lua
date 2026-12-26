return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup({})

      local wanted = {
        "bash",
        "css",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      }

      local ok, installed = pcall(function()
        return require("nvim-treesitter.config").get_installed()
      end)
      if ok and type(installed) == "table" then
        local has = {}
        for _, lang in ipairs(installed) do
          has[lang] = true
        end
        local missing = vim.tbl_filter(function(lang)
          return not has[lang]
        end, wanted)
        if #missing > 0 then
          ts.install(missing)
        end
      end
    end,
  },
}
