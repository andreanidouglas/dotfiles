local sway = vim.env.SWAYSOCK ~= nil and vim.env.SWAYSOCK ~= ""

local adapta = {
  bg = "#263238",
  bg_alt = "#37474f",
  surface = "#455a64",
  fg = "#eceff1",
  muted = "#b0bec5",
  accent = "#80cbc4",
  red = "#ff8a80",
  green = "#a5d6a7",
  yellow = "#ffe082",
  blue = "#90caf9",
  purple = "#ce93d8",
}

local lualine_theme = "tokyonight"
if sway then
  lualine_theme = {
    normal = { a = { fg = adapta.bg, bg = adapta.accent }, b = { fg = adapta.fg, bg = adapta.surface }, c = { fg = adapta.fg, bg = adapta.bg_alt } },
    insert = { a = { fg = adapta.bg, bg = adapta.green }, b = { fg = adapta.fg, bg = adapta.surface }, c = { fg = adapta.fg, bg = adapta.bg_alt } },
    visual = { a = { fg = adapta.bg, bg = adapta.yellow }, b = { fg = adapta.fg, bg = adapta.surface }, c = { fg = adapta.fg, bg = adapta.bg_alt } },
    replace = { a = { fg = adapta.bg, bg = adapta.red }, b = { fg = adapta.fg, bg = adapta.surface }, c = { fg = adapta.fg, bg = adapta.bg_alt } },
    command = { a = { fg = adapta.bg, bg = adapta.blue }, b = { fg = adapta.fg, bg = adapta.surface }, c = { fg = adapta.fg, bg = adapta.bg_alt } },
    inactive = { a = { fg = adapta.muted, bg = adapta.bg }, b = { fg = adapta.muted, bg = adapta.bg }, c = { fg = adapta.muted, bg = adapta.bg } },
  }
end

return {
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    opts = {
      style = "night",
      transparent = false,
      on_colors = function(colors)
        if not sway then
          return
        end

        colors.bg = adapta.bg
        colors.bg_dark = "#1f292e"
        colors.bg_float = adapta.bg_alt
        colors.bg_highlight = adapta.surface
        colors.fg = adapta.fg
        colors.fg_dark = adapta.muted
        colors.comment = adapta.muted
        colors.blue = adapta.blue
        colors.cyan = adapta.accent
        colors.green = adapta.green
        colors.magenta = adapta.purple
        colors.orange = "#ffcc80"
        colors.red = adapta.red
        colors.yellow = adapta.yellow
        colors.terminal_black = adapta.bg
      end,
      on_highlights = function(highlights, colors)
        if not sway then
          return
        end

        highlights.Normal = { fg = colors.fg, bg = colors.bg }
        highlights.NormalFloat = { fg = colors.fg, bg = colors.bg_float }
        highlights.FloatBorder = { fg = colors.cyan, bg = colors.bg_float }
        highlights.CursorLine = { bg = colors.bg_highlight }
        highlights.LineNr = { fg = colors.fg_dark }
        highlights.CursorLineNr = { fg = colors.cyan, bold = true }
        highlights.Visual = { bg = colors.bg_highlight }
        highlights.StatusLine = { fg = colors.fg, bg = colors.bg_alt }
        highlights.WinSeparator = { fg = colors.bg_highlight }
      end,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { options = { globalstatus = true, theme = lualine_theme, component_separators = "|", section_separators = "" } },
  },
  { "lewis6991/gitsigns.nvim", event = { "BufReadPre", "BufNewFile" }, opts = {} },
}
