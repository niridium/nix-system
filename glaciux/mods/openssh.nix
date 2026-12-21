{
  config,
  lib,
  ...
}: let
  cfg = config.glaciux.openssh;
in {
  options.glaciux.openssh = {
    enable = lib.mkEnableOption "openssh service";
    allowUsers = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      description = "Users allowed to log in via SSH";
    };
  };
  config = lib.mkIf cfg.enable {
    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        AllowUsers = cfg.allowUsers;
      };
    };
  };
}
