# Values from Nix that nvim's Lua reads with require("nixcfg").
{ pkgs, lib }:
let
  expert = import ../expert-lsp.nix { inherit pkgs lib; };
in
{
  # Elixir LSP, started the same way as in Helix
  expert = {
    cmd = [
      (lib.getExe expert.expert)
      "--stdio"
    ];
    env.SHELL = "${expert.expertShell}";
    init_options = expert.initOptions;
  };

  palette = import ../burzum-palette.nix;
}
