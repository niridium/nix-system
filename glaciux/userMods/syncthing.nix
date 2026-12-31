{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.syncthing;
  data = import ../../lib/syncthing.nix;

  # Folders enabled on this machine (those with a path set by the user)
  enabledFolders = lib.filterAttrs (name: _: cfg.folders ? ${name}) data.folders;

  # Devices referenced by enabled folders, minus the local device
  folderDevices = lib.unique (
    lib.concatMap (folder: folder.devices) (builtins.attrValues enabledFolders)
  );
  remoteDeviceNames =
    lib.filter (name: name != cfg.deviceName) (folderDevices ++ cfg.extraDevices);

  # Build HM settings.devices from lib data
  hmDevices = lib.mapAttrs (_: id: {inherit id;}) (
    lib.filterAttrs (name: _: builtins.elem name remoteDeviceNames) data.devices
  );

  # Build HM settings.folders from lib data + user paths, filtering out self
  hmFolders = lib.mapAttrs (name: folder:
    (lib.filterAttrs (n: _: n != "devices") folder)
    // {
      path = cfg.folders.${name};
      devices = lib.filter (d: d != cfg.deviceName) folder.devices;
    })
  enabledFolders;
in {
  options.glaciux.syncthing = {
    enable = lib.mkEnableOption "syncthing, continuous file synchronisation";

    deviceName = lib.mkOption {
      type = lib.types.enum (builtins.attrNames data.devices);
      description = "Which device from lib/syncthing.nix this machine is";
    };

    passwordFile = lib.mkOption {
      type = lib.types.str;
      description = "Path to file containing the syncthing GUI password";
    };

    folders = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {};
      description = "Map of folder name to local path. Only listed folders are shared on this machine.";
      example = lib.literalExpression ''        {
                keepass = "~/Keepass";
                varios = "~/Varios";
              }'';
    };

    extraDevices = lib.mkOption {
      type = lib.types.listOf (lib.types.enum (builtins.attrNames data.devices));
      default = [];
      description = "Additional devices to know about beyond those referenced by enabled folders";
    };
  };

  config = lib.mkIf cfg.enable {
    services.syncthing = {
      enable = true;
      tray.enable = true;
      guiAddress = "0.0.0.0:8384";
      guiCredentials = {
        username = "syncthing";
        inherit (cfg) passwordFile;
      };
      settings = {
        devices = hmDevices;
        folders = hmFolders;
      };
    };
  };
}
