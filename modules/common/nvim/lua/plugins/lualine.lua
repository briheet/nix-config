-- Statusline: one bar for all splits, Black Metal colours.
-- mode | branch, diff (+~-), diagnostics | relative path [+] ... LSP | filetype | % | line:col
return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  -- A function (not a table) so the require runs at load time, after the
  -- colorscheme's priority=1000 setup. The plugin's "black_metal" lualine theme
  -- is broken upstream (its black_metal.lua requires "_black-metal" with a
  -- hyphen, but the file is "_black_metal.lua"), so pass the theme table from
  -- the working module directly instead of the name.
  opts = function()
    return {
    options = {
      theme = require("lualine.themes._black_metal").get(),
      globalstatus = true,
      component_separators = "",
      section_separators = { left = "", right = "" },
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = {
        "branch",
        {
          "diff",
          source = function() -- reuse gitsigns' counts instead of running git again
            local g = vim.b.gitsigns_status_dict
            if g then return { added = g.added, modified = g.changed, removed = g.removed } end
          end,
        },
        "diagnostics",
      },
      lualine_c = { { "filename", path = 1, symbols = { modified = " [+]", readonly = " [ro]" } } },
      lualine_x = {
        { -- names of the language servers attached to this buffer
          function()
            local names = vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = 0 }))
            return #names > 0 and (" " .. table.concat(names, ", ")) or ""
          end,
        },
        "filetype",
      },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
    }
  end,
}
