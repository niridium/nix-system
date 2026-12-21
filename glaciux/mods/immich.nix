{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.immich;
in {
  options.glaciux.immich = {
    enable = lib.mkEnableOption "immich service";
    mediaLocation = lib.mkOption {
      type = lib.types.str;
      description = "Directory for immich media storage";
    };
    port = lib.mkOption {
      type = lib.types.int;
      default = 2283;
    };
    host = lib.mkOption {
      type = lib.types.str;
      default = "0.0.0.0";
    };
    openFirewall = lib.mkOption {
      type = lib.types.bool;
      default = true;
    };
  };
  config = lib.mkIf cfg.enable {
    services.immich = {
      inherit (cfg) host port openFirewall mediaLocation;
      enable = true;
    };
  };
}
