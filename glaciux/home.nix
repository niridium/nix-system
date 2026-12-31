{
  lib,
  inputs,
  ...
}: {
  imports = [inputs.home-manager.nixosModules.home-manager];
  programs.dconf.enable = true; # Home Manager fails to start if it's disabled
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    backupFileExtension = "bkp";
    sharedModules = [
      inputs.nix-index-database.homeModules.default
      inputs.nix-secrets.homeManagerModules.default
      ./homeBase.nix
      {
        glaciux = {
          btop.enable = lib.mkDefault true;
          direnv.enable = lib.mkDefault true;
          eza.enable = lib.mkDefault true;
          foot.enable = lib.mkDefault true;
          git.enable = lib.mkDefault true;
          keepassxc.enable = lib.mkDefault true;
          neovim.enable = lib.mkDefault true;
          nixSecrets.enable = lib.mkDefault true;
          rclone.enable = lib.mkDefault true;
          ssh.enable = lib.mkDefault true;
          zsh.enable = lib.mkDefault true;
        };
      }
      ./userMods/backrest.nix
      ./userMods/beets.nix
      ./userMods/btop.nix
      ./userMods/cava.nix
      ./userMods/direnv.nix
      ./userMods/eclipse.nix
      ./userMods/eza.nix
      ./userMods/firefox/firefox.nix
      ./userMods/foot.nix
      ./userMods/ghostty.nix
      ./userMods/git.nix
      ./userMods/gtk.nix
      ./userMods/helix.nix
      ./userMods/keepassxc.nix
      ./userMods/mpd.nix
      ./userMods/noctalia/noctalia.nix
      ./userMods/niri/niri.nix
      ./userMods/nvim/nvim.nix
      ./userMods/nixSecrets.nix
      ./userMods/obsStudio.nix
      ./userMods/qt.nix
      ./userMods/rclone.nix
      ./userMods/zsh.nix
      ./userMods/ssh.nix
      ./userMods/syncthing.nix
      ./userMods/umbriel/umbriel.nix
      ./userMods/vscode.nix
      ./userMods/zedEditor.nix
    ];
  };
}
