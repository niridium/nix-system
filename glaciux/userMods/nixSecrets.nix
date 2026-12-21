{
  config,
  inputs,
  lib,
  ...
}: let
  cfg = config.glaciux.nixSecrets;
  secrets = import ../../lib/secrets.nix;
in {
  options.glaciux.nixSecrets.enable = lib.mkEnableOption "nix-secrets integration";
  config = lib.mkIf cfg.enable {
    security.nix-secrets = {
      enable = true;
      identityPaths = ["/home/${config.home.username}/.ssh/key"];
      storage = inputs.secrets;
      inherit (secrets) recipientAliases;
      secrets = {
        "syncthing-pwd" = {
          recipients = ["all"];
        };
      };
    };
  };
}
