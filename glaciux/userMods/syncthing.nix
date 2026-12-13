{
  config,
  lib,
  ...
}: {
  options.glaciux.syncthing.enable = lib.mkEnableOption "syncthing, continuous file synchronisation";
  config = lib.mkIf config.glaciux.syncthing.enable {
    services.syncthing = {
      enable = true;
      tray.enable = true;
      guiAddress = "0.0.0.0:8384";
      guiCredentials = {
        username = "syncthing";
        passwordFile = config.security.nix-secrets.secrets."syncthing-pwd".path;
      };
    };
  };
}
