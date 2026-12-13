{inputs, ...}: {
  # NixOS-level secrets only (needed by the nix daemon); user-level secrets
  # live in ../userMods/nixSecrets.nix.
  security.nix-secrets = {
    enable = true;
    storage = inputs.secrets;
    recipientAliases = {
      apollo = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFH4Cfud1TJCEfVzRs3Tu7gdcpoe3b7ks3dgKg2KeXXU callisto@apollo";
      cronos = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP27DGXJgT4LPslWitSaA/UupXxwPVa1foYsg94xy/uR amalthea@cronos";
      all = ["apollo" "cronos"];
    };
    secrets = {
      "github/nix-pat" = {
        recipients = ["all"];
      };
    };
  };
}
