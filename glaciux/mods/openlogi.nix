{
  config,
  inputs,
  lib,
  ...
}: let
  cfg = config.glaciux.openlogi;
in {
  imports = [inputs.openlogi.nixosModules.default];
  options.glaciux.openlogi.enable = lib.mkEnableOption "openlogi, local-first Logitech device manager";
  config = lib.mkIf cfg.enable {
    programs.openlogi = {
      enable = true;
      launchAtLogin = true;
    };
  };
}
