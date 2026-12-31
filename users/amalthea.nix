{config, ...}: {
  glaciux = {
    git = {
      userName = "niridium";
      userEmail = "niridium@tuta.io";
    };
    syncthing = {
      enable = true;
      deviceName = "cronos";
      passwordFile = config.security.nix-secrets.secrets."syncthing-pwd".path;
      folders = {
        keepass = "/storage/Keepass";
        themisto-backup = "/storage/themisto-backup";
        varios = "/storage/Sync/Varios";
      };
      extraDevices = ["hades"];
    };
    backrest.enable = true;
    # qt.enable = true;
    # noctalia.enable = true;
    # gtk.enable = true;
    # niri.enable = true;
  };
}
