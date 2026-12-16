-- noice: show the command line (and search) as a floating popup instead of the
-- bottom row, so cmdheight=0 (init.lua) leaves no gap above tmux. Also routes
-- messages/notifications through nui + nvim-notify.
return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = {
    "MunifTanjim/nui.nvim",
    {
      "rcarriga/nvim-notify",
      -- The colorscheme leaves NotifyBackground without a background colour;
      -- nvim-notify needs one to fade popups, so give it the terminal black.
      opts = { background_colour = "#000000" },
    },
  },
  opts = {
    cmdline = { view = "cmdline_popup" }, -- ':' in a floating box near the top-center
    presets = {
      long_message_to_split = true, -- long messages open in a split, not a flood of hit-enter
    },
  },
}
