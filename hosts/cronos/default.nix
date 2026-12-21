{
  imports = [./hardware-configuration.nix];
  services.actual.enable = true;
  hardware.nvidia.open = true;
  services.xserver.videoDrivers = ["nvidia"];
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
      enable = true;
      modelsDir = "/storage/models";
    };
    virtualisation.enable = true;
    webdav = {
      enable = true;
      directory = "/storage/box";
    };
  };
}
