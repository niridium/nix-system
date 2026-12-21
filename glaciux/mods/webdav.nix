{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.webdav;
in {
  options.glaciux.webdav = {
    enable = lib.mkEnableOption "webdav server";
    directory = lib.mkOption {
      type = lib.types.str;
    };
  };
  config = lib.mkIf cfg.enable {
    services.webdav = {
      enable = true;
      settings = {
        address = "127.0.0.1";
        port = 8080;
        inherit (cfg) directory;
        permissions = "CRUD";
      };
    };
  };
}
