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
    # gui = {
    #   enable = true;
    #   defaultUser = "amalthea";
    # };
    # gaming = {
    #   enable = true;
    #   server = {
    #     enable = true;
    #     virtualDisplay = "0000:0c:00.0";
    #   };
    # };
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
    ollama.enable = false;
    llamaCpp = {
      enable = true;
      modelsDir = "/storage/models";
    };
    linkding.enable = false;
    virtualisation.enable = true;
    webdav = {
      enable = true;
      directory = "/storage/box";
    };
  };
}
