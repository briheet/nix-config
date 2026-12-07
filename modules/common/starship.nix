{ pkgs, ... }:
let
  palette = import ./burzum-palette.nix;
in
{
  home.packages = with pkgs; [
    nerd-fonts.iosevka
  ];

  programs.starship = {
    enable = true;
    enableNushellIntegration = true;

    settings = {
      "$schema" = "https://starship.rs/config-schema.json";
      add_newline = false;
      # palette = "nord";
      palette = "burzum";
      continuation_prompt = "[∙](overlay1) ";

      format = builtins.concatStringsSep "" [
        "[╭─](overlay1)"
        "$username"
        "$hostname"
        "[ in ](overlay1)"
        "$directory"
        "$git_branch"
        "$git_commit"
        "$git_status"
        "$git_state"
        "$nix_shell"
        "$line_break"
        "[╰─](overlay1)"
        "$character"
      ];
      right_format = "$status$cmd_duration";

      # Nord (previous palette):
      # palettes.nord = {
      # nord0 = "#2e3440";
      # nord1 = "#3b4252";
      # nord2 = "#434c5e";
      # nord3 = "#4c566a";
      # nord4 = "#d8dee9";
      # nord5 = "#e5e9f0";
      # nord6 = "#eceff4";
      # nord7 = "#8fbcbb";
      # nord8 = "#88c0d0";
      # nord9 = "#81a1c1";
      # nord10 = "#5e81ac";
      # nord11 = "#bf616a";
      # nord12 = "#d08770";
      # nord13 = "#ebcb8b";
      # nord14 = "#a3be8c";
      # nord15 = "#b48ead";
      # };

      # Black Metal (Burzum): modules/common/burzum-palette.nix
      palettes.burzum = palette;

      username = {
        show_always = true;
        format = "[$user]($style)";
        style_user = "bold mauve";
        style_root = "bold red";
      };

      hostname = {
        ssh_only = false;
        format = "[@$hostname]($style)";
        style = "bold mauve";
        trim_at = ".";
      };

      directory = {
        format = "[$path]($style)[$read_only]($read_only_style) ";
        style = "bold blue";
        read_only = " ";
        read_only_style = "bold red";
        truncation_length = 4;
        truncate_to_repo = false;
      };

      git_branch = {
        format = "[on](overlay1) [$symbol$branch]($style) ";
        symbol = " ";
        style = "bold green";
        truncation_length = 32;
        truncation_symbol = "…";
      };

      git_commit = {
        only_detached = true;
        format = "[at](overlay1) [$hash$tag]($style) ";
        style = "bold sapphire";
        tag_disabled = false;
        tag_symbol = "  ";
      };

      git_status = {
        format = "([$all_status$ahead_behind]($style) )";
        style = "bold yellow";
        conflicted = "=";
        ahead = "⇡";
        behind = "⇣";
        diverged = "⇕";
        untracked = "?";
        stashed = "≡";
        modified = "!";
        staged = "+";
        renamed = "»";
        deleted = "✘";
      };

      git_state = {
        format = "\\([$state( $progress_current/$progress_total)]($style)\\) ";
        style = "bold peach";
      };

      nix_shell = {
        format = "[via](overlay1) [$symbol$name]($style) ";
        symbol = " ";
        style = "bold lavender";
      };

      status = {
        disabled = false;
        format = "[$symbol$status]($style) ";
        symbol = "✘ ";
        style = "bold red";
      };

      cmd_duration = {
        min_time = 2000;
        format = "[took](overlay1) [$duration]($style)";
        style = "bold yellow";
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold green)";
        vimcmd_replace_one_symbol = "[❮](bold lavender)";
        vimcmd_replace_symbol = "[❮](bold lavender)";
        vimcmd_visual_symbol = "[❮](bold yellow)";
      };
    };
  };
}
