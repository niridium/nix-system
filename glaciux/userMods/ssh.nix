{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.ssh;
  storageBox = import ../../lib/storageBox.nix;
in {
  options.glaciux.ssh = {
    enable = lib.mkEnableOption "ssh";
    extraSettings = lib.mkOption {
      type = lib.types.attrs;
      default = {};
      description = "Extra host entries for programs.ssh.settings";
    };
  };
  config = lib.mkIf cfg.enable {
    services.ssh-agent.enable = true;
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings =
        {
          "codeberg.org" = {
            hostname = "codeberg.org";
            user = "git";
          };
          "github.com" = {
            hostname = "github.com";
            user = "git";
          };
        }
        // storageBox.ssh
        // cfg.extraSettings;
      extraOptionOverrides = {
        "PasswordAuthentication" = "no";
        "KbdInteractiveAuthentication" = "no";
      };
    };
  };
}
