{
  config,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    discord
    immich-cli
    euphonica
    picard
    parabolic
    tutanota-desktop
    drawio
    typesetter
    typst
    gnome-calculator
    calibre
    # Java
    temurin-bin
    # Pi agent
    pi-coding-agent
    wl-clipboard
    poppler-utils
    python3
  ];
  glaciux = {
    git = {
      userName = "niridium";
      userEmail = "niridium@tuta.io";
    };
    ssh.extraSettings = {
      "cronos" = {
        hostname = "100.72.107.3";
        user = "amalthea";
      };
    };
    firefox.enable = true;
    zed-editor.enable = true;
    qt.enable = true;
    noctalia.enable = true;
    gtk.enable = true;
    cava.enable = true;
    niri.enable = true;
    umbriel.enable = true;
    beets.enable = false;
    vscode.enable = true;
    obs-studio.enable = true;
    eclipse.enable = true;
    rclone.remotes = {
      "cronos".config = {
        type = "sftp";
        host = "cronos";
        user = "amalthea";
        known_hosts_file = "none";
      };
    };
    syncthing = {
      enable = true;
      deviceName = "apollo";
      passwordFile = config.security.nix-secrets.secrets."syncthing-pwd".path;
      folders = {
        keepass = "~/Keepass";
        varios = "~/Varios";
      };
    };
  };
}
