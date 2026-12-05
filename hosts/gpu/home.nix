# Standalone home-manager profile for the Ubuntu GPU box (no NixOS, no nix-darwin)
{ pkgs, ... }: {
  imports = [
    ../../modules/common/nushell.nix
    ../../modules/linux/nushell.nix
    ../../modules/common/starship.nix
    ../../modules/common/tools.nix
    ../../modules/common/lazygit.nix
    ../../modules/common/yazi.nix
    ../../modules/common/helix.nix
    ../../modules/common/nvim.nix
    ../../modules/common/tmux.nix
    ../../modules/common/zellij.nix
    ../../modules/common/zoxide.nix
  ];

  home = {
    username = "briheet";
    homeDirectory = "/home/briheet";
    stateVersion = "26.05";
    # Ghostty terminfo only (not the GUI app) so `tmux attach` / ssh work from a
    # Ghostty terminal on the Mac without "missing or unsuitable terminal: xterm-ghostty".
    packages = [ pkgs.ghostty.terminfo ];
    # ncurses only auto-checks ~/.terminfo and TERMINFO_DIRS; point the latter at the
    # nix profile (where ghostty.terminfo lands) plus the system dirs.
    sessionVariables.TERMINFO_DIRS = "$HOME/.nix-profile/share/terminfo:/usr/share/terminfo:/etc/terminfo:/lib/terminfo";
  };

  # Non-NixOS Linux: sets XDG_DATA_DIRS etc. so nix-installed apps integrate with Ubuntu
  targets.genericLinux.enable = true;

  # `use flake` in project .envrc files; nushell.nix already has its own direnv hook
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableNushellIntegration = false;
  };

  # Login shell stays bash (it sources /etc/profile, so ssh commands, rsync and Zed's remote
  # server all get the nix PATH); interactive bash then hands off to nushell.
  programs.bash = {
    enable = true;
    # Zed's remote terminal inherits __ETC_PROFILE_NIX_SOURCED with a nix-less PATH, so force a re-source
    bashrcExtra = ''
      if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
        unset __ETC_PROFILE_NIX_SOURCED
        . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      fi
    '';
    initExtra = ''
      if [ -z "$NO_NU" ] && command -v nu >/dev/null; then
        exec nu
      fi
    '';
  };

  # Load home.sessionVariables (genericLinux, direnv) into nushell
  programs.nushell.loadSessionVariables = true;

  programs.home-manager.enable = true;
}
