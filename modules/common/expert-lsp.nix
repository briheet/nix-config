# Expert (Elixir language server) and how it is started, shared by Helix
# (helix.nix) and Neovim (nvim.nix) so both get the same binary and settings.
{ pkgs, lib }:
rec {
  expert =
    let
      version = "0.2.4";
      assets = {
        aarch64-darwin = {
          name = "expert_darwin_arm64";
          hash = "sha256-yMl9gisjUSJ0TyhBYpMokXcI8DtuDZHe9cT+qS71Acc=";
        };
        x86_64-darwin = {
          name = "expert_darwin_amd64";
          hash = "sha256-5WqOofLVbSRHZqbTjUPfWQ/r8vzDGCU/MUKiMT+D9Ic=";
        };
        x86_64-linux = {
          name = "expert_linux_amd64";
          hash = "sha256-GTgrZgDLtGitdXDPQU87w+Q5ZdraUwe7jJDbLuhu/4Q=";
        };
        aarch64-linux = {
          name = "expert_linux_arm64";
          hash = "sha256-ah+rTftxfpWP5I/+wTfinImUmtIFvAa2KJ3K1rrI21I=";
        };
      };
      asset = assets.${pkgs.stdenv.hostPlatform.system};
      binary = pkgs.fetchurl {
        url = "https://github.com/expert-lsp/expert/releases/download/v${version}/${asset.name}";
        inherit (asset) hash;
      };
    in
    pkgs.runCommand "expert-${version}" { meta.mainProgram = "expert"; } ''
      install -Dm755 ${binary} $out/bin/expert
    '';

  expertShell = pkgs.writeShellScript "expert-shell" ''
    cd "$EXPERT_PROJECT_ROOT" && eval "$(${lib.getExe pkgs.direnv} export bash 2>/dev/null)"
    exec ${lib.getExe pkgs.bash} --noprofile --norc -c "''${@: -1}"
  '';

  expertElixir = pkgs.beamMinimalPackages.elixir_1_19.overrideAttrs (old: {
    env = old.env // {
      ERL_COMPILER_OPTIONS = "[debug_info]";
    };
  });

  # Initialization options: Elixir/Erlang to run and the Elixir source to jump into
  # (go to definition on Kernel/stdlib functions needs elixirSourcePath).
  initOptions = {
    elixirExecutablePath = lib.getExe' expertElixir "elixir";
    erlangExecutablePath = lib.getExe' pkgs.beamMinimalPackages.erlang "erl";
    elixirSourcePath = "${expertElixir.src}";
  };
}
