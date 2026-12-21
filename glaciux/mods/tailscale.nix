{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.tailscale;
in {
  options.glaciux.tailscale.enable = lib.mkEnableOption "tailscale";
  config = lib.mkIf cfg.enable {
    services.tailscale = {
      enable = true;
      disableUpstreamLogging = true;
      extraSetFlags = ["--accept-routes"];
    };
  };
}
