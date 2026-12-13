{
  config,
  inputs,
  lib,
  ...
}: {
  options.glaciux.nixSecrets.enable = lib.mkEnableOption "nix-secrets integration";

  config = lib.mkIf config.glaciux.nixSecrets.enable {
    security.nix-secrets = {
      enable = true;
      identityPaths = ["/home/${config.home.username}/.ssh/key"];
      storage = inputs.secrets;
      recipientAliases = {
        apollo = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFH4Cfud1TJCEfVzRs3Tu7gdcpoe3b7ks3dgKg2KeXXU callisto@apollo";
        cronos = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP27DGXJgT4LPslWitSaA/UupXxwPVa1foYsg94xy/uR amalthea@cronos";
        all = ["apollo" "cronos"];
      };
      secrets = {
        "syncthing-pwd" = {
          recipients = ["all"];
        };
      };
    };
  };
}
