return {
  {
    "sainnhe/gruvbox-material",
    lazy = true,
    priority = 1000,
    config = function()
      vim.g.gruvbox_material_background = "hard"
      vim.g.gruvbox_material_foreground = "material"
      vim.g.gruvbox_material_enable_italic = 0
      vim.g.gruvbox_material_disable_italic_comment = 1
    end,
  },

  -- {
  --   "folke/tokyonight.nvim",
  --   opts = {
  --     style = "night", -- base variant
  --     on_colors = function(colors)
  --       colors.bg = "#08080b" -- match Alacritty background
  --       -- colors.fg = "#787c99" -- match Alacritty foreground
  --       -- colors.bg_visual = "#515c7e" -- selection background
  --       -- colors.fg_gutter = "#363b54" -- match ANSI black
  --       -- you can add more overrides from your TOML if needed
  --     end,
  --   },
  -- },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight-night", -- still use night variant, but with overrides
    },
  },
}
