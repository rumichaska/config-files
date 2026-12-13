return {
  "pteroctopus/faster.nvim",
  opts = {
    behaviours = {
      bigfile = {
        features_disabled = "all",
        pattern = { "*.json", "*.geojson" },
      },
      longline = {
        features_disabled = "all",
        pattern = { "*.json", "*.geojson" },
      },
    },
    features = {
      illuminate = { on = false },
      indent_blankline = { on = false },
      lualine = { on = false },
      mini_indentscope = {
        on = true,
        defer = false,
        enable = function()
          pcall(function()
            vim.b.miniindentscope_disable = false
          end)
        end,
        disable = function()
          pcall(function()
            vim.b.miniindentscope_disable = true
          end)
        end,
      }
    }
  }
}
