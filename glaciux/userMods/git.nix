{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.git;
in {
  options.glaciux.git = {
    enable = lib.mkEnableOption "git";
    userName = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Git user.name";
    };
    userEmail = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Git user.email";
    };
  };
  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      signing = {
        key = "${config.home.homeDirectory}/.ssh/key.pub";
        signByDefault = true;
      };
      settings = {
        init.defaultBranch = "main";
        core.editor = "nvim";
        core.autocrlf = "input";
        gpg.format = "ssh";
        user = {
          name = cfg.userName;
          email = cfg.userEmail;
        };
        alias = {
          lg = "log --oneline --graph --all";
          st = "status --short";
        };
      };
    };
  };
}
