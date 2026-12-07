{ pkgs, lib, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    withRuby = false;
    withPython3 = false;

    # tools nvim and its plugins call
    extraPackages = with pkgs; [
      git
      tree-sitter
      ripgrep
      fd
      nixfmt
      lua-language-server
      bash-language-server
      vscode-langservers-extracted
      yaml-language-server
      yamlfmt # YAML formatter used by conform (lua/plugins/formatting.lua)
    ];

    initLua = builtins.readFile ./nvim/init.lua;
  };

  xdg.configFile = {
    "nvim/lua" = {
      source = ./nvim/lua;
      recursive = true;
    };
    "nvim/lua/nixcfg.lua".text =
      "return " + lib.generators.toLua { } (import ./nvim/nixcfg.nix { inherit pkgs lib; });
  };
}
