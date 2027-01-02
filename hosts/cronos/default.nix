{
  imports = [./hardware-configuration.nix];
  services = {
    actual.enable = true;
    fluxr = {
      enable = true;
      root = "/storage";
      target = "/storage/cronos-backup";
      include = ''
        Games/
        Keepass/
        Models/
        Music/
        Sync/
        searxng/
        immich/
        navidrome/
      '';
      command = ''
        rsync --info=progress2,stats1 --human-readable --itemize-changes -a --recursive --no-p --delete --super --chown=amalthea:users --chmod=744 --files-from=$INCLUDE_FILE $ROOT $TARGET
      '';
      worker = {
        enable = true;
        allowedUsers = ["amalthea"];
      };
    };
    xserver.videoDrivers = ["nvidia"];
  };
  hardware.nvidia.open = true;
  boot.kernel.sysctl = {
    "net.ipv4.ip_forward" = true;
    "net.ipv6.conf.all.forwarding" = true;
  };
  security.nix-secrets.identityPaths = ["/home/amalthea/.ssh/key"];
  glaciux = {
    users.amalthea = {
      enable = true;
      linger = true;
    };
    btrfsMaintenance = {
      enable = true;
      fs = {
        root = {mountPoint = "/";};
        storage = {mountPoint = "/storage";};
      };
    };
    swap.enable = true;
    distributedBuilds = {
      enable = true;
      isBuilder = true;
    };
    immich = {
      enable = true;
      mediaLocation = "/storage/immich";
    };
    navidrome = {
      enable = true;
      musicFolder = "/storage/Music";
      backupPath = "/storage/navidrome";
    };
    openssh = {
      enable = true;
      allowUsers = ["amalthea"];
    };
    llamaCpp = {
      enable = false;
      modelsDir = "/storage/models";
    };
    virtualisation.enable = true;
    webdav = {
      enable = true;
      directory = "/storage/box";
    };
  };
}
