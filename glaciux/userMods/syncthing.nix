{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.syncthing;
in {
  options.glaciux.syncthing = {
    enable = lib.mkEnableOption "syncthing, continuous file synchronisation";
    passwordFile = lib.mkOption {
      type = lib.types.str;
      description = "Path to file containing the syncthing GUI password";
    };
  };
  config = lib.mkIf cfg.enable {
    services.syncthing = {
      enable = true;
      tray.enable = true;
      guiAddress = "0.0.0.0:8384";
      guiCredentials = {
        username = "syncthing";
        inherit (cfg) passwordFile;
      };
    };
  };
}
