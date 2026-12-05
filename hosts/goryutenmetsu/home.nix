# This deals with home manager modules between command and darwin specific configs
{ ... }: {
  imports = [
    ../../modules/common/nushell.nix
    ../../modules/darwin/nushell.nix
    ../../modules/darwin/ghostty.nix
    ../../modules/common/starship.nix
    ../../modules/common/tools.nix
    ../../modules/common/lazygit.nix
    ../../modules/common/yazi.nix
    ../../modules/common/helix.nix
    ../../modules/common/tmux.nix
    #    ../../modules/darwin/aerospace.nix
    ../../modules/darwin/wallpaper.nix
    #    ../../modules/darwin/sketchybar.nix
    ../../modules/common/ghostty.nix
    #    ../../modules/common/zellij.nix
    ../../modules/common/zoxide.nix
    ../../modules/darwin/zen-browser.nix
    #    ../../modules/darwin/rex.nix
    ../../modules/common/nvim.nix
  ];

  home.username = "briheet";
  home.homeDirectory = "/Users/briheet";
  home.stateVersion = "25.05";
}
