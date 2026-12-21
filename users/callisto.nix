{
  config,
  pkgs,
  ...
}: let
  home = config.home.homeDirectory;
in {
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
  programs = {
    rclone = {
      enable = true;
      remotes = {
        storage-box-1.config = {
          type = "sftp";
          host = "u651371.your-storagebox.de";
          user = "u651371";
          port = 23;
          shell_type = "unix";
          md5sum_command = "md5sum";
          sha1sum_command = "sha1sum";
          known_hosts_file = "${home}/.ssh/known_hosts";
        };
        storage-box-1-crypted = {
          config = {
            type = "crypt";
            remote = "storage-box-1:encrypted";
          };
          secrets = {
            password = "${home}/.config/rclone/storage-box-1-crypted.pswd";
          };
        };
        cronos-box = {
          config = {
            type = "webdav";
            url = "https://webdav.sole-alkaid.ts.net";
            vendor = "other";
          };
          mounts."/" = {
            enable = true;
            mountPoint = "${home}/cronos-box";
          };
        };
      };
    };
  };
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
      "storage-box-1" = {
        hostname = "u651371.your-storagebox.de";
        user = "u651371";
        port = 23;
      };
    };
    backrest.enable = true;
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
    syncthing = {
      enable = true;
      passwordFile = config.security.nix-secrets.secrets."syncthing-pwd".path;
    };
  };
}
