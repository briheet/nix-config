{ pkgs, ... }:
let
  c = import ./burzum-palette.nix;
in
{
  # tmux-256color's stock terminfo lacks underline colour/style (Setulc, Smulx), so
  # programs inside tmux (nvim) drew underlines in the text's colour. This adds
  # them; tmux passes them on to Ghostty (its client reports the usstyle feature).
  home.file.".terminfo".source =
    pkgs.runCommand "tmux-256color-terminfo" { nativeBuildInputs = [ pkgs.ncurses ]; }
      ''
        infocmp -x tmux-256color > src
        printf '%s\n' \
          ' Setulc=\E[58\:2\:\:%p1%{65536}%/%d\:%p1%{256}%/%{255}%&%d\:%p1%{255}%&%d%;m,' \
          ' Smulx=\E[4\:%p1%dm,' >> src
        mkdir -p $out
        tic -x -o $out src
      '';

  programs.tmux = {

    enable = true;
    clock24 = true;

    keyMode = "vi";
    mouse = true;
    prefix = "C-b";

    secureSocket = true;

    shell = "${pkgs.nushell}/bin/nu";
    terminal = "tmux-256color";

    extraConfig = ''
      set -g visual-activity off
      set -g visual-bell off
      set -g visual-silence off
      setw -g monitor-activity off
      set -g bell-action none

      # Status bar
      set -g status-position bottom

      #Mouse
      set -g mouse on

      # Plane
      set -g base-index 1
      set -g pane-base-index 1

      # Escape time
      set -sg escape-time 10

      # Ctrl-h / Ctrl-l: previous / next window (splits are on Ctrl-Alt-h/j/k/l)
      bind -n C-h previous-window
      bind -n C-l next-window

      # Black Metal (Burzum) colours: modules/common/burzum-palette.nix
      set -g status-style "bg=default,fg=${c.overlay2}"
      set -g status-left-length 100
      set -g status-right-length 100
      set -g status-left ""
      set -g status-right "#[fg=${c.surface2}]#{pane_current_command} #[fg=${c.subtext0}]#S #[fg=${c.yellow}]#h "
      set -g window-status-format " #I #W "
      set -g window-status-current-format "#[fg=${c.base},bg=${c.yellow}] #I #W #[default]"
      set -g window-status-separator ""
      set -g window-status-current-style default # tmux's default underlines the current tab
      set -g window-status-activity-style "fg=${c.yellow}"
      set -g window-status-bell-style "fg=${c.red}"
      set -g pane-border-style "fg=${c.surface0}"
      set -g pane-active-border-style "fg=${c.surface2}"
      set -g message-style "bg=${c.surface0},fg=${c.text}"
      set -g message-command-style "bg=${c.surface0},fg=${c.text}"
      set -g mode-style "bg=${c.surface1},fg=${c.green}"
      set -g popup-style "bg=${c.base},fg=${c.text}"
      set -g popup-border-style "fg=${c.surface2}"
      set -g menu-selected-style "bg=${c.surface1},fg=${c.green}"
    '';

    plugins = [
      pkgs.tmuxPlugins.yank

      # Alt-h/j/k/l move between tmux panes and nvim splits alike (nvim side:
      # modules/common/nvim/lua/plugins/tmux-navigator.lua). Alt-\ = last pane.
      {
        plugin = pkgs.tmuxPlugins.vim-tmux-navigator;
        extraConfig = ''
          set -g @vim_navigator_mapping_left 'C-M-h'
          set -g @vim_navigator_mapping_down 'C-M-j'
          set -g @vim_navigator_mapping_up 'C-M-k'
          set -g @vim_navigator_mapping_right 'C-M-l'
          set -g @vim_navigator_mapping_prev 'C-M-\'
        '';
      }
    ];

  };

}
