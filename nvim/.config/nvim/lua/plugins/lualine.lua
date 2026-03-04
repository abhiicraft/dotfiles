return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  opts = function(_, opts)
    -- Insert LSP status at the start of lualine_x
    table.insert(opts.sections.lualine_x, 1, {
      "lsp_status",
      icon = "",
      symbols = {
        spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
        done = "✓",
        separator = " ",
      },
      ignore_lsp = {}, -- e.g., { "null-ls" }
    })
  end,
}
