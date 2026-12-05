# Ghostty on macOS: the prebuilt app (settings in modules/common/ghostty.nix).
{ pkgs, ... }:
{
  programs.ghostty.package = pkgs.ghostty-bin;

  programs.ghostty.settings = {
    # Left Option sends Alt (Ctrl-Alt-h/j/k/l in tmux/nvim); right Option still types ™, é, …
    macos-option-as-alt = "left";
  };
}
