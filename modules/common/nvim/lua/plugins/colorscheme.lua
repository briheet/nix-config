-- Black Metal (Burzum): black background, grey text, muted pale greens for
-- strings (#ddeecc) and types (#99bbaa). Same family as Ghostty's "Black Metal".
return {
  "metalelf0/black-metal-theme-neovim",
  lazy = false,
  priority = 1000, -- load before other plugins
  config = function()
    require("black-metal").setup({
      theme = "burzum",
      cursorline_gutter = false, -- no band in the number/sign column either
      transparent = true, -- no background: Ghostty's transparency and blur show through
    })
    require("black-metal").load()
  end,
}
