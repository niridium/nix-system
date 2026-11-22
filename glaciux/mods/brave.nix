{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.glaciux.brave;
  messagingHosts = {
    programs = {
      # brave.nativeMessagingHosts = [pkgs.keepassxc];
      brave-origin.nativeMessagingHosts = [pkgs.keepassxc];
    };
  };
in {
  options.glaciux.brave = {
    enable = lib.mkEnableOption "Brave browser";
    useBraveOrigin = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Use the `brave-origin` package instead of the default `brave`.";
    };
  };

  config = lib.mkIf cfg.enable {
    home-manager.sharedModules = [messagingHosts];
    programs.brave = {
      enable = true;
      package = lib.mkDefault (
        if cfg.useBraveOrigin
        then pkgs.brave-origin
        else pkgs.brave
      );
    };
  };
}
