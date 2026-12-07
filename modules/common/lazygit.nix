{ lib, pkgs, ... }:

let
  c = import ./burzum-palette.nix;
  delta = "${lib.getExe pkgs.delta} --dark --paging=never --syntax-theme=ansi";
in
{
  programs.lazygit = {
    enable = true;

    settings = {
      os.editPreset = "nvim";

      gui = {
        sidePanelWidth = 0.25;
        expandFocusedSidePanel = true;
        expandedSidePanelWeight = 2;
        showCommandLog = false;
        showRandomTip = false;
        showFileTree = true;
        showNumstatInFilesView = true;
        nerdFontsVersion = "3";
        border = "rounded";
        scrollOffMargin = 5;
        wrapLinesInDiffView = true;

        # Black Metal (Burzum): modules/common/burzum-palette.nix
        #
        # Nord (previous theme):
        #   activeBorderColor = [ "#88c0d0" "bold" ];
        #   inactiveBorderColor = [ "#4c566a" ];
        #   searchingActiveBorderColor = [ "#ebcb8b" "bold" ];
        #   optionsTextColor = [ "#81a1c1" ];
        #   selectedLineBgColor = [ "#3b4252" ];
        #   inactiveViewSelectedLineBgColor = [ "#3b4252" ];
        #   defaultFgColor = [ "#d8dee9" ];
        #   unstagedChangesColor = [ "#bf616a" ];
        #   cherryPickedCommitFgColor = [ "#8fbcbb" ];
        #   cherryPickedCommitBgColor = [ "#434c5e" ];
        #   markedBaseCommitFgColor = [ "#ebcb8b" ];
        #   markedBaseCommitBgColor = [ "#434c5e" ];
        theme = {
          activeBorderColor = [
            c.green
            "bold"
          ];
          inactiveBorderColor = [ c.surface2 ];
          searchingActiveBorderColor = [
            c.yellow
            "bold"
          ];
          optionsTextColor = [ c.subtext1 ];
          selectedLineBgColor = [ c.surface0 ];
          inactiveViewSelectedLineBgColor = [ c.surface0 ];
          defaultFgColor = [ c.text ];
          unstagedChangesColor = [ c.red ];
          cherryPickedCommitFgColor = [ c.yellow ];
          cherryPickedCommitBgColor = [ c.surface1 ];
          markedBaseCommitFgColor = [ c.green ];
          markedBaseCommitBgColor = [ c.surface1 ];
        };
      };

      git = {
        # Read changed files continuously, with unchanged code around each edit.
        # Lazygit applies this context size to all diff views, including unstaged.
        diffContextSize = 999999;
        # Cycle with Lazygit's existing renderer binding (|).
        diffRenderers = [
          {
            name = "Unified";
            colorArg = "always";
            command = "${delta} --line-numbers";
          }
          {
            name = "Side-by-side";
            colorArg = "always";
            command = "${delta} --side-by-side --line-numbers";
          }
          {
            name = "Plain Git";
            type = "rawGit";
          }
        ];
      };
    };
  };
}
