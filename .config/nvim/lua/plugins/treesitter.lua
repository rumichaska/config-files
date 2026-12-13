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

    local treesitter_try_attach = function(buf_id, lang)
      -- Buffer is valid
      if not vim.api.nvim_buf_is_valid(buf_id) then return end
      -- Parser exists and load it
      if not vim.treesitter.language.add(lang) then return end
      -- Treesitter
      vim.treesitter.start(buf_id, lang)

      -- Enable folds in window-local
      if vim.treesitter.query.get(lang, "folds") ~= nil then
        vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      end

      -- Enable indentation in buffer-local
      if vim.treesitter.query.get(lang, "indents") ~= nil then
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end

    -- Run treesitter features
    local available_parsers = require("nvim-treesitter").get_available()
    vim.api.nvim_create_autocmd("FileType", {
      group = Util.augroup("treesitter"),
      desc = "Enable treesitter and features",
      callback = function(args)
        local buf, filetype = args.buf, args.match

        local language = vim.treesitter.language.get_lang(filetype)
        if not language then return end

        local installed_parsers = require("nvim-treesitter").get_installed("parsers")

        if vim.tbl_contains(installed_parsers, language) then
          treesitter_try_attach(buf, language)
        elseif vim.tbl_contains(available_parsers, language) then
          require("nvim-treesitter").install(language):await(function() treesitter_try_attach(buf, language) end)
        else
          treesitter_try_attach(buf, language)
        end
      end,
    })
  end,
}
