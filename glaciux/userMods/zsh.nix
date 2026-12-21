{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.glaciux.zsh;
in {
  options.glaciux.zsh.enable = lib.mkEnableOption "zsh";
  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [jq];
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion = {
        enable = true;
        strategy = ["completion"];
        highlight = "fg=#000000,bg=#ffffff,bold,underline";
      };
      syntaxHighlighting = {
        enable = true;
        highlighters = [
          "brackets"
          "pattern"
          "regexp"
          "cursor"
          "root"
          "line"
        ];
      };
      history = {
        size = 10000;
        path = "$HOME/.zsh_history";
        share = true;
      };
      initContent = ''
        source $HOME/.p10k.zsh
      '';
      plugins = [
        {
          name = "powerlevel10k";
          file = "powerlevel10k.zsh-theme";
          src = pkgs.fetchFromGitHub {
            owner = "romkatv";
            repo = "powerlevel10k";
            rev = "v1.21.0";
            sha256 = "sha256-Plv/JqwPjat0JLW4sKw6KdoB2v4Ol0zSFIldHqj5ku0=";
          };
        }
        {
          name = "vi-mode";
          src = pkgs.zsh-vi-mode;
          file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
        }
        {
          name = "autopair";
          src = pkgs.zsh-autopair;
          file = "share/zsh-autopair/autopair.zsh";
        }
        {
          name = "you-should-use";
          src = pkgs.zsh-you-should-use;
          file = "share/zsh/plugins/you-should-use/you-should-use.plugin.zsh";
        }
      ];
    };
  };
}
