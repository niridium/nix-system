{inputs, ...}: {
  security.nix-secrets = {
    enable = true;
    storage = inputs.secrets;
    recipientAliases = {
      apollo = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFH4Cfud1TJCEfVzRs3Tu7gdcpoe3b7ks3dgKg2KeXXU callisto@apollo";
    };
    secrets = {
      "github/nix-pat" = {
        recipients = ["apollo"];
      };
    };
  };
}
