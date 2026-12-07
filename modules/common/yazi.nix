{ pkgs, ... }:
{
  programs.yazi = {
    enable = true;

    enableNushellIntegration = true;
    shellWrapperName = "y";

    extraPackages = [ pkgs.glow ];

    # No flavor: yazi's default theme uses the terminal's (Black Metal Burzum) colours.

    plugins = {
      piper = pkgs.yaziPlugins.piper;
      toggle-pane = pkgs.yaziPlugins.toggle-pane;
    };

    keymap.mgr.prepend_keymap = [
      {
        on = "T";
        run = "plugin toggle-pane max-preview";
        desc = "Maximize or restore preview";
      }
    ];

    settings = {
      mgr.ratio = [
        1
        2
        5
      ];
      preview = {
        wrap = "yes";
        tab_size = 2;
      };

      plugin.prepend_previewers = [
        {
          url = "*.md";
          run = ''piper -- CLICOLOR_FORCE=1 glow -w=$w -s=dark "$1"'';
        }
        {
          # parquet as a table (first 200 rows); duckdb comes from tools.nix
          url = "*.parquet";
          run = ''piper -- duckdb -c "SELECT * FROM '$1' LIMIT 200"'';
        }
      ];

      opener.edit = [
        {
          run = "nvim %s";
          desc = "Neovim";
          block = true;
          for = "unix";
        }
      ];
    };
  };
}
