{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.navidrome;
in {
  options.glaciux.navidrome = {
    enable = lib.mkEnableOption "navidrome service";
    musicFolder = lib.mkOption {
      type = lib.types.str;
      description = "Directory containing music files";
    };
    backupPath = lib.mkOption {
      type = lib.types.str;
      description = "Directory for navidrome backups";
    };
  };
  config = lib.mkIf cfg.enable {
    services.navidrome = {
      enable = true;
      settings = {
        MusicFolder = cfg.musicFolder;
        EnableInsightsCollector = true;
        Backup = {
          Path = cfg.backupPath;
          Schedule = "0 0 * * *";
          Count = 7;
        };
      };
    };
  };
}
