{
  imports = [./hardware-configuration.nix];
  programs.wayvnc.enable = true;
  services.cron.enable = true;
  services.fluxr = {
    enable = true;
    root = "/home/callisto";
    target = "cronos:/storage/apollo-backup";
    include = ''
      VirtManager/*.xml
      {Books,DAM,Games,Pictures,Zomboid}/**
    '';
    peers.cronos.sshUser = "amalthea";
  };
  security.nix-secrets.identityPaths = ["/home/callisto/.ssh/key"];
  glaciux = {
    users.callisto.enable = true;
    btrfsMaintenance = {
      enable = true;
      fs.root = {mountPoint = "/";};
    };
    swap = {
      enable = true;
      zswapPool = 50;
    };
    gaming.enable = true;
    virtualisation.enable = true;
    hardware = {
      laptop.enable = true;
      wireless.enable = true;
      graphics32Bit = true;
    };
    fancontrol.enable = true;
    distributedBuilds = {
      enable = true;
      remoteHost = "cronos";
    };
    gui = {
      enable = true;
      defaultUser = "callisto";
    };
    openlogi.enable = true;
    brave = {
      enable = true;
      useBraveOrigin = true;
    };
  };
}
