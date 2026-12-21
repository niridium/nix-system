{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.linkding;
in {
  options.glaciux.linkding.enable = lib.mkEnableOption "linkding service";
  config = lib.mkIf cfg.enable {
    services.linkding = {
      enable = true;
      address = "0.0.0.0";
    };
  };
}
