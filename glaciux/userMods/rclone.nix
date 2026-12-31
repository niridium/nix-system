{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.rclone;
  home = config.home.homeDirectory;
  storageBox = import ../../lib/storageBox.nix;
  sharedRemotes = storageBox.rclone {inherit home;};
in {
  options.glaciux.rclone = {
    enable = lib.mkEnableOption "rclone";
    remotes = lib.mkOption {
      type = lib.types.attrs;
      default = {};
      description = "Extra rclone remotes, merged with the shared remotes from lib/storageBox.nix";
    };
  };
  config = lib.mkIf cfg.enable {
    programs.rclone = {
      enable = true;
      remotes = sharedRemotes // cfg.remotes;
    };
  };
}
