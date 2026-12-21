{
  config,
  inputs,
  lib,
  ...
}: let
  cfg = config.glaciux.nixSecrets;
  secrets = import ../../lib/secrets.nix;
in {
  options.glaciux.nixSecrets.enable = lib.mkEnableOption "nix-secrets (NixOS level)";
  config = lib.mkIf cfg.enable {
    security.nix-secrets = {
      enable = true;
      storage = inputs.secrets;
      inherit (secrets) recipientAliases;
      secrets = {
        "github/nix-pat" = {
          recipients = ["all"];
        };
      };
    };
  };
}
