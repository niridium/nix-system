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
        hades-backup = "/storage/hades-backup";
        varios = "/storage/Sync/Varios";
      };
    };
    backrest.enable = true;
  };
}
