return {
  {
    "kdheepak/monochrome.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "monochrome",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        theme = "auto",
        component_separators = "",
        section_separators = "",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    init = function()
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
          local groups = {
            "Normal",
            "NormalNC",
            "NormalFloat",
            "SignColumn",
            "EndOfBuffer",
            "NeoTreeNormal",
            "NeoTreeNormalNC",
            "SnacksNormal",
            "SnacksDashboardNormal",
          }

          for _, group in ipairs(groups) do
            vim.api.nvim_set_hl(0, group, { bg = "none" })
          end

          vim.api.nvim_set_hl(0, "Comment", { fg = "#777777", italic = true })
          vim.api.nvim_set_hl(0, "LineNr", { fg = "#666666" })
          vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ffffff", bold = true })
          vim.api.nvim_set_hl(0, "CursorLine", { bg = "#292929" })
          vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#555555", bg = "none" })
          vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#444444" })
          vim.api.nvim_set_hl(0, "Visual", { bg = "#444444" })
        end,
      })
    end,
  },
}
