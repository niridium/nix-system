{
  outputs = inputs @ {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
    # pkgs-release = import nixpkgs-release {inherit system;};
  in {nixosConfigurations = import ./os.nix {inherit inputs pkgs;};};

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    nix-index-database.url = "github:nix-community/nix-index-database";
    home-manager.url = "github:nix-community/home-manager";
    fluxr.url = "github:niridium/fluxr-backup/automation";
    umbriel.url = "github:noctalia-dev/umbriel";
    openlogi.url = "github:AprilNEA/OpenLogi?dir=packaging";
    secrets = {
      url = "git+ssh://git@github.com/niridium/secrets";
      flake = false;
    };
    nix-secrets.url = "github:unnamed-systems/nix-secrets";
    firefox-csshacks = {
      url = "github:MrOtherGuy/firefox-csshacks";
      flake = false;
    };
  };
}
