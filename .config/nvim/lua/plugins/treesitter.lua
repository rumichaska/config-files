return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    local parsers = { "bash", "css", "html", "javascript", "json", "kitty", "latex", "python", "r", "scss", "yaml" }
    local Util = require("util")

    -- Install parsers
    ts.install(parsers)

    -- Register parsers
    vim.treesitter.language.register("markdown", { "quarto", "rmd" })
    vim.treesitter.language.register("bash", "sh")
    vim.treesitter.language.register("json", "geojson")

    -- Run treesitter features
    vim.api.nvim_create_autocmd("FileType", {
      group = Util.augroup("treesitter"),
      desc = "Enable treesitter and features",
      callback = function(args)
        -- Enable syntax highlighting for the buffer
        local ok, _ = pcall(vim.treesitter.start, args.buf)
        if not ok then return end

        -- Enable folds in window-local
        vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

        -- Enable indentation in buffer-local
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
