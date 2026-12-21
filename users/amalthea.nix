{config, ...}: {
  glaciux = {
    git = {
      userName = "niridium";
      userEmail = "niridium@tuta.io";
    };
    syncthing = {
      enable = true;
      passwordFile = config.security.nix-secrets.secrets."syncthing-pwd".path;
    };
    # qt.enable = true;
    # noctalia.enable = true;
    # gtk.enable = true;
    # niri.enable = true;
  };
}
