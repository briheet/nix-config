-- Ctrl-Alt-h/j/k/l move between nvim splits; at the edge of nvim they move to the
-- neighbouring tmux pane (tmux side: modules/common/tmux.nix). Alt-\ = previous.
-- Ctrl-h/l are tmux's previous/next window.
return {
  "christoomey/vim-tmux-navigator",
  cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight", "TmuxNavigatePrevious" },
  keys = {
    { "<C-M-h>", "<cmd><C-U>TmuxNavigateLeft<cr>", desc = "Window/pane left" },
    { "<C-M-j>", "<cmd><C-U>TmuxNavigateDown<cr>", desc = "Window/pane down" },
    { "<C-M-k>", "<cmd><C-U>TmuxNavigateUp<cr>", desc = "Window/pane up" },
    { "<C-M-l>", "<cmd><C-U>TmuxNavigateRight<cr>", desc = "Window/pane right" },
    { "<C-M-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>", desc = "Previous window/pane" },
  },
}
