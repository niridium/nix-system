{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.glaciux.swRaid;
in {
  options.glaciux.swRaid = {
    enable = lib.mkEnableOption "swraid";
    mailAddress = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Email address for mdadm alerts";
    };
  };
  config = lib.mkIf cfg.enable {
    environment.systemPackages = [pkgs.mdadm];
    boot.swraid = {
      enable = true;
      mdadmConf = lib.optionalString (cfg.mailAddress != "") "MAILADDR ${cfg.mailAddress}";
    };
  };
}
